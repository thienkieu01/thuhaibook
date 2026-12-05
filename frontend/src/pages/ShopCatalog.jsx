import { useEffect, useRef, useState } from 'react';
import { useSearchParams } from 'react-router-dom';
import { api } from '../lib/api.js';
import useAsync from '../lib/useAsync.js';
import BookCard from '../components/BookCard.jsx';
import { Empty, ErrorBox, Loading, Pagination } from '../components/ui.jsx';
import Icon from '../components/Icon.jsx';

const LIMIT = 9;
const SORTS = [['createdAt:desc', 'Mới nhất'], ['createdAt:asc', 'Cũ nhất'], ['price:asc', 'Giá tăng dần'], ['price:desc', 'Giá giảm dần']];
const CONDITIONS = [
  ['80', '90', 'Mới 80% – 90%'],
  ['60', '80', 'Mới 60% – 80%'],
  ['0', '60', 'Dưới 60% (sách cũ)'],
  ['90', '100', 'Trên 90% (như mới)'],
];

export default function ShopCatalog() {
  const [sp, setSp] = useSearchParams();
  const get = (key, fallback = '') => sp.get(key) ?? fallback;
  const searchRef = useRef();
  const [draft, setDraft] = useState({ search: get('search'), minPrice: get('minPrice'), maxPrice: get('maxPrice') });
  const [openSection, setOpenSection] = useState('');
  useEffect(() => { if (sp.get('focus')) searchRef.current?.focus(); }, []); // eslint-disable-line react-hooks/exhaustive-deps
  useEffect(() => setDraft({ search: get('search'), minPrice: get('minPrice'), maxPrice: get('maxPrice') }), [sp]); // eslint-disable-line react-hooks/exhaustive-deps

  const update = (patch) => {
    const next = new URLSearchParams(sp); next.delete('focus');
    Object.entries(patch).forEach(([key, value]) => (value === '' || value == null ? next.delete(key) : next.set(key, value)));
    if (!('page' in patch)) next.delete('page'); setSp(next);
  };
  const page = Number(get('page', 1)) || 1;
  const sortBy = get('sortBy', 'createdAt'); const sortOrder = get('sortOrder', 'desc');
  const query = { page, limit: LIMIT, sortBy, sortOrder, search: get('search'), categoryId: get('categoryId'), ageGroup: get('ageGroup'), minPrice: get('minPrice'), maxPrice: get('maxPrice'), minCondition: get('minCondition'), maxCondition: get('maxCondition'), };
  const categories = useAsync(() => api.categories(), []);
  const result = useAsync(() => api.books(query), [sp.toString()]);
  const books = result.data?.data || []; const pg = result.data?.pagination;
  const selectedCategoryIds = get('categoryId').split(',').filter(Boolean);
  const selectedCategories = (categories.data?.data || []).filter((item) => selectedCategoryIds.includes(item.CategoryID));
  const hasFilters = ['search', 'categoryId', 'ageGroup', 'minPrice', 'maxPrice', 'minCondition'].some((key) => get(key));
  const submit = (event) => { event.preventDefault(); update({ search: draft.search.trim(), minPrice: draft.minPrice, maxPrice: draft.maxPrice }); };
  const clear = () => { setDraft({ search: '', minPrice: '', maxPrice: '' }); setSp(new URLSearchParams()); };
  const toggleSection = (section) => setOpenSection((current) => current === section ? '' : section);

  return <main className="shop-page">
    <aside className="shop-sidebar"><form onSubmit={submit}>
      <section className="shop-filter search-filter"><label htmlFor="shop-search">TÌM KIẾM</label><div className="shop-searchbox"><Icon n="search" size={16} /><input id="shop-search" ref={searchRef} placeholder="Tên sách, tác giả..." value={draft.search} onChange={(event) => setDraft({ ...draft, search: event.target.value })} /></div></section>
      <section className={`shop-filter accordion ${openSection === 'category' ? 'open' : ''}`}><button type="button" className="shop-filter-toggle" aria-expanded={openSection === 'category'} onClick={() => toggleSection('category')}>THỂ LOẠI <span>⌄</span></button>{openSection === 'category' && <div className="shop-filter-body"><label className="shop-check shop-category-check"><input type="checkbox" checked={selectedCategoryIds.length === 0} onChange={() => update({ categoryId: '' })} />Tất cả sách</label>{(categories.data?.data || []).map((item) => <label className="shop-check shop-category-check" key={item.CategoryID}><input type="checkbox" checked={selectedCategoryIds.includes(item.CategoryID)} onChange={() => update({ categoryId: selectedCategoryIds.includes(item.CategoryID) ? selectedCategoryIds.filter((id) => id !== item.CategoryID).join(',') : [...selectedCategoryIds, item.CategoryID].join(',') })} />{item.Name}</label>)}</div>}</section>
      <section className={`shop-filter accordion ${openSection === 'condition' ? 'open' : ''}`}><button type="button" className="shop-filter-toggle" aria-expanded={openSection === 'condition'} onClick={() => toggleSection('condition')}>TÌNH TRẠNG SÁCH <span>⌄</span></button>{openSection === 'condition' && <div className="shop-filter-body">
  {CONDITIONS.map(([minVal, maxVal, label]) => {
    const isChecked =
      get('minCondition') === minVal && get('maxCondition') === maxVal;
    return (
      <label className="shop-check" key={`${minVal}-${maxVal}`}>
        <input
          type="checkbox"
          checked={isChecked}
          onChange={() =>
            update(
              isChecked
                ? { minCondition: '', maxCondition: '' }
                : { minCondition: minVal, maxCondition: maxVal },
            )
          }
        />
        {label}
      </label>
    );
  })}
</div>}</section>
      <section className={`shop-filter accordion ${openSection === 'age' ? 'open' : ''}`}><button type="button" className="shop-filter-toggle" aria-expanded={openSection === 'age'} onClick={() => toggleSection('age')}>ĐỘ TUỔI <span>⌄</span></button>{openSection === 'age' && <div className="shop-filter-body"><select value={get('ageGroup')} onChange={(event) => update({ ageGroup: event.target.value })}><option value="">Mọi nhóm tuổi</option><option value="Thiếu nhi">Thiếu nhi</option><option value="Thanh thiếu niên">Thanh thiếu niên</option><option value="Người lớn">Người lớn</option></select></div>}</section>
      <section className={`shop-filter price-filter accordion ${openSection === 'price' ? 'open' : ''}`}><button type="button" className="shop-filter-toggle" aria-expanded={openSection === 'price'} onClick={() => toggleSection('price')}>KHOẢNG GIÁ (VNĐ) <span>⌄</span></button>{openSection === 'price' && <div className="shop-filter-body"><div><input type="number" min="0" step="1000" placeholder="Từ" value={draft.minPrice} onChange={(event) => setDraft({ ...draft, minPrice: event.target.value })} /><input type="number" min="0" step="1000" placeholder="Đến" value={draft.maxPrice} onChange={(event) => setDraft({ ...draft, maxPrice: event.target.value })} /></div></div>}</section>
      <div className="shop-filter-actions"><button type="submit">Áp dụng</button><button type="button" onClick={clear} disabled={!hasFilters}>Đặt lại</button></div>
    </form></aside>
    <section className="shop-catalog"><header className="shop-catalog-head"><div><h1>{selectedCategories.length === 1 ? selectedCategories[0].Name : selectedCategories.length > 1 ? 'Thể loại đã chọn' : (get('search') ? 'Kết quả tìm kiếm' : 'Tất cả sách')}</h1>{pg && <span>({books.length}/{pg.total})</span>}</div><label>Sắp xếp:<select value={`${sortBy}:${sortOrder}`} onChange={(event) => { const [nextSort, nextOrder] = event.target.value.split(':'); update({ sortBy: nextSort, sortOrder: nextOrder }); }}>{SORTS.map(([value, label]) => <option key={value} value={value}>{label}</option>)}</select></label></header>
      {result.loading ? <Loading /> : result.error ? <ErrorBox error={result.error} onRetry={result.reload} /> : books.length === 0 ? <Empty icon="search" title="Không tìm thấy sách phù hợp" text="Thử đổi từ khóa hoặc nới rộng bộ lọc nhé." /> : <><div className="shop-book-grid">{books.map((book) => <BookCard key={book.BookID} book={book} />)}</div><Pagination page={pg.page} totalPages={pg.totalPages} onChange={(nextPage) => { update({ page: nextPage }); window.scrollTo({ top: 0, behavior: 'smooth' }); }} /></>}
    </section>
  </main>;
}
