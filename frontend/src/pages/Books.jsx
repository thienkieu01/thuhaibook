import { useEffect, useMemo, useRef, useState } from 'react';
import { Link, useSearchParams } from 'react-router-dom';
import { api } from '../lib/api.js';
import useAsync from '../lib/useAsync.js';
import { PageBanner } from '../components/Layout.jsx';
import BookCard from '../components/BookCard.jsx';
import { Empty, ErrorBox, Loading, Pagination } from '../components/ui.jsx';
import Icon from '../components/Icon.jsx';

const LIMIT = 9;
const ROW_LIMIT = 4; // số sách mỗi hàng danh mục trước khi bấm "Xem thêm"
const SORTS = [
  ['createdAt:desc', 'Mới nhất'], ['createdAt:asc', 'Cũ nhất'],
  ['price:asc', 'Giá tăng dần'], ['price:desc', 'Giá giảm dần'],
  ['condition:desc', 'Độ mới cao nhất'], ['condition:asc', 'Độ mới thấp nhất'],
];
const CONDITIONS = [['', 'Mọi tình trạng'], ['90', 'Từ 90% mới'], ['80', 'Từ 80% mới'], ['70', 'Từ 70% mới'], ['50', 'Từ 50% mới']];
const FILTER_KEYS = ['search', 'categoryId', 'ageGroup', 'authorId', 'publisherId', 'minPrice', 'maxPrice', 'minCondition'];

export default function Books() {
  const [sp, setSp] = useSearchParams();
  const get = (k, d = '') => sp.get(k) ?? d;
  const searchRef = useRef();
  const [draft, setDraft] = useState({ search: get('search'), minPrice: get('minPrice'), maxPrice: get('maxPrice') });

  useEffect(() => { if (sp.get('focus')) searchRef.current?.focus(); }, []); // eslint-disable-line
  useEffect(() => { setDraft({ search: get('search'), minPrice: get('minPrice'), maxPrice: get('maxPrice') }); }, [sp]); // eslint-disable-line

  const update = (patch) => {
    const next = new URLSearchParams(sp);
    next.delete('focus');
    Object.entries(patch).forEach(([k, v]) => (v === '' || v == null ? next.delete(k) : next.set(k, v)));
    if (!('page' in patch)) next.delete('page');
    setSp(next);
  };

  const page = Number(get('page', 1)) || 1;
  const sortBy = get('sortBy', 'createdAt');
  const sortOrder = get('sortOrder', 'desc');
  const query = {
    page, limit: LIMIT, sortBy, sortOrder,
    search: get('search'), categoryId: get('categoryId'), ageGroup: get('ageGroup'),
    authorId: get('authorId'), publisherId: get('publisherId'),
    minPrice: get('minPrice'), maxPrice: get('maxPrice'), minCondition: get('minCondition'),
  };
  const activeCount = FILTER_KEYS.filter((k) => get(k)).length;
  // Mặc định (chưa tìm/lọc/sắp xếp): hiển thị từng hàng theo thể loại có nút "Xem thêm"
  const byCategory = activeCount === 0 && !sp.get('sortBy') && !sp.get('sortOrder') && !sp.get('page');

  const cats = useAsync(() => api.categories(), []);
  // Backend không có route riêng cho tác giả / NXB / nhóm tuổi nên lấy lựa chọn từ dữ liệu sách đang bán
  const facets = useAsync(() => api.books({ limit: 1000 }), []);
  const options = useMemo(() => {
    const authors = new Map(); const publishers = new Map(); const ages = new Set();
    (facets.data?.data || []).forEach((b) => {
      (b.bookAuthors || []).forEach((x) => x.author && authors.set(x.author.AuthorID, x.author.Name));
      if (b.publisher) publishers.set(b.publisher.PublisherID, b.publisher.Name);
      if (b.AgeGroup) ages.add(b.AgeGroup);
    });
    const sortByName = (m) => [...m].sort((a, b) => a[1].localeCompare(b[1], 'vi'));
    return { authors: sortByName(authors), publishers: sortByName(publishers), ages: [...ages].sort((a, b) => a.localeCompare(b, 'vi')) };
  }, [facets.data]);

  const rows = useAsync(async () => {
    if (!byCategory) return null;
    const list = (await api.categories()).data || [];
    const res = await Promise.all(list.map((c) => api.books({ categoryId: c.CategoryID, limit: ROW_LIMIT, sortBy: 'createdAt', sortOrder: 'desc' })
      .then((r) => ({ cat: c, books: r.data || [], total: r.pagination?.total || 0 }))));
    return res.filter((r) => r.books.length > 0); // danh mục không có sách còn bán thì ẩn
  }, [byCategory]);

  const res = useAsync(() => (byCategory ? Promise.resolve(null) : api.books(query)), [sp.toString(), byCategory]);
  const books = res.data?.data || [];
  const pg = res.data?.pagination;

  const submit = (e) => { e.preventDefault(); update({ search: draft.search.trim(), minPrice: draft.minPrice, maxPrice: draft.maxPrice }); };
  const sel = (key, label, items) => (
    <select value={get(key)} onChange={(e) => update({ [key]: e.target.value })} aria-label={label}>
      <option value="">{label}</option>
      {items.map(([v, t]) => <option key={v} value={v}>{t}</option>)}
    </select>
  );

  return (
    <>
      <PageBanner title="Cửa hàng sách" crumbs={[[null, 'Cửa hàng']]} />
      <main className="x-main wide">
        <form className="x-filterbar" onSubmit={submit}>
          <div className="searchbox grow"><Icon n="search" size={18} />
            <input ref={searchRef} placeholder="Tìm tên sách, tác giả…" value={draft.search} onChange={(e) => setDraft({ ...draft, search: e.target.value })} />
          </div>
          {sel('categoryId', 'Mọi thể loại', (cats.data?.data || []).map((c) => [c.CategoryID, c.Name]))}
          {sel('ageGroup', 'Mọi nhóm tuổi', options.ages.map((a) => [a, a]))}
          {sel('authorId', 'Mọi tác giả', options.authors)}
          {sel('publisherId', 'Mọi nhà xuất bản', options.publishers)}
          <select value={get('minCondition')} onChange={(e) => update({ minCondition: e.target.value })} aria-label="Tình trạng">
            {CONDITIONS.map(([v, l]) => <option key={v} value={v}>{l}</option>)}
          </select>
          <input className="num" type="number" min="0" step="1000" placeholder="Giá từ" value={draft.minPrice} onChange={(e) => setDraft({ ...draft, minPrice: e.target.value })} aria-label="Giá thấp nhất" />
          <input className="num" type="number" min="0" step="1000" placeholder="Giá đến" value={draft.maxPrice} onChange={(e) => setDraft({ ...draft, maxPrice: e.target.value })} aria-label="Giá cao nhất" />
          <select value={`${sortBy}:${sortOrder}`} onChange={(e) => { const [b, o] = e.target.value.split(':'); update({ sortBy: b, sortOrder: o }); }} aria-label="Sắp xếp">
            {SORTS.map(([v, l]) => <option key={v} value={v}>{l}</option>)}
          </select>
          <button className="x-btn" type="submit">Áp dụng</button>
          {(activeCount > 0 || !byCategory) && <button type="button" className="x-btn ghost" onClick={() => setSp(new URLSearchParams())}>Xóa lọc</button>}
        </form>

        {byCategory ? (
          rows.loading ? <Loading /> : rows.error ? <ErrorBox error={rows.error} onRetry={rows.reload} /> : (rows.data || []).length === 0 ? (
            <Empty icon="book" title="Hiện chưa có sách" text="Cửa hàng chưa có sách còn bán, bạn quay lại sau nhé." />
          ) : (
            (rows.data || []).map(({ cat, books: list, total }) => (
              <section key={cat.CategoryID} className="cat-row">
                <div className="cat-row-head">
                  <h2>{cat.Name}</h2>
                  {total > list.length && <button type="button" className="link-btn" onClick={() => update({ categoryId: cat.CategoryID })}>Xem thêm ↗</button>}
                </div>
                <div className="book-grid">{list.map((b) => <BookCard key={b.BookID} book={b} />)}</div>
              </section>
            ))
          )
        ) : (
          <>
            {pg && <p className="x-count">Tìm thấy <b>{pg.total}</b> đầu sách</p>}
            {res.loading ? <Loading /> : res.error ? <ErrorBox error={res.error} onRetry={res.reload} /> : books.length === 0 ? (
              <Empty icon="search" title="Không tìm thấy sách phù hợp" text="Thử đổi từ khóa hoặc nới rộng bộ lọc nhé." />
            ) : (
              <>
                <div className="book-grid">{books.map((b) => <BookCard key={b.BookID} book={b} />)}</div>
                <Pagination page={pg.page} totalPages={pg.totalPages} onChange={(p) => { update({ page: p }); window.scrollTo({ top: 0, behavior: 'smooth' }); }} />
              </>
            )}
          </>
        )}
        {byCategory && !rows.loading && <p className="cat-all"><Link className="link-btn" to="/books?sortBy=createdAt&sortOrder=desc">Xem tất cả sách ↗</Link></p>}
      </main>
    </>
  );
}
