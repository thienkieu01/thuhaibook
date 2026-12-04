import { Navigate, Route, Routes, useLocation } from 'react-router-dom';
import Layout from './components/Layout.jsx';
import FloatingContact from './components/FloatingContact.jsx';
import { useAuth } from './context/Auth.jsx';
import { Loading } from './components/ui.jsx';
import Home from './pages/Home.jsx';
import Books from './pages/ShopCatalog.jsx';
import BookDetail from './pages/BookDetail.jsx';
import Cart from './pages/Cart.jsx';
import Checkout from './pages/CheckoutNew.jsx';
import Account from './pages/Account.jsx';
import CancelOrder from './pages/account/CancelOrder.jsx';
import Blog from './pages/Community.jsx';
import BlogTimeline from './pages/BlogTimeline.jsx';
import PostDetail from './pages/PostDetail.jsx';
import Contact from './pages/Contact.jsx';
import BuyBack from './pages/BuyBack.jsx';
import { ForgotPassword, Login, Register } from './pages/Auth.jsx';

function Protected({ children }) {
  const { user, loading } = useAuth();
  const loc = useLocation();
  if (loading) return <main className="x-main"><Loading /></main>;
  if (!user) return <Navigate to="/login" replace state={{ from: loc.pathname }} />;
  return children;
}

function NotFound() {
  return <main className="x-main"><div className="acc-empty"><h3>Không tìm thấy trang</h3><p>Trang bạn tìm không tồn tại hoặc đã được di chuyển.</p><a className="acc-btn acc-btn-inline" href="/">Về trang chủ</a></div></main>;
}

export default function App() {
  const location = useLocation();

  const hideFloatingContact = [
    '/login',
    '/register',
    '/forgot-password',
    '/account'
  ].includes(location.pathname);
  return (
    <>
    <Routes>
      <Route path="/login" element={<Login />} />
      <Route path="/register" element={<Register />} />
      <Route path="/forgot-password" element={<ForgotPassword />} />
      <Route element={<Layout />}>
        <Route index element={<Home />} />
        <Route path="books" element={<Books />} />
        <Route path="books/:id" element={<BookDetail />} />
        <Route path="blog" element={<Blog />} />
        <Route path="blog/book/:bookId" element={<BlogTimeline />} />
        <Route path="blog/post/:postId" element={<PostDetail />} />
        <Route path="thu-mua" element={<BuyBack />} />
        <Route path="contact" element={<Contact />} />
        <Route path="cart" element={<Protected><Cart /></Protected>} />
        <Route path="checkout" element={<Protected><Checkout /></Protected>} />
        <Route path="account/orders/:orderId/cancel" element={<Protected><CancelOrder /></Protected>} />
        <Route path="account" element={<Protected><Account /></Protected>} />
        <Route path="account/:section" element={<Protected><Account /></Protected>} />
        <Route path="*" element={<NotFound />} />
      </Route>
    </Routes>
    {!hideFloatingContact && <FloatingContact />}
    </>
  );
}