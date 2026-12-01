import { useEffect, useState } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { api } from '../lib/api.js';
import useAsync from '../lib/useAsync.js';
import { useAuth } from '../context/Auth.jsx';
import { useToast } from '../context/Toast.jsx';
import { PageBanner } from '../components/Layout.jsx';
import PostComposer from '../components/PostComposer.jsx';
import { Avatar, Cover, Empty, ErrorBox, Loading } from '../components/ui.jsx';
import Icon from '../components/Icon.jsx';
import { fullName, timeAgo } from '../lib/format.js';

function ReplyForm({ postId, parentId, onDone, onCancel }) {
  const notify = useToast();
  const [content, setContent] = useState('');
  const [busy, setBusy] = useState(false);
  const submit = async (e) => {
    e.preventDefault(); setBusy(true);
    try { const r = await api.createComment({ postId, parentId, content: content.trim() }); notify(r.message || 'Đã gửi bình luận, đang chờ duyệt'); onDone(); }
    catch (err) { notify(err.message, 'error'); } finally { setBusy(false); }
  };
  return (
    <form className="reply-form" onSubmit={submit}>
      <textarea rows={2} autoFocus placeholder="Viết bài nối tiếp…" value={content} onChange={(e) => setContent(e.target.value)} required />
      <div className="row-gap"><button className="x-btn sm" disabled={busy}>Gửi</button><button type="button" className="x-btn ghost sm" onClick={onCancel}>Hủy</button></div>
    </form>
  );
}

function Node({ post, rootId, requireLogin, level = 0 }) {
  const notify = useToast();
  const [replying, setReplying] = useState(false);
  const report = async () => {
    const reason = prompt('Lý do báo cáo bài viết này:');
    if (reason === null) return;
    try { const r = await api.reportPost(post.PostID, reason.trim() || undefined); notify(r.message || 'Đã gửi báo cáo'); } catch (e) { notify(e.message, 'error'); }
  };
  return (
    <div className={`node level-${level}`}>
      <Avatar user={post.user} size={34} />
      <div className="node-main">
        <div className="node-head"><strong>{fullName(post.user)}</strong><span className="muted">{timeAgo(post.CreatedAt)}</span></div>
        <p className="node-text">{post.Content}</p>
        <div className="node-actions">
          <button onClick={() => requireLogin(() => setReplying(!replying))}><Icon n="chat" size={15} />Nối tiếp</button>
          <button onClick={() => requireLogin(report)}><Icon n="flag" size={15} />Báo cáo</button>
        </div>
        {replying && <ReplyForm postId={rootId} parentId={post.PostID} onCancel={() => setReplying(false)} onDone={() => setReplying(false)} />}
        {(post.children || []).map((c) => <Node key={c.PostID} post={c} rootId={rootId} requireLogin={requireLogin} level={Math.min(level + 1, 2)} />)}
      </div>
    </div>
  );
}

function Post({ post, liked, onLiked, requireLogin, reload }) {
  const notify = useToast();
  const [replying, setReplying] = useState(false);
  const [likes, setLikes] = useState(post._count?.likes ?? 0);
  const [isLiked, setIsLiked] = useState(!!liked);
  useEffect(() => setIsLiked(!!liked), [liked]);

  const like = () => requireLogin(async () => {
    try { const r = await api.toggleLike(post.PostID); setIsLiked(r.isLiked); setLikes((n) => n + (r.isLiked ? 1 : -1)); onLiked?.(post.PostID, r.isLiked); }
    catch (e) { notify(e.message, 'error'); }
  });
  const report = () => requireLogin(async () => {
    const reason = prompt('Lý do báo cáo bài viết này:');
    if (reason === null) return;
    try { const r = await api.reportPost(post.PostID, reason.trim() || undefined); notify(r.message || 'Đã gửi báo cáo'); } catch (e) { notify(e.message, 'error'); }
  });

  return (
    <article className="post-card">
      <div className="node">
        <Avatar user={post.user} size={44} />
        <div className="node-main">
          <div className="node-head"><strong>{fullName(post.user)}</strong><span className="muted">{timeAgo(post.CreatedAt)}</span></div>
          <p className="node-text big">{post.Content}</p>
          {post.images?.length > 0 && <div className="post-images">{post.images.map((i) => <img key={i.ImageUrl} src={i.ImageUrl} alt="" loading="lazy" />)}</div>}
          <div className="node-actions">
            <button className={isLiked ? 'liked' : ''} onClick={like} aria-pressed={isLiked}><Icon n="heart" size={16} />{likes} thích</button>
            <button onClick={() => requireLogin(() => setReplying(!replying))}><Icon n="chat" size={16} />Nối tiếp</button>
            <button onClick={report}><Icon n="flag" size={16} />Báo cáo</button>
          </div>
          {replying && <ReplyForm postId={post.PostID} onCancel={() => setReplying(false)} onDone={() => { setReplying(false); reload(); }} />}
          {(post.children || []).length > 0 && (
            <div className="children">{post.children.map((c) => <Node key={c.PostID} post={c} rootId={post.PostID} requireLogin={requireLogin} level={1} />)}</div>
          )}
        </div>
      </div>
    </article>
  );
}

export default function BlogTimeline() {
  const { bookId } = useParams();
  const { user } = useAuth();
  const nav = useNavigate();
  const [writing, setWriting] = useState(false);
  const book = useAsync(() => api.book(bookId).catch(() => null), [bookId]);
  const posts = useAsync(() => api.blog({ bookId }), [bookId]);
  const [likedMap, setLikedMap] = useState({});

  // Dòng thời gian không trả về trạng thái "đã thích" nên lấy từ chi tiết từng bài khi đã đăng nhập
  useEffect(() => {
    const list = posts.data?.data || [];
    if (!user || !list.length) { setLikedMap({}); return; }
    let cancelled = false;
    Promise.all(list.slice(0, 30).map((p) => api.blogPost(p.PostID, user.id).then((r) => [p.PostID, r.data.isLiked]).catch(() => [p.PostID, false])))
      .then((pairs) => { if (!cancelled) setLikedMap(Object.fromEntries(pairs)); });
    return () => { cancelled = true; };
  }, [posts.data, user]);

  const requireLogin = (fn) => (user ? fn() : nav('/login', { state: { from: `/blog/book/${bookId}` } }));
  const b = book.data?.data;
  const list = posts.data?.data || [];

  return (
    <>
      <PageBanner title="Góc chia sẻ" crumbs={[['/blog', 'Cộng đồng'], [null, b?.Title || 'Cuốn sách']]} />
      <main className="x-main">
        {b && (
          <Link to={`/books/${b.BookID}`} className="thread-card head">
            <Cover src={b.CoverImage} title={b.Title} className="thread-cover" />
            <div className="thread-body"><h3>{b.Title}</h3><p className="muted">{(b.bookAuthors || []).map((x) => x.author?.Name).join(', ')}</p><small className="link-btn">Xem các bản sách đang bán ↗</small></div>
          </Link>
        )}
        <div className="blog-head">
          <p className="acc-sub">Câu chuyện quanh cuốn sách, theo thứ tự thời gian.</p>
          <button className="x-btn" onClick={() => requireLogin(() => setWriting(!writing))}><Icon n="edit" size={17} />Bài đăng mới</button>
        </div>
        {writing && <div className="x-card"><PostComposer bookId={bookId} onDone={() => { setWriting(false); posts.reload(); }} onCancel={() => setWriting(false)} /></div>}

        {posts.loading ? <Loading /> : posts.error ? <ErrorBox error={posts.error} onRetry={posts.reload} /> : list.length === 0 ? (
          <Empty icon="chat" title="Chưa có bài viết nào về cuốn sách này" text="Hãy là người đầu tiên chia sẻ cảm nhận." />
        ) : (
          <div className="timeline-posts">
            {list.map((p) => <Post key={p.PostID} post={p} liked={likedMap[p.PostID]} requireLogin={requireLogin} reload={posts.reload} />)}
          </div>
        )}
      </main>
    </>
  );
}
