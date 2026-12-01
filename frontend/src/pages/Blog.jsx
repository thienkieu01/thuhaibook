import { useMemo, useState } from 'react';
import { Link } from 'react-router-dom';
import { api } from '../lib/api.js';
import useAsync from '../lib/useAsync.js';
import { PageBanner } from '../components/Layout.jsx';
import { Cover, Empty, ErrorBox, Loading } from '../components/ui.jsx';
import Icon from '../components/Icon.jsx';
import { timeAgo } from '../lib/format.js';

const SORTS = [
  ['latestActivity:desc', 'Hoạt động mới nhất'], ['latestActivity:asc', 'Hoạt động cũ nhất'],
  ['likes:desc', 'Nhiều lượt thích'], ['replies:desc', 'Nhiều bài nối tiếp'], ['title:asc', 'Tên sách A → Z'],
];
const STOCK = [['', 'Tất cả'], ['in', 'Còn hàng'], ['out', 'Hết hàng']];

const sorters = {
  latestActivity: (a, b) => new Date(a.lastActivityAt) - new Date(b.lastActivityAt),
  likes: (a, b) => a.likesCount - b.likesCount,
  replies: (a, b) => a.repliesCount - b.repliesCount,
  title: (a, b) => String(a.bookTitle).localeCompare(String(b.bookTitle), 'vi'),
};

export default function Blog() {
  const [search, setSearch] = useState('');
  const [applied, setApplied] = useState('');
  const [sort, setSort] = useState('latestActivity:desc');
  const [stock, setStock] = useState('');
  // Backend chỉ nhận search (không nhận sortBy/sortOrder) nên lọc và sắp xếp phía client
  const { data, error, loading, reload } = useAsync(() => api.blog({ search: applied }), [applied]);

  const list = useMemo(() => {
    const [by, order] = sort.split(':');
    const items = (data?.data || []).filter((t) => (stock === 'in' ? !t.isOutOfStock : stock === 'out' ? t.isOutOfStock : true));
    items.sort((a, b) => (order === 'asc' ? 1 : -1) * sorters[by](a, b));
    return items;
  }, [data, sort, stock]);

  return (
    <>
      <PageBanner title="Góc chia sẻ" crumbs={[[null, 'Cộng đồng']]} />
      <main className="x-main">
        <div className="blog-head">
          <p className="acc-sub">Nơi bạn đọc nối tiếp câu chuyện quanh từng cuốn sách. Chọn một cuốn sách để xem blog và đăng bài.</p>
        </div>

        <form className="x-filterbar" onSubmit={(e) => { e.preventDefault(); setApplied(search.trim()); }}>
          <div className="searchbox grow"><Icon n="search" size={18} /><input placeholder="Tìm theo tên sách hoặc từ khóa trong bài…" value={search} onChange={(e) => setSearch(e.target.value)} /></div>
          <select value={stock} onChange={(e) => setStock(e.target.value)} aria-label="Lọc theo tình trạng hàng">{STOCK.map(([v, l]) => <option key={v} value={v}>{l}</option>)}</select>
          <select value={sort} onChange={(e) => setSort(e.target.value)} aria-label="Sắp xếp">{SORTS.map(([v, l]) => <option key={v} value={v}>{l}</option>)}</select>
          <button className="x-btn">Tìm</button>
        </form>

        {loading ? <Loading /> : error ? <ErrorBox error={error} onRetry={reload} /> : list.length === 0 ? (
          <Empty icon="chat" title="Chưa có bài chia sẻ nào" text="Không có sách nào phù hợp. Hãy thử từ khóa khác." />
        ) : (
          <div className="thread-list">
            {list.map((t) => (
              <Link key={t.bookId} to={`/blog/book/${t.bookId}`} className="thread-card">
                <Cover src={t.coverImage} title={t.bookTitle} className="thread-cover" />
                <div className="thread-body">
                  <h3>{t.bookTitle} {t.isOutOfStock && <span className="x-chip bad">Hết hàng</span>}</h3>
                  <p>{t.latestExcerpt}</p>
                  <small className="muted">{t.repliesCount} bài nối tiếp · {t.likesCount} thích · hoạt động {timeAgo(t.lastActivityAt)}</small>
                </div>
                <Icon n="chevRight" size={20} />
              </Link>
            ))}
          </div>
        )}
      </main>
    </>
  );
}
