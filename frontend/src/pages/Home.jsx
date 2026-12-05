import { useState } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { api } from '../lib/api.js';
import useAsync from '../lib/useAsync.js';
import useContact from '../lib/useContact.js';
import BookCard from '../components/BookCard.jsx';
import { Cover, ErrorBox, Loading } from '../components/ui.jsx';
import Icon from '../components/Icon.jsx';
import { timeAgo } from '../lib/format.js';

export default function Home() {
  const nav = useNavigate();
  const info = useContact();
  const [q, setQ] = useState('');
  const books = useAsync(() => api.books({ limit: 24, sortBy: 'createdAt', sortOrder: 'desc' }), []);
  const posts = useAsync(() => api.blog({ sortBy: 'latestActivity' }), []);

  const list = books.data?.data || [];
  // Backend không nhận bộ lọc isRecommended nên tách ở phía client: sách nổi bật (IsRecommended) và sách mới về
  const featured = list.filter((b) => b.IsRecommended).slice(0, 6);
  const latest = list.slice(0, 6);

  return (
    <main className="site x-home">
      <section className="hero" id="home">
        <div className="hero-copy">
          <div className="eyebrow"><span></span> TIỆM SÁCH CŨ DÀNH CHO NHỮNG TÂM HỒN</div>
          <h1>Một thế giới khác,<br />mở ra từ <em>trang sách.</em></h1>
          <p>{info?.introduction || 'Chạm vào những câu chuyện hay, khám phá ý tưởng mới và tìm thấy một cuốn sách dành riêng cho bạn.'}</p>
          <form className="hero-search" onSubmit={(e) => { e.preventDefault(); nav(`/books${q ? `?search=${encodeURIComponent(q)}` : ''}`); }}>
            <Icon n="search" size={20} />
            <input value={q} onChange={(e) => setQ(e.target.value)} placeholder="Tìm tên sách hoặc tác giả…" aria-label="Tìm sách" />
            <button className="btn primary">Tìm sách</button>
          </form>
          <div className="hero-buttons">
            <Link className="btn primary" to="/books">Khám phá sách</Link>
            <Link className="link-btn" to="/blog">Góc chia sẻ của độc giả ↗</Link>
          </div>
        </div>
        <div className="hero-photo">
          <img src="https://images.unsplash.com/photo-1507842217343-583bb7270b66?auto=format&fit=crop&w=1400&q=90" alt="Không gian thư viện ấm áp" />
          <div className="photo-label"><span>Góc đọc tháng này</span><strong>Chậm lại. Đọc thêm.</strong></div>
        </div>
      </section>

      <section className="promise">
        <div><span className="promise-icon"><Icon n="book" size={28} /></span><strong>Mỗi cuốn một bản duy nhất</strong><small>Tình trạng và giá minh bạch từng bản sách</small></div>
        <div><span className="promise-icon"><Icon n="truck" size={28} /></span><strong>Giao hàng tận nơi</strong><small>Phí vận chuyển báo trước khi đặt</small></div>
        <div><span className="promise-icon"><Icon n="heart" size={28} /></span><strong>Cộng đồng bạn đọc</strong><small>Chia sẻ và nối tiếp câu chuyện quanh cuốn sách</small></div>
      </section>

      {!books.loading && !books.error && featured.length > 0 && (
        <section className="books-section" id="featured">
          <div className="section-head">
            <div>
              <div className="eyebrow"><span></span> GÓC ĐỌC CỦA THƯ HẢI</div>
              <h2>Sách <em>nổi bật</em></h2>
            </div>
            <Link to="/books" className="link-btn">Xem toàn bộ cửa hàng ↗</Link>
          </div>
          <div className="book-grid">{featured.map((b) => <BookCard key={b.BookID} book={b} />)}</div>
        </section>
      )}

      <section className="books-section" id="books">
        <div className="section-head">
          <div>
            <div className="eyebrow"><span></span> GÓC ĐỌC CỦA THƯ HẢI</div>
            <h2>Những cuốn sách<br /><em>vừa về kệ</em></h2>
          </div>
          <Link to="/books" className="link-btn">Xem toàn bộ cửa hàng ↗</Link>
        </div>
        {books.loading ? <Loading /> : books.error ? <ErrorBox error={books.error} onRetry={books.reload} /> : (
          latest.length
            ? <div className="book-grid">{latest.map((b) => <BookCard key={b.BookID} book={b} />)}</div>
            : <div className="empty">Hiện chưa có sách. Hãy quay lại sau nhé.</div>
        )}
      </section>

      <section className="how">
        <div className="eyebrow"><span></span> BẮT ĐẦU HÀNH TRÌNH</div>
        <h2>Chọn sách thật <em>dễ dàng</em></h2>
        <div className="steps">
          <div><b>01</b><h3>Chọn bản sách ưng ý</h3><p>Xem tình trạng (% mới), mô tả hư hại và hình ảnh thực tế của từng bản.</p></div>
          <div><b>02</b><h3>Thêm vào giỏ & đặt hàng</h3><p>Chọn dịch vụ đi kèm như gói quà, nhập địa chỉ và xem phí giao trước khi đặt.</p></div>
          <div><b>03</b><h3>Nhận sách & chia sẻ</h3><p>Theo dõi hành trình đơn hàng, sau đó để lại đánh giá cho cuốn sách của bạn.</p></div>
        </div>
      </section>

      <section className="story" id="story">
        <img src="https://images.unsplash.com/photo-1506880018603-83d5b814b5a6?auto=format&fit=crop&w=1200&q=85" alt="Kệ sách trong tiệm sách" />
        <div className="story-copy">
          <div className="eyebrow"><span></span> ĐÔI ĐIỀU VỀ THƯ HẢI</div>
          <h2>Không chỉ là sách.<br />Là những <em>chuyến đi.</em></h2>
          <p>{info?.introduction || 'Thư Hải là cửa hàng sách cũ tuyển chọn, mang đến những cuốn sách đã qua sử dụng với tình trạng và giá cả minh bạch.'}</p>
          <blockquote>“Một cuốn sách hay có thể khiến thế giới rộng thêm.”</blockquote>
          <Link className="link-btn" to="/contact">Ghé thăm Thư Hải ↗</Link>
        </div>
      </section>

      <section className="reviews" id="community">
        <div className="section-head">
          <div>
            <div className="eyebrow"><span></span> TỪ CỘNG ĐỒNG ĐỘC GIẢ</div>
            <h2>Những câu chuyện<br /><em>được sẻ chia</em></h2>
          </div>
          <Link to="/blog" className="link-btn">Vào góc chia sẻ ↗</Link>
        </div>
        {posts.loading ? <Loading /> : (
          (posts.data?.data || []).length === 0
            ? <div className="empty">Chưa có bài chia sẻ nào. Hãy là người đầu tiên!</div>
            : <div className="review-grid">
                {posts.data.data.slice(0, 3).map((p) => (
                  <article key={p.bookId}>
                    <Link to={`/blog?bookId=${p.bookId}`} className="x-mini-post">
                      <Cover src={p.coverImage} title={p.bookTitle} className="x-mini-cover" />
                      <div>
                        <strong>{p.bookTitle}</strong>
                        <small>{timeAgo(p.lastActivityAt)} · {p.likesCount} thích · {p.repliesCount} phản hồi</small>
                      </div>
                    </Link>
                    <p>“{p.latestExcerpt}”</p>
                  </article>
                ))}
              </div>
        )}
      </section>
    </main>
  );
}
