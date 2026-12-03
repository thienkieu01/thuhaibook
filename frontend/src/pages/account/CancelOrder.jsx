import { useState } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { api } from '../../lib/api.js';
import useAsync from '../../lib/useAsync.js';
import { useToast } from '../../context/Toast.jsx';
import { Cover, ErrorBox, Loading } from '../../components/ui.jsx';
import { money } from '../../lib/format.js';

const REASONS = [
  'Tôi muốn thay đổi địa chỉ hoặc số điện thoại nhận hàng',
  'Tôi muốn thay đổi phương thức thanh toán',
  'Tôi đặt nhầm cuốn sách khác',
  'Không còn nhu cầu mua nữa',
  'Lý do khác',
];
const OTHER = REASONS[REASONS.length - 1];

export default function CancelOrder() {
  const { orderId } = useParams();
  const nav = useNavigate();
  const notify = useToast();
  const { data, error, loading, reload } = useAsync(() => api.orders(), []);
  const [reason, setReason] = useState('');
  const [note, setNote] = useState('');
  const [busy, setBusy] = useState(false);

  const crumb = (
    <nav className="cx-crumb" aria-label="Breadcrumb">
      <Link to="/">Trang chủ</Link><span>/</span><Link to="/account">Tài khoản</Link><span>/</span><Link to="/account/orders">Đơn hàng của tôi</Link><span>/</span><b>Hủy đơn hàng</b>
    </nav>
  );
  if (loading) return <main className="cx-page">{crumb}<Loading /></main>;
  if (error) return <main className="cx-page">{crumb}<ErrorBox error={error} onRetry={reload} /></main>;

  const o = (data.data || []).find((x) => x.OrderID === orderId);
  if (!o) return <main className="cx-page">{crumb}<div className="cx-blocked"><h1>Không tìm thấy đơn hàng</h1><p>Đơn hàng này không tồn tại hoặc không thuộc tài khoản của bạn.</p><Link to="/account/orders" className="cx-btn ghost">Quay lại đơn hàng của tôi</Link></div></main>;

  const canCancel = o.Status === 'PENDING' && (!o.delivery || o.delivery.ShippingStatus === 'PENDING');
  if (!canCancel) {
    return (
      <main className="cx-page">{crumb}
        <div className="cx-blocked">
          <h1>Không thể hủy đơn hàng #{o.OrderCode}</h1>
          <p>{o.Status === 'CANCELLED' ? 'Đơn hàng này đã được hủy trước đó.' : 'Đơn hàng đã được bàn giao cho đơn vị vận chuyển hoặc đang được xử lý nên không thể hủy. Nếu cần hỗ trợ, vui lòng liên hệ Thư Hải.'}</p>
          <div className="cx-actions"><Link to="/account/orders" className="cx-btn ghost">Quay lại</Link><Link to="/contact" className="cx-btn">Liên hệ Thư Hải</Link></div>
        </div>
      </main>
    );
  }

  const needNote = reason === OTHER;
  const submit = async (e) => {
    e.preventDefault();
    if (!reason) return notify('Vui lòng chọn lý do hủy đơn', 'error');
    if (needNote && !note.trim()) return notify('Vui lòng cho Thư Hải biết lý do cụ thể của bạn', 'error');
    setBusy(true);
    try {
      await api.cancelOrder(o.OrderID, { reason, note: note.trim() || undefined });
      notify('Đã hủy đơn hàng');
      nav('/account/orders', { replace: true });
    } catch (err) { notify(err.message, 'error'); } finally { setBusy(false); }
  };

  const items = o.orderBookCopies || [];
  return (
    <main className="cx-page">
      {crumb}
      <header className="cx-head">
        <p>YÊU CẦU HỦY ĐƠN</p>
        <h1>Hủy đơn hàng #{o.OrderCode}</h1>
        <span>Vui lòng cho chúng tôi biết lý do bạn muốn hủy đơn hàng này. Thư Hải luôn trân trọng mọi phản hồi để phục vụ bạn tốt hơn.</span>
      </header>

      <form className="cx-layout" onSubmit={submit}>
        <section className="cx-form">
          <fieldset>
            <legend>Lý do hủy đơn hàng *</legend>
            {REASONS.map((r) => (
              <label key={r} className={reason === r ? 'on' : ''}>
                <input type="radio" name="reason" value={r} checked={reason === r} onChange={() => setReason(r)} />
                <span>{r}</span>
              </label>
            ))}
          </fieldset>

          <label className="cx-note">
            <span>Ghi chú thêm {needNote ? '*' : <small>(không bắt buộc)</small>}</span>
            <textarea rows={4} value={note} onChange={(e) => setNote(e.target.value)} maxLength={500} placeholder="Chia sẻ thêm với Thư Hải nếu bạn cần hỗ trợ đổi sách hoặc tư vấn..." />
          </label>

          <p className="cx-warn"><i aria-hidden="true">i</i><span><b>Lưu ý:</b> Đơn hàng chỉ có thể hủy trước khi được bàn giao cho đơn vị vận chuyển. Nếu bạn cần hỗ trợ gấp, vui lòng liên hệ Thư Hải qua trang <Link to="/contact">Liên hệ</Link>.</span></p>

          <div className="cx-actions">
            <Link to="/account/orders" className="cx-btn ghost">Quay lại</Link>
            <button className="cx-btn" disabled={busy}>{busy ? 'Đang hủy…' : 'Xác nhận hủy đơn hàng'}</button>
          </div>
        </section>

        <aside className="cx-summary">
          <div className="cx-sum-head">
            <div><p>TÓM TẮT ĐƠN HÀNG</p><b>#{o.OrderCode}</b></div>
            <em>Đang chờ xác nhận</em>
          </div>
          <ul>
            {items.map((it) => (
              <li key={it.CopyID}>
                <Cover src={it.copy?.book?.CoverImage} title={it.copy?.book?.Title} />
                <div>
                  <b>{it.copy?.book?.Title}</b>
                  <small>Tình trạng: <span>Độ mới {it.copy?.ConditionPercent}%</span></small>
                  <small>Số lượng: <span>1 cuốn</span></small>
                  {(o.orderCopyServices || []).filter((s) => s.CopyID === it.CopyID).map((s) => <small key={s.ServiceID}>Dịch vụ: <span>{s.service?.Name}</span></small>)}
                </div>
              </li>
            ))}
          </ul>
          <p className="cx-total"><span>Tổng tiền</span><strong>{money(o.TotalAmount)}</strong></p>
        </aside>
      </form>
    </main>
  );
}
