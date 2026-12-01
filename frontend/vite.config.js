import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

// Dev: Vite (5173) chuyển các request API sang backend NestJS (3000).
// Backend không có tiền tố /api nên chỉ proxy request có Accept khác text/html
// (điều hướng trang của trình duyệt vẫn do Vite/React Router xử lý).
const target = process.env.VITE_PROXY_TARGET || 'http://localhost:3000';
const apiPaths = ['auth', 'books', 'cart', 'orders', 'reviews', 'blog', 'contact-info', 'api'];
const bypass = (req) => ((req.headers.accept || '').includes('text/html') ? req.url : undefined);

export default defineConfig({
  plugins: [react()],
  server: {
    port: 5173,
    proxy: Object.fromEntries(apiPaths.map((p) => [`/${p}`, { target, changeOrigin: true, bypass }])),
  },
});
