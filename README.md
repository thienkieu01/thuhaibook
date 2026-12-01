# Thư Hải Book

## 1. Giới thiệu

**Thư Hải Book** là hệ thống thương mại điện tử sách trực tuyến, cho phép người dùng khám phá, tìm kiếm và mua sách thông qua nền tảng web.

Hệ thống cung cấp các chức năng chính như:
- Xem và tìm kiếm sách.
- Duyệt sách theo danh mục.
- Xem thông tin chi tiết sản phẩm.
- Quản lý giỏ hàng và đặt hàng.
- Quản lý tài khoản người dùng.

Dự án được xây dựng với mô hình Frontend – Backend, sử dụng ReactJS, NestJS và PostgreSQL.

## 2. Hướng dẫn cài đặt và chạy hệ thống

### Yêu cầu môi trường

- Node.js và npm.
- PostgreSQL.
- Git.

### Bước 1. Clone dự án

```bash
git clone https://github.com/thienkieu01/thuhaibook.git
cd thuhaibook
```

### Bước 2. Khởi chạy Backend

Mở terminal tại thư mục dự án:

```bash
cd backend
npm install
```

Tạo file `.env` và cấu hình thông tin kết nối PostgreSQL theo mẫu cấu hình của dự án.

Sau đó chạy:

```bash
npx prisma generate
npm run start:dev
```

### Bước 3. Khởi chạy Frontend

Mở một terminal mới tại thư mục gốc dự án:

```bash
cd frontend
npm install
```

Tạo file `.env` dựa trên `.env.example` và cấu hình địa chỉ API Backend.

Khởi chạy Frontend:

```bash
npm run dev
```

### Bước 4. Truy cập hệ thống

Sau khi khởi chạy thành công, truy cập địa chỉ Frontend được hiển thị trong terminal.

**Lưu ý:**
- Đảm bảo PostgreSQL đã được khởi động trước khi chạy Backend.
- Backend cần kết nối được với database trước khi sử dụng Frontend.
- Không chia sẻ file `.env` hoặc thông tin tài khoản database lên GitHub.
