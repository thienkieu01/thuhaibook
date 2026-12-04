import { useEffect, useState } from 'react';
import { createPortal } from 'react-dom';
import { Link, NavLink, Outlet, useLocation, useNavigate } from 'react-router-dom';
import Icon from './Icon.jsx';
import { Cover } from './ui.jsx';
import { useAuth } from '../context/Auth.jsx';
import { useCart } from '../context/Cart.jsx';
import useContact from '../lib/useContact.js';
import banner from '../assets/profile-collage.png';

function Header() {
  const [open, setOpen] = useState(false);
  const [cartOpen, setCartOpen] = useState(false);
  const [visible, setVisible] = useState(true);
  const { user } = useAuth();
  const { count } = useCart();
  const nav = useNavigate();
  const close = () => setOpen(false);
  const left = [['/', 'Trang chủ', true], ['/books', 'Cửa hàng'], ['/blog', 'Cộng đồng'], ['/thu-mua', 'Thu mua sách cũ']];

  useEffect(() => {
    let lastY = window.scrollY;
    const onScroll = () => {
      const currentY = window.scrollY;
      if (currentY <= 12 || currentY < lastY) setVisible(true);
      else if (currentY > lastY && currentY > 80) setVisible(false);
      lastY = currentY;
    };
    const onWheel = (event) => {
      if (event.deltaY < 0) setVisible(true);
      else if (event.deltaY > 0 && window.scrollY > 80) setVisible(false);
    };
    window.addEventListener('scroll', onScroll, { passive: true });
    window.addEventListener('wheel', onWheel, { passive: true });
    return () => {
      window.removeEventListener('scroll', onScroll);
      window.removeEventListener('wheel', onWheel);
    };
  }, []);

  return (
    <header className={`acc-header ${visible || open || cartOpen ? 'is-visible' : 'is-hidden'}`}>
      <div className="acc-nav">
        <nav className="acc-links acc-links-left" aria-label="Điều hướng chính">
          {left.map(([to, t, end]) => <NavLink key={to} to={to} end={end} className="x-navlink">{t}</NavLink>)}
        </nav>

        <Link to="/" className="acc-logo" onClick={close}>
          <span>Thư Hải</span>
          <small>BOOKS · STORIES · DISCOVERY</small>
        </Link>

        <div className="acc-links acc-links-right">
          <button aria-label="Tìm sách" onClick={() => nav('/books?focus=1')}><Icon n="search" size={24} /></button>
          <button aria-label="Tài khoản" onClick={() => nav(user ? '/account' : '/login')} className={user ? 'is-active' : ''}><Icon n="user" size={24} /></button>
          <button aria-label="Mở giỏ hàng" className="acc-cart" onClick={() => setCartOpen(true)}><Icon n="cart" size={24} />{count > 0 && <em>{count}</em>}</button>
        </div>

        <button className="acc-burger" aria-label="Menu" aria-expanded={open} onClick={() => setOpen(!open)}>
          <Icon n={open ? 'close' : 'menu'} size={24} />
        </button>
      </div>

      {open && (
        <div className="acc-mobile-menu">
          {left.map(([to, t]) => <Link key={to} to={to} onClick={close}>{t}</Link>)}
          <button className="mobile-cart-btn" onClick={() => { close(); setCartOpen(true); }}>Giỏ hàng ({count})</button>
          <Link to={user ? '/account' : '/login'} onClick={close}>{user ? 'Tài khoản của tôi' : 'Đăng nhập / Đăng ký'}</Link>
        </div>
      )}
      <CartDrawer open={cartOpen} onClose={() => setCartOpen(false)} />
    </header>
  );
}

function CartDrawer({ open, onClose }) {
  const cart = useCart();
  const { user } = useAuth();
  const nav = useNavigate();
  const [busy, setBusy] = useState('');
  const [coupon, setCoupon] = useState('');
  const available = cart.items.filter((item) => item.isAvailable);
  const money = (value) => Number(value || 0).toLocaleString('vi-VN') + 'đ';
  useEffect(() => {
    if (!open) return undefined;
    const onKeyDown = (event) => { if (event.key === 'Escape') onClose(); };
    window.addEventListener('keydown', onKeyDown);
    return () => window.removeEventListener('keydown', onKeyDown);
  }, [open, onClose]);
  useEffect(() => {
    if (!open) return undefined;
    const previous = document.body.style.overflow;
    document.body.style.overflow = 'hidden';
    return () => { document.body.style.overflow = previous; };
  }, [open]);
  const remove = async (copyId) => { setBusy(copyId); try { await cart.remove(copyId); } finally { setBusy(''); } };
  const checkout = () => { onClose(); nav(user ? '/checkout' : '/login', user ? undefined : { state: { from: '/checkout' } }); };
  return createPortal(<div className={`cart-drawer-layer ${open ? 'open' : ''}`} aria-hidden={!open}>
    <button className="cart-drawer-backdrop" aria-label="Đóng giỏ hàng" onClick={onClose} tabIndex={open ? 0 : -1} />
    <aside className="cart-drawer" aria-label="Giỏ hàng của bạn" aria-modal="true" role="dialog">
      <header><div><h2>Giỏ hàng của bạn</h2><span>({cart.count} cuốn sách)</span></div><button aria-label="Đóng" onClick={onClose}><Icon n="close" size={18} /></button></header>
      <div className="cart-drawer-items">
        {cart.loading && cart.items.length === 0 ? <p className="cart-drawer-note">Đang tải giỏ hàng…</p> : cart.items.length === 0 ? <div className="cart-drawer-empty"><Icon n="cart" size={30} /><p>Giỏ hàng của bạn đang trống.</p><button onClick={() => { onClose(); nav('/books'); }}>Khám phá sách</button></div> : cart.items.map((item) => <article key={item.copyId} className={`cart-drawer-item ${item.isAvailable ? '' : 'unavailable'}`}>
          <Cover src={item.image} title={item.bookTitle} className="cart-drawer-cover" />
          <div><h3>{item.bookTitle}</h3><p>Độ mới {item.conditionPercent}%{item.damageDescription ? ` · ${item.damageDescription}` : ''}</p>{!item.isAvailable && <small>Không còn khả dụng</small>}<b>{money(item.price)}</b></div>
          <button className="cart-drawer-remove" onClick={() => remove(item.copyId)} disabled={busy === item.copyId} aria-label={`Bỏ ${item.bookTitle} khỏi giỏ`}><Icon n="trash" size={14} /></button>
        </article>)}
      </div>
      {cart.items.length > 0 && <footer>
        <div className="cart-drawer-promo"><label htmlFor="cart-coupon">Mã ưu đãi / Phiếu quà tặng</label><div><input id="cart-coupon" placeholder="Nhập mã giảm giá..." value={coupon} onChange={(event) => setCoupon(event.target.value)} /><button type="button" disabled={!coupon.trim()}>Áp dụng</button></div></div>
        <div className="cart-drawer-total"><span>Tổng tiền</span><b>{money(cart.subTotal)}</b></div><div className="cart-drawer-fee"><span>Phí vận chuyển</span><b>—</b></div><div className="cart-drawer-grand-total"><span>Tổng thanh toán</span><b>{money(cart.subTotal)}</b></div><button className="cart-drawer-checkout" disabled={!available.length || available.length !== cart.items.length} onClick={checkout}>TIẾN HÀNH THANH TOÁN</button><p>Đặc trưng gói cẩn thận bằng giấy kraft và nơ bằng vải mộc mạc.</p>
      </footer>}
    </aside>
  </div>, document.body);
}

function Footer() {
  const info = useContact();
  return (
    <footer className="x-footer">
      <div className="footer-top">
        <div className="brand footer-brand">
          <span>Thư Hải</span>
          <small>BOOKS · STORIES · DISCOVERY</small>
          <p>{info?.tagline || 'Một thế giới khác, mở ra từ trang sách.'}</p>
        </div>
        <div><h4>Cửa hàng</h4><Link to="/books">Tất cả sách</Link><Link to="/books?sortBy=createdAt&sortOrder=desc">Sách mới về</Link><Link to="/books?sortBy=price&sortOrder=asc">Giá tốt nhất</Link></div>
        <div><h4>Cộng đồng</h4><Link to="/blog">Góc chia sẻ</Link><Link to="/thu-mua">Thu mua sách cũ</Link><Link to="/account/posts">Bài viết của tôi</Link><Link to="/account/orders">Đơn hàng</Link></div>
        <div><h4>Liên hệ</h4>
          {info?.email && <a href={`mailto:${info.email}`}>{info.email}</a>}
          {info?.hotline && <a href={`tel:${info.hotline}`}>{info.hotline}</a>}
          {info?.address && <span>{info.address}</span>}
          {info?.messengerUrl && <a href={info.messengerUrl} target="_blank" rel="noreferrer">Messenger</a>}
        </div>
      </div>
      <div className="footer-bottom"><span>© 2026 Thư Hải Book. All rights reserved.</span><span>Thêm một trang sách, thêm một chân trời.</span></div>
    </footer>
  );
}

export function PageBanner({ title, crumbs = [] }) {
  return (
    <section className="acc-banner" style={{ '--banner': `url(${banner})` }}>
      <h1>{title}</h1>
      <nav className="acc-crumb" aria-label="Breadcrumb">
        <Link to="/">Trang chủ</Link>
        {crumbs.map(([to, label], i) => (
          <span key={i} className="x-crumb-item"><Icon n="chevRight" size={14} />{to ? <Link to={to}>{label}</Link> : <span>{label}</span>}</span>
        ))}
      </nav>
    </section>
  );
}

export default function Layout() {
  const { pathname } = useLocation();
  // cuộn lên đầu khi đổi trang
  useScrollTop(pathname);
  return (
    <div className={`acc-page ${pathname.startsWith('/account') ? 'has-deco' : ''}`} style={{ '--deco': `url(${banner})` }}>
      <Header />
      <Outlet />
      <Footer />
    </div>
  );
}

function useScrollTop(key) { useEffect(() => { window.scrollTo(0, 0); }, [key]); }
