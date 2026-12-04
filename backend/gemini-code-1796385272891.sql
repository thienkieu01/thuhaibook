-- =====================================================================
-- SCRIPT GỘP: 9 ĐẦU SÁCH MỚI + TÁC GIẢ + NXB + BẢN SÁCH CŨ (BOOKCOPIES)
-- =====================================================================

-- 1. Thêm Nhà xuất bản mới (NXB Trẻ '858fe23e-...' và NXB Văn Học '09548b4f-...' đã có sẵn)
INSERT INTO public."Publishers" ("PublisherID", "Name") VALUES
  ('b5000001-0000-4000-8000-000000000001', 'NXB Thanh Niên')
ON CONFLICT ("PublisherID") DO NOTHING;

-- 2. Thêm các Tác giả mới (Nguyễn Nhật Ánh '22e72343-db33-4b63-a748-a96b2b5cee81' đã có sẵn)
INSERT INTO public."Authors" ("AuthorID", "Name") VALUES
  ('a3000001-0000-4000-8000-000000000001', 'Sơn Nam'),
  ('a4000001-0000-4000-8000-000000000001', 'Trung Sỹ'),
  ('a4000001-0000-4000-8000-000000000002', 'Tú Ngô'),
  ('a4000001-0000-4000-8000-000000000003', 'Vương Hồng Sển'),
  ('a4000001-0000-4000-8000-000000000004', 'Phan Văn Trường'),
  ('a5000001-0000-4000-8000-000000000001', 'Nguyễn Ngọc Tư'),
  ('a5000001-0000-4000-8000-000000000002', 'Thất Vi'),
  ('a5000001-0000-4000-8000-000000000003', 'Hàm Yên')
ON CONFLICT ("AuthorID") DO NOTHING;

-- 3. Thêm 9 Đầu sách (Books)
INSERT INTO public."Books" ("BookID", "PublisherID", "Title", "AgeGroup", "Description", "CoverImage", "Status", "IsRecommended", "CreatedAt") VALUES
  -- (1) Điệu Nghệ Ở Đời - Sơn Nam (NXB Trẻ)
  ('c3000001-0000-4000-8000-000000000001', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Điệu Nghệ Ở Đời', 'Mọi lứa tuổi',
   'Điệu nghệ ở đời là tuyển tập các truyện ngắn, biên khảo, tùy bút chưa in thành sách của nhà văn Sơn Nam, sưu tầm trên các báo Tiểu thuyết thứ năm, Nhân loại, Bách khoa, Văn; kèm phần phụ lục của tác giả Lê Minh Quốc giúp bạn đọc có cái nhìn trọn vẹn về “ông già Nam Bộ” và luân lý “ăn ở đúng điệu nghệ” đặc trưng của người miền Nam.',
   'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_16302026_043006.jpg', 'AVAILABLE', true, '2026-12-04 18:45:00'),

  -- (2) Nhà Cũ Trong Phố Cũ - Trung Sỹ (NXB Trẻ)
  ('c4000001-0000-4000-8000-000000000001', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Nhà Cũ Trong Phố Cũ', 'Mọi lứa tuổi',
   'Tập hợp các bài tản văn, tùy bút, hồi ký và xã luận của tác giả Trung Sỹ chia theo bốn nhóm chủ đề: ký ức tuổi thơ Hà Nội, thời thanh xuân nơi chiến trường, vẻ đẹp của đất nước và con người Việt Nam thế kỷ XXI, Hà Nội đẹp và chưa đẹp. Sợi chỉ đỏ xuyên suốt là tình yêu và nỗi nhớ mong hướng về mái nhà thân thương trên con phố cũ.',
   'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_19462026_024602.jpg', 'AVAILABLE', true, '2026-12-04 18:50:00'),

  -- (3) Mắt Biếc - Nguyễn Nhật Ánh (NXB Trẻ)
  ('c4000001-0000-4000-8000-000000000002', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Mắt Biếc', '12+',
   'Tác phẩm kinh điển của nhà văn Nguyễn Nhật Ánh kể về mối tình đơn phương trong sáng, day dứt giữa Ngạn và cô bạn thanh mai trúc mã Hà Lan từ ngôi làng Đo Đo yên bình cho đến những ngã rẽ buồn vui của tuổi trưởng thành.',
   'https://www.nxbtre.com.vn/Images/Book/copy_4_copy_9_nxbtre_thumb_06402022_014041.jpg', 'AVAILABLE', true, '2026-12-04 18:51:00'),

  -- (4) Cánh Cam Và Mùa Hè - Tú Ngô (NXB Trẻ)
  ('c4000001-0000-4000-8000-000000000003', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Cánh Cam Và Mùa Hè', '6+',
   'Câu chuyện sinh động về hành trình của Cánh Cam – chú bọ rùa nhỏ sinh ra với đôi cánh không thể bay – cùng Cóc Cớm, ve sầu Ngáo Ngơ và chị Chuồn chuồn kim vượt qua đồng cỏ bao la để tìm đến vùng trời rộng mở, mang theo thông điệp chữa lành và lòng dũng cảm.',
   'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_15462026_024632.jpg', 'AVAILABLE', false, '2026-12-04 18:52:00'),

  -- (5) Khám Lớn Sài Gòn - Vương Hồng Sển (NXB Trẻ)
  ('c4000001-0000-4000-8000-000000000004', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Khám Lớn Sài Gòn', '14+',
   'Bản thảo cuối cùng của nhà biên khảo Vương Hồng Sển hoàn tất năm 1996, là tập thuật sự ảnh tư liệu quý giá ghi lại hình ảnh bên trong Khám Lớn Sài Gòn trước khi bị tháo dỡ cùng những dòng ghi chép bất khuất của các chiến sĩ cách mạng trên vách khám.',
   'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_01082026_020846.jpg', 'AVAILABLE', true, '2026-12-04 18:53:00'),

  -- (6) Chuyện Ta Truyện Tây - Phan Văn Trường (NXB Trẻ)
  ('c4000001-0000-4000-8000-000000000005', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Chuyện Ta Truyện Tây', 'Mọi lứa tuổi',
   'Tập truyện ngắn và tùy bút của GS. Phan Văn Trường kể lại những câu chuyện đời thường ở Sài Gòn và nhiều miền đất thế giới dưới góc nhìn ấm áp, hóm hỉnh, nhân hậu và tư duy hệ thống của một chuyên gia đàm phán quốc tế.',
   'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_28252026_042546.jpg', 'AVAILABLE', false, '2026-12-04 18:54:00'),

  -- (7) Cánh Đồng Bất Tận - Nguyễn Ngọc Tư (NXB Trẻ)
  ('c5000001-0000-4000-8000-000000000001', '858fe23e-6575-48cf-b916-990a1e25d94d', 'Cánh Đồng Bất Tận', '15+',
   'Tập truyện ngắn nổi tiếng của nhà văn Nguyễn Ngọc Tư khắc họa sự dữ dội, khốc liệt và phận người lênh đênh nơi sông nước miền Tây Nam Bộ qua cái nhìn đầy trắc ẩn, nơi bi kịch về nỗi mất mát và sự cô đơn chạm đến tận cùng cảm xúc.',
   'https://www.nxbtre.com.vn/Images/Book/copy_29_nxbtre_thumb_30122019_111202.jpg', 'AVAILABLE', true, '2026-12-04 19:05:00'),

  -- (8) Gió Nam Thầm Thì - Thất Vi (NXB Thanh Niên)
  ('c5000001-0000-4000-8000-000000000002', 'b5000001-0000-4000-8000-000000000001', 'Gió Nam Thầm Thì', '15+',
   'Tiểu thuyết ngôn tình hiện đại của tác giả Thất Vi (dịch giả Thu Ngân): “Tôi muốn đến một nơi, ngoài âm thanh của gió và lá cây thì không còn tiếng ồn ào nào khác. Tôi muốn yêu một người, muốn yêu cô ấy, chỉ yêu cô ấy. Trái tim tôi giống như biển cả. Còn em, em là gió, là sóng, là thủy triều, là mặt trăng tròn trên biển.”',
   'https://dinhtibooks.com.vn/images/products/2023/03/14/large/2d_gio-nam-tham-thi_1678768638.webp', 'AVAILABLE', false, '2026-12-04 19:06:00'),

  -- (9) Cá Voi Cô Đơn 3 - Hàm Yên (NXB Văn Học)
  ('c5000001-0000-4000-8000-000000000003', '09548b4f-cef8-4598-b4e7-9a5e489a36d6', 'Cá Voi Cô Đơn 3', '15+',
   'Tập 3 trong bộ tiểu thuyết cảm động của tác giả Hàm Yên (dịch giả Nguyễn Đức Vịnh) viết tiếp câu chuyện tình yêu chữa lành giữa Lạc Tĩnh Ngữ và Chiêm Hỷ, khi cả hai cùng vượt qua mặc cảm khiếm thính để bước sang trang mới hạnh phúc trọn vẹn.',
   'https://dinhtibooks.com.vn/images/products/2024/01/30/large/2d_ca-voi-co-don---tap-3_1706598526.webp', 'AVAILABLE', false, '2026-12-04 19:07:00')
ON CONFLICT ("BookID") DO NOTHING;

-- 4. Liên kết Sách - Tác giả (BookAuthors)
INSERT INTO public."BookAuthors" ("BookID", "AuthorID") VALUES
  ('c3000001-0000-4000-8000-000000000001', 'a3000001-0000-4000-8000-000000000001'), -- Sơn Nam
  ('c4000001-0000-4000-8000-000000000001', 'a4000001-0000-4000-8000-000000000001'), -- Trung Sỹ
  ('c4000001-0000-4000-8000-000000000002', '22e72343-db33-4b63-a748-a96b2b5cee81'), -- Nguyễn Nhật Ánh
  ('c4000001-0000-4000-8000-000000000003', 'a4000001-0000-4000-8000-000000000002'), -- Tú Ngô
  ('c4000001-0000-4000-8000-000000000004', 'a4000001-0000-4000-8000-000000000003'), -- Vương Hồng Sển
  ('c4000001-0000-4000-8000-000000000005', 'a4000001-0000-4000-8000-000000000004'), -- Phan Văn Trường
  ('c5000001-0000-4000-8000-000000000001', 'a5000001-0000-4000-8000-000000000001'), -- Nguyễn Ngọc Tư
  ('c5000001-0000-4000-8000-000000000002', 'a5000001-0000-4000-8000-000000000002'), -- Thất Vi
  ('c5000001-0000-4000-8000-000000000003', 'a5000001-0000-4000-8000-000000000003')  -- Hàm Yên
ON CONFLICT ("BookID", "AuthorID") DO NOTHING;

-- 5. Liên kết Sách - Thể loại (Dùng đúng CategoryID có sẵn trong DB)
INSERT INTO public."BookCategories" ("BookID", "CategoryID") VALUES
  ('c3000001-0000-4000-8000-000000000001', 'f83cd615-9494-4705-b045-2ecf5e66b21c'), -- Cổ điển
  ('c3000001-0000-4000-8000-000000000001', 'a1253883-7c6b-49d0-ae68-f017bacce089'), -- Tâm lý - Xã hội
  ('c4000001-0000-4000-8000-000000000001', 'a1253883-7c6b-49d0-ae68-f017bacce089'), -- Tâm lý - Xã hội
  ('c4000001-0000-4000-8000-000000000001', '383bcbc3-9521-4c1c-9c55-2906ef664c14'), -- Lịch sử
  ('c4000001-0000-4000-8000-000000000002', '8ea110c4-e6cd-4d1c-9016-acadbf411dd4'), -- Lãng mạn
  ('c4000001-0000-4000-8000-000000000002', 'a1253883-7c6b-49d0-ae68-f017bacce089'), -- Tâm lý - Xã hội
  ('c4000001-0000-4000-8000-000000000003', '45a8441f-1aaa-4389-8945-29c58d7a157e'), -- Giáo dục
  ('c4000001-0000-4000-8000-000000000003', '58d9e986-2a8e-43fc-ae2a-2717261f0b4f'), -- Phiêu lưu
  ('c4000001-0000-4000-8000-000000000004', '383bcbc3-9521-4c1c-9c55-2906ef664c14'), -- Lịch sử
  ('c4000001-0000-4000-8000-000000000005', 'a1253883-7c6b-49d0-ae68-f017bacce089'), -- Tâm lý - Xã hội
  ('c5000001-0000-4000-8000-000000000001', 'a1253883-7c6b-49d0-ae68-f017bacce089'), -- Tâm lý - Xã hội
  ('c5000001-0000-4000-8000-000000000001', 'f83cd615-9494-4705-b045-2ecf5e66b21c'), -- Cổ điển
  ('c5000001-0000-4000-8000-000000000002', '8ea110c4-e6cd-4d1c-9016-acadbf411dd4'), -- Lãng mạn
  ('c5000001-0000-4000-8000-000000000003', '8ea110c4-e6cd-4d1c-9016-acadbf411dd4'), -- Lãng mạn
  ('c5000001-0000-4000-8000-000000000003', 'a1253883-7c6b-49d0-ae68-f017bacce089')  -- Tâm lý - Xã hội
ON CONFLICT ("BookID", "CategoryID") DO NOTHING;

-- 6. Thêm 13 Bản sách vật lý (BookCopies) trạng thái AVAILABLE
INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES
  -- Điệu Nghệ Ở Đời (Giá bìa 165.000đ)
  ('d3000001-0000-4000-8000-000000000001', 'c3000001-0000-4000-8000-000000000001', 95, 'Sách đẹp như mới, bìa còn nguyên tem NXB Trẻ.', 115000.00, 'AVAILABLE', '2026-12-04 18:46:00'),
  ('d3000001-0000-4000-8000-000000000002', 'c3000001-0000-4000-8000-000000000001', 82, 'Hơi sờn nhẹ gáy dưới, ruột sách sạch đẹp không viết vẽ.', 90000.00, 'AVAILABLE', '2026-12-04 18:47:00'),
  -- Nhà Cũ Trong Phố Cũ (Giá bìa 110.000đ)
  ('d4000001-0000-4000-8000-000000000001', 'c4000001-0000-4000-8000-000000000001', 95, 'Sách mới đẹp, còn nguyên tem cào NXB Trẻ.', 78000.00, 'AVAILABLE', '2026-12-04 18:55:00'),
  -- Mắt Biếc (Giá bìa 120.000đ)
  ('d4000001-0000-4000-8000-000000000002', 'c4000001-0000-4000-8000-000000000002', 94, 'Ấn bản bìa đẹp, gáy thẳng không nếp gấp.', 85000.00, 'AVAILABLE', '2026-12-04 18:56:00'),
  ('d4000001-0000-4000-8000-000000000003', 'c4000001-0000-4000-8000-000000000002', 78, 'Bìa hơi sờn mép dưới, trang ruột sạch sẽ.', 62000.00, 'AVAILABLE', '2026-12-04 18:57:00'),
  -- Cánh Cam Và Mùa Hè (Giá bìa 95.000đ)
  ('d4000001-0000-4000-8000-000000000004', 'c4000001-0000-4000-8000-000000000003', 96, NULL, 68000.00, 'AVAILABLE', '2026-12-04 18:58:00'),
  -- Khám Lớn Sài Gòn (Giá bìa 178.000đ)
  ('d4000001-0000-4000-8000-000000000005', 'c4000001-0000-4000-8000-000000000004', 92, 'Sách sưu tầm giữ kỹ, ảnh tư liệu sắc nét.', 125000.00, 'AVAILABLE', '2026-12-04 18:59:00'),
  ('d4000001-0000-4000-8000-000000000006', 'c4000001-0000-4000-8000-000000000004', 80, 'Quăn nhẹ góc bìa trước, không rách trang.', 98000.00, 'AVAILABLE', '2026-12-04 19:00:00'),
  -- Chuyện Ta Truyện Tây (Giá bìa 85.000đ)
  ('d4000001-0000-4000-8000-000000000007', 'c4000001-0000-4000-8000-000000000005', 90, 'Sách sạch đẹp, đã bọc sẵn bìa kiếng.', 58000.00, 'AVAILABLE', '2026-12-04 19:01:00'),
  -- Cánh Đồng Bất Tận (Giá bìa 100.000đ)
  ('d5000001-0000-4000-8000-000000000001', 'c5000001-0000-4000-8000-000000000001', 93, 'Bìa đẹp, trang giấy không ố vàng.', 70000.00, 'AVAILABLE', '2026-12-04 19:08:00'),
  ('d5000001-0000-4000-8000-000000000002', 'c5000001-0000-4000-8000-000000000001', 79, 'Có vài nếp gấp nhỏ ở góc bìa trước.', 52000.00, 'AVAILABLE', '2026-12-04 19:09:00'),
  -- Gió Nam Thầm Thì (Giá bìa 238.000đ)
  ('d5000001-0000-4000-8000-000000000003', 'c5000001-0000-4000-8000-000000000002', 95, 'Sách dày 520 trang còn rất mới, tặng kèm bookmark.', 155000.00, 'AVAILABLE', '2026-12-04 19:10:00'),
  -- Cá Voi Cô Đơn 3 (Giá bìa 248.000đ)
  ('d5000001-0000-4000-8000-000000000004', 'c5000001-0000-4000-8000-000000000003', 94, 'Ấn bản bìa đẹp, gáy chắc chắn không bung keo.', 165000.00, 'AVAILABLE', '2026-12-04 19:11:00')
ON CONFLICT ("CopyID") DO NOTHING;

-- 7. Thêm ảnh chụp tình trạng bản sách (ImagesBookCopies)
INSERT INTO public."ImagesBookCopies" ("CopyID", "ImageUrl") VALUES
  ('d3000001-0000-4000-8000-000000000001', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_16302026_043006.jpg'),
  ('d4000001-0000-4000-8000-000000000001', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_19462026_024602.jpg'),
  ('d4000001-0000-4000-8000-000000000002', 'https://www.nxbtre.com.vn/Images/Book/copy_4_copy_9_nxbtre_thumb_06402022_014041.jpg'),
  ('d4000001-0000-4000-8000-000000000004', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_15462026_024632.jpg'),
  ('d4000001-0000-4000-8000-000000000005', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_01082026_020846.jpg'),
  ('d4000001-0000-4000-8000-000000000007', 'https://www.nxbtre.com.vn/Images/Book/nxbtre_thumb_28252026_042546.jpg'),
  ('d5000001-0000-4000-8000-000000000001', 'https://www.nxbtre.com.vn/Images/Book/copy_29_nxbtre_thumb_30122019_111202.jpg'),
  ('d5000001-0000-4000-8000-000000000003', 'https://dinhtibooks.com.vn/images/products/2023/03/14/large/2d_gio-nam-tham-thi_1678768638.webp'),
  ('d5000001-0000-4000-8000-000000000004', 'https://dinhtibooks.com.vn/images/products/2024/01/30/large/2d_ca-voi-co-don---tap-3_1706598526.webp');