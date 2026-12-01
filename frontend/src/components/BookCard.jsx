import { Link } from 'react-router-dom';
import { Cover } from './ui.jsx';
import { authorsOf, conditionRange, money, priceRange } from '../lib/format.js';

export default function BookCard({ book }) {
  const pr = priceRange(book.copies);
  const cr = conditionRange(book.copies);
  const authors = authorsOf(book).join(', ');
  const n = book.copies?.length || 0;
  return (
    <article className="book-card">
      <Link to={`/books/${book.BookID}`} className="cover-wrap">
        <Cover src={book.CoverImage} title={book.Title} />
        {book.IsRecommended && <span className="book-tag">Được yêu thích</span>}
        {cr && <span className="cond-tag">Mới {cr[0] === cr[1] ? `${cr[0]}%` : `${cr[0]}–${cr[1]}%`}</span>}
        <span className="quick-add">Xem các bản sách</span>
      </Link>
      <div className="book-info">
        <h3><Link to={`/books/${book.BookID}`}>{book.Title}</Link></h3>
        <p className="author">{authors || 'Đang cập nhật tác giả'}</p>
        <p className="book-desc">{book.Description ? book.Description.slice(0, 90) + (book.Description.length > 90 ? '…' : '') : book.publisher?.Name}</p>
        <div className="book-bottom">
          <strong>{pr ? (pr[0] === pr[1] ? money(pr[0]) : `Từ ${money(pr[0])}`) : 'Hết hàng'}</strong>
          <small className="copies-n">{n} bản</small>
        </div>
      </div>
    </article>
  );
}
