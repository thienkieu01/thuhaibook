export const money = (n) => `${Math.round(Number(n) || 0).toLocaleString('vi-VN')}đ`;

export const fmtDate = (d) => {
  if (!d) return '';
  const x = new Date(d);
  return Number.isNaN(x.getTime()) ? '' : x.toLocaleDateString('vi-VN');
};
export const fmtDateTime = (d) => {
  if (!d) return '';
  const x = new Date(d);
  return Number.isNaN(x.getTime()) ? '' : `${x.toLocaleTimeString('vi-VN', { hour: '2-digit', minute: '2-digit' })} · ${x.toLocaleDateString('vi-VN')}`;
};
export const timeAgo = (d) => {
  const s = (Date.now() - new Date(d).getTime()) / 1000;
  if (!(s >= 0)) return fmtDate(d);
  if (s < 60) return 'Vừa xong';
  if (s < 3600) return `${Math.floor(s / 60)} phút trước`;
  if (s < 86400) return `${Math.floor(s / 3600)} giờ trước`;
  if (s < 86400 * 7) return `${Math.floor(s / 86400)} ngày trước`;
  return fmtDate(d);
};

export const fullName = (u) => [u?.LastName, u?.FirstName].filter(Boolean).join(' ') || u?.Username || 'Bạn đọc';

export const authorsOf = (b) => (b?.bookAuthors || []).map((x) => x.author?.Name).filter(Boolean);
export const categoriesOf = (b) => (b?.bookCategories || []).map((x) => x.category).filter(Boolean);

export const priceRange = (copies = []) => {
  const p = copies.map((c) => Number(c.Price)).filter((x) => !Number.isNaN(x));
  return p.length ? [Math.min(...p), Math.max(...p)] : null;
};
export const conditionRange = (copies = []) => {
  const p = copies.map((c) => Number(c.ConditionPercent)).filter((x) => !Number.isNaN(x));
  return p.length ? [Math.min(...p), Math.max(...p)] : null;
};

export const ORDER_STATUS = {
  PENDING: ['Chờ xử lý', 'warn'],
  CONFIRMED: ['Đã xác nhận', 'info'],
  PROCESSING: ['Đang chuẩn bị', 'info'],
  SHIPPING: ['Đang giao', 'info'],
  PICKED_UP: ['Đã bàn giao vận chuyển', 'info'],
  IN_TRANSIT: ['Đang vận chuyển', 'info'],
  DELIVERED: ['Đã giao', 'ok'],
  COMPLETED: ['Hoàn tất', 'ok'],
  CANCELLED: ['Đã hủy', 'bad'],
  FAILED: ['Giao thất bại', 'bad'],
};
export const statusLabel = (s) => ORDER_STATUS[s]?.[0] || s || '—';
export const statusTone = (s) => ORDER_STATUS[s]?.[1] || 'info';

export const PAYMENT_METHOD = { COD: 'Thanh toán khi nhận hàng (COD)', BANK_TRANSFER: 'Chuyển khoản ngân hàng' };
export const PAYMENT_STATUS = { PENDING: 'Chưa thanh toán', PAID: 'Đã thanh toán', FAILED: 'Thanh toán lỗi' };
