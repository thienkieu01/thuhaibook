import { useState } from 'react';
import { Link, Navigate, useLocation, useNavigate } from 'react-router-dom';
import { api } from '../lib/api.js';
import { useAuth } from '../context/Auth.jsx';
import { useToast } from '../context/Toast.jsx';

const COPY = {
  login: ['CHÀO MỪNG BẠN TRỞ LẠI', 'Đăng nhập', 'Tiếp tục hành trình khám phá những trang sách.'],
  register: ['GIA NHẬP CỘNG ĐỒNG ĐỌC', 'Tạo tài khoản', 'Để dành những cuốn sách yêu thích và bắt đầu hành trình của riêng bạn.'],
  forgot: ['KHÔI PHỤC TRUY CẬP', 'Quên mật khẩu', 'Nhập email hoặc số điện thoại, chúng tôi sẽ gửi mã đặt lại mật khẩu.'],
  reset: ['ĐẶT LẠI MẬT KHẨU', 'Mật khẩu mới', 'Nhập mã đã nhận và chọn mật khẩu mới cho tài khoản.'],
};

function Shell({ mode, children }) {
  const [kicker, title, desc] = COPY[mode];
  return (
    <section className="auth-screen">
      <div className="auth-header">
        <Link className="auth-back" to="/">← <span>Quay lại cửa hàng</span></Link>
        <Link className="auth-logo" to="/">Thư Hải<small>BOOKS · STORIES · DISCOVERY</small></Link>
        <span className="auth-header-note">A WORLD BETWEEN PAGES</span>
      </div>
      <div className="auth-stage">
        <div className="auth-illustration">
          <div className="art-stamp">THƯ HẢI<br /><small>EST. 2026</small></div>
          <img src="https://images.unsplash.com/photo-1516979187457-637abb4f9353?auto=format&fit=crop&w=1000&q=90" alt="Sách xếp cạnh nhau" />
          <div className="art-overlay">
            <span>01 — THE READING ROOM</span>
            <h2>Mở một trang sách.<br /><em>Chạm một thế giới.</em></h2>
            <p>“Một cuốn sách hay có thể khiến thế giới rộng thêm.”</p>
          </div>
          <div className="art-bottom">NHỮNG HÀNH TRÌNH BẮT ĐẦU TỪ ĐÂY <span>✳</span></div>
        </div>
        <div className="auth-panel">
          <div className="auth-kicker"><span className="tiny-rule" /> {kicker}</div>
          <h1>{title}</h1>
          <p className="auth-description">{desc}</p>
          {children}
          <div className="auth-legal">Bằng việc tiếp tục, bạn đồng ý với các điều khoản và chính sách của Thư Hải Book.</div>
        </div>
      </div>
      <div className="auth-footer"><span>THƯ HẢI BOOK © 2026</span><span>THÊM MỘT TRANG SÁCH, THÊM MỘT CHÂN TRỜI.</span></div>
    </section>
  );
}

const Err = ({ msg }) => (msg ? <p className="auth-error" role="alert">{msg}</p> : null);

export function Login() {
  const { user, login } = useAuth();
  const notify = useToast();
  const nav = useNavigate();
  const { state } = useLocation();
  const [err, setErr] = useState('');
  const [busy, setBusy] = useState(false);
  if (user) return <Navigate to={state?.from || '/account'} replace />;

  const submit = async (e) => {
    e.preventDefault(); setErr(''); setBusy(true);
    const f = e.currentTarget;
    try { await login(f.elements.identifier.value.trim(), f.password.value); notify('Đăng nhập thành công'); nav(state?.from || '/', { replace: true }); }
    catch (ex) { setErr(ex.message); } finally { setBusy(false); }
  };
  return (
    <Shell mode="login">
      <form onSubmit={submit}>
        <div className="auth-field"><label>Email, số điện thoại hoặc tên đăng nhập</label><input name="identifier" placeholder="name@example.com" autoComplete="username" required /></div>
        <div className="auth-field"><label>Mật khẩu</label><input name="password" type="password" placeholder="Nhập mật khẩu" autoComplete="current-password" required /></div>
        <div className="auth-meta"><span /><Link className="text-link" to="/forgot-password">Quên mật khẩu?</Link></div>
        <Err msg={err} />
        <button className="auth-submit" type="submit" disabled={busy}>{busy ? 'Đang đăng nhập…' : 'Đăng nhập'} <span>↗</span></button>
        <div className="auth-switch">Chưa có tài khoản? <Link to="/register" state={state}>Tạo tài khoản</Link></div>
      </form>
    </Shell>
  );
}

export function Register() {
  const { user, register } = useAuth();
  const notify = useToast();
  const nav = useNavigate();
  const { state } = useLocation();
  const [err, setErr] = useState('');
  const [busy, setBusy] = useState(false);
  if (user) return <Navigate to="/account" replace />;

  const submit = async (e) => {
    e.preventDefault(); setErr('');
    const f = e.currentTarget;
    if (f.password.value !== f.confirm.value) { setErr('Mật khẩu xác nhận chưa khớp.'); return; }
    setBusy(true);
    try {
      await register({
        lastName: f.lastName.value.trim(), firstName: f.firstName.value.trim(), username: f.username.value.trim(),
        email: f.email.value.trim(), phone: f.phone.value.trim(), password: f.password.value,
      });
      notify('Tạo tài khoản thành công'); nav(state?.from || '/', { replace: true });
    } catch (ex) { setErr(ex.message); } finally { setBusy(false); }
  };
  return (
    <Shell mode="register">
      <form onSubmit={submit}>
        <div className="auth-row">
          <div className="auth-field"><label>Họ</label><input name="lastName" placeholder="Nguyễn" autoComplete="family-name" required /></div>
          <div className="auth-field"><label>Tên</label><input name="firstName" placeholder="Hải" autoComplete="given-name" required /></div>
        </div>
        <div className="auth-field"><label>Tên đăng nhập</label><input name="username" placeholder="thuhai123" autoComplete="username" required /></div>
        <div className="auth-field"><label>Email</label><input name="email" type="email" placeholder="name@example.com" autoComplete="email" required /></div>
        <div className="auth-field"><label>Số điện thoại</label><input name="phone" type="tel" placeholder="09xxxxxxxx" autoComplete="tel" pattern="(0|\+84)[0-9]{9,10}" title="Ví dụ: 0901234567" required /></div>
        <div className="auth-row">
          <div className="auth-field"><label>Mật khẩu</label><input name="password" type="password" placeholder="Tối thiểu 6 ký tự" minLength={6} autoComplete="new-password" required /></div>
          <div className="auth-field"><label>Xác nhận</label><input name="confirm" type="password" placeholder="Nhập lại mật khẩu" minLength={6} autoComplete="new-password" required /></div>
        </div>
        <label className="terms"><input name="terms" type="checkbox" required /> Tôi đồng ý với Điều khoản sử dụng.</label>
        <Err msg={err} />
        <button className="auth-submit" type="submit" disabled={busy}>{busy ? 'Đang tạo tài khoản…' : 'Tạo tài khoản'} <span>↗</span></button>
        <div className="auth-switch">Đã có tài khoản? <Link to="/login" state={state}>Đăng nhập</Link></div>
      </form>
    </Shell>
  );
}

export function ForgotPassword() {
  const notify = useToast();
  const nav = useNavigate();
  const [step, setStep] = useState('forgot');
  const [identifier, setIdentifier] = useState('');
  const [info, setInfo] = useState(null);
  const [err, setErr] = useState('');
  const [busy, setBusy] = useState(false);

  const send = async (e) => {
    e.preventDefault(); setErr(''); setBusy(true);
    const val = e.currentTarget.identifier.value.trim();
    try {
      const res = await api.forgotPassword(val);
      setIdentifier(val);
      setInfo(res);
      setStep('reset');
    } catch (ex) { setErr(ex.message); } finally { setBusy(false); }
  };

  const reset = async (e) => {
    e.preventDefault(); setErr(''); setBusy(true);
    const f = e.currentTarget;
    try {
      const r = await api.resetPassword({
        identifier,
        code: f.code.value.trim(),
        newPassword: f.newPassword.value,
      });
      notify(r.message || 'Đặt lại mật khẩu thành công');
      nav('/login');
    } catch (ex) { setErr(ex.message); } finally { setBusy(false); }
  };

  if (step === 'forgot') {
    return (
      <Shell mode="forgot">
        <form onSubmit={send}>
          <div className="auth-field"><label>Email hoặc số điện thoại</label><input name="identifier" placeholder="name@example.com" required /></div>
          <Err msg={err} />
          <button className="auth-submit" type="submit" disabled={busy}>{busy ? 'Đang gửi…' : 'Gửi mã đặt lại'} <span>↗</span></button>
          <div className="auth-switch"><Link to="/login">← Quay lại đăng nhập</Link></div>
        </form>
      </Shell>
    );
  }

  return (
    <Shell mode="reset">
      <form onSubmit={reset}>
        <p className="auth-info">{info?.message}</p>
        <div className="auth-field">
          <label>Mã đặt lại</label>
          <input
            name="code"
            type="text"
            inputMode="numeric"
            maxLength={6}
            placeholder="Nhập mã 6 số từ email"
            required
          />
        </div>
        <div className="auth-field">
          <label>Mật khẩu mới</label>
          <input
            name="newPassword"
            type="password"
            minLength={6}
            placeholder="Tối thiểu 6 ký tự"
            autoComplete="new-password"
            required
          />
        </div>
        <Err msg={err} />
        <button className="auth-submit" type="submit" disabled={busy}>{busy ? 'Đang cập nhật…' : 'Đặt lại mật khẩu'} <span>↗</span></button>
        <div className="auth-switch"><button type="button" onClick={() => setStep('forgot')}>← Gửi lại mã</button></div>
      </form>
    </Shell>
  );
}
