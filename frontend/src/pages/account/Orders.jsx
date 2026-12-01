import { useState } from 'react';
import { Link } from 'react-router-dom';
import { api } from '../../lib/api.js';
import useAsync from '../../lib/useAsync.js';
import { useToast } from '../../context/Toast.jsx';
import { Cover, Empty, ErrorBox, Loading, Stars } from '../../components/ui.jsx';
import Icon from '../../components/Icon.jsx';
import { PAYMENT_METHOD, PAYMENT_STATUS, fmtDate, fmtDateTime, money, statusLabel, statusTone } from '../../lib/format.js';

function ReviewBox({ copyId, onDone }) {
  const notify = useToast();
  const [rating, setRating] = useState(5);
  const [comment, setComment] = useState('');
  const [busy, setBusy] = useState(false);
  const submit = async (e) => {
    e.preventDefault(); setBusy(true);
    try { await api.createReview({ copyId, rating, comment: comment.trim() || undefined }); notify('Cảm ơn bạn đã đánh giá!'); onDone(); }
    catch (err) { notify(err.message, 'error'); } finally { setBusy(false); }
  };
  return (
    <form className="review-form inline" onSubmit={submit}>
      <Stars value={rating} onChange={setRating} size={22} />
      <textarea rows={2} placeholder="Chia sẻ cảm nhận của bạn về bản sách này…" value={comment} onChange={(e) => setComment(e.target.value)} />
      <div className="row-gap"><button className="x-btn" disabled={busy}>Gửi đánh giá</button><button type="button" className="x-btn ghost" onClick={onDone}>Đóng</button></div>
    </form>
  );
}

function Tracking({ orderId }) {
  const { data, error, loading } = useAsync(() => api.tracking(orderId), [orderId]);
  if (loading) return <Loading text="Đang tải hành trình…" />;
  if (error) return <p className="x-note bad">{error.message}</p>;
  const t = data.data;
  return (
    <div className="tracking">
      {t.delivery?.TrackingCode && <p className="muted">Mã vận đơn: <b>{t.delivery.TrackingCode}</b> · Trạng thái vận chuyển: {statusLabel(t.delivery.ShippingStatus)}</p>}
      <ol className="timeline">
        {(t.timeline || []).map((s) => (
          <li key={s.StatusID}><i /><div><b>{statusLabel(s.Status)}</b><span className="muted">{fmtDateTime(s.Timestamp)}</span>{s.Note && <p>{s.Note}</p>}</div></li>
        ))}
      </ol>
    </div>
  );
}

function OrderCard({ o, onChanged }) {
  const notify = useToast();
  const [open, setOpen] = useState(false);
  const [track, setTrack] = useState(false);
  const [reviewing, setReviewing] = useState(null);
  const [busy, setBusy] = useState(false);
  const canCancel = o.Status === 'PENDING' && (!o.delivery || o.delivery.ShippingStatus === 'PENDING');
  const completed = o.Status === 'COMPLETED';

  const cancel = async () => {
    if (!confirm(`Hủy đơn ${o.OrderCode}?`)) return;
    setBusy(true);
    try { await api.cancelOrder(o.OrderID); notify('Đã hủy đơn hàng'); onChanged(); } catch (e) { notify(e.message, 'error'); } finally { setBusy(false); }
  };
  const svcOf = (copyId) => (o.orderCopyServices || []).filter((s) => s.CopyID === copyId);

  return (
    <article className="order-card">
      <header onClick={() => setOpen(!open)}>
        <div>
          <b className="order-code sm">{o.OrderCode}</b>
          <span className="muted"> · {fmtDate(o.Date)}</span>
        </div>
        <span className={`x-chip ${statusTone(o.Status)}`}>{statusLabel(o.Status)}</span>
        <strong>{money(o.TotalAmount)}</strong>
        <Icon n={open ? 'close' : 'chevDown'} size={18} />
      </header>
      <ul className="order-items">
        {(o.orderBookCopies || []).map((it) => (
          <li key={it.CopyID}>
            <Cover src={it.copy?.book?.CoverImage} title={it.copy?.book?.Title} className="mini-img" />
            <div>
              <b>{it.copy?.book?.Title}</b>
              <small className="muted">Độ mới {it.copy?.ConditionPercent}%</small>
              {svcOf(it.CopyID).map((s) => <small key={s.ServiceID} className="muted">+ {s.service?.Name} ({money(s.PriceAtOrderService)}){s.Message ? ` — “${s.Message}”` : ''}</small>)}
            </div>
            <span>{money(it.PriceAtOrder)}</span>
            {completed && <button className="x-btn ghost sm" onClick={() => setReviewing(reviewing === it.CopyID ? null : it.CopyID)}><Icon n="star" size={15} /> Đánh giá</button>}
            {reviewing === it.CopyID && <div className="full"><ReviewBox copyId={it.CopyID} onDone={() => setReviewing(null)} /></div>}
          </li>
        ))}
      </ul>
      {open && (
        <div className="order-detail">
          {o.delivery && <p><b>Giao đến:</b> {o.delivery.RecipientName} · {o.delivery.RecipientPhone}<br />{o.delivery.RecipientAddress}{o.delivery.DeliveryNote ? ` (${o.delivery.DeliveryNote})` : ''}<br /><span className="muted">Phí giao hàng {money(o.delivery.ShippingFee)}</span></p>}
          {o.payment && <p><b>Thanh toán:</b> {PAYMENT_METHOD[o.payment.Method] || o.payment.Method} — {PAYMENT_STATUS[o.payment.PaymentStatus] || o.payment.PaymentStatus}</p>}
          {o.payment?.Method === 'BANK_TRANSFER' && o.payment.PaymentStatus === 'PENDING' && <p className="x-note warn">Chuyển khoản MBBank · STK 090123456789 · THU HAI BOOKSTORE · Nội dung: <b>{o.OrderCode}</b></p>}
          <button className="x-btn ghost sm" onClick={() => setTrack(!track)}><Icon n="truck" size={15} /> {track ? 'Ẩn hành trình' : 'Theo dõi đơn hàng'}</button>
          {track && <Tracking orderId={o.OrderID} />}
        </div>
      )}
      {canCancel && <footer><button className="x-btn danger sm" onClick={cancel} disabled={busy}>Hủy đơn hàng</button></footer>}
    </article>
  );
}

export default function Orders() {
  const { data, error, loading, reload } = useAsync(() => api.orders(), []);
  if (loading) return <Loading />;
  if (error) return <ErrorBox error={error} onRetry={reload} />;
  const list = data.data || [];
  if (!list.length) return <div className="account-empty-view"><Empty icon="bag" title="Bạn chưa có đơn hàng nào" text="Những cuốn sách đầu tiên trong hành trình của bạn sẽ xuất hiện tại đây."><Link to="/books" className="acc-btn acc-btn-inline">Khám phá sách</Link></Empty></div>;
  return <div className="order-list">{list.map((o) => <OrderCard key={o.OrderID} o={o} onChanged={reload} />)}</div>;
}
