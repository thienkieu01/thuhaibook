import { useEffect, useMemo, useState } from 'react';
import { Link } from 'react-router-dom';
import { api } from '../lib/api.js';
import useAsync from '../lib/useAsync.js';
import { useAuth } from '../context/Auth.jsx';
import { useCart } from '../context/Cart.jsx';
import { useToast } from '../context/Toast.jsx';
import { PageBanner } from '../components/Layout.jsx';
import { Cover, Empty, Field, Loading } from '../components/ui.jsx';
import Icon from '../components/Icon.jsx';
import { money } from '../lib/format.js';

export default function Checkout() {
  const { user } = useAuth();
  const cart = useCart();
  const notify = useToast();
  const items = cart.items.filter((i) => i.isAvailable);
  const addrs = useAsync(() => api.addresses(), []);
  const services = useAsync(() => api.services(), []);

  const [form, setForm] = useState({ recipientName: '', recipientPhone: '', recipientAddress: '', deliveryNote: '', paymentMethod: 'COD' });
  const [picked, setPicked] = useState({}); // { copyId: { serviceId: true } }
  const [msgs, setMsgs] = useState({});     // { `${copyId}:${serviceId}`: message }
  const [quote, setQuote] = useState(null);
  const [quoteErr, setQuoteErr] = useState('');
  const [busy, setBusy] = useState(false);
  const [done, setDone] = useState(null);
  const [agree, setAgree] = useState(false);
  const [retry, setRetry] = useState(0); // thử tính lại phí giao khi API lỗi

  useEffect(() => { cart.reload(); }, []); // eslint-disable-line react-hooks/exhaustive-deps

  useEffect(() => {
    if (user) setForm((f) => ({ ...f, recipientName: f.recipientName || user.fullName || '', recipientPhone: f.recipientPhone || user.phone || '' }));
  }, [user]);

  const set = (k) => (e) => setForm((f) => ({ ...f, [k]: e.target.value }));

  // Tính phí vận chuyển sau khi người dùng ngừng nhập địa chỉ
  useEffect(() => {
    const addr = form.recipientAddress.trim();
    setQuote(null); setQuoteErr('');
    if (addr.length < 8) return;
    const t = setTimeout(() => {
      api.shippingFee(addr).then((r) => setQuote(r.data)).catch((e) => setQuoteErr(e.message));
    }, 500);
    return () => clearTimeout(t);
  }, [form.recipientAddress, retry]);

  const addrList = addrs.data?.data || [];
  const svcList = services.data?.data || [];
  const toggle = (copyId, serviceId) => setPicked((p) => ({ ...p, [copyId]: { ...(p[copyId] || {}), [serviceId]: !p[copyId]?.[serviceId] } }));

  const chosen = useMemo(() => {
    const out = [];
    items.forEach((i) => svcList.forEach((s) => { if (picked[i.copyId]?.[s.ServiceID]) out.push({ copyId: i.copyId, serviceId: s.ServiceID, price: Number(s.Price), message: msgs[`${i.copyId}:${s.ServiceID}`]?.trim() || undefined }); }));
    return out;
  }, [items, svcList, picked, msgs]);

  const subTotal = items.reduce((s, i) => s + i.price, 0);
  const svcTotal = chosen.reduce((s, c) => s + c.price, 0);
  const ship = quote?.shippingFee || 0;
  const total = subTotal + svcTotal + ship;

  const submit = async (e) => {
    e.preventDefault();
    if (!form.recipientAddress) { notify('Vui lòng chọn địa chỉ giao hàng', 'error'); return; }
    if (!agree) { notify('Vui lòng đồng ý với lưu ý chính sách trước khi xác nhận đặt hàng', 'error'); return; }
    if (!quote) { notify(quoteErr || 'Vui lòng nhập địa chỉ giao hàng hợp lệ (TP.HCM) để tính phí vận chuyển', 'error'); return; }
    setBusy(true);
    try {
      const res = await api.createOrder({
        recipientName: form.recipientName.trim(), recipientPhone: form.recipientPhone.trim(),
        recipientAddress: form.recipientAddress.trim(), deliveryNote: form.deliveryNote.trim() || undefined,
        copyIds: items.map((i) => i.copyId),
        services: chosen.map(({ copyId, serviceId, message }) => ({ copyId, serviceId, message })),
        paymentMethod: form.paymentMethod,
      });
      setDone(res.data);
      cart.reload();
    } catch (err) { notify(err.message, 'error'); cart.reload(); } finally { setBusy(false); }
  };

  if (done) {
    return (
      <>
        <PageBanner title="Đặt hàng thành công" crumbs={[[null, 'Thanh toán']]} />
        <main className="x-main">
          <div className="success-box">
            <span className="success-ic"><Icon n="check" size={34} /></span>
            <h2>Cảm ơn bạn đã đặt sách tại Thư Hải!</h2>
            <p>Mã đơn hàng của bạn</p>
            <div className="order-code">{done.orderCode}</div>
            <div className="sum-row"><span>Phí giao hàng</span><b>{money(done.shippingFee)}</b></div>
            <div className="sum-row total"><span>Tổng thanh toán</span><b>{money(done.totalAmount)}</b></div>
            {done.bankInfo && (
              <div className="bank-box">
                <h4>Thông tin chuyển khoản</h4>
                <dl>
                  <div><dt>Ngân hàng</dt><dd>{done.bankInfo.bankName}</dd></div>
                  <div><dt>Số tài khoản</dt><dd>{done.bankInfo.accountNumber}</dd></div>
                  <div><dt>Chủ tài khoản</dt><dd>{done.bankInfo.accountName}</dd></div>
                  <div><dt>Nội dung</dt><dd><b>{done.bankInfo.transferContent}</b></dd></div>
                </dl>
              </div>
            )}
            <div className="row-gap center">
              <Link to="/account/orders" className="acc-btn acc-btn-inline">Xem đơn hàng</Link>
              <Link to="/books" className="x-btn ghost">Tiếp tục mua sắm</Link>
            </div>
          </div>
        </main>
      </>
    );
  }

  return (
    <>
      <PageBanner title="Thanh toán" crumbs={[['/cart', 'Giỏ hàng'], [null, 'Thanh toán']]} />
      <main className="x-main wide">
        {cart.loading && items.length === 0 ? <Loading /> : items.length === 0 ? (
          <Empty icon="cart" title="Chưa có sản phẩm để thanh toán" text="Hãy thêm bản sách vào giỏ hàng trước.">
            <Link to="/books" className="acc-btn acc-btn-inline">Khám phá sách</Link>
          </Empty>
        ) : (
          <form className="cart-layout" onSubmit={submit}>
            <div className="checkout-left">
              <h2 className="acc-h2"><Icon n="truck" size={24} />Thông tin nhận hàng</h2>
              <div className="acc-grid">
                <Field label="Người nhận" required><div className="acc-control"><input value={form.recipientName} onChange={set('recipientName')} required /></div></Field>
                <Field label="Số điện thoại" required><div className="acc-control"><input type="tel" value={form.recipientPhone} onChange={set('recipientPhone')} required pattern="(0|\+84)[0-9]{9,10}" title="Ví dụ: 0901234567" /></div></Field>
                <Field label="Địa chỉ giao hàng" required className="span-2" hint="(chọn từ sổ địa chỉ — hiện giao trong TP.HCM)">
                  {addrList.length === 0 ? (
                    <p className="x-note warn">Bạn chưa có địa chỉ nào. <Link to="/account/addresses" className="acc-link">Thêm địa chỉ giao hàng<Icon n="arrowRight" size={16} /></Link></p>
                  ) : (
                    <div className="addr-radios">
                      {addrList.map((a) => (
                        <label key={a} className={`pay ${form.recipientAddress === a ? 'on' : ''}`}>
                          <input type="radio" name="addr" value={a} checked={form.recipientAddress === a} onChange={() => setForm((f) => ({ ...f, recipientAddress: a }))} />
                          <span><b>{a}</b></span>
                        </label>
                      ))}
                      <Link to="/account/addresses" className="acc-link">Quản lý sổ địa chỉ<Icon n="arrowRight" size={16} /></Link>
                    </div>
                  )}
                  {quote && <p className="x-note ok"><Icon n="truck" size={16} /> {quote.provider}: phí {money(quote.shippingFee)} · dự kiến {quote.estimatedDays}</p>}
                  {quoteErr && <p className="x-note bad">{quoteErr} <button type="button" className="acc-link" onClick={() => setRetry((n) => n + 1)}>Thử lại</button></p>}
                </Field>
                <Field label="Ghi chú giao hàng" className="span-2"><div className="acc-control"><input value={form.deliveryNote} onChange={set('deliveryNote')} placeholder="Ví dụ: giao giờ hành chính" /></div></Field>
              </div>

              {svcList.length > 0 && (
                <>
                  <h2 className="acc-h2 mt"><Icon n="gift" size={24} />Dịch vụ đi kèm</h2>
                  <p className="acc-sub">Chọn dịch vụ cho từng bản sách (không bắt buộc).</p>
                  <div className="svc-list">
                    {items.map((i) => (
                      <div key={i.copyId} className="svc-item">
                        <strong>{i.bookTitle}</strong>
                        {svcList.map((s) => (
                          <div key={s.ServiceID}>
                            <label className="check"><input type="checkbox" checked={!!picked[i.copyId]?.[s.ServiceID]} onChange={() => toggle(i.copyId, s.ServiceID)} /> {s.Name} <span className="muted">(+{money(s.Price)})</span></label>
                            {picked[i.copyId]?.[s.ServiceID] && (
                              <input className="svc-msg" placeholder="Lời nhắn kèm theo (tuỳ chọn)" value={msgs[`${i.copyId}:${s.ServiceID}`] || ''} onChange={(e) => setMsgs((m) => ({ ...m, [`${i.copyId}:${s.ServiceID}`]: e.target.value }))} />
                            )}
                          </div>
                        ))}
                      </div>
                    ))}
                  </div>
                </>
              )}

              <h2 className="acc-h2 mt"><Icon n="bag" size={24} />Phương thức thanh toán</h2>
              <div className="pay-options">
                {[['COD', 'Thanh toán khi nhận hàng (COD)', 'Trả tiền mặt khi nhận sách'], ['BANK_TRANSFER', 'Chuyển khoản ngân hàng', 'Thông tin chuyển khoản hiện sau khi đặt hàng']].map(([v, t, d]) => (
                  <label key={v} className={`pay ${form.paymentMethod === v ? 'on' : ''}`}>
                    <input type="radio" name="pm" value={v} checked={form.paymentMethod === v} onChange={set('paymentMethod')} />
                    <span><b>{t}</b><small>{d}</small></span>
                  </label>
                ))}
              </div>
            </div>

            <aside className="summary">
              <h3>Đơn hàng của bạn</h3>
              <ul className="mini-items">
                {items.map((i) => <li key={i.copyId}><Cover src={i.image} title={i.bookTitle} className="mini-img" /><span>{i.bookTitle}<small>Độ mới {i.conditionPercent}%</small></span><b>{money(i.price)}</b></li>)}
              </ul>
              {form.recipientAddress && <p className="sum-line"><b>Giao đến:</b> {form.recipientName} · {form.recipientPhone}<br />{form.recipientAddress}</p>}
              {form.deliveryNote.trim() && <p className="sum-line"><b>Ghi chú:</b> {form.deliveryNote}</p>}
              <p className="sum-line"><b>Thanh toán:</b> {form.paymentMethod === 'COD' ? 'Thanh toán khi nhận hàng (COD)' : 'Chuyển khoản ngân hàng'}</p>
              {chosen.length > 0 && <ul className="sum-svc">{chosen.map((c) => { const it = items.find((i) => i.copyId === c.copyId); const sv = svcList.find((x) => x.ServiceID === c.serviceId); return <li key={`${c.copyId}:${c.serviceId}`}>{sv?.Name} — {it?.bookTitle}<b>{money(c.price)}</b></li>; })}</ul>}
              <div className="sum-row"><span>Tạm tính</span><b>{money(subTotal)}</b></div>
              <div className="sum-row"><span>Dịch vụ</span><b>{money(svcTotal)}</b></div>
              <div className="sum-row"><span>Phí giao hàng</span><b>{quote ? money(ship) : '—'}</b></div>
              <div className="sum-row total"><span>Tổng cộng</span><b>{money(total)}</b></div>
              <div className="policy-box">
                <b>Lưu ý chính sách</b>
                <ul>
                  <li>Cửa hàng giao hàng trong TP.HCM qua đơn vị vận chuyển; phí giao được tính theo địa chỉ nhận.</li>
                  <li>Đây là sách cũ: cửa hàng <b>không đổi/trả</b> sau khi giao hàng.</li>
                </ul>
                <label className="check"><input type="checkbox" checked={agree} onChange={(e) => setAgree(e.target.checked)} /> Tôi đã đọc và đồng ý với các lưu ý trên</label>
              </div>
              <button className="x-btn block" disabled={busy || !agree || !quote}>{busy ? 'Đang đặt hàng…' : 'Xác nhận đặt hàng'}</button>
              <Link to="/cart" className="acc-link center">← Quay lại giỏ hàng</Link>
            </aside>
          </form>
        )}
      </main>
    </>
  );
}
