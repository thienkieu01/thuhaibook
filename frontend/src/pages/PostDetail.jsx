import { useMemo, useState } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { api } from '../lib/api.js';
import useAsync from '../lib/useAsync.js';
import { useAuth } from '../context/Auth.jsx';
import { useToast } from '../context/Toast.jsx';
import { Cover, ErrorBox, Loading } from '../components/ui.jsx';
import Icon from '../components/Icon.jsx';
import { authorsOf, fmtDate, fullName } from '../lib/format.js';
import { Comment, CommentForm } from '../components/PostComments.jsx';

const COMMENT_STEP = 5;

// Bài đăng chưa có tiêu đề riêng: dòng đầu là tiêu đề, phần còn lại là nội dung
function splitContent(text) {
  const lines = (text || '').trim().split(/\r?\n/);
  let title = (lines.shift() || '').trim();
  let body = lines.join('\n').trim();
  if (!body && title.length > 140) {
    const m = title.match(/^([\s\S]{20,140}?[.!?…])\s+([\s\S]*)$/);
    if (m) { title = m[1]; body = m[2]; }
  }
  return { title, body };
}

function Body({ text }) {
  if (!text) return null;
  return text.split(/\n{2,}/).map((blk, i) => {
    const t = blk.trim();
    if (!t) return null;
    if (/^>/.test(t) || /^["“][\s\S]+["”]$/.test(t)) return <blockquote key={i} className="pd-quote">{t.replace(/^>\s?/gm, '')}</blockquote>;
    return <p key={i} className="pd-text">{t}</p>;
  });
}

export default function PostDetail() {
  const { postId } = useParams();
  const { user } = useAuth();
  const nav = useNavigate();
  const notify = useToast();
  const [search, setSearch] = useState('');
  const [shown, setShown] = useState(COMMENT_STEP);
  const [likeState, setLikeState] = useState(null); // { id, liked, delta }
  const { data, error, loading, reload } = useAsync(() => api.blogPost(postId, user?.id), [postId, user?.id]);
  const post = data?.data;
  const bookId = post?.book?.BookID || post?.BookID;
  const bookRes = useAsync(() => (bookId ? api.book(bookId).catch(() => null) : null), [bookId]);
  const bookFull = bookRes.data?.data;

  const comments = post?.children || [];
  const total = useMemo(() => comments.reduce((n, c) => n + 1 + (c.children?.length || 0), 0), [comments]);
  const visible = comments.slice(Math.max(0, comments.length - shown));
  const hidden = comments.length - visible.length;

  const requireLogin = (fn) => (user ? fn() : nav('/login', { state: { from: `/blog/post/${postId}` } }));
  const submitSearch = (e) => { e.preventDefault(); nav(search.trim() ? `/blog?q=${encodeURIComponent(search.trim())}` : '/blog'); };

  const shell = (inner) => (
    <main className="community-page pd-page">
      <header className="community-head">
        <div><h1>Góc chia sẻ</h1><p>Nơi chia sẻ cảm nhận và thảo luận về những cuốn sách bạn yêu thích.</p></div>
        <button className="community-write" onClick={() => nav('/blog')}><Icon n="edit" size={14} />Viết bài mới</button>
      </header>
      <div className="community-tools">
        <div className="community-tabs"><Link className="active" to="/blog">Tất cả</Link><Link to="/blog">Cảm nhận sách</Link></div>
        <form onSubmit={submitSearch} className="community-search"><input placeholder="Tìm bài viết, tên sách..." value={search} onChange={(e) => setSearch(e.target.value)} /><button aria-label="Tìm kiếm"><Icon n="search" size={14} /></button></form>
      </div>
      {inner}
    </main>
  );

  if (loading && !post) return shell(<Loading />);
  if (error || !post) return shell(<ErrorBox error={error || { message: 'Không tìm thấy bài viết' }} onRetry={reload} />);

  const { title, body } = splitContent(post.Content);
  const isLiked = likeState?.id === postId ? likeState.liked : !!post.isLiked;
  const likeCount = (post._count?.likes ?? 0) + (likeState?.id === postId ? likeState.delta : 0);
  const authors = authorsOf(bookFull);
  const book = post.book;

  const like = () => requireLogin(async () => {
    try {
      const r = await api.toggleLike(post.PostID);
      setLikeState({ id: postId, liked: r.isLiked, delta: (likeState?.delta || 0) + (r.isLiked === isLiked ? 0 : r.isLiked ? 1 : -1) });
    } catch (e) { notify(e.message, 'error'); }
  });
  const share = async () => {
    try { await navigator.clipboard.writeText(window.location.href); notify('Đã sao chép liên kết bài viết'); }
    catch { notify('Không sao chép được liên kết', 'error'); }
  };
  const report = () => requireLogin(async () => {
    const reason = prompt('Lý do báo cáo bài viết này:');
    if (reason === null) return;
    try { const r = await api.reportPost(post.PostID, reason.trim() || undefined); notify(r.message || 'Đã gửi báo cáo'); } catch (e) { notify(e.message, 'error'); }
  });

  return shell(
    <div className={`pd-grid ${book ? '' : 'solo'}`}>
      {book && (
        <aside className="pd-aside">
          <div className="pd-book">
            <p className="pd-kicker">Sách được nhắc đến</p>
            <Link to={`/books/${book.BookID}`} className="pd-book-cover"><Cover src={book.CoverImage} title={book.Title} /></Link>
            <h3>{book.Title}</h3>
            {authors.length > 0 && <p className="pd-book-author">{authors.join(', ')}</p>}
            <Link to={`/books/${book.BookID}`} className="pd-book-link">Xem chi tiết sách</Link>
          </div>
        </aside>
      )}

      <article className="pd-main">
        <p className="pd-meta">{fullName(post.user)} · {fmtDate(post.CreatedAt)}</p>
        <h2 className="pd-title">{title}</h2>
        <Body text={body} />
        {post.images?.length > 0 && <div className="pd-images">{post.images.map((i) => <img key={i.ImageUrl} src={i.ImageUrl} alt="" loading="lazy" />)}</div>}

        <div className="pd-actions">
          <button className={isLiked ? 'on' : ''} onClick={like} aria-pressed={isLiked}><Icon n="heart" size={15} />Thích ({likeCount})</button>
          <a href="#phan-hoi"><Icon n="chat" size={15} />{total} phản hồi</a>
          <span className="grow" />
          <button onClick={report}><Icon n="flag" size={15} />Báo cáo</button>
          <button onClick={share}><Icon n="share" size={15} />Chia sẻ</button>
        </div>

        <section id="phan-hoi" className="pd-comments">
          <h3>Phản hồi ({total})</h3>
          {user ? (
            <CommentForm postId={post.PostID} placeholder="Viết bình luận…" onDone={() => { setShown((n) => n + 1); reload(); }} />
          ) : (
            <button className="pd-login" onClick={() => requireLogin(() => {})}>Đăng nhập để viết bình luận…</button>
          )}
          {comments.length === 0 && <p className="pd-empty">Chưa có phản hồi nào. Hãy là người đầu tiên bình luận.</p>}
          <div className="pd-clist">
            {visible.map((c) => <Comment key={c.PostID} c={c} rootId={post.PostID} replyTarget={c.PostID} requireLogin={requireLogin} reload={reload} />)}
          </div>
          {hidden > 0 && <button className="pd-more" onClick={() => setShown((n) => n + COMMENT_STEP)}>Xem thêm bình luận cũ hơn</button>}
        </section>
      </article>
    </div>
  );
}
