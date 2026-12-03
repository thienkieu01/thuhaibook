import { useEffect } from 'react';
import { Link } from 'react-router-dom';
import { api } from '../lib/api.js';
import useAsync from '../lib/useAsync.js';
import { useToast } from '../context/Toast.jsx';
import { Cover } from './ui.jsx';
import Icon from './Icon.jsx';
import { authorsOf, conditionRange, money, priceRange } from '../lib/format.js';

const PAY = { COD: 'Thanh toán khi nhận hàng - COD', BANK_TRANSFER: 'Chuyển khoản ngân hàng' };

// Màn hình sau khi đặt hàng thành công. `order` là bản chụp lại đơn vừa đặt (giỏ hàng đã được làm trống).
export default function OrderSuccess({ order }) {
  const notify = useToast();
  const { items, form, address, services, sub, svcTotal, ship, total, orderCode, bankInfo } = order;
  useEffect(() => { window.scrollTo({ top: 0 }); }, []);

  const suggest = useAsync(() => api.books({ limit: 12, sortBy: 'createdAt', sortOrder: 'desc' }), []);
  const ordered = new Set(items.map((x) => x.bookTitle));
  const picks = (suggest.data?.data || []).filter((b) => !ordered.has(b.Title) && priceRange(b.copies)).slice(0, 4);

  const copy = async (text) => {
    try { await navigator.clipboard.writeText(text); notify('Đã sao chép'); } catch { notify('Không sao chép được', 'error'); }
  };

  return (
    <main className="os-page">
      <section className="os-card">
        <span className="os-check"><Icon n="check" size={22} /></span>
        <h1>Đặt hàng thành công!</h1>
        <p className="os-thanks">Cảm ơn bạn đã tin tưởng và đồng hành cùng Thư Hải. Chúng mình sẽ sớm chuẩn bị sách và gửi đến bạn.</p>

        <div className="os-code">
          <span>MÃ ĐƠN HÀNG</span>
          <b>#{orderCode}</b>
          <button type="button" onClick={() => copy(orderCode)} aria-label="Sao chép mã đơn hàng"><Icon n="copy" size={13} /></button>
          <i aria-hidden="true">·</i>
          <em>Đang chờ xác nhận</em>
        </div>

        <div className="os-detail">
          <div className="os-col">
            <h3>THÔNG TIN NHẬN HÀNG</h3>
            <dl>
              <dt>Người nhận</dt><dd>{form.name}</dd>
              <dt>Số điện thoại</dt><dd>{form.phone}</dd>
              <dt>Địa chỉ giao hàng</dt><dd>{address}</dd>
              {form.note && <><dt>Ghi chú</dt><dd>{form.note}</dd></>}
              <dt>Phương thức thanh toán</dt><dd>{PAY[form.paymentMethod] || form.paymentMethod}</dd>
            </dl>
            {bankInfo && (
              <div className="os-bank">
                <h4>Thông tin chuyển khoản</h4>
                <p><span>Ngân hàng</span><b>{bankInfo.bankName}</b></p>
                <p><span>Số tài khoản</span><b>{bankInfo.accountNumber}</b></p>
                <p><span>Chủ tài khoản</span><b>{bankInfo.accountName}</b></p>
                <p><span>Nội dung CK</span><b>{bankInfo.transferContent}</b></p>
              </div>
            )}
          </div>

          <div className="os-col">
            <h3>CHI TIẾT SÁCH ĐÃ ĐẶT</h3>
            {items.map((x) => (
              <div className="os-item" key={x.copyId}>
                <Cover src={x.image} title={x.bookTitle} />
                <div>
                  <b>{x.bookTitle}</b>
                  <small>Độ mới {x.conditionPercent}%</small>
                  <p><span>Số lượng: 1</span><strong>{money(x.price)}</strong></p>
                </div>
              </div>
            ))}
            <div className="os-sum">
              <p><span>Tạm tính</span><b>{money(sub)}</b></p>
              {services.map((s) => <p key={s.id}><span>{s.name}{items.length > 1 ? ` × ${items.length}` : ''}</span><b>{money(s.total)}</b></p>)}
              <p><span>Phí giao hàng</span><b>{money(ship)}</b></p>
              <p className="os-total"><span>Tổng cộng</span><b>{money(total)}</b></p>
            </div>
          </div>
        </div>

        <div className="os-actions">
          <Link to="/account/orders" className="os-btn ghost">Xem đơn hàng của tôi</Link>
          <Link to="/books" className="os-btn">Tiếp tục khám phá sách</Link>
        </div>
      </section>

      {picks.length > 0 && (
        <section className="os-more">
          <div className="os-more-head">
            <div><p>TUYỂN CHỌN TỪ THƯ HẢI</p><h2>Có thể bạn cũng sẽ thích</h2></div>
            <Link to="/books">Xem thêm sách cũ →</Link>
          </div>
          <div className="os-grid">
            {picks.map((b) => {
              const pr = priceRange(b.copies); const cr = conditionRange(b.copies);
              return (
                <article className="os-book" key={b.BookID}>
                  <Link to={`/books/${b.BookID}`} className="os-cover">
                    <Cover src={b.CoverImage} title={b.Title} />
                    {cr && <span>Mới {cr[1]}%</span>}
                  </Link>
                  <h3 title={b.Title}>{b.Title}</h3>
                  <p>{authorsOf(b).join(', ') || 'Đang cập nhật tác giả'}</p>
                  <div><strong>{money(pr[0])}</strong><Link to={`/books/${b.BookID}`}>Xem chi tiết</Link></div>
                </article>
              );
            })}
          </div>
        </section>
      )}
    </main>
  );
}
