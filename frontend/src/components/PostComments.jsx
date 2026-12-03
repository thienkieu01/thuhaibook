import { useEffect, useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { api } from '../lib/api.js';
import { useAuth } from '../context/Auth.jsx';
import { useToast } from '../context/Toast.jsx';
import { fmtDate, fullName } from '../lib/format.js';

export function CommentForm({ postId, parentId, placeholder, autoFocus, prefix = '', onDone, onCancel }) {
  const { user } = useAuth();
  const nav = useNavigate();
  const notify = useToast();
  const [content, setContent] = useState(prefix);
  const [busy, setBusy] = useState(false);
  const submit = async (e) => {
    e.preventDefault();
    if (!user) { nav('/login', { state: { from: window.location.pathname + window.location.search } }); return; }
    const text = content.trim();
    if (!text || text === prefix.trim()) return;
    setBusy(true);
    try { await api.createComment({ postId, parentId, content: text }); setContent(''); notify('Đã gửi bình luận'); onDone(); }
    catch (err) { notify(err.message || 'Không gửi được bình luận', 'error'); } finally { setBusy(false); }
  };
  return (
    <form className="pd-cform" onSubmit={submit}>
      <input value={content} onChange={(e) => setContent(e.target.value)} placeholder={user ? placeholder : 'Đăng nhập để bình luận…'} autoFocus={autoFocus} maxLength={2000} />
      <button className="pd-send" disabled={busy || (!!user && !content.trim())}>{user ? 'Gửi' : 'Đăng nhập'}</button>
      {onCancel && <button type="button" className="pd-cancel" onClick={onCancel}>Hủy</button>}
    </form>
  );
}

export function Comment({ c, rootId, replyTarget, requireLogin, reload, depth = 0 }) {
  const { user } = useAuth();
  const notify = useToast();
  const [replying, setReplying] = useState(false);
  const [likes, setLikes] = useState(c._count?.likes ?? 0);
  const [liked, setLiked] = useState((c.likes || []).length > 0);
  // Không phụ thuộc backend: nếu API chi tiết bài chưa trả lượt thích của bình luận thì tự lấy từ /blog/:id của bình luận đó
  useEffect(() => {
    if (c._count?.likes !== undefined) return;
    let off = false;
    api.blogPost(c.PostID, user?.id).then((r) => { if (off) return; setLikes(r.data?._count?.likes ?? 0); setLiked(!!r.data?.isLiked); }).catch(() => {});
    return () => { off = true; };
  }, [c.PostID, c._count, user?.id]);
  // Chỉ hiển thị 2 cấp: trả lời cho bình luận cấp 2 sẽ gắn vào bình luận cấp 1 kèm @tên
  const parentId = depth === 0 ? c.PostID : replyTarget;
  const prefix = depth === 0 ? '' : `@${fullName(c.user)} `;

  const like = () => requireLogin(async () => {
    try { const r = await api.toggleLike(c.PostID); setLiked(r.isLiked); setLikes((n) => Math.max(0, n + (r.isLiked ? 1 : -1))); }
    catch (e) { notify(e.message, 'error'); }
  });

  return (
    <div className={`pd-comment ${depth ? 'reply' : ''}`}>
      <div className="pd-bubble">
        <b>{fullName(c.user)}</b>
        <p>{c.Content}</p>
      </div>
      <div className="pd-cmeta">
        <button className={liked ? 'on' : ''} onClick={like}>Thích{likes > 0 && ` (${likes})`}</button>·
        <button onClick={() => requireLogin(() => setReplying((v) => !v))}>Phản hồi</button>·
        <span>{fmtDate(c.CreatedAt)}</span>
      </div>
      {replying && <CommentForm postId={rootId} parentId={parentId} prefix={prefix} placeholder="Viết phản hồi…" autoFocus onCancel={() => setReplying(false)} onDone={() => { setReplying(false); reload(); }} />}
      {(c.children || []).length > 0 && (
        <div className="pd-replies">
          {c.children.map((r) => <Comment key={r.PostID} c={r} rootId={rootId} replyTarget={c.PostID} requireLogin={requireLogin} reload={reload} depth={1} />)}
        </div>
      )}
    </div>
  );
}