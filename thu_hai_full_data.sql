--
-- PostgreSQL database dump
--

\restrict rmSkhCaa0t2tKNwYJLKaiIzHnMyfWc9httB3cbfvgfLn7PMYqkoabX8rSYivsNd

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

SET SESSION AUTHORIZATION DEFAULT;

ALTER TABLE public."Users" DISABLE TRIGGER ALL;

INSERT INTO public."Users" ("UserID", "Username", "FirstName", "LastName", "Email", "Phone", "PasswordHash", "Avatar", "Role", "Status", "CreatedAt", "ResetCode", "ResetCodeExpiresAt") VALUES ('6226d42e-bc15-43d7-adba-e22480d14727', 'user', 'Quản trị', 'Hệ thống', 'user@thuhai.vn', '0901234567', '$2b$10$9jcWr.78N2nrOxsuPh1.1.jEng1Vu5dJP3X3jkJAoq7beedb23QTa', NULL, 'USER', 'ACTIVE', '2026-12-03 01:24:37.348', NULL, NULL);
INSERT INTO public."Users" ("UserID", "Username", "FirstName", "LastName", "Email", "Phone", "PasswordHash", "Avatar", "Role", "Status", "CreatedAt", "ResetCode", "ResetCodeExpiresAt") VALUES ('3c66779b-232b-452e-88ae-5c022e93f615', 'testuser_101', 'Văn B', 'Trần', 'testuser101@example.com', '0909123456', '$2b$10$203AhRt3d01hM.FLAGZJpepD1nPN07sgA6l3sHzZz5ACHMWUtnvV2', NULL, 'USER', 'ACTIVE', '2026-11-10 08:07:32.862', NULL, NULL);
INSERT INTO public."Users" ("UserID", "Username", "FirstName", "LastName", "Email", "Phone", "PasswordHash", "Avatar", "Role", "Status", "CreatedAt", "ResetCode", "ResetCodeExpiresAt") VALUES ('d0438ba9-beb7-490f-8e0f-0938664b1c5d', 'testuser_102', 'Văn B', 'Trần', 'testuser102@example.com', '0909123457', '$2b$10$EIvovrojEyK.2kGN2od5Dea.nC8tE8MkWMs7qd3GZ6tkbpSLN7/o.', NULL, 'USER', 'ACTIVE', '2026-11-23 07:29:20.737', NULL, NULL);
INSERT INTO public."Users" ("UserID", "Username", "FirstName", "LastName", "Email", "Phone", "PasswordHash", "Avatar", "Role", "Status", "CreatedAt", "ResetCode", "ResetCodeExpiresAt") VALUES ('e90851a4-1b00-4cab-9c66-37f59e75afd9', 'nguyenvanabc', 'Văn A (Updated)', 'Nguyễn', 'nguyenvanabc@gmail.com', '0909888777', '$2b$10$3kdjWRljE3fcWC0.DsSxEeU43Ev31WV5tDVt2Wic5bSmHzT.HARgK', NULL, 'USER', 'ACTIVE', '2026-11-23 20:18:40.5', NULL, NULL);
INSERT INTO public."Users" ("UserID", "Username", "FirstName", "LastName", "Email", "Phone", "PasswordHash", "Avatar", "Role", "Status", "CreatedAt", "ResetCode", "ResetCodeExpiresAt") VALUES ('1e603e8b-4f51-4771-b347-903aa76a4cc3', 'tramanh123', 'ANH', 'TRÂM', 'anh.huynhtram1612@hcmut.edu.vn', '0123456788', '$2b$10$b7cpc11.gUKRrHHaeKrj2eUpskJ4RWGJW3KDt7XZ3TvN9Pa2gm6OC', NULL, 'USER', 'ACTIVE', '2026-12-03 01:33:02.157', '264209', '2026-12-03 18:01:31.435');
INSERT INTO public."Users" ("UserID", "Username", "FirstName", "LastName", "Email", "Phone", "PasswordHash", "Avatar", "Role", "Status", "CreatedAt", "ResetCode", "ResetCodeExpiresAt") VALUES ('8d02a84e-6d54-4791-b269-179c2f99899d', 'tranh1612', 'Trâm Anh', 'Huỳnh Ngọc', 'abc123@gmail.com', '0123456777', 'abcd', NULL, 'USER', 'ACTIVE', '2026-12-04 13:47:26.153', NULL, NULL);
INSERT INTO public."Users" ("UserID", "Username", "FirstName", "LastName", "Email", "Phone", "PasswordHash", "Avatar", "Role", "Status", "CreatedAt", "ResetCode", "ResetCodeExpiresAt") VALUES ('8aace06a-fa7b-4812-b564-ab0bab2e580b', 'abcde', 'D', 'Vũ', 'abcde@gmail.com', '0123456799', 'abcd', NULL, 'USER', 'ACTIVE', '2026-12-04 15:48:51.254', NULL, NULL);
INSERT INTO public."Users" ("UserID", "Username", "FirstName", "LastName", "Email", "Phone", "PasswordHash", "Avatar", "Role", "Status", "CreatedAt", "ResetCode", "ResetCodeExpiresAt") VALUES ('19187589-9cf0-4eeb-83b8-6e4625dd4c68', 'abcdtest', 'C', 'Lê', 'abcd@gmail.com', '0123456888', 'abcd', NULL, 'USER', 'ACTIVE', '2026-12-04 15:47:55.988', NULL, NULL);


ALTER TABLE public."Users" ENABLE TRIGGER ALL;

--
-- Data for Name: AddressesCustomer; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."AddressesCustomer" DISABLE TRIGGER ALL;

INSERT INTO public."AddressesCustomer" ("UserID", "Address") VALUES ('e90851a4-1b00-4cab-9c66-37f59e75afd9', '268 Lý Thường Kiệt, Phường 14, Quận 10, TP.HCM');


ALTER TABLE public."AddressesCustomer" ENABLE TRIGGER ALL;

--
-- Data for Name: Authors; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."Authors" DISABLE TRIGGER ALL;

INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('e5ad42bd-3cb9-4b2a-bf5e-569cab4d9fc2', 'Agatha Christie');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('da415931-0294-4543-bf6a-d4a05fda41c0', 'Paulo Coelho');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('f1269040-9b5e-44c8-b81c-a5c56dedb438', 'Dan Brown');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('5969712f-9be8-44cc-868b-2cef5aa7c06a', 'Higashino Keigo');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('1474af1e-a33d-4362-b224-62c651da9405', 'Umberto Eco');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('085ed28d-fec8-4db1-bbb0-b6dbad347318', 'Fyodor Dostoevsky');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('cf21e8d1-b6d3-4596-b4c8-aee33683cd19', 'Jeffrey Archer');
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
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('a3000001-0000-4000-8000-000000000001', 'Sơn Nam');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('a4000001-0000-4000-8000-000000000001', 'Trung Sỹ');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('a4000001-0000-4000-8000-000000000002', 'Tú Ngô');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('a4000001-0000-4000-8000-000000000003', 'Vương Hồng Sển');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('a4000001-0000-4000-8000-000000000004', 'Phan Văn Trường');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('a5000001-0000-4000-8000-000000000001', 'Nguyễn Ngọc Tư');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('a5000001-0000-4000-8000-000000000002', 'Thất Vi');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('a5000001-0000-4000-8000-000000000003', 'Hàm Yên');
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES ('d1968a1b-e2fa-495d-9907-2f4c67d1cc0b', 'Ngô Thừa Ân');


ALTER TABLE public."Authors" ENABLE TRIGGER ALL;

--
-- Data for Name: Publishers; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."Publishers" DISABLE TRIGGER ALL;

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
INSERT INTO public."Publishers" ("PublisherID", "Name") VALUES ('b5000001-0000-4000-8000-000000000001', 'NXB Thanh Niên');


ALTER TABLE public."Publishers" ENABLE TRIGGER ALL;

--
-- Data for Name: Books; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."Books" DISABLE TRIGGER ALL;

INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('5cfc6059-c51d-4a82-906c-286d522a76e8', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Nhà Giả Kim', 'Thanh thiếu niên', '"Nhà Giả Kim" không đơn thuần là một cuốn tiểu thuyết, mà là bản đồ dẫn lối đến giấc mơ, khao khát và định mệnh của mỗi con người. Câu chuyện về chàng trai chăn cừu Santiago không chỉ mang đến những cuộc phiêu lưu hấp dẫn, mà còn mở ra nhiều tầng triết lý sâu sắc về cuộc sống.', 'https://upload.wikimedia.org/wikipedia/vi/9/9c/Nh%C3%A0_gi%E1%BA%A3_kim_%28s%C3%A1ch%29.jpg?utm_source=vi.wikipedia.org&utm_campaign=index&utm_content=original', 'AVAILABLE', false, '2026-11-10 22:16:34.016');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('794d9327-52f6-4979-82ac-7f9061947ab4', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Dracula', 'Thanh thiếu niên', '"Dracula" là một cuốn tiểu thuyết kinh dị gothic năm 1897 của tác giả người Ireland Bram Stoker, nổi tiếng với nhân vật ma cà rồng bá tước Dracula. Cuốn tiểu thuyết kể về hành trình từ Transylva-nia đến Anh để săn lùng những con mồi mới và gieo rắc lời nguyền của Dracula và cuộc chiến giữa hắn và nhóm giáo sư Abraham Van Helsing. Cuốn tiểu thuyết đề cao vai trò của phụ nữ trong văn hoá Victoria, chủ nghĩa thực dân và chủ nghĩa hậu thực dân. Mặc dù không sáng tạo ra ma cà rồng, nhưng tác phẩm của Stoker đã định ra hình thức hiện đại của nó và tạo ra nhiều diễn giải được áp dụng trong sân khấu, phim ảnh và truyền hình sau này.  ', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQFa8n2bd-znOxUO_08rMnCI3PQcXJKMktP1q2X8q5ZFmZxcojFOE3whvg4&s=10', 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('94c6c4a1-e0d9-45d3-aa99-aaa1ebae54f6', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Cho Tôi Xin Một Vé Đi Tuổi Thơ', 'Thiếu nhi', 'Tác phẩm nổi tiếng của Nguyễn Nhật Ánh.', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_full_22142021_051437.jpg', 'AVAILABLE', false, '2026-12-03 01:24:37.371');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('156b81f7-f2cf-4379-8259-8ab0b5062152', '8878e85a-5804-4e40-a492-3f18ba463a65', 'Harry Potter và Môn Độc chất học', 'Thiếu nhi', NULL, NULL, 'AVAILABLE', true, '2026-11-10 08:22:58.934');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('8d0d6039-b86b-49a4-b604-8289d67d1cc0', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Vụ ám sát ông Roger Ackroyd', 'Thanh thiếu niên', 'Ở làng King’s Abbot, vụ tự sát của bà góa Ferrars làm dấy lên đồn đoán rằng bà đã giết chồng, bị tống tiền và có quan hệ mờ ám với ông Roger Ackroyd, một người giàu có trong làng. Tối hôm sau, ông Ackroyd bị giết trong phòng làm việc trước khi phát hiện được ai là kẻ tống tiền người đàn bà góa. Thám tử lừng danh Hercule Poirot ra tay phá án, với sự trợ giúp của bác sĩ James Sheppard.  Xuất bản lần đầu năm 1926, Vụ ám sát ông Roger Ackroyd nhanh chóng trở thành hiện tượng xuất bản và sau này được coi là tác phẩm kinh điển của dòng văn học trinh thám phổ thông, mở ra một kỷ nguyên mới cho văn chương thể loại này.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQG4lq5zkczkzzwSyrJ4W79yguVM8Yisy_Xbajdju8HVOfxzYe9a_5rsUQ&s=10', 'AVAILABLE', false, '2026-11-23 14:49:52.318');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('7a1d8137-632c-434b-9f4f-fcdec1a20004', '396ceaa0-e83a-4cbf-9f36-6225e2262533', 'Không Gia Đình', 'Thiếu nhi', NULL, 'https://cdn1.fahasa.com/media/catalog/product/z/5/z5767334826845_2e61b754a821ac7fd232d2553b051dd2_1.jpg', 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('877746e8-bb26-4790-9fcf-99ebc2a063e0', '396ceaa0-e83a-4cbf-9f36-6225e2262533', 'Hoàng Tử Bé', 'Thiếu nhi', NULL, 'https://bizweb.dktcdn.net/100/576/749/products/hoang-tu-be-tb-2022-f0f2f9b813c246c4878e7e685f683d50-5b46a794d64c4996a6695f6e9e8d3213-4971eb5e-0c97-4088-8bb7-16f2151a22d6.jpg?v=1775549489320', 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('b4771055-0835-4859-b106-1ad27d90383a', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Tôi Là Beto', 'Thiếu nhi', NULL, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS7CnrUx5iVTWjLtrtJKnBnveVjk53XC5yN-J6QVeNGrrfK-FR2fkdrRPix&s=10', 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('bc0e7697-0799-42c5-9fbc-df3d7c1138a9', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Đồi Gió Hú', 'Thanh thiếu niên', NULL, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHBXa7uFAoekVDLrmSQ6DgxayFhmwjPMa40U1eLeesaTwYSHc9tkO_wi8&s=10', 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('537e2501-5a08-42cf-9054-a807e66bbee7', '396ceaa0-e83a-4cbf-9f36-6225e2262533', 'Tây Du Ký', 'Thiếu nhi', 'Tây du ký là do chuyện một đồ đệ Phật giáo đi lấy kinh phát triển, biến diễn ra mà có. Trong quá trình phát triển ở dân gian, đặc biệt là sau khi đã qua tay Ngô Thừa Ân gọt giũa lại, câu chuyện đi lấy kinh đã từ một truyện ký của tín đồ tôn giáo biến thành một pho anh hùng truyền kỳ thần thoại.  “Cái được tả trong Tây du ký là một thế giới thần thoại kỳ diệu. Tây du ký mở rộng hết kho tưởng tượng phong phú không gì sánh được, có đầy đủ tình tiết truyện đưa người ta vào cảnh thắng thú vị: đời sống vui vẻ, tự do tự tại của bầy khỉ ở núi Hoa Quả, việc đại náo thiên cung, địa phủ và long cung, bảy mươi hai phép biến hóa, tám mươi mốt nạn trên đường; cho đến chỗ chiến trường tung đá bay cát, sự thần quái đi mây về gió, cuộc chiến đấu thần diệu kỳ dị... Tất cả những cái ấy đã đưa người ta tiến vào một thế giới ảo tưởng thần diệu”. - Nhà xuất bản Nhân dân Văn học Bắc Kinh (Trung Quốc)', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTc1Hg_sCzrUeUgKzOgR16kndOAsANa9CMu29BRstAVRTu9MbQN0hv-bU8Q&s=10', 'AVAILABLE', false, '2026-11-10 09:11:31.119');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('5c5b3574-d8c6-4ab4-9695-4912a7b07f47', '10447b9d-5b29-436e-81db-89ee323894a1', 'Cuộc Đời Của Pi', 'Thanh thiếu niên', '"Mọi việc ở đời có bao giờ diễn ra như ta vẫn tưởng, nhưng biết làm sao. Cuộc đời đem cho ta cái gì thì ta phải nhận cái đó và chỉ còn cách làm cho chúng tốt đẹp nhất mà thôi."  Cuộc đời của Pi mở đầu với lời chào ấn tượng của tác giả, Yan Martel và hành trình tưởng như bế tắc khi ông mò mẫm đi tìm một câu chuyện cho sự nghiệp của mình. Lời chào ngắn ngủi ấy giúp người đọc hình dung được hoàn cảnh ra đời của cuốn sách và chẳng cần thắc mắc gì nhiều đến bối cảnh của câu chuyện. Và như thế, một Ấn Độ từ những năm 60, 70 của thế kỷ trước sống dậy cùng Pi, cùng vườn thú Poddicherry và cùng những ngày thơ ấu rối rắm và kỳ lạ.  Piscine Molitor Patel, hay bị gọi nhầm thành Pissing cho đến khi cậu tự đặt cho mình biệt danh Pi - con số 3,14 huyền thoại. Ngẫu nhiên thay, cái tên ấy cùng những biến cố sau này đã biến cuộc đời Pi trở thành huyền thoại. Mà ngay cả nếu không phải huyền thoại thì Pi đã là một cậu bé kỳ lạ, đứa trẻ lớn lên cùng những người bạn trong vườn thú và có niềm tin mạnh mẽ vào Thượng đế. Chắc hẳn trên thế giới này, Pi là cậu bé duy nhất theo đến ba tôn giáo: Hindu, đạo Hồi và đạo Cơ đốc. Trong con người Pi, tôn giáo cũng như dân tộc, như quốc tịch và nếu như chúng ta đều tôn thờ Thượng đế thì tại sao lại không thể tin theo nhiều đạo.  Gandhi đã dạy, mọi tín ngưỡng đều là chân lý. Tôn giáo là để giúp chúng ta giữ được nhân phẩm của mình chứ không phải để hạ nhục nó.  Sự thật đã chứng minh rằng chính niềm tin tôn giáo có phần kỳ dị trong mắt người khác ấy của Pi đã giúp cậu sống sót và tồn tại mà vẫn giữ được sự tỉnh táo, thông minh và cứng rắn sau biến cố tưởng như có thể vắt kiệt mọi sinh mạng sống.  Piscine Molitor Patel, tên thường gọi là Pi, quốc tịch Ấn Độ, là người sống sót duy nhất trong vụ đắm tàu Tsimtsum ngày 2 tháng 7 năm 1977, đã lênh đênh trên biển suốt 227 ngày với xuồng cứu hộ và một con hổ Bengal tên là Richard Parker. Nói như Ravi - anh trai của Pi, thì là "Phiêu lưu đang vẫy gọi", chỉ có điều 227 ngày phiêu lưu này cũng là 227 ngày đấu tranh và giành giật sự sống trên bề mặt mênh mông của Thái Bình Dương.  Cuộc Đời Của Pi là một cuốn sách nhỏ, không quá dày và không nổi bật với bìa sách màu xanh biển mênh mông có đàn cá làm nền cho chiếc xuồng cứu hộ. Pi và Richard Parker nằm trên hai đầu của chiếc xuồng ấy, lặng lẽ và tuyệt vọng với cái chết rình rập quanh mình.  "Lí do sự chết cứ bám riết lấy sự sống như vậy ko phải là vì nhu cầu sinh học - đó là sự ghen tị. Sự sống đẹp đến nỗi sự chết đã phải lòng nó, một mối tình tư vị đầy ghen tuông quắp chặt lấy bất cứ thứ gì nó có thể động đến."  Pi và Richard Parker tồn tại bên nhau, duy trì sự sống cho nhau và khuất phục nhau. Pi cho Richard Parker đồ ăn, thức uống để sống. Richard Parker cho Pi lý do để không buông mình tuyệt vọng nhưng cũng chẳng hề hi vọng (thật khó để giữ cho mình hy vọng sau chuỗi ngày dài cô đơn trên biển cả mờ mịt). Cứ thế, cặp đôi đồng hành lăn qua lăn lại giữa lằn ranh sống chết, quật qua quăng lại giữa bão biển và những cơn đói mặn chát... để trở về và chia ly không một lời từ biệt.  Cuộc Đời Của Pi, hay đúng hơn, là câu chuyện Pi Patel tự thuật về cuộc đời mình và Yan Martel là người ghi lại cảm xúc, hành động, khát vọng sống,... Trong câu chuyện ấy không có phép lạ, không có điều kỳ diệu, Pi chỉ có đức tin và lời cầu nguyện để giữ lại cái phần người cho chính mình.  "Khi chính cuộc sống của ta bị đe dọa, ý thức thương cảm bị cùn đi bởi một thèm khát sống đầy ích kỷ". Và, trong một phiên bản nhân hóa đáng tin hơn thì câu chuyện của Pi kỳ lạ, hoang đường, trần trụi đến tàn khốc khi mô tả bản năng của con người qua hình ảnh những con vật. Nhân hóa ấy hợp nhất Pi - một cậu bé ăn chay 16 tuổi với đức tin vào Thượng đế, cầu nguyện ba lần một ngày - với Richard Parker - một con hổ Bengal nặng 450 pound mạnh mẽ, tàn bạo và hoang dã.  Khi trang sách khép lại, những gì còn lại cho người đọc hẳn không nhiều, bởi, câu chuyện về sinh tồn trong tuyệt vọng vốn không còn xa lạ trong phim ảnh, sách báo nữa. Yan Martel đã hoàn thành trọng trách của một người kể chuyện, còn Pi - đã trưởng thành và sống hạnh phúc cùng gia đình nhỏ của mình - không còn là huyền thoại xa vời mà chỉ như một dấu ấn mờ mịt trong muôn ngàn sinh mạng đang tồn tại trên thế giới này. Đến cuối cùng, đâu là thực, đâu là ảo giác? - Chắc chẳng quan trọng nữa rồi. Pi vẫn sống cùng niềm tin đa tôn giáo, cùng triết lý kỳ lạ về con người và sự sống, cùng gia đình nhỏ bên người vợ xinh đẹp và hai đứa con - Một cái kết có hậu cho người đã mất đi tất cả trong cuộc phiêu lưu đáng sợ nhất đời mình.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTmE6s5xIsdB7ISEZP38t-cLgMMBfShy8PaJadgOPWPtg&s=10', 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('c4000001-0000-4000-8000-000000000003', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Cánh Cam Và Mùa Hè', 'Thiếu nhi', 'Câu chuyện sinh động về hành trình của Cánh Cam – chú bọ rùa nhỏ sinh ra với đôi cánh không thể bay – cùng Cóc Cớm, ve sầu Ngáo Ngơ và chị Chuồn chuồn kim vượt qua đồng cỏ bao la để tìm đến vùng trời rộng mở, mang theo thông điệp chữa lành và lòng dũng cảm.', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_15462026_024632.jpg', 'AVAILABLE', false, '2026-12-04 18:52:00');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('c5000001-0000-4000-8000-000000000003', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Cá Voi Cô Đơn 3', 'Thanh thiếu niên', 'Tập 3 trong bộ tiểu thuyết cảm động của tác giả Hàm Yên (dịch giả Nguyễn Đức Vịnh) viết tiếp câu chuyện tình yêu chữa lành giữa Lạc Tĩnh Ngữ và Chiêm Hỷ, khi cả hai cùng vượt qua mặc cảm khiếm thính để bước sang trang mới hạnh phúc trọn vẹn.', 'https://dinhtibooks.com.vn/images/products/2024/01/30/large/2d_ca-voi-co-don---tap-3_1706598526.webp', 'AVAILABLE', false, '2026-12-04 19:07:00');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('27103357-b2d0-4cfd-8888-acc9c45d5212', '10447b9d-5b29-436e-81db-89ee323894a1', 'Bí Kíp Quá Giang Vào Dải Ngân Hà', 'Thanh thiếu niên', 'Bí Kíp Quá Giang Vào Ngân Hà là tất cả những điều cần biết nếu bạn nghèo kiết xác mà lại khao khát chiêm ngưỡng các kỳ quan của vũ trụ, chỉ với chưa đầy ba mươi đô la Ngưu Lang một ngày.   Với bí kíp trong tay, một nhóm người ngoài hành tinh kỳ quặc bên cạnh, và một Trái Đất nổ tung sau lưng, Arthur đột nhiên trở thành kẻ lữ hành lạc trôi trong Vũ Trụ. Không, câu chuyện sẽ không mộng mơ hay nghiêm túc như bạn tưởng, mà quay cuồng giữa những trò khôi hài, ngẫu hứng, điên rồ. Một truyện khoa học viễn tưởng cực kỳ hài hước.', 'https://cdn1.fahasa.com/media/catalog/product/i/m/image_132965_thanh_ly.jpg', 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('c4000001-0000-4000-8000-000000000005', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Chuyện Ta Truyện Tây', 'Thanh thiếu niên', 'Tập truyện ngắn và tùy bút của GS. Phan Văn Trường kể lại những câu chuyện đời thường ở Sài Gòn và nhiều miền đất thế giới dưới góc nhìn ấm áp, hóm hỉnh, nhân hậu và tư duy hệ thống của một chuyên gia đàm phán quốc tế.', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_28252026_042546.jpg', 'AVAILABLE', false, '2026-12-04 18:54:00');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('9c9d3972-879b-448c-ad03-0ae6cfb3cae7', '10447b9d-5b29-436e-81db-89ee323894a1', 'Phía Sau Nghi Can X', 'Người lớn', NULL, 'https://cdn1.fahasa.com/media/catalog/product/p/h/phia_sau_nghi_can_x-new-01_1.jpg', 'AVAILABLE', false, '2026-11-10 22:16:34.016');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('b43095e0-ae4e-45a9-9f23-bb6cb00d1d72', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'IT', 'Người lớn', NULL, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTphU62P2geS_Of1kNpsCJzg1vqhLKAb1lBmIcP_n4CnnERI4Vy3Cds91_z&s=10', 'AVAILABLE', false, '2026-11-10 09:11:51.318');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('c4000001-0000-4000-8000-000000000002', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Mắt Biếc', 'Thanh thiếu niên', 'Tác phẩm kinh điển của nhà văn Nguyễn Nhật Ánh kể về mối tình đơn phương trong sáng, day dứt giữa Ngạn và cô bạn thanh mai trúc mã Hà Lan từ ngôi làng Đo Đo yên bình cho đến những ngã rẽ buồn vui của tuổi trưởng thành.', 'https://www.nxbtre.com.vn/Images/Book/copy_4_copy_9_nxbtre_thumb_06402022_014041.jpg', 'AVAILABLE', true, '2026-12-04 18:51:00');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('c5000001-0000-4000-8000-000000000002', 'b5000001-0000-4000-8000-000000000001', 'Gió Nam Thầm Thì', 'Thanh thiếu niên', 'Tiểu thuyết ngôn tình hiện đại của tác giả Thất Vi (dịch giả Thu Ngân): “Tôi muốn đến một nơi, ngoài âm thanh của gió và lá cây thì không còn tiếng ồn ào nào khác. Tôi muốn yêu một người, muốn yêu cô ấy, chỉ yêu cô ấy. Trái tim tôi giống như biển cả. Còn em, em là gió, là sóng, là thủy triều, là mặt trăng tròn trên biển.”', 'https://dinhtibooks.com.vn/images/products/2023/03/14/large/2d_gio-nam-tham-thi_1678768638.webp', 'AVAILABLE', false, '2026-12-04 19:06:00');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('480915b1-1ff0-4c62-9b72-09933cca4cb8', '74b0f7d6-1894-4387-a296-7b0090d58076', 'Bạch Dạ Hành', 'Người lớn', 'Kosuke, chủ một tiệm cầm đồ bị sát hại tại một ngôi nhà chưa hoàn công, một triệu yên mang theo người cũng bị cướp mất.  Sau đó một tháng, nghi can Fumiyo được cho rằng có quan hệ tình ái với nạn nhân và đã sát hại ông để cướp một triệu yên, cũng chết tại nhà riêng vì ngộ độc khí ga. Vụ án mạng ông chủ tiệm cầm đồ rơi vào bế tắc và bị bỏ xó.  Nhưng với hai đứa trẻ mười một tuổi, con trai nạn nhân và con gái nghi can, vụ án mạng năm ấy chưa bao giờ kết thúc. Sinh tồn và trưởng thành dưới bóng đen cái chết của bố mẹ, cho đến cuối đời, Ryoji vẫn luôn khao khát được một lần đi dưới ánh mặt trời, còn Yukiho cứ ra sức vẫy vùng rồi mãi mãi chìm vào đêm trắng.', 'https://www.netabooks.vn/Data/Sites/1/Product/17188/bach-da-hanh.jpg', 'AVAILABLE', false, '2026-11-10 22:16:34.016');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('879377b9-56b8-4acd-a061-d94af6b193d0', '1100cc29-75b3-4391-8974-a7e4c51d4ccd', 'Án mạng trên chuyến tàu tốc hành Phương Đông', 'Thanh thiếu niên', 'Một tên giết người trên chuyến tàu tốc hành Phương Đông được phát hiện đã bị giết chết bởi 12 nhát dao khác nhau. Phải chăng hung thủ là người ngoài hay chính 12 hành khách - vốn có mối thù với hắn - thông đồng với nhau để trả thù? Thám tử Poirot đã ra tay và vụ án dần dần được làm sáng tỏ. Kết quả thu được không chỉ đơn thuần là câu trả lời cho vấn đề hung thủ là ai, mà chính là lương tâm của con người trước ánh sáng của công lí.  “Kẻ sát nhân đang đồng hành cùng chúng ta – trên chuyến tàu này…”  Vừa quá nửa đêm, chuyến tàu tốc hành Phương Đông nổi tiếng buộc phải ngừng lại vì tuyết rơi quá dày. Vào buổi sáng, tay triệu phú Simon Ratchett được phát hiện nằm chết trong toa riêng của mình với mười hai nhát dao, cửa khoang được khóa từ bên trong. Một trong những hành khách có mặt trên chuyến tàu là thủ phạm.  Một mình giữa cơn bão tuyết cùng nhân dạng mù mờ về tên sát nhân qua lời chứng của mọi người, thám tử Hercule Poirot phải tìm ra chân tướng kẻ thủ ác giữa mười hai kẻ thù của nạn nhân, trước khi tên giết người kịp đào thoát…  “Mô tả rất thực, quyển sách khiến độc giả mê hoặc và tò mò đến trang cuối cùng.” – Times Literary Supplement', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_full_25012022_110156.jpg', 'AVAILABLE', true, '2026-11-23 14:49:52.318');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('c3f38f99-cab5-4e3b-89f6-ba3d4d3edb60', 'ceca7ae0-6dea-4bdc-8c2b-8ef4297c56f6', 'Sherlock Holmes', 'Thanh thiếu niên', NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('ddd5baa5-765e-4caf-93dc-d0d09265a42c', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Kiêu Hãnh Và Định Kiến', 'Thanh thiếu niên', 'Tiểu thuyết của Jane Austen thực sự là những câu chuyện đích thực của trái tim. Sự quyến rũ của những tiểu thuyết ấy là mạch lãng mạn chảy ngầm dưới những câu chuyện tình, là tài phân tích tâm lý cảm xúc của nhân vật nữ một cách phi thường, là khả năng khắc họa những hình ảnh lý tưởng khác nhau của các chàng trai khiến trái tim độc giả nữ mê muội, là chất hài hước thể hiện một con mắt quan sát xã hội rất sắc sảo, là kết thúc có hậu khi tất cả các nhân vật nữ sau nhiều sóng gió đều tìm được tình yêu đích thực... Có lẽ Jane Austen không chỉ quá lãng mạn mà còn quá thông minh.  Kiêu hãnh và định kiến (Pride and Prejudice) là truyện được yêu thích nhất trong số các tác phẩm của Jane Austen. Truyện kể về cuộc đối đầu giữa cô Elizabeth Bennet, con gái của một gia đình trung lưu, và anh Fitzwilliam Darcy, một chủ đất giàu có. Mặc dù họ để tâm tìm hiểu lẫn nhau, tác giả đảo ngược ý niệm thông thường về ''thưở ban đầu'': Tính kiêu hãnh về giai cấp và tài sản của mình cùng định kiến về vị thế thấp kém của gia đình Elizabeth khiến cho anh Darcy lúc đầu muốn tránh xa cô. Cùng lúc, cô Elizabeth cũng kiêu hãnh vì lòng tự trọng của mình và có định kiến với cung cách trưởng giả của Darcy, trở thành một người con gái khác xung quanh anh Darcy. Với tố chất nhạy bén, dí dỏm và cứng cỏi, Elizabeth được xem là một trong những nhân vật lôi cuốn nhất trong nền văn học Anh quốc.', 'https://cdn1.fahasa.com/media/catalog/product/k/h/khvdk1.jpg', 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('c5000001-0000-4000-8000-000000000001', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Cánh Đồng Bất Tận', 'Người lớn', 'Tập truyện ngắn nổi tiếng của nhà văn Nguyễn Ngọc Tư khắc họa sự dữ dội, khốc liệt và phận người lênh đênh nơi sông nước miền Tây Nam Bộ qua cái nhìn đầy trắc ẩn, nơi bi kịch về nỗi mất mát và sự cô đơn chạm đến tận cùng cảm xúc.', 'https://www.nxbtre.com.vn/Images/Book/copy_29_nxbtre_thumb_30122019_111202.jpg', 'AVAILABLE', true, '2026-12-04 19:05:00');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('be1be9b7-4f1a-4a90-8f4b-b89d6fc3f237', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Hai Số Phận', 'Thanh thiếu niên', NULL, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8qcVrp41Tq7y-LGwbVYaQ9kD6kVbKhN2W7gfdKpurUIQr-WEFQuqbh6GL&s=10', 'AVAILABLE', false, '2026-11-10 22:17:47.504');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('d008b8c4-2964-48e0-a678-8231ac268ab0', '10447b9d-5b29-436e-81db-89ee323894a1', 'Cứu Tinh Xứ Cát', 'Thanh thiếu niên', NULL, 'https://cdn1.fahasa.com/media/catalog/product/8/9/8935235248533.jpg', 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('0b0d4cf9-0bde-41ae-ae06-67598bdf4928', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Tên Của Đóa Hồng', 'Người lớn', 'Có lẽ, Umberto Eco muốn trao cho độc giả một cuốn sách để họ có thể thốt lên sau khi đọc xong: “Tôi đã đi cùng khắp, kiếm sự an bình, rốt cuộc chỉ tìm thấy nó khi ngồi ở một góc phòng với một quyển sách mà thôi.”   Và Tên của đóa hồng xứng đáng là một món quà như thế. Cuốn sách là một ký ức lớn, đưa thời-không lùi về khoảnh khắc mà lịch sử ngàn năm của thời Trung Cổ cô đọng lại chỉ còn 7 ngày, chân thực và huyền ảo, trong một tu viện dòng Benedict cổ xưa trên triền dãy Apennin nước Ý.    Lồng trong một cốt truyện trinh thám hấp dẫn về những tội ác khủng khiếp đầy ám ảnh diễn ra trong bóng tối nhà thờ, được dẫn dắt bằng tài kể chuyện siêu việt, trên nền cuốn tiểu thuyết lịch sử uyên bác, đồ sộ và đầy tính biểu tượng, chứa đựng những kiến thức văn hóa, triết học, nghệ thuật và tôn giáo sâu rộng, Tên của đóa hồng mở ra một mê cung vừa tráng lệ huy hoàng vừa uy nghiêm tăm tối của thời Trung Cổ xa xăm, nơi các tu sĩ học thức sống theo thời gian nghiêm ngặt của giáo luật nhà thờ, trong nhịp điệu của những chầu kinh trên nền âm nhạc Thánh ca, theo đuổi những đam mê cao quý, thánh thiện, đồng thời bị cuốn vào những mưu đồ quỷ dữ trong một thế giới đầy mâu thuẫn giữa đức tin chính thống và dị giáo, công lý và lạm quyền, sự thật và lầm lạc.  Ngay từ khi xuất bản lần đầu vào năm 1980, tiểu thuyết đầu tay của triết gia mỹ học hàn lâm, nhà bác học, nhà lý luận lừng danh thế giới Umberto Eco đã lập tức thành công vang dội, trở thành “cú sốc của tiểu thuyết đương đại”, một “siêu tiểu thuyết” được cả độc giả của văn chương bình dân lẫn bác học đón nhận nồng nhiệt khắp năm châu.  “Tác phẩm tuyệt vời của một học giả biết cách dẫn dắt câu chuyện... Kinh ngạc ... mê đắm ... siêu việt.”  - Houston Chronicle', 'https://cdn1.fahasa.com/media/flashmagazine/images/page_images/ten_cua_doa_hong_tai_ban_2024/2024_07_06_10_36_27_1-390x510.jpg', 'AVAILABLE', false, '2026-11-10 22:16:34.016');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('0c1afb02-3f75-4ba1-8956-e4095eeaa748', 'd1876544-4e0c-40dc-bb2f-b55597731f3e', 'Và Rồi Chẳng Còn Ai', 'Người lớn', '“Mười…” Mười người bị lừa ra một hòn đảo nằm trơ trọi giữa biển khơi thuộc vịnh Devon, tất cả được bố trí cho ở trong một căn nhà. Tác giả của trò bịp này là một nhân vật bí hiểm có tên “U.N.Owen”.  “Chín…” Trong bữa ăn tối, một thông điệp được thu âm sẵn vang lên lần lượt buộc tội từng người đã gây ra những tội ác bí mật. Vào cuối buổi tối hôm đó, một vị khách đã thiệt mạng.  “Tám…” Bị kẹt lại giữa muôn trùng khơi vì giông bão cùng nỗi ám ảnh về một bài vè đếm ngược, từng người, từng người một… những vị khách trên đảo bắt đầu bỏ mạng. “Bảy…” Ai trong số mười người trên đảo là kẻ giết người, và liệu ai trong số họ có thể sống sót?  “Một trong những tác phẩm gây tò mò hay nhất, xuất sắc nhất của Christie.” – Tạp chí Observer “Kiệt tác của Agatha Christie.” – Tạp chí Spectator', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_full_24582021_115846.jpg', 'AVAILABLE', false, '2026-11-23 14:49:52.318');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('252b46eb-3cb6-4357-b52e-221cd497bcf2', '180cd7ff-717b-4637-b55e-8ee7d33a67b7', 'Hỏa Ngục', 'Người lớn', 'Tác phẩm Hỏa Ngục (Inferno) của nhà văn Dan Brown là một trong những cuốn tiểu thuyết trinh thám biểu tượng nổi tiếng toàn cầu, đan xen giữa nghệ thuật Phục hưng, lịch sử trung cổ và các hiểm họa công nghệ sinh học hiện đại. Cuốn sách đưa nhân vật quen thuộc - Giáo sư Robert Langdon - vào một cuộc đua nghẹt thở để giải mã những mật mã liên quan đến kiệt tác "Thần Khúc" của thi hào Dante Alighieri.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTXglsL4p723LRMgpGjZ1K503mnEypE1O5U8Cye8OOPFEwJRXLlPFpwI1_j&s=10', 'AVAILABLE', false, '2026-11-10 22:16:34.016');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('4d1ca733-c0ca-4703-8389-c5e3d568cccf', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', '1984', 'Người lớn', NULL, NULL, 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('ecdfee97-9a0a-4dd2-92cc-bdf7634e5756', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Thị Kiến - The Shining', 'Người lớn', NULL, 'https://cdn1.fahasa.com/media/catalog/product/8/9/8935235234000.jpg', 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('c4000001-0000-4000-8000-000000000004', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Khám Lớn Sài Gòn', 'Người lớn', 'Bản thảo cuối cùng của nhà biên khảo Vương Hồng Sển hoàn tất năm 1996, là tập thuật sự ảnh tư liệu quý giá ghi lại hình ảnh bên trong Khám Lớn Sài Gòn trước khi bị tháo dỡ cùng những dòng ghi chép bất khuất của các chiến sĩ cách mạng trên vách khám.', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_01082026_020846.jpg', 'AVAILABLE', true, '2026-12-04 18:53:00');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('c4000001-0000-4000-8000-000000000001', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Nhà Cũ Trong Phố Cũ', 'Người lớn', 'Tập hợp các bài tản văn, tùy bút, hồi ký và xã luận của tác giả Trung Sỹ chia theo bốn nhóm chủ đề: ký ức tuổi thơ Hà Nội, thời thanh xuân nơi chiến trường, vẻ đẹp của đất nước và con người Việt Nam thế kỷ XXI, Hà Nội đẹp và chưa đẹp. Sợi chỉ đỏ xuyên suốt là tình yêu và nỗi nhớ mong hướng về mái nhà thân thương trên con phố cũ.', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_19462026_024602.jpg', 'AVAILABLE', true, '2026-12-04 18:50:00');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('c3000001-0000-4000-8000-000000000001', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Điệu Nghệ Ở Đời', 'Người lớn', 'Điệu nghệ ở đời là tuyển tập các truyện ngắn, biên khảo, tùy bút chưa in thành sách của nhà văn Sơn Nam, sưu tầm trên các báo Tiểu thuyết thứ năm, Nhân loại, Bách khoa, Văn; kèm phần phụ lục của tác giả Lê Minh Quốc giúp bạn đọc có cái nhìn trọn vẹn về “ông già Nam Bộ” và luân lý “ăn ở đúng điệu nghệ” đặc trưng của người miền Nam.', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_16302026_043006.jpg', 'AVAILABLE', true, '2026-12-04 18:45:00');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('a3b4c50d-c0a6-4c9b-9d41-ec81a52ea871', '10447b9d-5b29-436e-81db-89ee323894a1', 'Gọi Em Bằng Tên Anh', 'Người lớn', NULL, 'https://www.nxbtre.com.vn/Images/Book/nxbtre_full_08112017_101151.jpg', 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('d1aaedee-58d1-43eb-82fd-a83b04f6a17a', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Tội Lỗi Và Hình Phạt', 'Người lớn', NULL, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQxG8KIryZAeeygsvTkovZSWMOFcun4tk4268zsiyhg_jUO6vpuvmbjK0I&s=10', 'AVAILABLE', false, '2026-11-10 22:16:34.016');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('da5fa44b-cad7-4181-b517-8716e151464f', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Bắt Trẻ Đồng Xanh', 'Thanh thiếu niên', NULL, 'https://upload.wikimedia.org/wikipedia/vi/b/b7/B%E1%BA%AFt_tr%E1%BA%BB_%C4%91%E1%BB%93ng_xanh%28s%C3%A1ch%29.jpg?utm_source=vi.wikipedia.org&utm_campaign=index&utm_content=original', 'AVAILABLE', false, '2026-11-10 22:24:54.525');
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES ('79444caa-c96b-477d-ae58-1296c74816e2', '10447b9d-5b29-436e-81db-89ee323894a1', 'Chúa Tể Của Những Chiếc Nhẫn - Đoàn Hộ Nhẫn', 'Thanh thiếu niên', 'Kỷ Đệ Nhất, các Valar kết liễu Morgoth.  Kỷ Đệ Nhị, Tiên và Người đánh bại Sauron.  Và nay, giữa Kỷ Đệ Tam tưởng đã hòa bình, báu vật của Sauron lại ngóc đầu trong lòng núi.  Và thêm một anh chàng Hobbit bỗng thấy mình từ biệt tổ ấm yên bình, dấn vào cuộc phiêu lưu mỗi bước lại thêm xa, thêm gian nan, thêm hệ trọng. Bên cậu sát cánh Đoàn Hộ Nhẫn, Con Người cùng Phù Thủy, Tiên với Người Lùn, vượt đèo cả đầm sâu, qua rừng vàng mỏ tối, vào sinh ra tử hòng lần nữa cứu Trung Địa khỏi rơi vào tay  “Cộng đồng Anh ngữ được phân làm hai: những người đã đọc Anh chàng Hobbit cùng Chúa tể những chiếc nhẫn, và những người sẽ đọc.” - Sunday Times  “Tín đồ Thiên Chúa giáo chưa đọc hết Kinh thánh còn có thể tạm tha thứ, chứ một fan tiểu thuyết kỳ ảo mà chưa đọc cuốn phúc âm của thể loại kỳ ảo này thì không thể chấp nhận được.” - Amazon.com  “Tolkien may mắn được ban tặng tài đặt tên chính xác và con mắt quan sát diệu kỳ; kết thúc cuốn I, bạn đọc đã nắm rõ lịch sử Hobbit, người Tiên, Người Lùn cùng sông núi quê hương họ chẳng kém gì nắm rõ xứ sở tuổi thơ mình. Và nếu nhìn nhận một câu chuyện kỳ ảo là nghiêm túc, ai cũng phải thấy rằng dù bề ngoài trình bày những nhân vật và sự kiện khác xa thế giới ta đang sống, đấy vẫn là tấm gương soi hiện thực duy nhất mà ta biết: hiện thực của chúng ta.” - W. H. Auden', 'https://cdn1.fahasa.com/media/catalog/product/8/9/8935235204799.jpg', 'AVAILABLE', false, '2026-11-10 09:11:02.408');


ALTER TABLE public."Books" ENABLE TRIGGER ALL;

--
-- Data for Name: BlogPosts; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."BlogPosts" DISABLE TRIGGER ALL;

INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('a2a49f65-590c-432b-83ad-b5fb8577adf0', '156b81f7-f2cf-4379-8259-8ab0b5062152', '3c66779b-232b-452e-88ae-5c022e93f615', NULL, 'Truyện dở, đọc không hiểu gì', 'PUBLISHED', '2026-11-23 14:36:57.605', '2026-11-23 14:36:04.992');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('0a87677f-3fda-4007-a555-406e8bfe7c17', '537e2501-5a08-42cf-9054-a807e66bbee7', '3c66779b-232b-452e-88ae-5c022e93f615', NULL, 'Quá hay', 'PUBLISHED', '2026-11-11 14:39:41.003', '2026-11-23 14:37:29.066');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('af7288b2-4729-4beb-b73d-ec08e49ecbaf', '794d9327-52f6-4979-82ac-7f9061947ab4', 'e90851a4-1b00-4cab-9c66-37f59e75afd9', NULL, 'Một cuốn sách đáng suy ngẫm về hành trình trưởng thành của mỗi con người.', 'PUBLISHED', '2026-11-24 00:38:02.36', '2026-11-24 00:38:02.36');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('532b2f97-9368-4395-9ff5-01bb5dcacc04', '794d9327-52f6-4979-82ac-7f9061947ab4', 'e90851a4-1b00-4cab-9c66-37f59e75afd9', 'af7288b2-4729-4beb-b73d-ec08e49ecbaf', 'Mình cũng rất thích chương cuối của cuốn sách này!', 'PUBLISHED', '2026-11-24 00:40:37.819', '2026-11-24 00:40:37.819');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('f85f5b68-e797-4ab0-b930-b011198b756d', '794d9327-52f6-4979-82ac-7f9061947ab4', '1e603e8b-4f51-4771-b347-903aa76a4cc3', 'af7288b2-4729-4beb-b73d-ec08e49ecbaf', 'sao dracula lại là hành trình trưởng thành vậy', 'PENDING', '2026-12-03 14:11:53.45', '2026-12-03 14:11:53.45');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('2a335f0b-a575-49ad-8a2b-93f761ed0c6f', '9c9d3972-879b-448c-ad03-0ae6cfb3cae7', '1e603e8b-4f51-4771-b347-903aa76a4cc3', NULL, 'Vụ án sáng tạo, plot twist khủng.', 'PENDING', '2026-12-03 14:13:18.668', '2026-12-03 14:13:18.668');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('308fdf33-7b68-400a-8d10-b676de17a5ec', '794d9327-52f6-4979-82ac-7f9061947ab4', '1e603e8b-4f51-4771-b347-903aa76a4cc3', 'af7288b2-4729-4beb-b73d-ec08e49ecbaf', 'sao dracula lại về hành trình trưởng thành vậy', 'PUBLISHED', '2026-12-03 14:15:52.655', '2026-12-03 14:15:52.655');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('2271ecbc-3f82-4c19-bdd8-db3dab1b4304', '794d9327-52f6-4979-82ac-7f9061947ab4', '1e603e8b-4f51-4771-b347-903aa76a4cc3', '532b2f97-9368-4395-9ff5-01bb5dcacc04', 'nghe ảo vậy', 'PUBLISHED', '2026-12-03 14:16:16.411', '2026-12-03 14:16:16.411');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('91c07ec5-8ce0-4048-b2fb-d48a7e735c44', '8d0d6039-b86b-49a4-b604-8289d67d1cc0', '1e603e8b-4f51-4771-b347-903aa76a4cc3', NULL, 'Plot twist kinh điển, đọc xong sốc quá', 'PUBLISHED', '2026-12-03 14:37:22.104', '2026-12-03 14:37:22.104');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('d4eef894-cc5f-41d5-991e-54c07c64a333', '794d9327-52f6-4979-82ac-7f9061947ab4', '1e603e8b-4f51-4771-b347-903aa76a4cc3', NULL, 'TẠM ỔN', 'PUBLISHED', '2026-12-03 17:51:53.375', '2026-12-03 17:51:53.375');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('b9100001-0000-4000-8000-000000000001', '5cfc6059-c51d-4a82-906c-286d522a76e8', '19187589-9cf0-4eeb-83b8-6e4625dd4c68', NULL, 'Đọc lại Nhà Giả Kim lúc trưởng thành thấy thông điệp lắng nghe trái tim và dám đi theo hành trình của riêng mình vẫn rất chạm.', 'PUBLISHED', '2026-11-29 22:56:53.164', '2026-11-29 22:56:53.164');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('b9100001-0000-4000-8000-000000000003', 'd008b8c4-2964-48e0-a678-8231ac268ab0', '8aace06a-fa7b-4812-b564-ab0bab2e580b', NULL, 'Xây dựng thế giới sa mạc Arrakis trong Dune quá đồ sộ và chi tiết. Ai thích khoa học viễn tưởng chính trị - sinh thái đọc cuốn này rất cuốn.', 'PUBLISHED', '2026-12-01 22:56:53.164', '2026-12-01 22:56:53.164');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('b9100001-0000-4000-8000-000000000004', '877746e8-bb26-4790-9fcf-99ebc2a063e0', 'd0438ba9-beb7-490f-8e0f-0938664b1c5d', NULL, 'Mỗi lần mở Hoàng Tử Bé ra đọc lại là thấy một tầng ý nghĩa khác. Ngắn gọn, nhẹ nhàng nhưng nhiều câu khiến mình phải dừng lại chiêm nghiệm.', 'PUBLISHED', '2026-12-02 22:56:53.164', '2026-12-02 22:56:53.164');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('b9100001-0000-4000-8000-000000000005', 'ddd5baa5-765e-4caf-93dc-d0d09265a42c', 'e90851a4-1b00-4cab-9c66-37f59e75afd9', NULL, 'Hội thoại dí dỏm và cách Elizabeth với Darcy thay đổi góc nhìn về nhau làm Kiêu Hãnh Và Định Kiến đọc mượt và giải trí cực kỳ.', 'PUBLISHED', '2026-12-03 22:56:53.164', '2026-12-03 22:56:53.164');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('b9100002-0000-4000-8000-000000000001', '5cfc6059-c51d-4a82-906c-286d522a76e8', '3c66779b-232b-452e-88ae-5c022e93f615', 'b9100001-0000-4000-8000-000000000001', 'Mình cũng đọc lại cuốn này hồi năm cuối đại học, cảm giác khác hẳn lúc mới đọc.', 'PUBLISHED', '2026-11-30 02:56:53.183', '2026-11-30 02:56:53.183');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('b9100002-0000-4000-8000-000000000002', '5cfc6059-c51d-4a82-906c-286d522a76e8', '6226d42e-bc15-43d7-adba-e22480d14727', 'b9100001-0000-4000-8000-000000000001', 'Đoạn ông thợ pha lê và Santiago trò chuyện là một trong những đoạn mình nhớ nhất.', 'PUBLISHED', '2026-11-30 10:56:53.183', '2026-11-30 10:56:53.183');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('b9100002-0000-4000-8000-000000000004', 'd008b8c4-2964-48e0-a678-8231ac268ab0', '19187589-9cf0-4eeb-83b8-6e4625dd4c68', 'b9100001-0000-4000-8000-000000000003', 'Đoạn đầu hơi nhiều thuật ngữ nhưng qua khỏi phần giới thiệu là cuốn hẳn.', 'PUBLISHED', '2026-12-02 07:56:53.183', '2026-12-02 07:56:53.183');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('b9100002-0000-4000-8000-000000000005', 'd008b8c4-2964-48e0-a678-8231ac268ab0', 'e90851a4-1b00-4cab-9c66-37f59e75afd9', 'b9100001-0000-4000-8000-000000000003', 'Mình thích cách mô tả văn hóa người Fremen trên sa mạc.', 'PUBLISHED', '2026-12-02 14:56:53.183', '2026-12-02 14:56:53.183');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('b9100002-0000-4000-8000-000000000006', '877746e8-bb26-4790-9fcf-99ebc2a063e0', '8d02a84e-6d54-4791-b269-179c2f99899d', 'b9100001-0000-4000-8000-000000000004', 'Đoạn nói về "thuần hóa" và sự gắn bó luôn làm mình thấy ấm áp.', 'PUBLISHED', '2026-12-03 02:56:53.183', '2026-12-03 02:56:53.183');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('b9100002-0000-4000-8000-000000000007', 'ddd5baa5-765e-4caf-93dc-d0d09265a42c', '3c66779b-232b-452e-88ae-5c022e93f615', 'b9100001-0000-4000-8000-000000000005', 'Mấy màn đối đáp châm biếm của bà Bennet với Mr. Bennet cười không nhặt được mồm.', 'PUBLISHED', '2026-12-04 04:56:53.183', '2026-12-04 04:56:53.183');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('b9100002-0000-4000-8000-000000000008', 'ddd5baa5-765e-4caf-93dc-d0d09265a42c', 'd0438ba9-beb7-490f-8e0f-0938664b1c5d', 'b9100001-0000-4000-8000-000000000005', 'Đồng ý, đọc nhẹ nhàng mà nhân vật phát triển tâm lý rất thuyết phục.', 'PUBLISHED', '2026-12-04 12:56:53.183', '2026-12-04 12:56:53.183');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('b9100001-0000-4000-8000-000000000002', '9c9d3972-879b-448c-ad03-0ae6cfb3cae7', '8d02a84e-6d54-4791-b269-179c2f99899d', NULL, 'Tạo cảm giác ngột ngạt và lạnh gáy ngay từ những chương đầu. Một cuốn kinh điển khiến người đọc phải suy nghĩ rất lâu về ngôn ngữ và kiểm soát.', 'PUBLISHED', '2026-11-30 22:56:53.164', '2026-12-04 16:03:37.836');
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES ('b9100002-0000-4000-8000-000000000003', '9c9d3972-879b-448c-ad03-0ae6cfb3cae7', '8aace06a-fa7b-4812-b564-ab0bab2e580b', 'b9100001-0000-4000-8000-000000000002', 'Công nhận càng đọc càng thấy đáng sợ.', 'PUBLISHED', '2026-12-01 04:56:53.183', '2026-12-04 16:03:37.836');


ALTER TABLE public."BlogPosts" ENABLE TRIGGER ALL;

--
-- Data for Name: BookAuthors; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."BookAuthors" DISABLE TRIGGER ALL;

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
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('c3000001-0000-4000-8000-000000000001', 'a3000001-0000-4000-8000-000000000001');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('c4000001-0000-4000-8000-000000000001', 'a4000001-0000-4000-8000-000000000001');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('c4000001-0000-4000-8000-000000000002', '22e72343-db33-4b63-a748-a96b2b5cee81');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('c4000001-0000-4000-8000-000000000003', 'a4000001-0000-4000-8000-000000000002');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('c4000001-0000-4000-8000-000000000004', 'a4000001-0000-4000-8000-000000000003');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('c4000001-0000-4000-8000-000000000005', 'a4000001-0000-4000-8000-000000000004');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('c5000001-0000-4000-8000-000000000001', 'a5000001-0000-4000-8000-000000000001');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('c5000001-0000-4000-8000-000000000002', 'a5000001-0000-4000-8000-000000000002');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('c5000001-0000-4000-8000-000000000003', 'a5000001-0000-4000-8000-000000000003');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('94c6c4a1-e0d9-45d3-aa99-aaa1ebae54f6', '22e72343-db33-4b63-a748-a96b2b5cee81');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('da5fa44b-cad7-4181-b517-8716e151464f', 'b52a2aa9-1d0e-49f3-9ee3-85b1bf58acc1');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('7a1d8137-632c-434b-9f4f-fcdec1a20004', '72b78ab0-b656-464e-a1ea-b5b3e4445408');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('794d9327-52f6-4979-82ac-7f9061947ab4', 'e277c2fa-0d9f-4b99-bafa-a965ac6cefb4');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('877746e8-bb26-4790-9fcf-99ebc2a063e0', '4400267d-fb66-4ab7-ad31-76acdfa62366');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('bc0e7697-0799-42c5-9fbc-df3d7c1138a9', 'b133b6ae-5667-48e8-899a-70c4d13b1731');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('27103357-b2d0-4cfd-8888-acc9c45d5212', 'd3b3dde9-67f5-4575-914d-861709f07ab8');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('5c5b3574-d8c6-4ab4-9695-4912a7b07f47', '3b6a8340-1659-4902-b80e-4984a298cb01');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('5cfc6059-c51d-4a82-906c-286d522a76e8', 'da415931-0294-4543-bf6a-d4a05fda41c0');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('d008b8c4-2964-48e0-a678-8231ac268ab0', 'b47d9032-2dc6-4b09-8bce-575769c36f34');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('0b0d4cf9-0bde-41ae-ae06-67598bdf4928', '1474af1e-a33d-4362-b224-62c651da9405');
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES ('537e2501-5a08-42cf-9054-a807e66bbee7', 'd1968a1b-e2fa-495d-9907-2f4c67d1cc0b');


ALTER TABLE public."BookAuthors" ENABLE TRIGGER ALL;

--
-- Data for Name: Categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."Categories" DISABLE TRIGGER ALL;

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


ALTER TABLE public."Categories" ENABLE TRIGGER ALL;

--
-- Data for Name: BookCategories; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."BookCategories" DISABLE TRIGGER ALL;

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
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('ddd5baa5-765e-4caf-93dc-d0d09265a42c', 'f83cd615-9494-4705-b045-2ecf5e66b21c');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('c3000001-0000-4000-8000-000000000001', 'f83cd615-9494-4705-b045-2ecf5e66b21c');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('c3000001-0000-4000-8000-000000000001', 'a1253883-7c6b-49d0-ae68-f017bacce089');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('c4000001-0000-4000-8000-000000000001', 'a1253883-7c6b-49d0-ae68-f017bacce089');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('c4000001-0000-4000-8000-000000000001', '383bcbc3-9521-4c1c-9c55-2906ef664c14');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('c4000001-0000-4000-8000-000000000002', '8ea110c4-e6cd-4d1c-9016-acadbf411dd4');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('c4000001-0000-4000-8000-000000000002', 'a1253883-7c6b-49d0-ae68-f017bacce089');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('c4000001-0000-4000-8000-000000000003', '45a8441f-1aaa-4389-8945-29c58d7a157e');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('c4000001-0000-4000-8000-000000000003', '58d9e986-2a8e-43fc-ae2a-2717261f0b4f');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('c4000001-0000-4000-8000-000000000004', '383bcbc3-9521-4c1c-9c55-2906ef664c14');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('c4000001-0000-4000-8000-000000000005', 'a1253883-7c6b-49d0-ae68-f017bacce089');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('c5000001-0000-4000-8000-000000000001', 'a1253883-7c6b-49d0-ae68-f017bacce089');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('c5000001-0000-4000-8000-000000000001', 'f83cd615-9494-4705-b045-2ecf5e66b21c');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('c5000001-0000-4000-8000-000000000002', '8ea110c4-e6cd-4d1c-9016-acadbf411dd4');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('c5000001-0000-4000-8000-000000000003', '8ea110c4-e6cd-4d1c-9016-acadbf411dd4');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('c5000001-0000-4000-8000-000000000003', 'a1253883-7c6b-49d0-ae68-f017bacce089');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('537e2501-5a08-42cf-9054-a807e66bbee7', 'f83cd615-9494-4705-b045-2ecf5e66b21c');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('794d9327-52f6-4979-82ac-7f9061947ab4', 'f83cd615-9494-4705-b045-2ecf5e66b21c');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('7a1d8137-632c-434b-9f4f-fcdec1a20004', 'f83cd615-9494-4705-b045-2ecf5e66b21c');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('877746e8-bb26-4790-9fcf-99ebc2a063e0', 'f83cd615-9494-4705-b045-2ecf5e66b21c');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('bc0e7697-0799-42c5-9fbc-df3d7c1138a9', 'f83cd615-9494-4705-b045-2ecf5e66b21c');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('8d0d6039-b86b-49a4-b604-8289d67d1cc0', 'f83cd615-9494-4705-b045-2ecf5e66b21c');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('27103357-b2d0-4cfd-8888-acc9c45d5212', 'cecfd93b-d182-4419-bf0f-0e8ef49e41a5');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('877746e8-bb26-4790-9fcf-99ebc2a063e0', 'cecfd93b-d182-4419-bf0f-0e8ef49e41a5');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('877746e8-bb26-4790-9fcf-99ebc2a063e0', '45a8441f-1aaa-4389-8945-29c58d7a157e');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('7a1d8137-632c-434b-9f4f-fcdec1a20004', '45a8441f-1aaa-4389-8945-29c58d7a157e');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('5c5b3574-d8c6-4ab4-9695-4912a7b07f47', '45a8441f-1aaa-4389-8945-29c58d7a157e');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('94c6c4a1-e0d9-45d3-aa99-aaa1ebae54f6', '45a8441f-1aaa-4389-8945-29c58d7a157e');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('b4771055-0835-4859-b106-1ad27d90383a', '45a8441f-1aaa-4389-8945-29c58d7a157e');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('5cfc6059-c51d-4a82-906c-286d522a76e8', '45a8441f-1aaa-4389-8945-29c58d7a157e');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('27103357-b2d0-4cfd-8888-acc9c45d5212', 'b7805c97-d186-450e-8134-bcb9bd426a6f');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('94c6c4a1-e0d9-45d3-aa99-aaa1ebae54f6', 'b7805c97-d186-450e-8134-bcb9bd426a6f');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('b4771055-0835-4859-b106-1ad27d90383a', 'b7805c97-d186-450e-8134-bcb9bd426a6f');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('d008b8c4-2964-48e0-a678-8231ac268ab0', '70e055a0-9ac2-430c-9a7c-26d3ed5f0c7c');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('537e2501-5a08-42cf-9054-a807e66bbee7', '70e055a0-9ac2-430c-9a7c-26d3ed5f0c7c');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('d008b8c4-2964-48e0-a678-8231ac268ab0', '724f8c2a-cf36-4279-aa5d-3d655f1491ea');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('27103357-b2d0-4cfd-8888-acc9c45d5212', '724f8c2a-cf36-4279-aa5d-3d655f1491ea');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('794d9327-52f6-4979-82ac-7f9061947ab4', '61deab73-2c48-4d74-ac06-4048968fdae8');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('bc0e7697-0799-42c5-9fbc-df3d7c1138a9', '8ea110c4-e6cd-4d1c-9016-acadbf411dd4');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('ddd5baa5-765e-4caf-93dc-d0d09265a42c', '8ea110c4-e6cd-4d1c-9016-acadbf411dd4');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('0b0d4cf9-0bde-41ae-ae06-67598bdf4928', '383bcbc3-9521-4c1c-9c55-2906ef664c14');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('537e2501-5a08-42cf-9054-a807e66bbee7', '383bcbc3-9521-4c1c-9c55-2906ef664c14');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('252b46eb-3cb6-4357-b52e-221cd497bcf2', '383bcbc3-9521-4c1c-9c55-2906ef664c14');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('537e2501-5a08-42cf-9054-a807e66bbee7', '58d9e986-2a8e-43fc-ae2a-2717261f0b4f');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('5c5b3574-d8c6-4ab4-9695-4912a7b07f47', '58d9e986-2a8e-43fc-ae2a-2717261f0b4f');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('7a1d8137-632c-434b-9f4f-fcdec1a20004', '58d9e986-2a8e-43fc-ae2a-2717261f0b4f');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('877746e8-bb26-4790-9fcf-99ebc2a063e0', '58d9e986-2a8e-43fc-ae2a-2717261f0b4f');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('27103357-b2d0-4cfd-8888-acc9c45d5212', '58d9e986-2a8e-43fc-ae2a-2717261f0b4f');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('d008b8c4-2964-48e0-a678-8231ac268ab0', '58d9e986-2a8e-43fc-ae2a-2717261f0b4f');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('537e2501-5a08-42cf-9054-a807e66bbee7', 'e3a950d6-9080-4772-9d39-8fc09f1d6d15');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('794d9327-52f6-4979-82ac-7f9061947ab4', 'e3a950d6-9080-4772-9d39-8fc09f1d6d15');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('b43095e0-ae4e-45a9-9f23-bb6cb00d1d72', 'e3a950d6-9080-4772-9d39-8fc09f1d6d15');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('0b0d4cf9-0bde-41ae-ae06-67598bdf4928', 'a1253883-7c6b-49d0-ae68-f017bacce089');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('5c5b3574-d8c6-4ab4-9695-4912a7b07f47', 'a1253883-7c6b-49d0-ae68-f017bacce089');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('bc0e7697-0799-42c5-9fbc-df3d7c1138a9', 'a1253883-7c6b-49d0-ae68-f017bacce089');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('da5fa44b-cad7-4181-b517-8716e151464f', 'a1253883-7c6b-49d0-ae68-f017bacce089');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('ddd5baa5-765e-4caf-93dc-d0d09265a42c', 'a1253883-7c6b-49d0-ae68-f017bacce089');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('d1aaedee-58d1-43eb-82fd-a83b04f6a17a', 'a1253883-7c6b-49d0-ae68-f017bacce089');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('0b0d4cf9-0bde-41ae-ae06-67598bdf4928', 'f5590125-f418-4260-8d40-d92072f6aec5');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('0c1afb02-3f75-4ba1-8956-e4095eeaa748', 'f5590125-f418-4260-8d40-d92072f6aec5');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('879377b9-56b8-4acd-a061-d94af6b193d0', 'f5590125-f418-4260-8d40-d92072f6aec5');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('8d0d6039-b86b-49a4-b604-8289d67d1cc0', 'f5590125-f418-4260-8d40-d92072f6aec5');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('b43095e0-ae4e-45a9-9f23-bb6cb00d1d72', 'f5590125-f418-4260-8d40-d92072f6aec5');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('d1aaedee-58d1-43eb-82fd-a83b04f6a17a', 'f5590125-f418-4260-8d40-d92072f6aec5');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('0b0d4cf9-0bde-41ae-ae06-67598bdf4928', '306f4ed5-56c7-4f3e-846e-16c972a486ac');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('537e2501-5a08-42cf-9054-a807e66bbee7', '306f4ed5-56c7-4f3e-846e-16c972a486ac');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('d008b8c4-2964-48e0-a678-8231ac268ab0', '306f4ed5-56c7-4f3e-846e-16c972a486ac');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('5c5b3574-d8c6-4ab4-9695-4912a7b07f47', '306f4ed5-56c7-4f3e-846e-16c972a486ac');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('5cfc6059-c51d-4a82-906c-286d522a76e8', '306f4ed5-56c7-4f3e-846e-16c972a486ac');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('877746e8-bb26-4790-9fcf-99ebc2a063e0', '14bb0412-1533-409c-9c0a-f6adef9bca1d');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('0b0d4cf9-0bde-41ae-ae06-67598bdf4928', '14bb0412-1533-409c-9c0a-f6adef9bca1d');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('5c5b3574-d8c6-4ab4-9695-4912a7b07f47', '14bb0412-1533-409c-9c0a-f6adef9bca1d');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('d1aaedee-58d1-43eb-82fd-a83b04f6a17a', '14bb0412-1533-409c-9c0a-f6adef9bca1d');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('27103357-b2d0-4cfd-8888-acc9c45d5212', '14bb0412-1533-409c-9c0a-f6adef9bca1d');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('d008b8c4-2964-48e0-a678-8231ac268ab0', '14bb0412-1533-409c-9c0a-f6adef9bca1d');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('480915b1-1ff0-4c62-9b72-09933cca4cb8', 'a1253883-7c6b-49d0-ae68-f017bacce089');
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES ('0b0d4cf9-0bde-41ae-ae06-67598bdf4928', '3e259edc-bc3e-467b-b5cb-41524e8788b1');


ALTER TABLE public."BookCategories" ENABLE TRIGGER ALL;

--
-- Data for Name: BookCopies; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."BookCopies" DISABLE TRIGGER ALL;

INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('b0856ea0-3a76-44f1-8c61-cd937988d932', '794d9327-52f6-4979-82ac-7f9061947ab4', 90, NULL, 50000.00, 'SOLD', '2026-11-11 14:37:24.482');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('696edd9d-c88d-49ba-b30e-b7cf322a6354', '0c1afb02-3f75-4ba1-8956-e4095eeaa748', 95, NULL, 100000.00, 'AVAILABLE', '2026-11-23 16:53:03.027');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('0b39afb4-01dc-49fb-9c89-f8dba621aa28', '156b81f7-f2cf-4379-8259-8ab0b5062152', 80, NULL, 60000.00, 'SOLD', '2026-11-10 08:34:02.951');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d1edce56-4a14-40ff-9b89-4167af729657', '794d9327-52f6-4979-82ac-7f9061947ab4', 70, NULL, 40000.00, 'SOLD', '2026-11-11 14:37:24.482');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('81cec501-0e07-4f2c-a3f4-562c6b6aaaff', '794d9327-52f6-4979-82ac-7f9061947ab4', 80, NULL, 45000.00, 'SOLD', '2026-11-11 14:37:24.482');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('c942ecb9-392b-4897-b788-ff0d298d32d3', '0c1afb02-3f75-4ba1-8956-e4095eeaa748', 80, 'Cong góc.', 75000.00, 'AVAILABLE', '2026-12-03 13:19:57.84');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('90c198ef-7b54-4cf2-a12e-da4d02f632a7', '794d9327-52f6-4979-82ac-7f9061947ab4', 30, 'Bìa bị bung', 15000.00, 'AVAILABLE', '2026-12-03 13:56:06.867');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('7d2f16ad-3e4e-49fc-af2d-aa159de50779', '794d9327-52f6-4979-82ac-7f9061947ab4', 80, 'Hơi ố vàng.', 50000.00, 'AVAILABLE', '2026-12-03 13:57:02.422');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('38b0e388-c72e-4dca-b797-fac4436291d8', '0b0d4cf9-0bde-41ae-ae06-67598bdf4928', 70, NULL, 80000.00, 'AVAILABLE', '2026-12-03 17:32:45.396');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('90aab979-2233-441d-bf6c-e8c6c1bb2269', '8d0d6039-b86b-49a4-b604-8289d67d1cc0', 60, NULL, 50000.00, 'AVAILABLE', '2026-12-03 17:32:45.396');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('a33a4273-2f09-476e-91a5-e2a5393e2be8', '879377b9-56b8-4acd-a061-d94af6b193d0', 95, NULL, 80000.00, 'AVAILABLE', '2026-12-03 17:32:45.396');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('a8c5208c-d4f0-4f40-b280-6bd6e6c1cc71', '8d0d6039-b86b-49a4-b604-8289d67d1cc0', 80, NULL, 70000.00, 'AVAILABLE', '2026-12-03 17:32:45.396');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('086610c8-e382-4e76-8813-238c2e6c2138', '9c9d3972-879b-448c-ad03-0ae6cfb3cae7', 90, NULL, 70000.00, 'SOLD', '2026-11-23 14:34:45.655');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('952a27ae-ba6e-4c3e-86da-0ed0e8bb3da4', '879377b9-56b8-4acd-a061-d94af6b193d0', 90, NULL, 60000.00, 'AVAILABLE', '2026-12-03 17:32:45.396');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('a21d84de-3eca-4881-a3fc-7966d079c3eb', 'c4000001-0000-4000-8000-000000000003', 90, NULL, 60000.00, 'AVAILABLE', '2026-12-04 12:32:12.187');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('2ab657e3-fa5f-4871-bf58-6ad18ae67fb1', '94c6c4a1-e0d9-45d3-aa99-aaa1ebae54f6', 90, 'Gáy hơi gập nhẹ.', 45000.00, 'AVAILABLE', '2026-12-03 01:24:37.377');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d3000001-0000-4000-8000-000000000001', 'c3000001-0000-4000-8000-000000000001', 95, 'Sách đẹp như mới, bìa còn nguyên tem NXB Trẻ.', 115000.00, 'AVAILABLE', '2026-12-04 18:46:00');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d3000001-0000-4000-8000-000000000002', 'c3000001-0000-4000-8000-000000000001', 82, 'Hơi sờn nhẹ gáy dưới, ruột sách sạch đẹp không viết vẽ.', 90000.00, 'AVAILABLE', '2026-12-04 18:47:00');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d4000001-0000-4000-8000-000000000001', 'c4000001-0000-4000-8000-000000000001', 95, 'Sách mới đẹp, còn nguyên tem cào NXB Trẻ.', 78000.00, 'AVAILABLE', '2026-12-04 18:55:00');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d4000001-0000-4000-8000-000000000002', 'c4000001-0000-4000-8000-000000000002', 94, 'Ấn bản bìa đẹp, gáy thẳng không nếp gấp.', 85000.00, 'AVAILABLE', '2026-12-04 18:56:00');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d4000001-0000-4000-8000-000000000003', 'c4000001-0000-4000-8000-000000000002', 78, 'Bìa hơi sờn mép dưới, trang ruột sạch sẽ.', 62000.00, 'AVAILABLE', '2026-12-04 18:57:00');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d4000001-0000-4000-8000-000000000004', 'c4000001-0000-4000-8000-000000000003', 96, NULL, 68000.00, 'AVAILABLE', '2026-12-04 18:58:00');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d4000001-0000-4000-8000-000000000005', 'c4000001-0000-4000-8000-000000000004', 92, 'Sách sưu tầm giữ kỹ, ảnh tư liệu sắc nét.', 125000.00, 'AVAILABLE', '2026-12-04 18:59:00');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d4000001-0000-4000-8000-000000000006', 'c4000001-0000-4000-8000-000000000004', 80, 'Quăn nhẹ góc bìa trước, không rách trang.', 98000.00, 'AVAILABLE', '2026-12-04 19:00:00');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d4000001-0000-4000-8000-000000000007', 'c4000001-0000-4000-8000-000000000005', 90, 'Sách sạch đẹp, đã bọc sẵn bìa kiếng.', 58000.00, 'AVAILABLE', '2026-12-04 19:01:00');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d5000001-0000-4000-8000-000000000001', 'c5000001-0000-4000-8000-000000000001', 93, 'Bìa đẹp, trang giấy không ố vàng.', 70000.00, 'AVAILABLE', '2026-12-04 19:08:00');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d5000001-0000-4000-8000-000000000002', 'c5000001-0000-4000-8000-000000000001', 79, 'Có vài nếp gấp nhỏ ở góc bìa trước.', 52000.00, 'AVAILABLE', '2026-12-04 19:09:00');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d5000001-0000-4000-8000-000000000003', 'c5000001-0000-4000-8000-000000000002', 95, 'Sách dày 520 trang còn rất mới, tặng kèm bookmark.', 155000.00, 'AVAILABLE', '2026-12-04 19:10:00');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d5000001-0000-4000-8000-000000000004', 'c5000001-0000-4000-8000-000000000003', 94, 'Ấn bản bìa đẹp, gáy chắc chắn không bung keo.', 165000.00, 'AVAILABLE', '2026-12-04 19:11:00');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('23767ef4-b375-4acf-964b-0a199779fb61', 'b43095e0-ae4e-45a9-9f23-bb6cb00d1d72', 60, 'Rách nhẹ ở bìa', 50000.00, 'AVAILABLE', '2026-11-23 16:53:03.027');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('33ee24a2-5ca5-4304-b7a0-db8e0d2b1df7', '27103357-b2d0-4cfd-8888-acc9c45d5212', 50, 'Cong góc, bị ố', 50000.00, 'AVAILABLE', '2026-11-23 14:35:47.291');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('7b3f106f-cf3b-4b50-8d43-f061b1e01897', '0c1afb02-3f75-4ba1-8956-e4095eeaa748', 95, NULL, 70000.00, 'AVAILABLE', '2026-12-04 12:15:10.552');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d9200001-0000-4000-8000-000000000001', '537e2501-5a08-42cf-9054-a807e66bbee7', 92, 'Bìa đẹp, gáy còn chắc chắn.', 85000.00, 'AVAILABLE', '2026-12-04 22:56:53.128');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d9200001-0000-4000-8000-000000000002', '537e2501-5a08-42cf-9054-a807e66bbee7', 78, 'Sờn nhẹ mép bìa, trang giấy sạch.', 62000.00, 'AVAILABLE', '2026-12-04 22:56:53.128');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d9200001-0000-4000-8000-000000000003', '5cfc6059-c51d-4a82-906c-286d522a76e8', 95, 'Sách đẹp như mới, không nếp gấp.', 70000.00, 'AVAILABLE', '2026-12-04 22:56:53.128');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d9200001-0000-4000-8000-000000000004', '5cfc6059-c51d-4a82-906c-286d522a76e8', 84, 'Gáy hơi nhăn nhẹ, ruột sách nguyên vẹn.', 55000.00, 'AVAILABLE', '2026-12-04 22:56:53.128');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d9200001-0000-4000-8000-000000000006', 'd008b8c4-2964-48e0-a678-8231ac268ab0', 89, 'Sách dày đẹp, có xước nhẹ góc bìa.', 110000.00, 'AVAILABLE', '2026-12-04 22:56:53.128');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d9200001-0000-4000-8000-000000000007', 'ecdfee97-9a0a-4dd2-92cc-bdf7634e5756', 85, 'Mép trang hơi ngả màu nhẹ theo thời gian.', 82000.00, 'AVAILABLE', '2026-12-04 22:56:53.128');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d9200001-0000-4000-8000-000000000008', 'bc0e7697-0799-42c5-9fbc-df3d7c1138a9', 93, 'Bìa đẹp, đã bọc bìa kiếng bảo vệ.', 76000.00, 'AVAILABLE', '2026-12-04 22:56:53.128');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d9200001-0000-4000-8000-000000000009', 'bc0e7697-0799-42c5-9fbc-df3d7c1138a9', 76, 'Gập nhẹ góc bìa sau, không rách.', 54000.00, 'AVAILABLE', '2026-12-04 22:56:53.128');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d9200001-0000-4000-8000-000000000010', '5c5b3574-d8c6-4ab4-9695-4912a7b07f47', 91, 'Sách sạch đẹp, gáy thẳng.', 74000.00, 'AVAILABLE', '2026-12-04 22:56:53.128');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d9200001-0000-4000-8000-000000000011', 'da5fa44b-cad7-4181-b517-8716e151464f', 87, 'Bìa còn đẹp, có vết gấp nhỏ ở góc trang.', 66000.00, 'AVAILABLE', '2026-12-04 22:56:53.128');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d9200001-0000-4000-8000-000000000012', '7a1d8137-632c-434b-9f4f-fcdec1a20004', 90, 'Sách giữ kỹ, nội dung đầy đủ.', 80000.00, 'AVAILABLE', '2026-12-04 22:56:53.128');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d9200001-0000-4000-8000-000000000013', '877746e8-bb26-4790-9fcf-99ebc2a063e0', 96, 'Bản đẹp như mới, tranh minh họa rõ nét.', 58000.00, 'AVAILABLE', '2026-12-04 22:56:53.128');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d9200001-0000-4000-8000-000000000014', '877746e8-bb26-4790-9fcf-99ebc2a063e0', 81, 'Hơi sờn nhẹ mép gáy, trang sạch đẹp.', 44000.00, 'AVAILABLE', '2026-12-04 22:56:53.128');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d9200001-0000-4000-8000-000000000016', '480915b1-1ff0-4c62-9b72-09933cca4cb8', 92, 'Sách dày, còn đẹp, không viết vẽ.', 95000.00, 'AVAILABLE', '2026-12-04 22:56:53.128');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d9200001-0000-4000-8000-000000000017', 'ddd5baa5-765e-4caf-93dc-d0d09265a42c', 94, 'Bìa đẹp, giấy trắng sạch sẽ.', 89000.00, 'AVAILABLE', '2026-12-04 22:56:53.128');
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES ('d9200001-0000-4000-8000-000000000018', 'ddd5baa5-765e-4caf-93dc-d0d09265a42c', 79, 'Bìa hơi quăn nhẹ ở góc dưới.', 65000.00, 'AVAILABLE', '2026-12-04 22:56:53.128');


ALTER TABLE public."BookCopies" ENABLE TRIGGER ALL;

--
-- Data for Name: CartBookCopies; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."CartBookCopies" DISABLE TRIGGER ALL;

INSERT INTO public."CartBookCopies" ("UserID", "CopyID") VALUES ('3c66779b-232b-452e-88ae-5c022e93f615', 'd1edce56-4a14-40ff-9b89-4167af729657');
INSERT INTO public."CartBookCopies" ("UserID", "CopyID") VALUES ('6226d42e-bc15-43d7-adba-e22480d14727', '696edd9d-c88d-49ba-b30e-b7cf322a6354');
INSERT INTO public."CartBookCopies" ("UserID", "CopyID") VALUES ('3c66779b-232b-452e-88ae-5c022e93f615', '90c198ef-7b54-4cf2-a12e-da4d02f632a7');


ALTER TABLE public."CartBookCopies" ENABLE TRIGGER ALL;

--
-- Data for Name: Orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."Orders" DISABLE TRIGGER ALL;

INSERT INTO public."Orders" ("OrderID", "UserID", "OrderCode", "Status", "TotalAmount", "Date", "Time") VALUES ('baef9678-c116-463f-a4e1-9f903fcc55e9', '3c66779b-232b-452e-88ae-5c022e93f615', '', 'PENDING', 0.00, '2026-11-11', '14:40:43.919');
INSERT INTO public."Orders" ("OrderID", "UserID", "OrderCode", "Status", "TotalAmount", "Date", "Time") VALUES ('324926d1-7c31-45bb-bdfe-54de464ef692', 'e90851a4-1b00-4cab-9c66-37f59e75afd9', 'TH762913', 'COMPLETED', 80000.00, '2026-11-23', '23:19:49.381');
INSERT INTO public."Orders" ("OrderID", "UserID", "OrderCode", "Status", "TotalAmount", "Date", "Time") VALUES ('43656fc7-eadc-4810-a67d-00d0d0214d83', 'e90851a4-1b00-4cab-9c66-37f59e75afd9', 'TH387841', 'CANCELLED', 70000.00, '2026-11-23', '23:24:36.401');
INSERT INTO public."Orders" ("OrderID", "UserID", "OrderCode", "Status", "TotalAmount", "Date", "Time") VALUES ('354edf0a-1456-4ebb-bf70-c0665044207a', 'e90851a4-1b00-4cab-9c66-37f59e75afd9', 'TH464867', 'COMPLETED', 60000.00, '2026-11-23', '00:31:11.09');
INSERT INTO public."Orders" ("OrderID", "UserID", "OrderCode", "Status", "TotalAmount", "Date", "Time") VALUES ('22a4d5fc-1377-44da-af78-7541591915ee', '1e603e8b-4f51-4771-b347-903aa76a4cc3', 'TH642379', 'COMPLETED', 63000.00, '2026-12-03', '08:14:10.259');
INSERT INTO public."Orders" ("OrderID", "UserID", "OrderCode", "Status", "TotalAmount", "Date", "Time") VALUES ('d46bd0cf-c37b-4573-9dbd-4fa375be0fcd', '1e603e8b-4f51-4771-b347-903aa76a4cc3', 'TH603038', 'COMPLETED', 103000.00, '2026-12-03', '17:22:05.715');
INSERT INTO public."Orders" ("OrderID", "UserID", "OrderCode", "Status", "TotalAmount", "Date", "Time") VALUES ('da2d14c5-e26c-430f-8885-45741b7e5633', '1e603e8b-4f51-4771-b347-903aa76a4cc3', 'TH746232', 'CANCELLED', 68000.00, '2026-12-03', '17:38:41.131');
INSERT INTO public."Orders" ("OrderID", "UserID", "OrderCode", "Status", "TotalAmount", "Date", "Time") VALUES ('d5dbf489-41d4-49ef-b38b-8204c3ba3c73', '1e603e8b-4f51-4771-b347-903aa76a4cc3', 'TH800868', 'CANCELLED', 178000.00, '2026-12-04', '07:27:29.904');


ALTER TABLE public."Orders" ENABLE TRIGGER ALL;

--
-- Data for Name: Delivery; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."Delivery" DISABLE TRIGGER ALL;

INSERT INTO public."Delivery" ("DeliveryID", "OrderID", "RecipientName", "RecipientPhone", "RecipientAddress", "DeliveryNote", "ShippingFee", "TrackingCode", "ShippingStatus", "HandedOverAt", "DeliveredAt") VALUES ('c367123c-6caa-45c6-8573-a7e7e49218db', 'baef9678-c116-463f-a4e1-9f903fcc55e9', '', '', '', NULL, 0.00, NULL, 'PENDING', NULL, NULL);
INSERT INTO public."Delivery" ("DeliveryID", "OrderID", "RecipientName", "RecipientPhone", "RecipientAddress", "DeliveryNote", "ShippingFee", "TrackingCode", "ShippingStatus", "HandedOverAt", "DeliveredAt") VALUES ('21aef854-115f-468c-9b78-aa31119a3e33', '324926d1-7c31-45bb-bdfe-54de464ef692', 'Nguyễn Văn A', '0901234567', '268 Lý Thường Kiệt, Phường 14, Quận 10, TP.HCM', 'Giao giờ hành chính', 20000.00, NULL, 'DELIVERED', NULL, '2026-11-23 23:20:35.865');
INSERT INTO public."Delivery" ("DeliveryID", "OrderID", "RecipientName", "RecipientPhone", "RecipientAddress", "DeliveryNote", "ShippingFee", "TrackingCode", "ShippingStatus", "HandedOverAt", "DeliveredAt") VALUES ('3cc1c87d-b15a-4c22-9f06-1f74e70f3d39', '43656fc7-eadc-4810-a67d-00d0d0214d83', 'Nguyễn Văn A', '0901234567', '123 Nguyễn Huệ, Phường Bến Nghé, Quận 1, TP.HCM', 'Test tạo đơn để hủy', 20000.00, NULL, 'PENDING', NULL, NULL);
INSERT INTO public."Delivery" ("DeliveryID", "OrderID", "RecipientName", "RecipientPhone", "RecipientAddress", "DeliveryNote", "ShippingFee", "TrackingCode", "ShippingStatus", "HandedOverAt", "DeliveredAt") VALUES ('327996ce-7c43-4d65-b221-e7fda77608ee', '354edf0a-1456-4ebb-bf70-c0665044207a', 'Nguyễn Văn A', '0901234567', '123 Nguyễn Huệ, Phường Bến Nghé, Quận 1, TP.HCM', 'Test tạo đơn để hủy', 20000.00, NULL, 'DELIVERED', NULL, '2026-11-24 00:31:18.495');
INSERT INTO public."Delivery" ("DeliveryID", "OrderID", "RecipientName", "RecipientPhone", "RecipientAddress", "DeliveryNote", "ShippingFee", "TrackingCode", "ShippingStatus", "HandedOverAt", "DeliveredAt") VALUES ('5b2e909a-4fe4-4e31-bb74-7089fe7e3123', 'd46bd0cf-c37b-4573-9dbd-4fa375be0fcd', 'TRÂM ANH', '0123456789', '77 đường Võ Thị Sáu, Phường Bến Thành, Thành phố Hồ Chí Minh', NULL, 18000.00, NULL, 'DELIVERED', NULL, NULL);
INSERT INTO public."Delivery" ("DeliveryID", "OrderID", "RecipientName", "RecipientPhone", "RecipientAddress", "DeliveryNote", "ShippingFee", "TrackingCode", "ShippingStatus", "HandedOverAt", "DeliveredAt") VALUES ('81785dfa-f5e7-43b4-b04b-a30d55e55ae4', '22a4d5fc-1377-44da-af78-7541591915ee', 'TRÂM ANH', '0123456789', 'abcd, Phường An Bình, TPHCM', NULL, 18000.00, NULL, 'DELIVERED', NULL, NULL);
INSERT INTO public."Delivery" ("DeliveryID", "OrderID", "RecipientName", "RecipientPhone", "RecipientAddress", "DeliveryNote", "ShippingFee", "TrackingCode", "ShippingStatus", "HandedOverAt", "DeliveredAt") VALUES ('32db3bda-9fae-4f1f-82c4-070243e25f6e', 'da2d14c5-e26c-430f-8885-45741b7e5633', 'TRÂM ANH', '0123456789', '99 đường abc, Phường An Hội Đông, Thành phố Hồ Chí Minh', NULL, 18000.00, NULL, 'PENDING', NULL, NULL);
INSERT INTO public."Delivery" ("DeliveryID", "OrderID", "RecipientName", "RecipientPhone", "RecipientAddress", "DeliveryNote", "ShippingFee", "TrackingCode", "ShippingStatus", "HandedOverAt", "DeliveredAt") VALUES ('04543293-4b02-469a-91ad-86e496ad49ad', 'd5dbf489-41d4-49ef-b38b-8204c3ba3c73', 'TRÂN ANH', '0123456788', '99 abcd, Phường An Khánh, Thành phố Hồ Chí Minh', NULL, 18000.00, NULL, 'PENDING', NULL, NULL);


ALTER TABLE public."Delivery" ENABLE TRIGGER ALL;

--
-- Data for Name: ImagesBlogPosts; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."ImagesBlogPosts" DISABLE TRIGGER ALL;



ALTER TABLE public."ImagesBlogPosts" ENABLE TRIGGER ALL;

--
-- Data for Name: ImagesBookCopies; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."ImagesBookCopies" DISABLE TRIGGER ALL;

INSERT INTO public."ImagesBookCopies" ("CopyID", "ImageUrl") VALUES ('c942ecb9-392b-4897-b788-ff0d298d32d3', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQgP4EqpbzuE20YWptgqlaZ13TvNuTqh6zhcTXG3_6og&s=10');
INSERT INTO public."ImagesBookCopies" ("CopyID", "ImageUrl") VALUES ('c942ecb9-392b-4897-b788-ff0d298d32d3', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQxOjEurtzo34x_5LoE9a2dCAqHER-k2RXa89GdwVZ9IQ&s=10');
INSERT INTO public."ImagesBookCopies" ("CopyID", "ImageUrl") VALUES ('696edd9d-c88d-49ba-b30e-b7cf322a6354', 'https://file.hstatic.net/200000692705/file/screenshot_2025-04-12_194045_grande.png');
INSERT INTO public."ImagesBookCopies" ("CopyID", "ImageUrl") VALUES ('d3000001-0000-4000-8000-000000000001', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_16302026_043006.jpg');
INSERT INTO public."ImagesBookCopies" ("CopyID", "ImageUrl") VALUES ('d4000001-0000-4000-8000-000000000001', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_19462026_024602.jpg');
INSERT INTO public."ImagesBookCopies" ("CopyID", "ImageUrl") VALUES ('d4000001-0000-4000-8000-000000000002', 'https://www.nxbtre.com.vn/Images/Book/copy_4_copy_9_nxbtre_thumb_06402022_014041.jpg');
INSERT INTO public."ImagesBookCopies" ("CopyID", "ImageUrl") VALUES ('d4000001-0000-4000-8000-000000000004', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_15462026_024632.jpg');
INSERT INTO public."ImagesBookCopies" ("CopyID", "ImageUrl") VALUES ('d4000001-0000-4000-8000-000000000005', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_01082026_020846.jpg');
INSERT INTO public."ImagesBookCopies" ("CopyID", "ImageUrl") VALUES ('d4000001-0000-4000-8000-000000000007', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_28252026_042546.jpg');
INSERT INTO public."ImagesBookCopies" ("CopyID", "ImageUrl") VALUES ('d5000001-0000-4000-8000-000000000001', 'https://www.nxbtre.com.vn/Images/Book/copy_29_nxbtre_thumb_30122019_111202.jpg');
INSERT INTO public."ImagesBookCopies" ("CopyID", "ImageUrl") VALUES ('d5000001-0000-4000-8000-000000000003', 'https://dinhtibooks.com.vn/images/products/2023/03/14/large/2d_gio-nam-tham-thi_1678768638.webp');
INSERT INTO public."ImagesBookCopies" ("CopyID", "ImageUrl") VALUES ('d5000001-0000-4000-8000-000000000004', 'https://dinhtibooks.com.vn/images/products/2024/01/30/large/2d_ca-voi-co-don---tap-3_1706598526.webp');


ALTER TABLE public."ImagesBookCopies" ENABLE TRIGGER ALL;

--
-- Data for Name: Likes; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."Likes" DISABLE TRIGGER ALL;

INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('3c66779b-232b-452e-88ae-5c022e93f615', '0a87677f-3fda-4007-a555-406e8bfe7c17');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('e90851a4-1b00-4cab-9c66-37f59e75afd9', 'af7288b2-4729-4beb-b73d-ec08e49ecbaf');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('1e603e8b-4f51-4771-b347-903aa76a4cc3', '0a87677f-3fda-4007-a555-406e8bfe7c17');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('19187589-9cf0-4eeb-83b8-6e4625dd4c68', 'b9100001-0000-4000-8000-000000000001');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('3c66779b-232b-452e-88ae-5c022e93f615', 'b9100001-0000-4000-8000-000000000001');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('6226d42e-bc15-43d7-adba-e22480d14727', 'b9100001-0000-4000-8000-000000000001');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('8d02a84e-6d54-4791-b269-179c2f99899d', 'b9100001-0000-4000-8000-000000000002');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('8aace06a-fa7b-4812-b564-ab0bab2e580b', 'b9100001-0000-4000-8000-000000000002');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('8aace06a-fa7b-4812-b564-ab0bab2e580b', 'b9100001-0000-4000-8000-000000000003');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('19187589-9cf0-4eeb-83b8-6e4625dd4c68', 'b9100001-0000-4000-8000-000000000003');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('e90851a4-1b00-4cab-9c66-37f59e75afd9', 'b9100001-0000-4000-8000-000000000003');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('d0438ba9-beb7-490f-8e0f-0938664b1c5d', 'b9100001-0000-4000-8000-000000000004');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('8d02a84e-6d54-4791-b269-179c2f99899d', 'b9100001-0000-4000-8000-000000000004');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('6226d42e-bc15-43d7-adba-e22480d14727', 'b9100001-0000-4000-8000-000000000004');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('e90851a4-1b00-4cab-9c66-37f59e75afd9', 'b9100001-0000-4000-8000-000000000005');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('3c66779b-232b-452e-88ae-5c022e93f615', 'b9100001-0000-4000-8000-000000000005');
INSERT INTO public."Likes" ("UserID", "PostID") VALUES ('d0438ba9-beb7-490f-8e0f-0938664b1c5d', 'b9100001-0000-4000-8000-000000000005');


ALTER TABLE public."Likes" ENABLE TRIGGER ALL;

--
-- Data for Name: OrderBookCopies; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."OrderBookCopies" DISABLE TRIGGER ALL;

INSERT INTO public."OrderBookCopies" ("OrderID", "CopyID", "PriceAtOrder") VALUES ('324926d1-7c31-45bb-bdfe-54de464ef692', '0b39afb4-01dc-49fb-9c89-f8dba621aa28', 60000.00);
INSERT INTO public."OrderBookCopies" ("OrderID", "CopyID", "PriceAtOrder") VALUES ('43656fc7-eadc-4810-a67d-00d0d0214d83', '23767ef4-b375-4acf-964b-0a199779fb61', 50000.00);
INSERT INTO public."OrderBookCopies" ("OrderID", "CopyID", "PriceAtOrder") VALUES ('354edf0a-1456-4ebb-bf70-c0665044207a', 'd1edce56-4a14-40ff-9b89-4167af729657', 40000.00);
INSERT INTO public."OrderBookCopies" ("OrderID", "CopyID", "PriceAtOrder") VALUES ('22a4d5fc-1377-44da-af78-7541591915ee', '81cec501-0e07-4f2c-a3f4-562c6b6aaaff', 45000.00);
INSERT INTO public."OrderBookCopies" ("OrderID", "CopyID", "PriceAtOrder") VALUES ('d46bd0cf-c37b-4573-9dbd-4fa375be0fcd', '086610c8-e382-4e76-8813-238c2e6c2138', 70000.00);
INSERT INTO public."OrderBookCopies" ("OrderID", "CopyID", "PriceAtOrder") VALUES ('da2d14c5-e26c-430f-8885-45741b7e5633', '2ab657e3-fa5f-4871-bf58-6ad18ae67fb1', 45000.00);
INSERT INTO public."OrderBookCopies" ("OrderID", "CopyID", "PriceAtOrder") VALUES ('d5dbf489-41d4-49ef-b38b-8204c3ba3c73', '2ab657e3-fa5f-4871-bf58-6ad18ae67fb1', 45000.00);
INSERT INTO public."OrderBookCopies" ("OrderID", "CopyID", "PriceAtOrder") VALUES ('d5dbf489-41d4-49ef-b38b-8204c3ba3c73', '33ee24a2-5ca5-4304-b7a0-db8e0d2b1df7', 50000.00);
INSERT INTO public."OrderBookCopies" ("OrderID", "CopyID", "PriceAtOrder") VALUES ('d5dbf489-41d4-49ef-b38b-8204c3ba3c73', '23767ef4-b375-4acf-964b-0a199779fb61', 50000.00);


ALTER TABLE public."OrderBookCopies" ENABLE TRIGGER ALL;

--
-- Data for Name: Services; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."Services" DISABLE TRIGGER ALL;

INSERT INTO public."Services" ("ServiceID", "Name", "Price", "IsActive") VALUES ('3fac9f98-88c0-4103-9781-760413f55038', 'Bọc sách plastic', 5000.00, true);
INSERT INTO public."Services" ("ServiceID", "Name", "Price", "IsActive") VALUES ('fcc5acc9-74a6-41cf-b5f8-c6ac36f48778', 'Gói quà nghệ thuật', 15000.00, true);
INSERT INTO public."Services" ("ServiceID", "Name", "Price", "IsActive") VALUES ('620375f9-d9b6-4999-8af2-f24b17cb0372', 'Tặng kèm Bookmark Thư Hải', 2000.00, true);
INSERT INTO public."Services" ("ServiceID", "Name", "Price", "IsActive") VALUES ('4c016207-0a17-4b5e-9ca9-427e214f1947', 'Bọc sách plastic', 5000.00, true);
INSERT INTO public."Services" ("ServiceID", "Name", "Price", "IsActive") VALUES ('1105b32e-cc3a-4569-8d27-cb15f93bb339', 'Gói quà nghệ thuật', 15000.00, true);
INSERT INTO public."Services" ("ServiceID", "Name", "Price", "IsActive") VALUES ('69f48c69-00d2-4e4a-aa52-8ec4f5bc710c', 'Tặng kèm Bookmark Thư Hải', 2000.00, true);


ALTER TABLE public."Services" ENABLE TRIGGER ALL;

--
-- Data for Name: OrderCopyServices; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."OrderCopyServices" DISABLE TRIGGER ALL;

INSERT INTO public."OrderCopyServices" ("OrderID", "CopyID", "ServiceID", "PriceAtOrderService", "Message") VALUES ('baef9678-c116-463f-a4e1-9f903fcc55e9', 'b0856ea0-3a76-44f1-8c61-cd937988d932', '4c016207-0a17-4b5e-9ca9-427e214f1947', 0.00, NULL);
INSERT INTO public."OrderCopyServices" ("OrderID", "CopyID", "ServiceID", "PriceAtOrderService", "Message") VALUES ('d46bd0cf-c37b-4573-9dbd-4fa375be0fcd', '086610c8-e382-4e76-8813-238c2e6c2138', 'fcc5acc9-74a6-41cf-b5f8-c6ac36f48778', 15000.00, NULL);
INSERT INTO public."OrderCopyServices" ("OrderID", "CopyID", "ServiceID", "PriceAtOrderService", "Message") VALUES ('da2d14c5-e26c-430f-8885-45741b7e5633', '2ab657e3-fa5f-4871-bf58-6ad18ae67fb1', '3fac9f98-88c0-4103-9781-760413f55038', 5000.00, NULL);
INSERT INTO public."OrderCopyServices" ("OrderID", "CopyID", "ServiceID", "PriceAtOrderService", "Message") VALUES ('d5dbf489-41d4-49ef-b38b-8204c3ba3c73', '2ab657e3-fa5f-4871-bf58-6ad18ae67fb1', '4c016207-0a17-4b5e-9ca9-427e214f1947', 5000.00, NULL);
INSERT INTO public."OrderCopyServices" ("OrderID", "CopyID", "ServiceID", "PriceAtOrderService", "Message") VALUES ('d5dbf489-41d4-49ef-b38b-8204c3ba3c73', '33ee24a2-5ca5-4304-b7a0-db8e0d2b1df7', '4c016207-0a17-4b5e-9ca9-427e214f1947', 5000.00, NULL);
INSERT INTO public."OrderCopyServices" ("OrderID", "CopyID", "ServiceID", "PriceAtOrderService", "Message") VALUES ('d5dbf489-41d4-49ef-b38b-8204c3ba3c73', '23767ef4-b375-4acf-964b-0a199779fb61', '4c016207-0a17-4b5e-9ca9-427e214f1947', 5000.00, NULL);


ALTER TABLE public."OrderCopyServices" ENABLE TRIGGER ALL;

--
-- Data for Name: OrderStatusHistory; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."OrderStatusHistory" DISABLE TRIGGER ALL;

INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('51af1db3-fbaa-4a1c-ba35-d64a00275941', '324926d1-7c31-45bb-bdfe-54de464ef692', '2026-11-23 23:19:49.381', 'PENDING', 'Đơn hàng vừa được tạo');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('f1b5a7c0-7674-4f8f-93dd-6c3189ea7476', '324926d1-7c31-45bb-bdfe-54de464ef692', '2026-11-23 23:20:35.938', 'DELIVERED', 'Shipper đã giao hàng thành công cho khách');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('261a90e1-5da3-489f-803e-28de0abea22a', '43656fc7-eadc-4810-a67d-00d0d0214d83', '2026-11-23 23:24:36.401', 'PENDING', 'Đơn hàng vừa được tạo');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('adfdb946-a16e-4cc0-a9f5-f7b2906fcfe2', '43656fc7-eadc-4810-a67d-00d0d0214d83', '2026-11-23 23:25:17.071', 'CANCELLED', 'Người mua chủ động hủy đơn hàng');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('966d20a5-b7b2-489c-bdcd-6e5f89d4a7c3', '354edf0a-1456-4ebb-bf70-c0665044207a', '2026-11-24 00:31:11.09', 'PENDING', 'Đơn hàng vừa được tạo');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('464e4a28-6429-41be-abec-8749e628e736', '354edf0a-1456-4ebb-bf70-c0665044207a', '2026-11-24 00:31:18.499', 'DELIVERED', 'Shipper đã giao hàng thành công cho khách');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('ef168fd4-5d11-412e-89ea-8579611c2571', '22a4d5fc-1377-44da-af78-7541591915ee', '2026-12-03 08:14:10.259', 'DELIVERED', 'Đơn hàng vừa được tạo');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('c17ff519-65e4-49dc-8041-b603108fc17c', 'd46bd0cf-c37b-4573-9dbd-4fa375be0fcd', '2026-12-03 17:22:05.715', 'PENDING', 'Đơn hàng vừa được tạo');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('baa04c2d-70c0-4528-ba55-3e1c51564454', 'da2d14c5-e26c-430f-8885-45741b7e5633', '2026-12-03 17:38:41.131', 'PENDING', 'Đơn hàng vừa được tạo');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('9729c400-a901-446b-a4cf-de0cc0b53b03', 'da2d14c5-e26c-430f-8885-45741b7e5633', '2026-12-03 17:39:58.861', 'CANCELLED', 'Người mua chủ động hủy đơn hàng');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('13aff8dd-6c57-4090-904a-4b534fbcaa77', 'd5dbf489-41d4-49ef-b38b-8204c3ba3c73', '2026-12-04 07:27:29.904', 'PENDING', 'Đơn hàng vừa được tạo');
INSERT INTO public."OrderStatusHistory" ("StatusID", "OrderID", "Timestamp", "Status", "Note") VALUES ('38ee0bf2-6cbb-449e-97da-7088e12625e8', 'd5dbf489-41d4-49ef-b38b-8204c3ba3c73', '2026-12-04 07:28:49.401', 'CANCELLED', 'Người mua chủ động hủy đơn hàng');


ALTER TABLE public."OrderStatusHistory" ENABLE TRIGGER ALL;

--
-- Data for Name: Payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."Payments" DISABLE TRIGGER ALL;

INSERT INTO public."Payments" ("PayID", "OrderID", "Method", "PaymentStatus", "Amount", "ConfirmedAt") VALUES ('611755f6-df0a-4813-8693-ad6526917dfa', '324926d1-7c31-45bb-bdfe-54de464ef692', 'COD', 'PENDING', 80000.00, NULL);
INSERT INTO public."Payments" ("PayID", "OrderID", "Method", "PaymentStatus", "Amount", "ConfirmedAt") VALUES ('64b61616-4966-40aa-b5ac-44a20ae523ce', '43656fc7-eadc-4810-a67d-00d0d0214d83', 'BANK_TRANSFER', 'PENDING', 70000.00, NULL);
INSERT INTO public."Payments" ("PayID", "OrderID", "Method", "PaymentStatus", "Amount", "ConfirmedAt") VALUES ('a6d4c0e3-d960-4848-ac8a-c8c1498eabed', '354edf0a-1456-4ebb-bf70-c0665044207a', 'BANK_TRANSFER', 'PENDING', 60000.00, NULL);
INSERT INTO public."Payments" ("PayID", "OrderID", "Method", "PaymentStatus", "Amount", "ConfirmedAt") VALUES ('d8e82ee6-edc8-42f3-a933-1f3d905f1ad3', '22a4d5fc-1377-44da-af78-7541591915ee', 'BANK_TRANSFER', 'PENDING', 63000.00, NULL);
INSERT INTO public."Payments" ("PayID", "OrderID", "Method", "PaymentStatus", "Amount", "ConfirmedAt") VALUES ('e7da27ce-a63f-4cd2-9677-ef39b6d4681a', 'd46bd0cf-c37b-4573-9dbd-4fa375be0fcd', 'COD', 'PENDING', 103000.00, NULL);
INSERT INTO public."Payments" ("PayID", "OrderID", "Method", "PaymentStatus", "Amount", "ConfirmedAt") VALUES ('f338b2b5-621b-4a17-92ac-4c0a478a7362', 'da2d14c5-e26c-430f-8885-45741b7e5633', 'COD', 'PENDING', 68000.00, NULL);
INSERT INTO public."Payments" ("PayID", "OrderID", "Method", "PaymentStatus", "Amount", "ConfirmedAt") VALUES ('f77b5e4c-4848-4c06-ac46-ec47d1141667', 'd5dbf489-41d4-49ef-b38b-8204c3ba3c73', 'COD', 'PENDING', 178000.00, NULL);


ALTER TABLE public."Payments" ENABLE TRIGGER ALL;

--
-- Data for Name: Reviews; Type: TABLE DATA; Schema: public; Owner: postgres
--

ALTER TABLE public."Reviews" DISABLE TRIGGER ALL;

INSERT INTO public."Reviews" ("ReviewsID", "UserID", "BookID", "Rating", "Comment", "CreatedAt", "UpdatedAt", "CopyID") VALUES ('2f0dba71-1c09-4f0d-90ca-9aa15abb07cc', 'e90851a4-1b00-4cab-9c66-37f59e75afd9', '27103357-b2d0-4cfd-8888-acc9c45d5212', 5, '', '2026-11-24 00:25:33.964', '2026-11-24 00:29:39.717', '33ee24a2-5ca5-4304-b7a0-db8e0d2b1df7');
INSERT INTO public."Reviews" ("ReviewsID", "UserID", "BookID", "Rating", "Comment", "CreatedAt", "UpdatedAt", "CopyID") VALUES ('0ddddc2f-1545-4bdc-8865-ecf6c73dc612', '1e603e8b-4f51-4771-b347-903aa76a4cc3', '794d9327-52f6-4979-82ac-7f9061947ab4', 4, 'rẻ, gói kỹ và đẹp', '2026-12-03 13:53:49.291', '2026-12-03 13:53:49.291', '81cec501-0e07-4f2c-a3f4-562c6b6aaaff');


ALTER TABLE public."Reviews" ENABLE TRIGGER ALL;

--
-- PostgreSQL database dump complete
--

\unrestrict rmSkhCaa0t2tKNwYJLKaiIzHnMyfWc9httB3cbfvgfLn7PMYqkoabX8rSYivsNd

