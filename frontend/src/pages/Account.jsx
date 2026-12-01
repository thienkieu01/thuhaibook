import { useState } from 'react';
import { Link, Navigate, useNavigate, useParams } from 'react-router-dom';
import { api } from '../lib/api.js';
import { useAuth } from '../context/Auth.jsx';
import { useToast } from '../context/Toast.jsx';
import { Field } from '../components/ui.jsx';
import Icon from '../components/Icon.jsx';
import Orders from './account/Orders.jsx';
import MyPosts from './account/MyPosts.jsx';

const NAV = [
  ['profile', 'user', 'Thông tin cá nhân', 'Quản lý thông tin tài khoản của bạn.'],
  ['orders', 'bag', 'Đơn hàng của tôi', 'Theo dõi, hủy đơn và đánh giá những cuốn sách bạn đã mua.'],
  ['posts', 'chat', 'Bài viết của tôi', 'Những bài chia sẻ và bình luận bạn đã gửi.'],
  ['password', 'lock', 'Đổi mật khẩu', 'Chọn mật khẩu mạnh và không dùng lại mật khẩu cũ.'],
];

function ProfileForm() {
  const { user, refresh } = useAuth();
  const notify = useToast();
  const [f, setF] = useState({ lastName: user.lastName || '', firstName: user.firstName || '', email: user.email || '', phone: user.phone || '' });
  const [busy, setBusy] = useState(false);
  const set = (k) => (e) => setF((x) => ({ ...x, [k]: e.target.value }));
  const save = async (e) => {
    e.preventDefault(); setBusy(true);
    try { await api.updateProfile(f); await refresh(); notify('Đã lưu thông tin hồ sơ'); }
    catch (err) { notify(err.message, 'error'); } finally { setBusy(false); }
  };
  return (
    <form onSubmit={save}>
      <h2 className="acc-h2"><Icon n="book" size={24} />Thông tin cơ bản</h2>
      <div className="acc-grid">
        <Field label="Họ" required><div className="acc-control"><input value={f.lastName} onChange={set('lastName')} required autoComplete="family-name" /></div></Field>
        <Field label="Tên" required><div className="acc-control"><input value={f.firstName} onChange={set('firstName')} required autoComplete="given-name" /></div></Field>
        <Field label="Tên đăng nhập"><div className="acc-control"><input value={user.username} disabled /></div></Field>
        <Field label="Số điện thoại" required><div className="acc-control"><input type="tel" value={f.phone} onChange={set('phone')} required pattern="(0|\+84)[0-9]{9,10}" title="Ví dụ: 0901234567" autoComplete="tel" /></div></Field>
        <Field label="Email" required className="span-2"><div className="acc-control"><input type="email" value={f.email} onChange={set('email')} required autoComplete="email" /></div></Field>
      </div>
      <button type="submit" className="acc-btn" disabled={busy}>Lưu thay đổi</button>
    </form>
  );
}

function PasswordForm() {
  const notify = useToast();
  const [busy, setBusy] = useState(false);
  const submit = async (e) => {
    e.preventDefault();
    const form = e.currentTarget; const d = new FormData(form);
    if (d.get('newPassword') !== d.get('confirm')) { notify('Mật khẩu xác nhận chưa khớp', 'error'); return; }
    setBusy(true);
    try { await api.changePassword({ oldPassword: d.get('oldPassword'), newPassword: d.get('newPassword') }); notify('Đổi mật khẩu thành công'); form.reset(); }
    catch (err) { notify(err.message, 'error'); } finally { setBusy(false); }
  };
  return (
    <form onSubmit={submit}>
      <h2 className="acc-h2"><Icon n="lock" size={24} />Bảo mật tài khoản</h2>
      <div className="acc-grid one">
        <Field label="Mật khẩu hiện tại" required><div className="acc-control"><input name="oldPassword" type="password" required autoComplete="current-password" /></div></Field>
        <Field label="Mật khẩu mới" required><div className="acc-control"><input name="newPassword" type="password" required minLength={6} autoComplete="new-password" placeholder="Tối thiểu 6 ký tự" /></div></Field>
        <Field label="Xác nhận mật khẩu mới" required><div className="acc-control"><input name="confirm" type="password" required minLength={6} autoComplete="new-password" /></div></Field>
      </div>
      <button type="submit" className="acc-btn" disabled={busy}>Cập nhật mật khẩu</button>
    </form>
  );
}

export default function Account() {
  const { section = 'profile' } = useParams();
  const { user, logout } = useAuth();
  const nav = useNavigate();
  const notify = useToast();
  const cur = NAV.find((n) => n[0] === section);
  if (!cur) return <Navigate to="/account" replace />;
  const [, , title, sub] = cur;

  return (
    <main className="account-page">
      <nav className="account-crumb" aria-label="Breadcrumb"><Link to="/">Trang chủ</Link><span>/</span><span>Tài khoản</span><span>/</span><span>{title}</span></nav>
      <div className="acc-main">
        <aside className="acc-side">
          <div className="acc-member">
            <h2>{user.fullName}</h2>
            <p>{user.email}</p>
            <span className="acc-chip"><Icon n="book" size={16} />Bạn đọc Thư Hải</span>
          </div>
          <ul className="acc-menu">
            {NAV.map(([id, ic, label]) => (
              <li key={id}>
                <button className={section === id ? 'active' : ''} aria-current={section === id ? 'page' : undefined} onClick={() => nav(id === 'profile' ? '/account' : `/account/${id}`)}>
                  <Icon n={ic} size={20} />{label}
                </button>
              </li>
            ))}
          </ul>
          <div className="acc-menu acc-menu-out">
            <button onClick={() => { logout(); nav('/'); notify('Bạn đã đăng xuất'); }}><Icon n="logout" size={20} />Đăng xuất</button>
          </div>
        </aside>
        <div className="acc-content">
          <h1>{title}</h1>
          <p className="acc-sub">{sub}</p>
          <hr className="acc-rule" />
          {section === 'profile' && <ProfileForm key={user.id} />}
          {section === 'orders' && <Orders />}
          {section === 'posts' && <MyPosts />}
          {section === 'password' && <PasswordForm />}
        </div>
      </div>
    </main>
  );
}
