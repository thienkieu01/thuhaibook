import { Link } from 'react-router-dom';
import { api } from '../../lib/api.js';
import useAsync from '../../lib/useAsync.js';
import { Empty, ErrorBox, Loading } from '../../components/ui.jsx';
import { fmtDateTime } from '../../lib/format.js';

const ST = { PUBLISHED: ['Đã duyệt', 'ok'], PENDING: ['Chờ duyệt', 'warn'], REJECTED: ['Bị từ chối', 'bad'] };

export default function MyPosts() {
  const { data, error, loading, reload } = useAsync(() => api.myPosts(), []);
  if (loading) return <Loading />;
  if (error) return <ErrorBox error={error} onRetry={reload} />;
  const list = data.data || [];
  if (!list.length) return <div className="account-empty-view"><Empty icon="chat" title="Bạn chưa có bài đăng nào" text="Chia sẻ cảm nhận trong blog của một cuốn sách."><Link to="/blog" className="acc-btn acc-btn-inline">Vào góc chia sẻ</Link></Empty></div>;
  return (
    <ul className="mypost-list">
      {list.map((p) => {
        const [label, tone] = ST[p.Status] || [p.Status, 'info'];
        return (
          <li key={p.PostID}>
            <div className="mypost-top">
              <span className={`x-chip ${tone}`}>{label}</span>
              {p.ParentID && <span className="x-chip info">Bài nối tiếp</span>}
              <span className="muted">{fmtDateTime(p.CreatedAt)}</span>
            </div>
            {p.book && <Link className="mypost-book" to={`/blog?bookId=${p.book.BookID}`}>{p.book.Title}</Link>}
            <p>{p.Content}</p>
            {p.images?.length > 0 && <div className="post-images">{p.images.map((i) => <img key={i.ImageUrl} src={i.ImageUrl} alt="" loading="lazy" />)}</div>}
            <small className="muted">{p._count?.likes ?? 0} lượt thích · {p._count?.children ?? 0} phản hồi</small>
          </li>
        );
      })}
    </ul>
  );
}
