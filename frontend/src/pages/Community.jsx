import { useCallback, useEffect, useMemo, useState } from 'react';
import { Link, useNavigate, useSearchParams } from 'react-router-dom';
import { api } from '../lib/api.js';
import useAsync from '../lib/useAsync.js';
import { useAuth } from '../context/Auth.jsx';
import { useToast } from '../context/Toast.jsx';
import PostComposer from '../components/PostComposer.jsx';
import { Comment, CommentForm } from '../components/PostComments.jsx';
import { Cover, ErrorBox, Loading, Pagination } from '../components/ui.jsx';
import Icon from '../components/Icon.jsx';
import { fmtDate, fullName } from '../lib/format.js';

const PAGE_SIZE = 5;
const INLINE_COMMENTS = 3;
const SORTS = [['latestActivity:desc', 'Mới nhất'], ['likes:desc', 'Nhiều thích'], ['replies:desc', 'Nhiều bình luận'], ['title:asc', 'Tên sách A → Z']];
const sorters = {
  latestActivity: (a, b) => new Date(b.CreatedAt) - new Date(a.CreatedAt),
  likes: (a, b) => (b._count?.likes ?? 0) - (a._count?.likes ?? 0),
  replies: (a, b) => (b._count?.children ?? 0) - (a._count?.children ?? 0),
  title: (a, b) => String(a.book?.Title).localeCompare(String(b.book?.Title), 'vi'),
};
const norm = (t) => String(t || '').normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/đ/g, 'd').replace(/Đ/g, 'D').toLowerCase();

function PostItem({ post, detail, defaultOpen, requireLogin, onChange }) {
  const notify = useToast();
  const [open, setOpen] = useState(defaultOpen);   // mở khung bình luận
  const [full, setFull] = useState(false);          // xem đầy đủ bài + tất cả bình luận
  const [focus, setFocus] = useState(false);
  const failed = !!detail?.__error;
  const likes = detail?._count?.likes ?? post._count?.likes ?? 0;
  const liked = !!detail?.isLiked;
  const comments = failed ? [] : (detail?.children || []);
  const count = detail && !failed ? comments.length : (post._count?.children ?? 0);
  const [first, ...rest] = String(post.Content || '').trim().split(/\r?\n/);
  const body = rest.join('\n').trim();
  const book = post.book;
  const shown = full ? comments : comments.slice(-INLINE_COMMENTS);

  const like = () => requireLogin(async () => {
    try { await api.toggleLike(post.PostID); onChange(post.PostID); } catch (e) { notify(e.message, 'error'); }
  });
  const toggleComments = () => { setOpen((v) => { setFocus(!v); return !v; }); };
  const toggleFull = () => { setFull((v) => !v); setOpen(true); };

  return (
    <article className="cp-post">
      {book && <Link to={`/books/${book.BookID}`} className="cp-book" aria-label={book.Title}><Cover src={book.CoverImage} title={book.Title} /></Link>}
      <p className="cp-meta">{fullName(post.user)} · {fmtDate(post.CreatedAt)}</p>
      <button type="button" className="cp-title" onClick={toggleFull}>{first}</button>
      {body && <p className={`cp-body ${full ? 'full' : ''}`}>{body}</p>}
      {full && post.images?.length > 0 && <div className="pd-images">{post.images.map((i) => <img key={i.ImageUrl} src={i.ImageUrl} alt="" loading="lazy" />)}</div>}

      <div className="cp-stats">
        <span className={likes > 0 ? 'on' : ''}><Icon n="heart" size={12} />{likes} lượt thích</span>
        <span>{count} bình luận</span>
      </div>
      <div className="cp-actions">
        <button className={liked ? 'on' : ''} onClick={like} aria-pressed={liked}><Icon n="heart" size={15} />Thích</button>
        <button className={open ? 'on' : ''} onClick={toggleComments} aria-expanded={open}><Icon n="chat" size={15} />Bình luận</button>
        <span className="grow" />
        <button type="button" className="cp-more" onClick={toggleFull}>{full ? 'Thu gọn ↑' : 'Đọc tiếp →'}</button>
      </div>

      {open && (
        <div className="cp-comments">
          <CommentForm postId={post.PostID} placeholder="Viết bình luận…" autoFocus={focus} onDone={() => onChange(post.PostID)} />
          {!detail && <p className="pd-empty">Đang tải bình luận…</p>}
          {failed && <p className="pd-empty">Không tải được bình luận. <button type="button" className="cp-retry" onClick={() => onChange(post.PostID)}>Thử lại</button></p>}
          {detail && !failed && comments.length === 0 && <p className="pd-empty">Chưa có bình luận nào. Hãy là người đầu tiên.</p>}
          <div className="pd-clist">
            {shown.map((c) => <Comment key={c.PostID} c={c} rootId={post.PostID} replyTarget={c.PostID} requireLogin={requireLogin} reload={() => onChange(post.PostID)} />)}
          </div>
          {!full && comments.length > INLINE_COMMENTS && <button type="button" className="pd-more cp-all" onClick={() => setFull(true)}>Xem tất cả {comments.length} bình luận</button>}
        </div>
      )}
    </article>
  );
}

export default function Community() {
  const { user } = useAuth();
  const nav = useNavigate();
  const [params, setParams] = useSearchParams();
  const bookId = params.get('bookId') || '';
  const [search, setSearch] = useState(params.get('q') || '');
  const [applied, setApplied] = useState(params.get('q') || '');
  const [sort, setSort] = useState('latestActivity:desc');
  const [tab, setTab] = useState('all');
  const [page, setPage] = useState(1);
  const [writing, setWriting] = useState(false);
  const [details, setDetails] = useState({});
  const { data, error, loading, reload } = useAsync(() => api.blog({ search: applied }), [applied]);
  const filterBook = useAsync(() => (bookId ? api.book(bookId).catch(() => null) : null), [bookId]);
  const filterTitle = filterBook.data?.data?.Title;

  // Mỗi bài là một mục trong bảng tin (API trả về theo từng sách, ta gộp lại thành danh sách bài)
  const posts = useMemo(() => {
    const term = norm(applied);
    const all = (data?.data || []).flatMap((t) => (t.posts || []).map((p) => ({ ...p, book: p.book || { BookID: t.bookId, Title: t.bookTitle, CoverImage: t.coverImage } })));
    const [by] = sort.split(':');
    return all
      .filter((p) => !bookId || p.book?.BookID === bookId)
      .filter((p) => !term || norm(p.Content).includes(term) || norm(p.book?.Title).includes(term))
      .sort(sorters[by]);
  }, [data, sort, bookId, applied]);

  const totalPages = Math.ceil(posts.length / PAGE_SIZE);
  const visible = posts.slice((page - 1) * PAGE_SIZE, page * PAGE_SIZE);
  const firstWithReplies = visible.find((p) => (p._count?.children ?? 0) > 0)?.PostID;

  // Chi tiết từng bài đang hiển thị (bình luận + trạng thái đã thích)
  const fetchDetail = useCallback((id) => api.blogPost(id, user?.id).then((r) => setDetails((d) => ({ ...d, [id]: r.data }))).catch(() => setDetails((d) => ({ ...d, [id]: { __error: true } }))), [user?.id]);
  useEffect(() => { visible.forEach((p) => fetchDetail(p.PostID)); /* eslint-disable-next-line */ }, [visible.map((p) => p.PostID).join(','), fetchDetail]);

  const allBooks = useAsync(() => api.books({ limit: 1000 }), []);
  const books = useMemo(() => {
    const map = new Map();
    (allBooks.data?.data || []).forEach((b) => map.set(b.BookID, { BookID: b.BookID, Title: b.Title }));
    (data?.data || []).forEach((t) => { if (!map.has(t.bookId)) map.set(t.bookId, { BookID: t.bookId, Title: t.bookTitle }); });
    if (bookId && filterTitle && !map.has(bookId)) map.set(bookId, { BookID: bookId, Title: filterTitle });
    return [...map.values()].sort((a, b) => String(a.Title).localeCompare(String(b.Title), 'vi'));
  }, [allBooks.data, data, bookId, filterTitle]);

  const here = bookId ? `/blog?bookId=${bookId}` : '/blog';
  const requireLogin = (fn) => (user ? fn() : nav('/login', { state: { from: here } }));
  const clearFilter = () => { setParams({}); setPage(1); };
  const startWriting = () => requireLogin(() => setWriting((v) => !v));
  const submitSearch = (e) => { e.preventDefault(); setApplied(search.trim()); setPage(1); };

  return <main className="community-page">
    <header className="community-head">
      <div><h1>Góc chia sẻ</h1><p>Nơi chia sẻ cảm nhận và thảo luận về những cuốn sách bạn yêu thích.</p></div>
      <button className="community-write" onClick={startWriting}><Icon n="edit" size={14} />Viết bài mới</button>
    </header>
    {writing && <section className="community-composer"><PostComposer key={bookId} bookId={bookId || undefined} books={books} onDone={() => { setWriting(false); reload(); }} onCancel={() => setWriting(false)} /></section>}
    <div className="community-tools">
      <div className="community-tabs">
        <button className={tab === 'all' ? 'active' : ''} type="button" onClick={() => { setTab('all'); setSort('latestActivity:desc'); setPage(1); }}>Tất cả</button>
        <button className={tab === 'review' ? 'active' : ''} type="button" onClick={() => { setTab('review'); setSort('latestActivity:desc'); setPage(1); }}>Cảm nhận sách</button>
      </div>
      <form onSubmit={submitSearch} className="community-search"><input placeholder="Tìm bài viết, tên sách..." value={search} onChange={(e) => setSearch(e.target.value)} /><button aria-label="Tìm kiếm"><Icon n="search" size={14} /></button></form>
      <label className="community-sort">{SORTS.find(([v]) => v === sort)?.[1] || 'Sắp xếp'}<select value={sort} onChange={(e) => { setSort(e.target.value); setPage(1); }}>{SORTS.map(([value, label]) => <option key={value} value={value}>{label}</option>)}</select></label>
    </div>

    {bookId && <div className="community-filter"><p>Đang xem bài chia sẻ về: <strong>{filterTitle || 'cuốn sách này'}</strong><span aria-hidden="true">·</span><button type="button" onClick={clearFilter}>Xem tất cả</button></p><span className="community-count">{posts.length} bài viết</span></div>}

    {loading ? <Loading /> : error ? <ErrorBox error={error} onRetry={reload} /> : posts.length === 0 ? <section className="community-empty">
      <Icon n="chat" size={26} />
      <h3>Chưa có bài chia sẻ nào</h3>
      <p>Hãy là người đầu tiên bắt đầu một cuộc trò chuyện.</p>
      <button type="button" onClick={() => { if (!writing) startWriting(); window.scrollTo({ top: 0, behavior: 'smooth' }); }}><Icon n="edit" size={14} />Viết cảm nhận đầu tiên</button>
    </section> : <section className="cp-list">
      {visible.map((p) => <PostItem key={p.PostID} post={p} detail={details[p.PostID]} defaultOpen={p.PostID === firstWithReplies} requireLogin={requireLogin} onChange={fetchDetail} />)}
    </section>}
    <Pagination page={page} totalPages={totalPages} onChange={(next) => { setPage(next); window.scrollTo({ top: 0, behavior: 'smooth' }); }} />
  </main>;
}