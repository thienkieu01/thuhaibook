import { useState, useEffect } from 'react';
import Icon from './Icon.jsx';

export function Cover({ src, title, className = '' }) {
  const [bad, setBad] = useState(false);
  // Đổi ảnh (vd. chuyển giữa các ảnh của một bản sách) thì thử tải lại, không giữ trạng thái lỗi của ảnh trước
  useEffect(() => { setBad(false); }, [src]);
  if (!src || bad) {
    return <div className={`cover-fallback ${className}`} role="img" aria-label={title}><span>{title}</span></div>;
  }
  return <img className={className} src={src} alt={title} loading="lazy" referrerPolicy="no-referrer" onError={() => setBad(true)} />;
}

export function Stars({ value = 0, size = 16, onChange }) {
  return (
    <span className={`stars-row ${onChange ? 'editable' : ''}`} aria-label={`${value} trên 5 sao`}>
      {[1, 2, 3, 4, 5].map((i) => {
        const on = i <= Math.round(value);
        const star = <Icon n="star" size={size} className={on ? 'star on' : 'star'} />;
        return onChange
          ? <button type="button" key={i} onClick={() => onChange(i)} aria-label={`${i} sao`}>{star}</button>
          : <span key={i}>{star}</span>;
      })}
    </span>
  );
}

export function Loading({ text = 'Đang tải…' }) {
  return <div className="x-loading"><span className="spinner" />{text}</div>;
}

export function ErrorBox({ error, onRetry }) {
  return (
    <div className="x-error" role="alert">
      <strong>Không tải được dữ liệu</strong>
      <p>{error?.message || 'Đã có lỗi xảy ra.'}</p>
      {onRetry && <button className="x-btn ghost" onClick={onRetry}>Thử lại</button>}
    </div>
  );
}

export function Empty({ icon = 'book', title, text, children }) {
  return (
    <div className="acc-empty">
      <Icon n={icon} size={34} />
      <h3>{title}</h3>
      {text && <p>{text}</p>}
      {children}
    </div>
  );
}

export function Field({ label, required, hint, children, className = '' }) {
  return (
    <div className={`acc-field ${className}`}>
      <label>{label}{required && <span className="req"> *</span>}{hint && <span className="hint"> {hint}</span>}</label>
      {children}
    </div>
  );
}

export function Pagination({ page, totalPages, onChange }) {
  if (!totalPages || totalPages <= 1) return null;
  const nums = [];
  for (let i = 1; i <= totalPages; i++) {
    if (i === 1 || i === totalPages || Math.abs(i - page) <= 1) nums.push(i);
    else if (nums[nums.length - 1] !== '…') nums.push('…');
  }
  return (
    <nav className="x-pager" aria-label="Phân trang">
      <button disabled={page <= 1} onClick={() => onChange(page - 1)} aria-label="Trang trước"><Icon n="chevLeft" size={16} /></button>
      {nums.map((n, i) => n === '…'
        ? <span key={`e${i}`}>…</span>
        : <button key={n} className={n === page ? 'active' : ''} onClick={() => onChange(n)}>{n}</button>)}
      <button disabled={page >= totalPages} onClick={() => onChange(page + 1)} aria-label="Trang sau"><Icon n="chevRight" size={16} /></button>
    </nav>
  );
}

export function Avatar({ user, size = 38 }) {
  const name = user?.FirstName || user?.Username || '?';
  return (
    <span className="x-avatar" style={{ width: size, height: size, fontSize: size * 0.42 }}>
      {user?.Avatar ? <img src={user.Avatar} alt="" /> : name.trim().charAt(0).toUpperCase()}
    </span>
  );
}
