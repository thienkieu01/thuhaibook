import { useMemo, useState } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { api } from '../lib/api.js';
import useAsync from '../lib/useAsync.js';
import { useAuth } from '../context/Auth.jsx';
import { useCart } from '../context/Cart.jsx';
import { useToast } from '../context/Toast.jsx';
import { PageBanner } from '../components/Layout.jsx';
import { Avatar, Cover, Empty, ErrorBox, Loading, Pagination, Stars } from '../components/ui.jsx';
import Icon from '../components/Icon.jsx';
import { authorsOf, categoriesOf, fmtDate, money, priceRange } from '../lib/format.js';

const REVIEW_LIMIT = 5;

function ReviewItem({ r, mine, onChanged }) {
  const notify = useToast();
  const [edit, setEdit] = useState(false);
  const [rating, setRating] = useState(r.Rating);
  const [comment, setComment] = useState(r.Comment || '');
  const [busy, setBusy] = useState(false);

  const save = async (e) => {
    e.preventDefault(); setBusy(true);
    try { await api.updateReview(r.ReviewsID, { rating, comment }); notify('Đã cập nhật đánh giá'); setEdit(false); onChanged(); }
    catch (err) { notify(err.message, 'error'); } finally { setBusy(false); }
  };
  const remove = async () => {
    if (!confirm('Xóa đánh giá này?')) return;
    try { await api.deleteReview(r.ReviewsID); notify('Đã xóa đánh giá'); onChanged(); } catch (err) { notify(err.message, 'error'); }
  };

  return (
    <li className="review-item">
      <Avatar user={r.user} />
      <div className="review-main">
        <div className="review-head">
          <strong>{r.user?.FirstName || r.user?.Username}</strong>
          <span className="muted">{fmtDate(r.CreatedAt)}</span>
          {r.copy?.ConditionPercent != null && <span className="muted">· bản {r.copy.ConditionPercent}%</span>}
          {mine && !edit && (
            <span className="review-actions">
              <button onClick={() => setEdit(true)} aria-label="Sửa"><Icon n="edit" size={16} /></button>
              <button onClick={remove} aria-label="Xóa"><Icon n="trash" size={16} /></button>
            </span>
          )}
        </div>
        {edit ? (
          <form onSubmit={save} className="review-form">
            <Stars value={rating} onChange={setRating} size={22} />
            <textarea value={comment} onChange={(e) => setComment(e.target.value)} rows={3} />
            <div className="row-gap"><button className="x-btn" disabled={busy}>Lưu</button><button type="button" className="x-btn ghost" onClick={() => setEdit(false)}>Hủy</button></div>
          </form>
        ) : (
          <>
            <Stars value={r.Rating} size={15} />
            {r.Comment && <p className="review-text">{r.Comment}</p>}
          </>
        )}
      </div>
    </li>
  );
}

// FR-18: số sao trung bình + danh sách nhận xét (GET /reviews/book/:bookId)
function Reviews({ bookId, onSummary }) {
  const { user } = useAuth();
  const [page, setPage] = useState(1);
  const { data, error, loading, reload } = useAsync(() => api.reviews(bookId, { page, limit: REVIEW_LIMIT }).then((r) => { onSummary?.(r.summary); return r; }), [bookId, page]);
  if (loading && !data) return <Loading />;
  if (error) return <ErrorBox error={error} onRetry={reload} />;
  const list = data.data || [];
  if (list.length === 0) return <Empty icon="star" title="Chưa có đánh giá nào" text="Hãy là người đầu tiên chia sẻ cảm nhận sau khi đọc." />;
  return (
    <>
      <ul className="review-list">
        {list.map((r) => <ReviewItem key={r.ReviewsID} r={r} mine={user?.id === r.UserID} onChanged={reload} />)}
      </ul>
      <Pagination page={data.pagination.page} totalPages={data.pagination.totalPages} onChange={setPage} />
    </>
  );
}

export default function BookDetail() {
  const { id } = useParams();
  const { user } = useAuth();
  const cart = useCart();
  const notify = useToast();
  const nav = useNavigate();
  const { data, error, loading, reload } = useAsync(() => api.book(id), [id]);
  const [selected, setSelected] = useState(null); // CopyID của bản đang chọn
  const [active, setActive] = useState(0);        // ảnh đang xem của bản đã chọn
  const [summary, setSummary] = useState(null);
  const [busy, setBusy] = useState(false);

  const b = data?.data;
  // Chỉ các bản đang bán, phân loại theo phần trăm tình trạng (cao → thấp)
  const available = useMemo(() => (b?.copies || []).filter((c) => c.Status === 'AVAILABLE'), [b]);
  const groups = useMemo(() => {
    const m = new Map();
    available.forEach((c) => m.set(c.ConditionPercent, [...(m.get(c.ConditionPercent) || []), c]));
    return [...m.entries()].sort((x, y) => y[0] - x[0]).map(([cond, list]) => [cond, list.sort((x, y) => Number(x.Price) - Number(y.Price))]);
  }, [available]);

  if (loading) return <><PageBanner title="Chi tiết sách" crumbs={[['/books', 'Cửa hàng']]} /><main className="x-main"><Loading /></main></>;
  if (error) return <><PageBanner title="Chi tiết sách" crumbs={[['/books', 'Cửa hàng']]} /><main className="x-main"><ErrorBox error={error} onRetry={reload} /></main></>;

  const authors = authorsOf(b);
  const cats = categoriesOf(b);
  const outOfStock = available.length === 0;
  const range = priceRange(available);
  const copy = available.find((c) => c.CopyID === selected) || null;
  const imgs = (copy?.images || []).map((i) => i.ImageUrl);
  const inCart = copy ? cart.has(copy.CopyID) : false;

  const choose = (c) => { setSelected(c.CopyID); setActive(0); };
  const add = async () => {
    if (!user) { nav('/login', { state: { from: window.location.pathname } }); return; }
    if (!copy) { notify('Vui lòng chọn một bản sách trước khi thêm vào giỏ', 'error'); return; }
    setBusy(true);
    try { await cart.add(copy.CopyID); notify('Đã thêm bản sách vào giỏ hàng'); }
    catch (e) { notify(e.message, 'error'); reload(); }
    finally { setBusy(false); }
  };

  return (
    <>
      <PageBanner title="Chi tiết sách" crumbs={[['/books', 'Cửa hàng'], [null, b.Title]]} />
      <main className="x-main wide">
        <section className="detail-top">
          <div className="detail-cover"><Cover src={b.CoverImage} title={b.Title} /></div>
          <div className="detail-info">
            <div className="chips">{cats.map((c) => <Link key={c.CategoryID} to={`/books?categoryId=${c.CategoryID}`} className="filter">{c.Name}</Link>)}</div>
            <h1>{b.Title}</h1>
            <p className="detail-author">{authors.length ? authors.join(', ') : 'Đang cập nhật tác giả'}</p>
            <div className="detail-rating">
              <Stars value={summary?.averageRating || 0} />
              <span>{summary?.totalReviews ? `${summary.averageRating.toFixed(1)} · ${summary.totalReviews} đánh giá` : 'Chưa có đánh giá'}</span>
            </div>
            <dl className="detail-meta">
              <div><dt>Nhà xuất bản</dt><dd>{b.publisher?.Name || '—'}</dd></div>
              <div><dt>Độ tuổi</dt><dd>{b.AgeGroup || '—'}</dd></div>
              <div><dt>Bản đang bán</dt><dd>{available.length}</dd></div>
            </dl>
            {b.Description && <p className="detail-desc">{b.Description}</p>}
            <Link to={`/blog/book/${b.BookID}`} className="link-btn"><Icon n="chat" size={14} /> Xem blog ↗</Link>
          </div>
        </section>

        <section className="detail-section">
          <h2 className="acc-h2"><Icon n="tag" size={24} />Chọn bản sách</h2>
          <p className="acc-sub">Mỗi bản là một cuốn độc bản với tình trạng và giá riêng.</p>
          <hr className="acc-rule" />
          {outOfStock ? (
            <div className="soldout-box"><span className="x-chip bad">Hết hàng</span><p>Cuốn sách này hiện không còn bản nào đang bán. Bạn vẫn có thể xem blog của sách.</p></div>
          ) : (
            <div className="pick-layout">
              <div className="pick-list">
                {groups.map(([cond, list]) => (
                  <div key={cond} className="pick-group">
                    <div className="pick-cond"><b>Độ mới {cond}%</b><div className="cond-bar"><i style={{ width: `${Math.min(100, cond)}%` }} /></div></div>
                    <div className="pick-copies">
                      {list.map((c) => (
                        <button type="button" key={c.CopyID} className={`pick-copy ${selected === c.CopyID ? 'on' : ''}`} onClick={() => choose(c)} aria-pressed={selected === c.CopyID}>
                          {money(c.Price)}
                        </button>
                      ))}
                    </div>
                  </div>
                ))}
              </div>

              <div className="pick-detail">
                {!copy ? (
                  <>
                    <p className="muted">Chưa chọn bản sách</p>
                    <strong className="copy-price">{range ? (range[0] === range[1] ? money(range[0]) : `${money(range[0])} – ${money(range[1])}`) : '—'}</strong>
                    <p className="muted small">Chọn một bản ở bên trái để xem ảnh thật, tình trạng và mô tả hư hại.</p>
                  </>
                ) : (
                  <>
                    <div className="copy-gallery">
                      <Cover src={imgs[active]} title={`${b.Title} — bản ${copy.ConditionPercent}%`} className="copy-main" />
                      {imgs.length > 1 && (
                        <div className="copy-thumbs">
                          {imgs.map((u, i) => <button type="button" key={u} className={i === active ? 'on' : ''} onClick={() => setActive(i)} aria-label={`Ảnh ${i + 1}`}><img src={u} alt="" /></button>)}
                        </div>
                      )}
                    </div>
                    <strong className="copy-price">{money(copy.Price)}</strong>
                    <div className="cond">
                      <div className="cond-label"><span>Độ mới</span><b>{copy.ConditionPercent}%</b></div>
                      <div className="cond-bar"><i style={{ width: `${Math.min(100, copy.ConditionPercent)}%` }} /></div>
                    </div>
                    <p className="copy-damage">{copy.DamageDescription ? <><b>Mô tả hư hại:</b> {copy.DamageDescription}</> : 'Không ghi nhận hư hại đáng kể.'}</p>
                  </>
                )}
                <button className="x-btn" disabled={busy || inCart} onClick={add}>
                  <Icon n="cart" size={18} />{inCart ? 'Đã trong giỏ hàng' : 'Thêm vào giỏ'}
                </button>
              </div>
            </div>
          )}
        </section>

        <section className="detail-section">
          <h2 className="acc-h2"><Icon n="star" size={24} />Đánh giá của độc giả</h2>
          <p className="acc-sub">Bạn có thể đánh giá sau khi đơn hàng chứa bản sách này được giao thành công — vào “Đơn hàng của tôi”.</p>
          <hr className="acc-rule" />
          <Reviews bookId={b.BookID} onSummary={setSummary} />
        </section>
      </main>
    </>
  );
}
