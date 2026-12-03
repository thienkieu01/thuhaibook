// Lớp gọi API cho backend NestJS. Mọi route đều khớp với controller của backend.
const BASE = (import.meta.env.VITE_API_URL || '').replace(/\/$/, '');
const TOKEN_KEY = 'thuhai_token';

export const getToken = () => { try { return localStorage.getItem(TOKEN_KEY); } catch { return null; } };
export const setToken = (t) => {
  try { t ? localStorage.setItem(TOKEN_KEY, t) : localStorage.removeItem(TOKEN_KEY); } catch { /* bỏ qua */ }
};

export class ApiError extends Error {
  constructor(message, status, data) { super(message); this.status = status; this.data = data; }
}

async function request(method, path, { body, query } = {}) {
  const qs = new URLSearchParams();
  Object.entries(query || {}).forEach(([k, v]) => { if (v !== undefined && v !== null && v !== '') qs.set(k, v); });
  const url = `${BASE}${path}${qs.toString() ? `?${qs}` : ''}`;
  const headers = { Accept: 'application/json' };
  const token = getToken();
  if (token) headers.Authorization = `Bearer ${token}`;
  if (body !== undefined) headers['Content-Type'] = 'application/json';

  let res;
  try {
    res = await fetch(url, { method, headers, body: body !== undefined ? JSON.stringify(body) : undefined });
  } catch {
    throw new ApiError('Không kết nối được máy chủ. Vui lòng kiểm tra backend đã chạy chưa.', 0);
  }
  let data = null;
  try { data = await res.json(); } catch { /* không có JSON */ }
  if (!res.ok) {
    const m = data?.message;
    const msg = Array.isArray(m) ? m.join('. ') : m || `Lỗi ${res.status}`;
    if (res.status === 401 && token) window.dispatchEvent(new Event('thuhai:unauthorized'));
    throw new ApiError(msg, res.status, data);
  }
  return data;
}

const get = (p, query) => request('GET', p, { query });
const post = (p, body) => request('POST', p, { body: body ?? {} });
const patch = (p, body) => request('PATCH', p, { body });
const del = (p, body) => request('DELETE', p, { body });

export const api = {
  // ---- Auth ----
  register: (b) => post('/auth/register', b),
  login: (b) => post('/auth/login', b),
  me: () => get('/auth/me'),
  updateProfile: (b) => patch('/auth/profile', b),
  changePassword: (b) => patch('/auth/change-password', b),
  forgotPassword: (identifier) => post('/auth/forgot-password', { identifier }),
  resetPassword: ({ identifier, code, newPassword }) =>
    post('/auth/reset-password', { identifier, code, newPassword }),
  addresses: () => get('/auth/addresses'),
  addAddress: (address) => post('/auth/addresses', { address }),
  updateAddress: (oldAddress, newAddress) => patch('/auth/addresses', { oldAddress, newAddress }),
  deleteAddress: (address) => del('/auth/addresses', { address }),

  // ---- Books ----
  books: (q) => get('/books', q),
  book: (id) => get(`/books/${id}`),
  categories: () => get('/books/categories'),

  // ---- Cart ----
  cart: () => get('/cart'),
  addToCart: (copyId) => post('/cart', { copyId }),
  removeFromCart: (copyId) => del(`/cart/${copyId}`),
  services: () => get('/cart/services'),

  // ---- Orders ----
  createOrder: (b) => post('/orders', b),
  orders: () => get('/orders'),
  cancelOrder: (id, body) => patch(`/orders/${id}/cancel`, body),
  shippingFee: (address) => post('/orders/shipping-fee', { address }),
  tracking: (id) => get(`/orders/${id}/tracking`),

  // ---- Reviews ----
  reviews: (bookId, q) => get(`/reviews/book/${bookId}`, q),
  createReview: (b) => post('/reviews', b),
  updateReview: (id, b) => patch(`/reviews/${id}`, b),
  deleteReview: (id) => del(`/reviews/${id}`),

  // ---- Blog ----
  blog: (q) => get('/blog', q), // backend chỉ nhận bookId, search
blogBooks: () => get('/blog/books'),
blogPost: (id, userId) => get(`/blog/${id}`, { userId }),
  myPosts: () => get('/blog/my-posts'),
  createPost: (b) => post('/blog', b),
  createComment: (b) => post('/blog/comments', b),
  toggleLike: (id) => post(`/blog/${id}/like`),
  reportPost: (id, reason) => post(`/blog/${id}/report`, { reason }),

  // ---- Contact ----
  contact: () => get('/contact-info'),
};