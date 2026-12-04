import Icon from './Icon.jsx';
import useContact from '../lib/useContact.js';

// Nút liên hệ nổi (Zalo, Messenger, điện thoại) hiển thị ở mọi trang.
// Dữ liệu lấy từ GET /contact-info (zaloUrl, messengerUrl, hotline).
function ZaloLogo() {
  return (
    <svg viewBox="0 0 48 48" width="30" height="30" aria-hidden="true">
      <rect x="3" y="3" width="42" height="42" rx="13" fill="#0068ff" />
      <path d="M24 10.5c-7.7 0-13.5 4.9-13.5 11.5 0 3.7 1.9 6.9 4.9 9l-.9 4.4a.7.7 0 0 0 1 .8l4.9-2.6c1.1.2 2.4.3 3.6.3 7.7 0 13.5-4.9 13.5-11.9S31.7 10.5 24 10.5Z" fill="#fff" />
      <text x="24" y="26" textAnchor="middle" fontSize="11" fontWeight="700" fill="#0068ff" fontFamily="Arial,sans-serif">Zalo</text>
    </svg>
  );
}

function MessengerLogo() {
  return (
    <svg viewBox="0 0 48 48" width="30" height="30" aria-hidden="true">
      <defs>
        <linearGradient id="fc-mess" x1="0" y1="1" x2="1" y2="0">
          <stop offset="0" stopColor="#0099ff" />
          <stop offset="1" stopColor="#a033ff" />
        </linearGradient>
      </defs>
      <path d="M24 4C12.400 4 4 12.700 4 23.500c0 5.700 2.400 10.600 6.300 14l.3 5.600a1 1 0 0 0 1.400.9l6.200-2.700c1.900.5 3.800.8 5.800.8 11.600 0 20-8.700 20-19.500S35.600 4 24 4Z" fill="url(#fc-mess)" />
      <path d="m11.500 28.500 7.500-11.800a2 2 0 0 1 2.900-.5l6 4.500a1.500 1.500 0 0 0 1.800 0l8.100-6.100c1.100-.8 2.500.5 1.800 1.600l-7.500 11.900a2 2 0 0 1-2.900.5l-6-4.500a1.500 1.500 0 0 0-1.800 0l-8.100 6.100c-1.100.8-2.500-.5-1.800-1.700Z" fill="#fff" />
    </svg>
  );
}

export default function FloatingContact() {
  const info = useContact();
  if (!info) return null;
  const items = [
    info.zaloUrl && { key: 'zalo', href: info.zaloUrl, label: 'Chat Zalo với Thư Hải', icon: <ZaloLogo />, external: true },
    info.messengerUrl && { key: 'messenger', href: info.messengerUrl, label: 'Nhắn Messenger cho Thư Hải', icon: <MessengerLogo />, external: true },
    info.hotline && { key: 'phone', href: `tel:${info.hotline}`, label: `Gọi ${info.hotline}`, icon: <Icon n="phone" size={26} /> },
  ].filter(Boolean);
  if (!items.length) return null;
  return (
    <div className="fc-wrap" aria-label="Liên hệ nhanh">
      {items.map((it) => (
        <a
          key={it.key}
          className={`fc-btn fc-${it.key}`}
          href={it.href}
          aria-label={it.label}
          {...(it.external ? { target: '_blank', rel: 'noreferrer' } : {})}
        >
          <span className="fc-tip">{it.label}</span>
          {it.icon}
        </a>
      ))}
    </div>
  );
}
