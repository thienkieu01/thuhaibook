import { useMemo, useState } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { api } from '../lib/api.js';
import useAsync from '../lib/useAsync.js';
import { useAuth } from '../context/Auth.jsx';
import PostComposer from '../components/PostComposer.jsx';
import { Cover, Empty, ErrorBox, Loading, Pagination } from '../components/ui.jsx';
import Icon from '../components/Icon.jsx';
import { fullName, timeAgo } from '../lib/format.js';

const PAGE_SIZE = 5;
const SORTS = [['latestActivity:desc', 'Mới nhất'], ['likes:desc', 'Nhiều thích'], ['replies:desc', 'Nhiều phản hồi'], ['title:asc', 'Tên sách A → Z']];
const sorters = {
  latestActivity: (a, b) => new Date(b.lastActivityAt) - new Date(a.lastActivityAt),
  likes: (a, b) => b.likesCount - a.likesCount,
  replies: (a, b) => b.repliesCount - a.repliesCount,
  title: (a, b) => String(a.bookTitle).localeCompare(String(b.bookTitle), 'vi'),
};

export default function Community() {
  const { user } = useAuth();
  const nav = useNavigate();
  const [search, setSearch] = useState('');
  const [applied, setApplied] = useState('');
  const [sort, setSort] = useState('latestActivity:desc');
  const [page, setPage] = useState(1);
  const [writing, setWriting] = useState(false);
  const { data, error, loading, reload } = useAsync(() => api.blog({ search: applied }), [applied]);
  const list = useMemo(() => {
    const [by] = sort.split(':');
    return [...(data?.data || [])].sort(sorters[by]);
  }, [data, sort]);
  const totalPages = Math.ceil(list.length / PAGE_SIZE);
  const visible = list.slice((page - 1) * PAGE_SIZE, page * PAGE_SIZE);
  const books = list.map((item) => ({ BookID: item.bookId, Title: item.bookTitle }));
  const startWriting = () => user ? setWriting((value) => !value) : nav('/login', { state: { from: '/blog' } });
  const submitSearch = (event) => { event.preventDefault(); setApplied(search.trim()); setPage(1); };

  return <main className="community-page">
    <header className="community-head">
      <div><h1>Góc chia sẻ</h1><p>Nơi chia sẻ cảm nhận và thảo luận về những cuốn sách bạn yêu thích.</p></div>
      <button className="community-write" onClick={startWriting}><Icon n="edit" size={14} />Viết bài mới</button>
    </header>
    {writing && <section className="community-composer"><PostComposer books={books} onDone={() => { setWriting(false); reload(); }} onCancel={() => setWriting(false)} /></section>}
    <div className="community-tools">
      <div className="community-tabs"><button className="active" type="button">Tất cả</button><button type="button" onClick={() => setSort('latestActivity:desc')}>Cảm nhận sách</button><button type="button" onClick={() => setSort('replies:desc')}>Thảo luận hay</button></div>
      <form onSubmit={submitSearch} className="community-search"><input placeholder="Tìm bài viết, tên sách..." value={search} onChange={(event) => setSearch(event.target.value)} /><button aria-label="Tìm kiếm"><Icon n="search" size={14} /></button></form>
      <label className="community-sort">{sort === 'latestActivity:desc' ? 'Mới nhất' : 'Sắp xếp'}<select value={sort} onChange={(event) => { setSort(event.target.value); setPage(1); }}>{SORTS.map(([value, label]) => <option key={value} value={value}>{label}</option>)}</select></label>
    </div>
    {loading ? <Loading /> : error ? <ErrorBox error={error} onRetry={reload} /> : visible.length === 0 ? <Empty icon="chat" title="Chưa có bài chia sẻ nào" text="Hãy là người đầu tiên bắt đầu một cuộc trò chuyện." /> : <section className="community-list">
      {visible.map((thread) => {
        const post = thread.posts?.[0];
        const author = post?.user ? fullName(post.user) : 'Bạn đọc Thư Hải';
        return <Link className="community-thread" key={thread.bookId} to={`/blog/book/${thread.bookId}`}>
          <div className="community-thread-body"><p className="community-thread-meta">{author} · {timeAgo(thread.lastActivityAt)}</p><h2>{thread.latestExcerpt || thread.bookTitle}</h2><p className="community-thread-excerpt">{thread.latestContent || 'Cùng chia sẻ cảm nhận về cuốn sách này.'}</p><div className="community-thread-foot"><span>{thread.repliesCount} phản hồi</span><span>{thread.likesCount} thích</span><b>Đọc tiếp →</b></div></div>
          <Cover src={thread.coverImage} title={thread.bookTitle} className="community-cover" />
        </Link>;
      })}
    </section>}
    <Pagination page={page} totalPages={totalPages} onChange={(next) => { setPage(next); window.scrollTo({ top: 0, behavior: 'smooth' }); }} />
  </main>;
}
