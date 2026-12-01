# Thư Hải Book — Frontend

React + Vite, giao diện theo mẫu Thư Hải (be vàng – đỏ rượu vang, chữ Playfair Display), kết nối đầy đủ với backend NestJS.

## Chạy

```bash
# 1. Chạy backend (thư mục ../backend) ở cổng 3000
# 2. Chạy frontend
cd frontend
npm install
npm run dev        # http://localhost:5173
```

Khi dev, Vite tự **proxy** các route API (`/auth`, `/books`, `/cart`, `/orders`, `/reviews`, `/blog`, `/contact-info`) sang `http://localhost:3000`
(đổi bằng biến môi trường `VITE_PROXY_TARGET`). Backend không cần chỉnh sửa gì — CORS đã bật sẵn.

Build production: `npm run build` → thư mục `dist/`. Nếu deploy frontend tách riêng với backend, tạo `.env` với
`VITE_API_URL=https://địa-chỉ-backend` (xem `.env.example`) và cấu hình host trả `index.html` cho mọi đường dẫn (SPA fallback).

## Trang & API đã kết nối

| Trang | Đường dẫn | API backend |
|---|---|---|
| Trang chủ | `/` | `GET /books`, `/books/categories`, `/blog`, `/contact-info` |
| Danh sách sách: hàng theo thể loại có “Xem thêm”; tìm, lọc (thể loại, nhóm tuổi, tác giả, NXB, tình trạng, giá), sắp xếp, phân trang | `/books` | `GET /books?search&categoryId&ageGroup&authorId&publisherId&minPrice&maxPrice&minCondition&sortBy&sortOrder&page&limit` |
| Chi tiết sách, chọn bản sách, đánh giá | `/books/:id` | `GET /books/:id`, `GET /reviews/book/:bookId`, `POST /cart`, `PATCH/DELETE /reviews/:id` |
| Giỏ hàng | `/cart` | `GET/POST /cart`, `DELETE /cart/:copyId` |
| Đặt hàng (chọn địa chỉ từ sổ địa chỉ, dịch vụ, xem lại đơn, đồng ý chính sách) | `/checkout` | `GET /cart/services`, `GET /auth/addresses`, `POST /orders/shipping-fee`, `POST /orders` |
| Tài khoản | `/account` | `GET /auth/me`, `PATCH /auth/profile` |
| Đơn hàng (hủy, theo dõi, đánh giá) | `/account/orders` | `GET /orders`, `PATCH /orders/:id/cancel`, `GET /orders/:id/tracking`, `POST /reviews` |
| Sổ địa chỉ | `/account/addresses` | `GET/POST/PATCH/DELETE /auth/addresses` |
| Bài viết của tôi | `/account/posts` | `GET /blog/my-posts` |
| Đổi mật khẩu | `/account/password` | `PATCH /auth/change-password` |
| Đăng nhập / Đăng ký | `/login`, `/register` | `POST /auth/login`, `/auth/register` |
| Quên / đặt lại mật khẩu | `/forgot-password` | `POST /auth/forgot-password`, `/auth/reset-password` |
| Blog: danh sách sách có bài đã duyệt | `/blog` | `GET /blog?search` |
| Blog của một sách (Bài đăng mới, Nối tiếp, thích) | `/blog/book/:bookId` | `GET /blog?bookId`, `GET /blog/:id`, `POST /blog`, `POST /blog/comments`, `POST /blog/:id/like`, `POST /blog/:id/report` |
| Liên hệ | `/contact` | `GET /contact-info` |

Token JWT được lưu ở `localStorage` (`thuhai_token`) và gửi qua header `Authorization: Bearer …`.

## Cấu trúc

```
src/
├─ lib/         api.js (toàn bộ lời gọi API), format.js, hooks
├─ context/     Auth, Cart, Toast
├─ components/  Layout (header/footer/banner), BookCard, PostComposer, ui, Icon
├─ pages/       Home, Books, BookDetail, Cart, Checkout, Account(+account/*), Blog, BlogTimeline, Contact, Auth
└─ style.css · profile.css · app.css   (style.css/profile.css giữ nguyên từ mẫu, app.css cho các trang mới)
```

## Lưu ý theo hành vi của backend
- Giao hàng hiện chỉ nhận địa chỉ trong **TP.HCM** (backend từ chối địa chỉ khác).
- Chỉ đánh giá được bản sách thuộc đơn **COMPLETED**; mỗi bản sách đánh giá một lần.
- Bài viết/bình luận mới ở trạng thái **PENDING** (chờ duyệt) nên chưa hiện ngay trên dòng thời gian — xem trong “Bài viết của tôi”.
- Bộ lọc `isRecommended` của backend bị `ValidationPipe` loại bỏ nên trang chủ tự đưa sách `IsRecommended` lên đầu ở phía client.
- `GET /blog` chỉ nhận `bookId` và `search`, không nhận `sortBy`/`sortOrder` nên trang Blog lọc (còn/hết hàng) và sắp xếp ở phía client.
- Backend chưa có route riêng cho tác giả, nhà xuất bản, nhóm tuổi nên các ô lọc này lấy lựa chọn từ dữ liệu `GET /books`.
- Đánh giá gắn với **bản sách (copyId)** đúng như backend.
- Backend chưa có route quản trị (Admin) nên frontend chưa có khu quản trị; đăng ký không có bước nhập mã xác minh vì `POST /auth/register` tạo tài khoản ngay.
- Nút liên hệ nổi (Messenger, Zalo, điện thoại) hiển thị ở mọi trang, lấy dữ liệu từ `GET /contact-info`.
