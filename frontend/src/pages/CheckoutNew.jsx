import { useEffect, useMemo, useState } from 'react';
import { Navigate } from 'react-router-dom';
import { api } from '../lib/api.js';
import { useAuth } from '../context/Auth.jsx';
import { useCart } from '../context/Cart.jsx';
import { useToast } from '../context/Toast.jsx';
import { Cover, Loading } from '../components/ui.jsx';
import Combobox from '../components/Combobox.jsx';
import OrderSuccess from '../components/OrderSuccess.jsx';
import { money } from '../lib/format.js';

export default function CheckoutNew() {
  const { user } = useAuth();
  const cart = useCart();
  const notify = useToast();
  const items = cart.items.filter((x) => x.isAvailable);
  const [f, setF] = useState({ name: '', phone: '', province: '', ward: '', street: '', note: '', paymentMethod: 'COD' });
  const [quote, setQuote] = useState(null);
  const [err, setErr] = useState('');
  const [busy, setBusy] = useState(false);
  const [addr, setAddr] = useState([]);          // [{ n: tỉnh/thành, w: [phường/xã…] }] — đủ 34 tỉnh/thành, ~3.300 phường/xã
  const [services, setServices] = useState([]);  // dịch vụ lấy từ API
  const [picked, setPicked] = useState([]);      // ServiceID đã chọn
  const [done, setDone] = useState(null);        // bản chụp đơn vừa đặt thành công
  const [loaded, setLoaded] = useState(false);   // đã tải xong giỏ hàng lần đầu

  useEffect(() => { cart.reload().finally(() => setLoaded(true)); }, []);
  useEffect(() => { if (user) setF((v) => ({ ...v, name: v.name || user.fullName || '', phone: v.phone || user.phone || '' })); }, [user]);
  useEffect(() => { import('../data/vn-address.json').then((m) => setAddr(m.default || m)); }, []);
  useEffect(() => { api.services().then((r) => setServices(r.data || [])).catch(() => setServices([])); }, []);

  const set = (k) => (e) => setF((v) => ({ ...v, [k]: e.target.value }));
  const provinces = useMemo(() => addr.map((p) => p.n).sort((a, b) => a.localeCompare(b, 'vi')), [addr]);
  const wards = useMemo(() => [...(addr.find((p) => p.n === f.province)?.w || [])].sort((a, b) => a.localeCompare(b, 'vi')), [addr, f.province]);
  const address = [f.street.trim(), f.ward, f.province].filter(Boolean).join(', ');

  const chosen = services.filter((s) => picked.includes(s.ServiceID));
  const sub = items.reduce((s, x) => s + x.price, 0);
  const svcLines = chosen.map((s) => ({ id: s.ServiceID, name: s.Name, total: Number(s.Price) * items.length }));
  const svcTotal = svcLines.reduce((s, x) => s + x.total, 0);
  const ship = quote?.shippingFee || 0;
  const toggleSvc = (id) => setPicked((p) => (p.includes(id) ? p.filter((x) => x !== id) : [...p, id]));

  useEffect(() => {
    setQuote(null); setErr('');
    if (!f.province || !f.ward || !f.street.trim()) return;
    const t = setTimeout(() => api.shippingFee(address).then((r) => setQuote(r.data)).catch((e) => setErr(e.message)), 300);
    return () => clearTimeout(t);
  }, [address, f.province, f.ward, f.street]);

  const submit = async (e) => {
    e.preventDefault();
    if (!f.name || !f.phone || !f.province || !f.ward || !f.street.trim()) return notify('Vui lòng điền đủ địa chỉ nhận hàng', 'error');
    if (!quote) return notify(err || 'Đang tính phí vận chuyển', 'error');
    setBusy(true);
    try {
      const res = await api.createOrder({
        recipientName: f.name, recipientPhone: f.phone, recipientAddress: address,
        deliveryNote: f.note || undefined, copyIds: items.map((x) => x.copyId),
        // Mỗi dịch vụ áp dụng cho từng cuốn sách trong đơn
        services: chosen.flatMap((s) => items.map((x) => ({ copyId: x.copyId, serviceId: s.ServiceID }))),
        paymentMethod: f.paymentMethod,
      });
      const d = res.data || {};
      // Chụp lại đơn trước khi giỏ hàng bị làm trống
      setDone({
        items, form: f, address, services: svcLines, sub, svcTotal,
        ship: d.shippingFee ?? ship, total: d.totalAmount ?? (sub + svcTotal + ship),
        orderCode: d.orderCode || '', bankInfo: d.bankInfo || null,
      });
      cart.reload();
    } catch (x) { notify(x.message, 'error'); } finally { setBusy(false); }
  };

  if (done) return <OrderSuccess order={done} />;
  if (!loaded || (cart.loading && !items.length)) return <main className="checkout-new"><Loading /></main>;
  // Giỏ hàng trống thì không có gì để thanh toán: quay về cửa hàng
  if (!items.length) return <Navigate to="/books" replace />;

  return (
    <main className="checkout-new">
      <div className="co-crumb">TRANG CHỦ　/　GIỎ HÀNG　/　<b>THANH TOÁN</b></div>
      <header><h1>Thanh toán đơn hàng</h1><span>Bảo mật thông tin &amp; Đóng gói kính chắn sách</span></header>
      <form className="co-layout" onSubmit={submit}>
        <section className="co-form">
          <h2>Thông tin nhận hàng</h2>
          <div className="co-fields">
            <label>Họ và tên người nhận *<input value={f.name} onChange={set('name')} required /></label>
            <label>Số điện thoại *<input value={f.phone} onChange={set('phone')} required /></label>
            <label>Tỉnh / Thành phố *
              <Combobox value={f.province} options={provinces} required placeholder={addr.length ? 'Chọn hoặc gõ tên tỉnh / thành phố…' : 'Đang tải danh sách…'}
                onChange={(v) => setF((s) => ({ ...s, province: v, ward: v === s.province ? s.ward : '' }))} />
            </label>
            <label>Phường / Xã *
              <Combobox value={f.ward} options={wards} required disabled={!f.province} placeholder={f.province ? 'Chọn hoặc gõ tên phường / xã…' : 'Chọn tỉnh / thành phố trước'}
                onChange={(v) => setF((s) => ({ ...s, ward: v }))} />
            </label>
            <label className="wide">Địa chỉ cụ thể (Số nhà, tên đường) *<input value={f.street} onChange={set('street')} placeholder="Số 88, đường ABC" required /></label>
            <label className="wide">Ghi chú đơn hàng<input value={f.note} onChange={set('note')} placeholder="Giao trong giờ hành chính..." /></label>
          </div>
          {quote && <p className="co-quote">Phí giao: {money(ship)} · {quote.estimatedDays}</p>}
          {err && <p className="co-error">{err}</p>}

          {services.length > 0 && <>
            <h2>Dịch vụ lưu niệm &amp; bảo quản</h2>
            <div className="co-services">
              {services.map((s) => (
                <label key={s.ServiceID}>
                  <input type="checkbox" checked={picked.includes(s.ServiceID)} onChange={() => toggleSvc(s.ServiceID)} />
                  <span><b>{s.Name}</b><small>Chăm chút cẩn thận cho từng cuốn sách{items.length > 1 ? ` (áp dụng cho ${items.length} cuốn)` : ''}.</small></span>
                  <em>+{money(s.Price)}</em>
                </label>
              ))}
            </div>
          </>}

          <h2>Phương thức thanh toán</h2>
          <div className="co-payment">
            {[['COD', 'Thanh toán khi nhận hàng (COD)'], ['BANK_TRANSFER', 'Chuyển khoản liên ngân hàng']].map(([v, t]) => (
              <label className={f.paymentMethod === v ? 'on' : ''} key={v}>
                <input type="radio" value={v} checked={f.paymentMethod === v} onChange={set('paymentMethod')} /><b>{t}</b>
                <small>Thông tin chi tiết hiển thị sau khi xác nhận.</small>
              </label>
            ))}
          </div>
        </section>

        <aside className="co-order">
          <h2>Đơn hàng của bạn <span>{items.length} cuốn sách</span></h2>
          <ul>{items.map((x) => <li key={x.copyId}><Cover src={x.image} title={x.bookTitle} /><div><b>{x.bookTitle}</b><small>Độ mới {x.conditionPercent}%</small><em>{money(x.price)}</em></div></li>)}</ul>
          <p><span>Tạm tính</span><b>{money(sub)}</b></p>
          {svcLines.length > 0 && <div className="co-svc">
            <p className="co-svc-head">Dịch vụ đã chọn</p>
            {svcLines.map((l) => <p key={l.id}><span>{l.name}{items.length > 1 ? ` × ${items.length}` : ''}</span><b>{money(l.total)}</b></p>)}
          </div>}
          <p><span>Phí vận chuyển</span><b>{quote ? money(ship) : '—'}</b></p>
          <hr />
          <strong><span>TỔNG THANH TOÁN</span><b>{money(sub + svcTotal + ship)}</b></strong>
          <button disabled={busy || !quote}>{busy ? 'ĐANG XÁC NHẬN...' : 'XÁC NHẬN ĐẶT HÀNG'}</button>
          <small>Sách được đóng gói kỹ càng và giao đúng sách bạn đã chọn.</small>
        </aside>
      </form>
    </main>
  );
}