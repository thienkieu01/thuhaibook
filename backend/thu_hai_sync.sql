--
-- PostgreSQL database dump
--

\restrict l1gtR9gSXBtm0SdmVQ1RDyaCBFrZiUiiA31VIDatHBKJvgOkEthhuTvb4pfafkd

-- Dumped from database version 16.15
-- Dumped by pg_dump version 16.15

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: Users; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Users" ("UserID", "Username", "FirstName", "LastName", "Email", "Phone", "PasswordHash", "Avatar", "Role", "Status", "CreatedAt", "ResetCode", "ResetCodeExpiresAt") VALUES ('6226d42e-bc15-43d7-adba-e22480d14727', 'user', 'Quản trị', 'Hệ thống', 'user@thuhai.vn', '0901234567', '$2b$10$9jcWr.78N2nrOxsuPh1.1.jEng1Vu5dJP3X3jkJAoq7beedb23QTa', NULL, 'USER', 'ACTIVE', '2026-12-03 01:24:37.348', NULL, NULL);
INSERT INTO public."Users" ("UserID", "Username", "FirstName", "LastName", "Email", "Phone", "PasswordHash", "Avatar", "Role", "Status", "CreatedAt", "ResetCode", "ResetCodeExpiresAt") VALUES ('1e603e8b-4f51-4771-b347-903aa76a4cc3', 'tramanh123', 'ANH', 'TRÂM', 'anh.huynhtram1612@hcmut.edu.vn', '0123456789', '$2b$10$wYdGUlM.uPQ0nfESnW/6cuyIFPgGPeaDtif7QBEehWe7ck.DiReEu', NULL, 'USER', 'ACTIVE', '2026-12-03 01:33:02.157', NULL, NULL);
INSERT INTO public."Users" ("UserID", "Username", "FirstName", "LastName", "Email", "Phone", "PasswordHash", "Avatar", "Role", "Status", "CreatedAt", "ResetCode", "ResetCodeExpiresAt") VALUES ('3c66779b-232b-452e-88ae-5c022e93f615', 'testuser_101', 'Văn B', 'Trần', 'testuser101@example.com', '0909123456', '$2b$10$203AhRt3d01hM.FLAGZJpepD1nPN07sgA6l3sHzZz5ACHMWUtnvV2', NULL, 'USER', 'ACTIVE', '2026-11-10 08:07:32.862', NULL, NULL);
INSERT INTO public."Users" ("UserID", "Username", "FirstName", "LastName", "Email", "Phone", "PasswordHash", "Avatar", "Role", "Status", "CreatedAt", "ResetCode", "ResetCodeExpiresAt") VALUES ('d0438ba9-beb7-490f-8e0f-0938664b1c5d', 'testuser_102', 'Văn B', 'Trần', 'testuser102@example.com', '0909123457', '$2b$10$EIvovrojEyK.2kGN2od5Dea.nC8tE8MkWMs7qd3GZ6tkbpSLN7/o.', NULL, 'USER', 'ACTIVE', '2026-11-23 07:29:20.737', NULL, NULL);
INSERT INTO public."Users" ("UserID", "Username", "FirstName", "LastName", "Email", "Phone", "PasswordHash", "Avatar", "Role", "Status", "CreatedAt", "ResetCode", "ResetCodeExpiresAt") VALUES ('e90851a4-1b00-4cab-9c66-37f59e75afd9', 'nguyenvanabc', 'Văn A (Updated)', 'Nguyễn', 'nguyenvanabc@gmail.com', '0909888777', '$2b$10$3kdjWRljE3fcWC0.DsSxEeU43Ev31WV5tDVt2Wic5bSmHzT.HARgK', NULL, 'USER', 'ACTIVE', '2026-11-23 20:18:40.5', NULL, NULL);


--
-- Data for Name: AddressesCustomer; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."AddressesCustomer" ("UserID", "Address") VALUES ('e90851a4-1b00-4cab-9c66-37f59e75afd9', '268 Lý Thường Kiệt, Phường 14, Quận 10, TP.HCM');


--
-- Data for Name: Authors; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('e5ad42bd-3cb9-4b2a-bf5e-569cab4d9fc2', 'Agatha Christie');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('da415931-0294-4543-bf6a-d4a05fda41c0', 'Paulo Coelho');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('f1269040-9b5e-44c8-b81c-a5c56dedb438', 'Dan Brown');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('5969712f-9be8-44cc-868b-2cef5aa7c06a', 'Higashino Keigo');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('1474af1e-a33d-4362-b224-62c651da9405', 'Umberto Eco');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('085ed28d-fec8-4db1-bbb0-b6dbad347318', 'Fyodor Dostoevsky');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('cf21e8d1-b6d3-4596-b4c8-aee33683cd19', 'Jeffrey Archer');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('d1968a1b-e2fa-495d-9907-2f4c67d1cc0b', 'J.K. Rowling');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('dbcc1b04-6861-4ef6-a59a-526ea7136ce9', 'J.R.R. Tolkien');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('b47d9032-2dc6-4b09-8bce-575769c36f34', 'Frank Herbert');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('c526205a-c271-434e-a744-a7800f75b1d4', 'George Orwell');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('d3b3dde9-67f5-4575-914d-861709f07ab8', 'Douglas Adams');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('d9325f56-667d-493f-a613-6b21f39638b5', 'Stephen King');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('e277c2fa-0d9f-4b99-bafa-a965ac6cefb4', 'Bram Stoker');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('d1592dea-c579-4534-a662-631229c2e458', 'Casey McQuiston');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('9272e66c-f89a-4c4d-93f9-5f0d76e064ec', 'André Aciman');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('b133b6ae-5667-48e8-899a-70c4d13b1731', 'Emily Brontë');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('eca5960b-61e4-4a10-8802-197f9a054b15', 'Jane Austen');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('3b6a8340-1659-4902-b80e-4984a298cb01', 'Yann Martel');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('b52a2aa9-1d0e-49f3-9ee3-85b1bf58acc1', 'J.D. Salinger');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('72b78ab0-b656-464e-a1ea-b5b3e4445408', 'Hector Malot');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('4400267d-fb66-4ab7-ad31-76acdfa62366', 'Antoine de Saint-Exupéry');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('0a056df4-a110-43bb-b21d-5be361331428', 'Arthur Conan Doyle');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('22e72343-db33-4b63-a748-a96b2b5cee81', 'Nguyễn Nhật Ánh');


--
-- Data for Name: Publishers; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Publishers" ("PublisherID", "Name") VALUES ('858fe23e-6575-48cf-b916-990a1e25d94d', 'NXB Trẻ');
INSERT INTO public."Publishers" ("PublisherID", "Name") VALUES ('396ceaa0-e83a-4cbf-9f36-6225e2262533', 'NXB Kim Đồng');
INSERT INTO public."Publishers" ("PublisherID", "Name") VALUES ('1100cc29-75b3-4391-8974-a7e4c51d4ccd', 'NXB Bách Khoa');
INSERT INTO public."Publishers" ("PublisherID", "Name") VALUES ('8878e85a-5804-4e40-a492-3f18ba463a65', 'NXB Trâm Anh');
INSERT INTO public."Publishers" ("PublisherID", "Name") VALUES ('d1876544-4e0c-40dc-bb2f-b55597731f3e', 'NXB Phụ Nữ');
INSERT INTO public."Publishers" ("PublisherID", "Name") VALUES ('09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'NXB Văn Học');
INSERT INTO public."Publishers" ("PublisherID", "Name") VALUES ('180cd7ff-717b-4637-b55e-8ee7d33a67b7', 'NXB Lao Động');
INSERT INTO public."Publishers" ("PublisherID", "Name") VALUES ('10447b9d-5b29-436e-81db-89ee323894a1', 'NXB Hội Nhà Văn');
INSERT INTO public."Publishers" ("PublisherID", "Name") VALUES ('74b0f7d6-1894-4387-a296-7b0090d58076', 'NXB Hà Nội');
INSERT INTO public."Publishers" ("PublisherID", "Name") VALUES ('ceca7ae0-6dea-4bdc-8c2b-8ef4297c56f6', 'NXB Tổng Hợp TP.HCM');


--
-- Data for Name: Books; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('537e2501-5a08-42cf-9054-a807e66bbee7', '396ceaa0-e83a-4cbf-9f36-6225e2262533', 'Tây Du Ký', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 09:11:31.119');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('156b81f7-f2cf-4379-8259-8ab0b5062152', '8878e85a-5804-4e40-a492-3f18ba463a65', 'Harry Potter và Môn Độc chất học', NULL, NULL, NULL, 'AVAILABLE', true, '2026-11-10 08:22:58.934');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('5cfc6059-c51d-4a82-906c-286d522a76e8', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Nhà Giả Kim', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:16:34.016');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('252b46eb-3cb6-4357-b52e-221cd497bcf2', '180cd7ff-717b-4637-b55e-8ee7d33a67b7', 'Hỏa Ngục', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:16:34.016');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('9c9d3972-879b-448c-ad03-0ae6cfb3cae7', '10447b9d-5b29-436e-81db-89ee323894a1', 'Phía Sau Nghi Can X', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:16:34.016');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('0b0d4cf9-0bde-41ae-ae06-67598bdf4928', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Tên Của Đóa Hồng', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:16:34.016');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('d1aaedee-58d1-43eb-82fd-a83b04f6a17a', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Tội Lỗi Và Hình Phạt', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:16:34.016');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('be1be9b7-4f1a-4a90-8f4b-b89d6fc3f237', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Hai Số Phận', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:17:47.504');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('79444caa-c96b-477d-ae58-1296c74816e2', '10447b9d-5b29-436e-81db-89ee323894a1', 'The Lord of the Rings', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 09:11:02.408');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('d008b8c4-2964-48e0-a678-8231ac268ab0', '10447b9d-5b29-436e-81db-89ee323894a1', 'Dune', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('4d1ca733-c0ca-4703-8389-c5e3d568cccf', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', '1984', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('27103357-b2d0-4cfd-8888-acc9c45d5212', '10447b9d-5b29-436e-81db-89ee323894a1', 'Bí Kíp Quá Giang Vào Dải Ngân Hà', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('ecdfee97-9a0a-4dd2-92cc-bdf7634e5756', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'The Shining', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('794d9327-52f6-4979-82ac-7f9061947ab4', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Dracula', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('a3b4c50d-c0a6-4c9b-9d41-ec81a52ea871', '10447b9d-5b29-436e-81db-89ee323894a1', 'Call Me by Your Name', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('bc0e7697-0799-42c5-9fbc-df3d7c1138a9', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Đồi Gió Hú', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('5c5b3574-d8c6-4ab4-9695-4912a7b07f47', '10447b9d-5b29-436e-81db-89ee323894a1', 'Cuộc Đời Của Pi', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('da5fa44b-cad7-4181-b517-8716e151464f', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Bắt Trẻ Đồng Xanh', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('7a1d8137-632c-434b-9f4f-fcdec1a20004', '396ceaa0-e83a-4cbf-9f36-6225e2262533', 'Không Gia Đình', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('877746e8-bb26-4790-9fcf-99ebc2a063e0', '396ceaa0-e83a-4cbf-9f36-6225e2262533', 'Hoàng Tử Bé', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('c3f38f99-cab5-4e3b-89f6-ba3d4d3edb60', 'ceca7ae0-6dea-4bdc-8c2b-8ef4297c56f6', 'Sherlock Holmes', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('b4771055-0835-4859-b106-1ad27d90383a', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Tôi Là Beto', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('b43095e0-ae4e-45a9-9f23-bb6cb00d1d72', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'IT', NULL, NULL, NULL, 'AVAILABLE', false, '2026-11-10 09:11:51.318');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('879377b9-56b8-4acd-a061-d94af6b193d0', '1100cc29-75b3-4391-8974-a7e4c51d4ccd', 'Án mạng trên chuyến tàu tốc hành Phương Đông', NULL, 'Một tên giết người trên chuyến tàu tốc hành Phương Đông được phát hiện đã bị giết chết bởi 12 nhát dao khác nhau. Phải chăng hung thủ là người ngoài hay chính 12 hành khách - vốn có mối thù với hắn - thông đồng với nhau để trả thù? Thám tử Poirot đã ra tay và vụ án dần dần được làm sáng tỏ. Kết quả thu được không chỉ đơn thuần là câu trả lời cho vấn đề hung thủ là ai, mà chính là lương tâm của con người trước ánh sáng của công lí.  “Kẻ sát nhân đang đồng hành cùng chúng ta – trên chuyến tàu này…”  Vừa quá nửa đêm, chuyến tàu tốc hành Phương Đông nổi tiếng buộc phải ngừng lại vì tuyết rơi quá dày. Vào buổi sáng, tay triệu phú Simon Ratchett được phát hiện nằm chết trong toa riêng của mình với mười hai nhát dao, cửa khoang được khóa từ bên trong. Một trong những hành khách có mặt trên chuyến tàu là thủ phạm.  Một mình giữa cơn bão tuyết cùng nhân dạng mù mờ về tên sát nhân qua lời chứng của mọi người, thám tử Hercule Poirot phải tìm ra chân tướng kẻ thủ ác giữa mười hai kẻ thù của nạn nhân, trước khi tên giết người kịp đào thoát…  “Mô tả rất thực, quyển sách khiến độc giả mê hoặc và tò mò đến trang cuối cùng.” – Times Literary Supplement', NULL, 'AVAILABLE', true, '2026-11-23 14:49:52.318');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('8d0d6039-b86b-49a4-b604-8289d67d1cc0', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Vụ ám sát ông Roger Ackroyd', NULL, 'Ở làng King’s Abbot, vụ tự sát của bà góa Ferrars làm dấy lên đồn đoán rằng bà đã giết chồng, bị tống tiền và có quan hệ mờ ám với ông Roger Ackroyd, một người giàu có trong làng. Tối hôm sau, ông Ackroyd bị giết trong phòng làm việc trước khi phát hiện được ai là kẻ tống tiền người đàn bà góa. Thám tử lừng danh Hercule Poirot ra tay phá án, với sự trợ giúp của bác sĩ James Sheppard.  Xuất bản lần đầu năm 1926, Vụ ám sát ông Roger Ackroyd nhanh chóng trở thành hiện tượng xuất bản và sau này được coi là tác phẩm kinh điển của dòng văn học trinh thám phổ thông, mở ra một kỷ nguyên mới cho văn chương thể loại này.', NULL, 'AVAILABLE', false, '2026-11-23 14:49:52.318');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('480915b1-1ff0-4c62-9b72-09933cca4cb8', '74b0f7d6-1894-4387-a296-7b0090d58076', 'Bạch Dạ Hành', '18+', NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:16:34.016');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('94c6c4a1-e0d9-45d3-aa99-aaa1ebae54f6', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Cho Tôi Xin Một Vé Đi Tuổi Thơ', 'Mọi lứa tuổi', 'Tác phẩm nổi tiếng của Nguyễn Nhật Ánh.', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_full_22142021_051437.jpg', 'AVAILABLE', false, '2026-12-03 01:24:37.371');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('ddd5baa5-765e-4caf-93dc-d0d09265a42c', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Kiêu Hãnh Và Định Kiến', NULL, 'Tiểu thuyết của Jane Austen thực sự là những câu chuyện đích thực của trái tim. Sự quyến rũ của những tiểu thuyết ấy là mạch lãng mạn chảy ngầm dưới những câu chuyện tình, là tài phân tích tâm lý cảm xúc của nhân vật nữ một cách phi thường, là khả năng khắc họa những hình ảnh lý tưởng khác nhau của các chàng trai khiến trái tim độc giả nữ mê muội, là chất hài hước thể hiện một con mắt quan sát xã hội rất sắc sảo, là kết thúc có hậu khi tất cả các nhân vật nữ sau nhiều sóng gió đều tìm được tình yêu đích thực... Có lẽ Jane Austen không chỉ quá lãng mạn mà còn quá thông minh.  Kiêu hãnh và định kiến (Pride and Prejudice) là truyện được yêu thích nhất trong số các tác phẩm của Jane Austen. Truyện kể về cuộc đối đầu giữa cô Elizabeth Bennet, con gái của một gia đình trung lưu, và anh Fitzwilliam Darcy, một chủ đất giàu có. Mặc dù họ để tâm tìm hiểu lẫn nhau, tác giả đảo ngược ý niệm thông thường về ''thưở ban đầu'': Tính kiêu hãnh về giai cấp và tài sản của mình cùng định kiến về vị thế thấp kém của gia đình Elizabeth khiến cho anh Darcy lúc đầu muốn tránh xa cô. Cùng lúc, cô Elizabeth cũng kiêu hãnh vì lòng tự trọng của mình và có định kiến với cung cách trưởng giả của Darcy, trở thành một người con gái khác xung quanh anh Darcy. Với tố chất nhạy bén, dí dỏm và cứng cỏi, Elizabeth được xem là một trong những nhân vật lôi cuốn nhất trong nền văn học Anh quốc.', NULL, 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('0c1afb02-3f75-4ba1-8956-e4095eeaa748', 'd1876544-4e0c-40dc-bb2f-b55597731f3e', 'Và Rồi Chẳng Còn Ai', NULL, '“Mười…” Mười người bị lừa ra một hòn đảo nằm trơ trọi giữa biển khơi thuộc vịnh Devon, tất cả được bố trí cho ở trong một căn nhà. Tác giả của trò bịp này là một nhân vật bí hiểm có tên “U.N.Owen”.  “Chín…” Trong bữa ăn tối, một thông điệp được thu âm sẵn vang lên lần lượt buộc tội từng người đã gây ra những tội ác bí mật. Vào cuối buổi tối hôm đó, một vị khách đã thiệt mạng.  “Tám…” Bị kẹt lại giữa muôn trùng khơi vì giông bão cùng nỗi ám ảnh về một bài vè đếm ngược, từng người, từng người một… những vị khách trên đảo bắt đầu bỏ mạng. “Bảy…” Ai trong số mười người trên đảo là kẻ giết người, và liệu ai trong số họ có thể sống sót?  “Một trong những tác phẩm gây tò mò hay nhất, xuất sắc nhất của Christie.” – Tạp chí Observer “Kiệt tác của Agatha Christie.” – Tạp chí Spectator', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_full_24582021_115846.jpg', 'AVAILABLE', false, '2026-11-23 14:49:52.318');


--
-- Data for Name: BlogPosts; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('a2a49f65-590c-432b-83ad-b5fb8577adf0', '156b81f7-f2cf-4379-8259-8ab0b5062152', '3c66779b-232b-452e-88ae-5c022e93f615', NULL, 'Truyện dở, đọc không hiểu gì', 'PUBLISHED', '2026-11-23 14:36:57.605', '2026-11-23 14:36:04.992');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('0a87677f-3fda-4007-a555-406e8bfe7c17', '537e2501-5a08-42cf-9054-a807e66bbee7', '3c66779b-232b-452e-88ae-5c022e93f615', NULL, 'Quá hay', 'PUBLISHED', '2026-11-11 14:39:41.003', '2026-11-23 14:37:29.066');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('af7288b2-4729-4beb-b73d-ec08e49ecbaf', '794d9327-52f6-4979-82ac-7f9061947ab4', 'e90851a4-1b00-4cab-9c66-37f59e75afd9', NULL, 'Một cuốn sách đáng suy ngẫm về hành trình trưởng thành của mỗi con người.', 'PUBLISHED', '2026-11-24 00:38:02.36', '2026-11-24 00:38:02.36');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('532b2f97-9368-4395-9ff5-01bb5dcacc04', '794d9327-52f6-4979-82ac-7f9061947ab4', 'e90851a4-1b00-4cab-9c66-37f59e75afd9', 'af7288b2-4729-4beb-b73d-ec08e49ecbaf', 'Mình cũng rất thích chương cuối của cuốn sách này!', 'PUBLISHED', '2026-11-24 00:40:37.819', '2026-11-24 00:40:37.819');


--
-- Data for Name: BookAuthors; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('9c9d3972-879b-448c-ad03-0ae6cfb3cae7', '5969712f-9be8-44cc-868b-2cef5aa7c06a');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('480915b1-1ff0-4c62-9b72-09933cca4cb8', '5969712f-9be8-44cc-868b-2cef5aa7c06a');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('c3f38f99-cab5-4e3b-89f6-ba3d4d3edb60', '0a056df4-a110-43bb-b21d-5be361331428');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('b4771055-0835-4859-b106-1ad27d90383a', '22e72343-db33-4b63-a748-a96b2b5cee81');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('ecdfee97-9a0a-4dd2-92cc-bdf7634e5756', 'd9325f56-667d-493f-a613-6b21f39638b5');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('b43095e0-ae4e-45a9-9f23-bb6cb00d1d72', 'd9325f56-667d-493f-a613-6b21f39638b5');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('ddd5baa5-765e-4caf-93dc-d0d09265a42c', 'eca5960b-61e4-4a10-8802-197f9a054b15');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('d1aaedee-58d1-43eb-82fd-a83b04f6a17a', '085ed28d-fec8-4db1-bbb0-b6dbad347318');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('252b46eb-3cb6-4357-b52e-221cd497bcf2', 'f1269040-9b5e-44c8-b81c-a5c56dedb438');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('0c1afb02-3f75-4ba1-8956-e4095eeaa748', 'e5ad42bd-3cb9-4b2a-bf5e-569cab4d9fc2');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('879377b9-56b8-4acd-a061-d94af6b193d0', 'e5ad42bd-3cb9-4b2a-bf5e-569cab4d9fc2');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('8d0d6039-b86b-49a4-b604-8289d67d1cc0', 'e5ad42bd-3cb9-4b2a-bf5e-569cab4d9fc2');


--
-- Data for Name: Categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('3e259edc-bc3e-467b-b5cb-41524e8788b1', 'Trinh thám');
INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('61deab73-2c48-4d74-ac06-4048968fdae8', 'Kinh dị');
INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('8ea110c4-e6cd-4d1c-9016-acadbf411dd4', 'Lãng mạn');
INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('70e055a0-9ac2-430c-9a7c-26d3ed5f0c7c', 'Hành động');
INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('58d9e986-2a8e-43fc-ae2a-2717261f0b4f', 'Phiêu lưu');
INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('383bcbc3-9521-4c1c-9c55-2906ef664c14', 'Lịch sử');
INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('45a8441f-1aaa-4389-8945-29c58d7a157e', 'Giáo dục');
INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('a1253883-7c6b-49d0-ae68-f017bacce089', 'Tâm lý - Xã hội');
INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('e3a950d6-9080-4772-9d39-8fc09f1d6d15', 'Siêu nhiên');
INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('b7805c97-d186-450e-8134-bcb9bd426a6f', 'Hài');
INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('724f8c2a-cf36-4279-aa5d-3d655f1491ea', 'Khoa học - Viễn tưởng');
INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('f83cd615-9494-4705-b045-2ecf5e66b21c', 'Cổ điển');
INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('f5590125-f418-4260-8d40-d92072f6aec5', 'Tội phạm');
INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('306f4ed5-56c7-4f3e-846e-16c972a486ac', 'Tôn giáo');
INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('14bb0412-1533-409c-9c0a-f6adef9bca1d', 'Triết học');
INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('78787ca6-d30d-49c8-9ffe-6c4858e308d1', 'LGBT');
INSERT INTO public."Categories" ("CategoryID", "Name") VALUES ('cecfd93b-d182-4419-bf0f-0e8ef49e41a5', 'Fantasy');


--
-- Data for Name: BookCategories; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('b43095e0-ae4e-45a9-9f23-bb6cb00d1d72', '61deab73-2c48-4d74-ac06-4048968fdae8');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('79444caa-c96b-477d-ae58-1296c74816e2', '58d9e986-2a8e-43fc-ae2a-2717261f0b4f');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('537e2501-5a08-42cf-9054-a807e66bbee7', 'cecfd93b-d182-4419-bf0f-0e8ef49e41a5');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('5cfc6059-c51d-4a82-906c-286d522a76e8', '14bb0412-1533-409c-9c0a-f6adef9bca1d');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('5cfc6059-c51d-4a82-906c-286d522a76e8', '58d9e986-2a8e-43fc-ae2a-2717261f0b4f');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('5cfc6059-c51d-4a82-906c-286d522a76e8', 'f83cd615-9494-4705-b045-2ecf5e66b21c');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('156b81f7-f2cf-4379-8259-8ab0b5062152', '14bb0412-1533-409c-9c0a-f6adef9bca1d');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('252b46eb-3cb6-4357-b52e-221cd497bcf2', '306f4ed5-56c7-4f3e-846e-16c972a486ac');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('252b46eb-3cb6-4357-b52e-221cd497bcf2', '70e055a0-9ac2-430c-9a7c-26d3ed5f0c7c');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('252b46eb-3cb6-4357-b52e-221cd497bcf2', '3e259edc-bc3e-467b-b5cb-41524e8788b1');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('480915b1-1ff0-4c62-9b72-09933cca4cb8', '3e259edc-bc3e-467b-b5cb-41524e8788b1');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('9c9d3972-879b-448c-ad03-0ae6cfb3cae7', '3e259edc-bc3e-467b-b5cb-41524e8788b1');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('9c9d3972-879b-448c-ad03-0ae6cfb3cae7', 'a1253883-7c6b-49d0-ae68-f017bacce089');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('0c1afb02-3f75-4ba1-8956-e4095eeaa748', '3e259edc-bc3e-467b-b5cb-41524e8788b1');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('8d0d6039-b86b-49a4-b604-8289d67d1cc0', '3e259edc-bc3e-467b-b5cb-41524e8788b1');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('879377b9-56b8-4acd-a061-d94af6b193d0', '3e259edc-bc3e-467b-b5cb-41524e8788b1');


--
-- Data for Name: BookCopies; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('2ab657e3-fa5f-4871-bf58-6ad18ae67fb1', '94c6c4a1-e0d9-45d3-aa99-aaa1ebae54f6', 90, 'Gáy hơi gập nhẹ.', 45000.00, 'AVAILABLE', '2026-12-03 01:24:37.377');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('b0856ea0-3a76-44f1-8c61-cd937988d932', '794d9327-52f6-4979-82ac-7f9061947ab4', 90, NULL, 50000.00, 'SOLD', '2026-11-11 14:37:24.482');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('33ee24a2-5ca5-4304-b7a0-db8e0d2b1df7', '27103357-b2d0-4cfd-8888-acc9c45d5212', 50, 'cong góc, bị ố', 50000.00, 'AVAILABLE', '2026-11-23 14:35:47.291');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('696edd9d-c88d-49ba-b30e-b7cf322a6354', '0c1afb02-3f75-4ba1-8956-e4095eeaa748', 95, NULL, 100000.00, 'AVAILABLE', '2026-11-23 16:53:03.027');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('086610c8-e382-4e76-8813-238c2e6c2138', '9c9d3972-879b-448c-ad03-0ae6cfb3cae7', 90, NULL, 70000.00, 'AVAILABLE', '2026-11-23 14:34:45.655');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('0b39afb4-01dc-49fb-9c89-f8dba621aa28', '156b81f7-f2cf-4379-8259-8ab0b5062152', 80, NULL, 60000.00, 'SOLD', '2026-11-10 08:34:02.951');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('23767ef4-b375-4acf-964b-0a199779fb61', 'b43095e0-ae4e-45a9-9f23-bb6cb00d1d72', 60, 'rách nhẹ ở bìa', 50000.00, 'AVAILABLE', '2026-11-23 16:53:03.027');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d1edce56-4a14-40ff-9b89-4167af729657', '794d9327-52f6-4979-82ac-7f9061947ab4', 70, NULL, 40000.00, 'SOLD', '2026-11-11 14:37:24.482');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('81cec501-0e07-4f2c-a3f4-562c6b6aaaff', '794d9327-52f6-4979-82ac-7f9061947ab4', 80, NULL, 45000.00, 'SOLD', '2026-11-11 14:37:24.482');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('c942ecb9-392b-4897-b788-ff0d298d32d3', '0c1afb02-3f75-4ba1-8956-e4095eeaa748', 80, 'Cong góc.', 75000.00, 'AVAILABLE', '2026-12-03 13:19:57.84');


--
-- Data for Name: CartBookCopies; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."CartBookCopies" ("UserID", "CopyID") VALUES ('3c66779b-232b-452e-88ae-5c022e93f615', 'd1edce56-4a14-40ff-9b89-4167af729657');
INSERT INTO public."CartBookCopies" ("UserID", "CopyID") VALUES ('6226d42e-bc15-43d7-adba-e22480d14727', '696edd9d-c88d-49ba-b30e-b7cf322a6354');


--
-- Data for Name: Orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Orders" ("OrderID", "UserID", "OrderCode", "Status", "TotalAmount", "Date", "Time") VALUES ('baef9678-c116-463f-a4e1-9f903fcc55e9', '3c66779b-232b-452e-88ae-5c022e93f615', '', 'PENDING', 0.00, '2026-11-11', '14:40:43.919');
INSERT INTO public."Orders" ("OrderID", "UserID", "OrderCode", "Status", "TotalAmount", "Date", "Time") VALUES ('324926d1-7c31-45bb-bdfe-54de464ef692', 'e90851a4-1b00-4cab-9c66-37f59e75afd9', 'TH762913', 'COMPLETED', 80000.00, '2026-11-23', '23:19:49.381');
INSERT INTO public."Orders" ("OrderID", "UserID", "OrderCode", "Status", "TotalAmount", "Date", "Time") VALUES ('43656fc7-eadc-4810-a67d-00d0d0214d83', 'e90851a4-1b00-4cab-9c66-37f59e75afd9', 'TH387841', 'CANCELLED', 70000.00, '2026-11-23', '23:24:36.401');
INSERT INTO public."Orders" ("OrderID", "UserID", "OrderCode", "Status", "TotalAmount", "Date", "Time") VALUES ('354edf0a-1456-4ebb-bf70-c0665044207a', 'e90851a4-1b00-4cab-9c66-37f59e75afd9', 'TH464867', 'COMPLETED', 60000.00, '2026-11-23', '00:31:11.09');
INSERT INTO public."Orders" ("OrderID", "UserID", "OrderCode", "Status", "TotalAmount", "Date", "Time") VALUES ('22a4d5fc-1377-44da-af78-7541591915ee', '1e603e8b-4f51-4771-b347-903aa76a4cc3', 'TH642379', 'PENDING', 63000.00, '2026-12-03', '08:14:10.259');


--
-- Data for Name: Delivery; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Delivery" ("DeliveryID", "OrderID", "RecipientName", "RecipientPhone", "RecipientAddress", "DeliveryNote", "ShippingFee", "TrackingCode", "ShippingStatus", "HandedOverAt", "DeliveredAt") VALUES ('c367123c-6caa-45c6-8573-a7e7e49218db', 'baef9678-c116-463f-a4e1-9f903fcc55e9', '', '', '', NULL, 0.00, NULL, 'PENDING', NULL, NULL);
INSERT INTO public."Delivery" ("DeliveryID", "OrderID", "RecipientName", "RecipientPhone", "RecipientAddress", "DeliveryNote", "ShippingFee", "TrackingCode", "ShippingStatus", "HandedOverAt", "DeliveredAt") VALUES ('21aef854-115f-468c-9b78-aa31119a3e33', '324926d1-7c31-45bb-bdfe-54de464ef692', 'Nguyễn Văn A', '0901234567', '268 Lý Thường Kiệt, Phường 14, Quận 10, TP.HCM', 'Giao giờ hành chính', 20000.00, NULL, 'DELIVERED', NULL, '2026-11-23 23:20:35.865');
INSERT INTO public."Delivery" ("DeliveryID", "OrderID", "RecipientName", "RecipientPhone", "RecipientAddress", "DeliveryNote", "ShippingFee", "TrackingCode", "ShippingStatus", "HandedOverAt", "DeliveredAt") VALUES ('3cc1c87d-b15a-4c22-9f06-1f74e70f3d39', '43656fc7-eadc-4810-a67d-00d0d0214d83', 'Nguyễn Văn A', '0901234567', '123 Nguyễn Huệ, Phường Bến Nghé, Quận 1, TP.HCM', 'Test tạo đơn để hủy', 20000.00, NULL, 'PENDING', NULL, NULL);
INSERT INTO public."Delivery" ("DeliveryID", "OrderID", "RecipientName", "RecipientPhone", "RecipientAddress", "DeliveryNote", "ShippingFee", "TrackingCode", "ShippingStatus", "HandedOverAt", "DeliveredAt") VALUES ('327996ce-7c43-4d65-b221-e7fda77608ee', '354edf0a-1456-4ebb-bf70-c0665044207a', 'Nguyễn Văn A', '0901234567', '123 Nguyễn Huệ, Phường Bến Nghé, Quận 1, TP.HCM', 'Test tạo đơn để hủy', 20000.00, NULL, 'DELIVERED', NULL, '2026-11-24 00:31:18.495');
INSERT INTO public."Delivery" ("DeliveryID", "OrderID", "RecipientName", "RecipientPhone", "RecipientAddress", "DeliveryNote", "ShippingFee", "TrackingCode", "ShippingStatus", "HandedOverAt", "DeliveredAt") VALUES ('81785dfa-f5e7-43b4-b04b-a30d55e55ae4', '22a4d5fc-1377-44da-af78-7541591915ee', 'TRÂM ANH', '0123456789', 'abcd, Phường An Bình, TPHCM', NULL, 18000.00, NULL, 'PENDING', NULL, NULL);


--
-- Data for Name: ImagesBlogPosts; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: ImagesBookCopies; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."ImagesBookCopies" ("CopyID", "ImageUrl") VALUES ('c942ecb9-392b-4897-b788-ff0d298d32d3', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQgP4EqpbzuE20YWptgqlaZ13TvNuTqh6zhcTXG3_6og&s=10');
INSERT INTO public."ImagesBookCopies" ("CopyID", "ImageUrl") VALUES ('c942ecb9-392b-4897-b788-ff0d298d32d3', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQxOjEurtzo34x_5LoE9a2dCAqHER-k2RXa89GdwVZ9IQ&s=10');
INSERT INTO public."ImagesBookCopies" ("CopyID", "ImageUrl") VALUES ('696edd9d-c88d-49ba-b30e-b7cf322a6354', 'https://file.hstatic.net/200000692705/file/screenshot_2025-04-12_194045_grande.png');


--
-- Data for Name: Likes; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('3c66779b-232b-452e-88ae-5c022e93f615', '0a87677f-3fda-4007-a555-406e8bfe7c17');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('e90851a4-1b00-4cab-9c66-37f59e75afd9', 'af7288b2-4729-4beb-b73d-ec08e49ecbaf');


--
-- Data for Name: OrderBookCopies; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."OrderBookCopies" ("OrderID", "CopyID", "PriceAtOrder") VALUES ('324926d1-7c31-45bb-bdfe-54de464ef692', '0b39afb4-01dc-49fb-9c89-f8dba621aa28', 60000.00);
INSERT INTO public."OrderBookCopies" ("OrderID", "CopyID", "PriceAtOrder") VALUES ('43656fc7-eadc-4810-a67d-00d0d0214d83', '23767ef4-b375-4acf-964b-0a199779fb61', 50000.00);
INSERT INTO public."OrderBookCopies" ("OrderID", "CopyID", "PriceAtOrder") VALUES ('354edf0a-1456-4ebb-bf70-c0665044207a', 'd1edce56-4a14-40ff-9b89-4167af729657', 40000.00);
INSERT INTO public."OrderBookCopies" ("OrderID", "CopyID", "PriceAtOrder") VALUES ('22a4d5fc-1377-44da-af78-7541591915ee', '81cec501-0e07-4f2c-a3f4-562c6b6aaaff', 45000.00);


--
-- Data for Name: Services; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Services" ("ServiceID", "Name", "Price", "IsActive") VALUES ('3fac9f98-88c0-4103-9781-760413f55038', 'Bọc sách plastic', 5000.00, true);
INSERT INTO public."Services" ("ServiceID", "Name", "Price", "IsActive") VALUES ('fcc5acc9-74a6-41cf-b5f8-c6ac36f48778', 'Gói quà nghệ thuật', 15000.00, true);
INSERT INTO public."Services" ("ServiceID", "Name", "Price", "IsActive") VALUES ('620375f9-d9b6-4999-8af2-f24b17cb0372', 'Tặng kèm Bookmark Thư Hải', 2000.00, true);
INSERT INTO public."Services" ("ServiceID", "Name", "Price", "IsActive") VALUES ('4c016207-0a17-4b5e-9ca9-427e214f1947', 'Bọc sách plastic', 5000.00, true);
INSERT INTO public."Services" ("ServiceID", "Name", "Price", "IsActive") VALUES ('1105b32e-cc3a-4569-8d27-cb15f93bb339', 'Gói quà nghệ thuật', 15000.00, true);
INSERT INTO public."Services" ("ServiceID", "Name", "Price", "IsActive") VALUES ('69f48c69-00d2-4e4a-aa52-8ec4f5bc710c', 'Tặng kèm Bookmark Thư Hải', 2000.00, true);


--
-- Data for Name: OrderCopyServices; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."OrderCopyServices" ("OrderID", "CopyID", "ServiceID", "PriceAtOrderService", "Message") VALUES ('baef9678-c116-463f-a4e1-9f903fcc55e9', 'b0856ea0-3a76-44f1-8c61-cd937988d932', '4c016207-0a17-4b5e-9ca9-427e214f1947', 0.00, NULL);


--
-- Data for Name: OrderStatusHistory; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('51af1db3-fbaa-4a1c-ba35-d64a00275941', '324926d1-7c31-45bb-bdfe-54de464ef692', '2026-11-23 23:19:49.381', 'PENDING', 'Đơn hàng vừa được tạo');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('f1b5a7c0-7674-4f8f-93dd-6c3189ea7476', '324926d1-7c31-45bb-bdfe-54de464ef692', '2026-11-23 23:20:35.938', 'DELIVERED', 'Shipper đã giao hàng thành công cho khách');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('261a90e1-5da3-489f-803e-28de0abea22a', '43656fc7-eadc-4810-a67d-00d0d0214d83', '2026-11-23 23:24:36.401', 'PENDING', 'Đơn hàng vừa được tạo');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('adfdb946-a16e-4cc0-a9f5-f7b2906fcfe2', '43656fc7-eadc-4810-a67d-00d0d0214d83', '2026-11-23 23:25:17.071', 'CANCELLED', 'Người mua chủ động hủy đơn hàng');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('966d20a5-b7b2-489c-bdcd-6e5f89d4a7c3', '354edf0a-1456-4ebb-bf70-c0665044207a', '2026-11-24 00:31:11.09', 'PENDING', 'Đơn hàng vừa được tạo');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('464e4a28-6429-41be-abec-8749e628e736', '354edf0a-1456-4ebb-bf70-c0665044207a', '2026-11-24 00:31:18.499', 'DELIVERED', 'Shipper đã giao hàng thành công cho khách');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('ef168fd4-5d11-412e-89ea-8579611c2571', '22a4d5fc-1377-44da-af78-7541591915ee', '2026-12-03 08:14:10.259', 'PENDING', 'Đơn hàng vừa được tạo');


--
-- Data for Name: Payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Payments" ("PayID", "OrderID", "Method", "PaymentStatus", "Amount", "ConfirmedAt") VALUES ('611755f6-df0a-4813-8693-ad6526917dfa', '324926d1-7c31-45bb-bdfe-54de464ef692', 'COD', 'PENDING', 80000.00, NULL);
INSERT INTO public."Payments" ("PayID", "OrderID", "Method", "PaymentStatus", "Amount", "ConfirmedAt") VALUES ('64b61616-4966-40aa-b5ac-44a20ae523ce', '43656fc7-eadc-4810-a67d-00d0d0214d83', 'BANK_TRANSFER', 'PENDING', 70000.00, NULL);
INSERT INTO public."Payments" ("PayID", "OrderID", "Method", "PaymentStatus", "Amount", "ConfirmedAt") VALUES ('a6d4c0e3-d960-4848-ac8a-c8c1498eabed', '354edf0a-1456-4ebb-bf70-c0665044207a', 'BANK_TRANSFER', 'PENDING', 60000.00, NULL);
INSERT INTO public."Payments" ("PayID", "OrderID", "Method", "PaymentStatus", "Amount", "ConfirmedAt") VALUES ('d8e82ee6-edc8-42f3-a933-1f3d905f1ad3', '22a4d5fc-1377-44da-af78-7541591915ee', 'BANK_TRANSFER', 'PENDING', 63000.00, NULL);


--
-- Data for Name: Reviews; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."Reviews" ("ReviewsID", "UserID", "BookID", "Rating", "Comment", "CreatedAt", "UpdatedAt", "CopyID") VALUES ('2f0dba71-1c09-4f0d-90ca-9aa15abb07cc', 'e90851a4-1b00-4cab-9c66-37f59e75afd9', '27103357-b2d0-4cfd-8888-acc9c45d5212', 5, '', '2026-11-24 00:25:33.964', '2026-11-24 00:29:39.717', '33ee24a2-5ca5-4304-b7a0-db8e0d2b1df7');


--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) VALUES ('08fd88b0-48ab-473e-bac7-6adec4514861', 'ef54313f6385bf521fa26a7905b2f198f3c9f8827e03db103807c7ffc5e2bfed', '2026-12-03 08:20:04.526108+07', '20261109113325_init_db', NULL, NULL, '2026-12-03 08:20:03.932888+07', 1);


--
-- PostgreSQL database dump complete
--

\unrestrict l1gtR9gSXBtm0SdmVQ1RDyaCBFrZiUiiA31VIDatHBKJvgOkEthhuTvb4pfafkd

