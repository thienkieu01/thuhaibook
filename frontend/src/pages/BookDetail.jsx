import { useMemo, useState } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { api } from '../lib/api.js';
import useAsync from '../lib/useAsync.js';
import { useAuth } from '../context/Auth.jsx';
import { useCart } from '../context/Cart.jsx';
import { useToast } from '../context/Toast.jsx';
import { Cover, ErrorBox, Loading, Pagination, Stars } from '../components/ui.jsx';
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
    <li className="bd-review">
      <div className="bd-review-head">
        <strong>{r.user?.FirstName || r.user?.Username || 'Bạn đọc'}</strong>
        <Stars value={r.Rating} size={14} />
      </div>
      {edit ? (
        <form onSubmit={save} className="review-form">
          <Stars value={rating} onChange={setRating} size={22} />
          <textarea value={comment} onChange={(e) => setComment(e.target.value)} rows={3} />
          <div className="row-gap"><button className="x-btn sm" disabled={busy}>Lưu</button><button type="button" className="x-btn ghost sm" onClick={() => setEdit(false)}>Hủy</button></div>
        </form>
      ) : (
        <>
          {r.Comment && <p className="bd-review-text">“{r.Comment}”</p>}
          <div className="bd-review-foot">
            <span>{fmtDate(r.CreatedAt)}{r.copy?.ConditionPercent != null && ` · bản ${r.copy.ConditionPercent}%`}</span>
            {mine && (
              <span className="review-actions">
                <button onClick={() => setEdit(true)} aria-label="Sửa"><Icon n="edit" size={15} /></button>
                <button onClick={remove} aria-label="Xóa"><Icon n="trash" size={15} /></button>
              </span>
            )}
          </div>
        </>
      )}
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
  if (list.length === 0) return <p className="bd-empty">Chưa có đánh giá nào. Hãy là người đầu tiên chia sẻ cảm nhận sau khi đọc.</p>;
  return (
    <>
      <ul className="bd-review-list">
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

  const crumbs = (last) => (
    <nav className="bd-crumb" aria-label="Breadcrumb">
      <Link to="/">Trang chủ</Link><span>/</span><Link to="/books">Cửa hàng</Link>{last && <><span>/</span><b>{last}</b></>}
    </nav>
  );
  if (loading) return <main className="bd-page">{crumbs()}<Loading /></main>;
  if (error) return <main className="bd-page">{crumbs()}<ErrorBox error={error} onRetry={reload} /></main>;

  const authors = authorsOf(b);
  const cats = categoriesOf(b);
  const outOfStock = available.length === 0;
  const range = priceRange(available);
  // Chỉ có 1 bản đang bán thì tự chọn luôn
  const copy = available.find((c) => c.CopyID === selected) || (available.length === 1 ? available[0] : null);
  const imgs = (copy?.images || []).map((i) => i.ImageUrl);
  const inCart = copy ? cart.has(copy.CopyID) : false;
  const priceText = copy ? money(copy.Price) : range ? (range[0] === range[1] ? money(range[0]) : `${money(range[0])} – ${money(range[1])}`) : '—';
  const rated = summary?.totalReviews > 0;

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
    <main className="bd-page">
      {crumbs(b.Title)}

      <section className="bd-top">
        <div className="bd-media">
          <div className="bd-cover">
            {imgs.length ? <Cover src={imgs[active]} title={`${b.Title} — bản ${copy.ConditionPercent}%`} className="bd-photo" /> : <Cover src={b.CoverImage} title={b.Title} />}
          </div>
          {imgs.length > 1 && (
            <div className="copy-thumbs">
              {imgs.map((u, i) => <button type="button" key={u} className={i === active ? 'on' : ''} onClick={() => setActive(i)} aria-label={`Ảnh ${i + 1}`}><img src={u} alt="" /></button>)}
            </div>
          )}
        </div>

        <div className="bd-info">
          <h1>{b.Title}</h1>
          <p className={`bd-author ${authors.length ? '' : 'none'}`}>{authors.length ? authors.join(', ') : 'Đang cập nhật tác giả'}</p>
          <div className="bd-rating">
            <Stars value={summary?.averageRating || 0} size={13} />
            {rated ? <><b>{summary.averageRating.toFixed(1)}</b><span>· {summary.totalReviews} đánh giá</span></> : <span>Chưa có đánh giá</span>}
          </div>

          <div className="bd-price-row">
            <strong className="bd-price">{priceText}</strong>
            {outOfStock ? <span className="bd-stock out">Hết hàng</span> : <span className="bd-stock">Còn {available.length} bản đang bán</span>}
          </div>

          {available.length > 1 && (
            <div className="bd-picker">
              <p className="bd-picker-title">Chọn bản sách <small>— mỗi bản là một cuốn độc bản, tình trạng và giá riêng</small></p>
              {groups.map(([cond, list]) => (
                <div key={cond} className="bd-pick-row">
                  <span className="bd-pick-cond">Độ mới {cond}%</span>
                  <div className="bd-pick-copies">
                    {list.map((c) => (
                      <button type="button" key={c.CopyID} className={`pick-copy ${copy?.CopyID === c.CopyID ? 'on' : ''}`} onClick={() => choose(c)} aria-pressed={copy?.CopyID === c.CopyID}>{money(c.Price)}</button>
                    ))}
                  </div>
                </div>
              ))}
            </div>
          )}

          <div className="bd-actions">
            {!outOfStock && <button className="bd-add" disabled={busy || inCart} onClick={add}>{inCart ? 'Đã trong giỏ hàng' : 'Thêm vào giỏ hàng'}</button>}
            <Link to={`/blog?bookId=${b.BookID}`} className="bd-ghost">Xem blog</Link>
          </div>
          {outOfStock && <p className="bd-note">Cuốn sách này hiện không còn bản nào đang bán. Bạn vẫn có thể xem blog của sách.</p>}

          <dl className="bd-meta">
            <div><dt>Nhà xuất bản</dt><dd>{b.publisher?.Name || '—'}</dd></div>
            <div><dt>Độ tuổi</dt><dd>{b.AgeGroup || '—'}</dd></div>
            {cats.length > 0 && <div><dt>Thể loại</dt><dd>{cats.map((c, i) => <span key={c.CategoryID}>{i > 0 && ', '}<Link to={`/books?categoryId=${c.CategoryID}`}>{c.Name}</Link></span>)}</dd></div>}
            <div><dt>Bản đang bán</dt><dd>{available.length}</dd></div>
            {copy && <div><dt>Độ mới</dt><dd>{copy.ConditionPercent}%<span className="cond-bar bd-cond"><i style={{ width: `${Math.min(100, copy.ConditionPercent)}%` }} /></span></dd></div>}
            {copy && <div><dt>Tình trạng</dt><dd className="normal">{copy.DamageDescription || 'Không ghi nhận hư hại đáng kể.'}</dd></div>}
          </dl>
        </div>
      </section>

      <section className="bd-bottom">
        <div className="bd-about">
          <h2>Giới thiệu tác phẩm</h2>
          <hr />
          {b.Description ? <p className="bd-desc">{b.Description}</p> : <p className="bd-empty">Chưa có mô tả cho cuốn sách này.</p>}
        </div>
        <div className="bd-reviews">
          <div className="bd-reviews-head"><h2>Đánh giá từ bạn đọc</h2>{rated && <small>{summary.totalReviews} đánh giá</small>}</div>
          <hr />
          <Reviews bookId={b.BookID} onSummary={setSummary} />
          <p className="bd-note">Bạn có thể đánh giá sau khi đơn hàng chứa bản sách này được giao thành công — vào “Đơn hàng của tôi”.</p>
        </div>
      </section>
    </main>
  );
}