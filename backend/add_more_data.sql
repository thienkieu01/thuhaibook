\encoding UTF8

INSERT INTO public."BookCopies" ("CopyID", "BookID", "ConditionPercent", "DamageDescription", "Price", "Status", "CreatedAt") VALUES
  -- 1. Tây Du Ký ('537e2501-5a08-42cf-9054-a807e66bbee7') - 2 bản
  ('d9200001-0000-4000-8000-000000000001', '537e2501-5a08-42cf-9054-a807e66bbee7', 92, 'Bìa đẹp, gáy còn chắc chắn.', 85000.00, 'AVAILABLE', NOW()),
  ('d9200001-0000-4000-8000-000000000002', '537e2501-5a08-42cf-9054-a807e66bbee7', 78, 'Sờn nhẹ mép bìa, trang giấy sạch.', 62000.00, 'AVAILABLE', NOW()),

  -- 2. Nhà Giả Kim ('5cfc6059-c51d-4a82-906c-286d522a76e8') - 2 bản
  ('d9200001-0000-4000-8000-000000000003', '5cfc6059-c51d-4a82-906c-286d522a76e8', 95, 'Sách đẹp như mới, không nếp gấp.', 70000.00, 'AVAILABLE', NOW()),
  ('d9200001-0000-4000-8000-000000000004', '5cfc6059-c51d-4a82-906c-286d522a76e8', 84, 'Gáy hơi nhăn nhẹ, ruột sách nguyên vẹn.', 55000.00, 'AVAILABLE', NOW()),

  -- 3. 1984 ('4d1ca733-c0ca-4703-8389-c5e3d568cccf') - 1 bản
  ('d9200001-0000-4000-8000-000000000005', '4d1ca733-c0ca-4703-8389-c5e3d568cccf', 90, 'Bìa cứng cáp, chữ rõ nét.', 78000.00, 'AVAILABLE', NOW()),

  -- 4. Dune ('d008b8c4-2964-48e0-a678-8231ac268ab0') - 1 bản
  ('d9200001-0000-4000-8000-000000000006', 'd008b8c4-2964-48e0-a678-8231ac268ab0', 89, 'Sách dày đẹp, có xước nhẹ góc bìa.', 110000.00, 'AVAILABLE', NOW()),

  -- 5. The Shining ('ecdfee97-9a0a-4dd2-92cc-bdf7634e5756') - 1 bản
  ('d9200001-0000-4000-8000-000000000007', 'ecdfee97-9a0a-4dd2-92cc-bdf7634e5756', 85, 'Mép trang hơi ngả màu nhẹ theo thời gian.', 82000.00, 'AVAILABLE', NOW()),

  -- 6. Đồi Gió Hú ('bc0e7697-0799-42c5-9fbc-df3d7c1138a9') - 2 bản
  ('d9200001-0000-4000-8000-000000000008', 'bc0e7697-0799-42c5-9fbc-df3d7c1138a9', 93, 'Bìa đẹp, đã bọc bìa kiếng bảo vệ.', 76000.00, 'AVAILABLE', NOW()),
  ('d9200001-0000-4000-8000-000000000009', 'bc0e7697-0799-42c5-9fbc-df3d7c1138a9', 76, 'Gập nhẹ góc bìa sau, không rách.', 54000.00, 'AVAILABLE', NOW()),

  -- 7. Cuộc Đời Của Pi ('5c5b3574-d8c6-4ab4-9695-4912a7b07f47') - 1 bản
  ('d9200001-0000-4000-8000-000000000010', '5c5b3574-d8c6-4ab4-9695-4912a7b07f47', 91, 'Sách sạch đẹp, gáy thẳng.', 74000.00, 'AVAILABLE', NOW()),

  -- 8. Bắt Trẻ Đồng Xanh ('da5fa44b-cad7-4181-b517-8716e151464f') - 1 bản
  ('d9200001-0000-4000-8000-000000000011', 'da5fa44b-cad7-4181-b517-8716e151464f', 87, 'Bìa còn đẹp, có vết gấp nhỏ ở góc trang.', 66000.00, 'AVAILABLE', NOW()),

  -- 9. Không Gia Đình ('7a1d8137-632c-434b-9f4f-fcdec1a20004') - 1 bản
  ('d9200001-0000-4000-8000-000000000012', '7a1d8137-632c-434b-9f4f-fcdec1a20004', 90, 'Sách giữ kỹ, nội dung đầy đủ.', 80000.00, 'AVAILABLE', NOW()),

  -- 10. Hoàng Tử Bé ('877746e8-bb26-4790-9fcf-99ebc2a063e0') - 2 bản
  ('d9200001-0000-4000-8000-000000000013', '877746e8-bb26-4790-9fcf-99ebc2a063e0', 96, 'Bản đẹp như mới, tranh minh họa rõ nét.', 58000.00, 'AVAILABLE', NOW()),
  ('d9200001-0000-4000-8000-000000000014', '877746e8-bb26-4790-9fcf-99ebc2a063e0', 81, 'Hơi sờn nhẹ mép gáy, trang sạch đẹp.', 44000.00, 'AVAILABLE', NOW()),

  -- 11. Sherlock Holmes ('c3f38f99-cab5-4e3b-89f6-ba3d4d3edb60') - 1 bản
  ('d9200001-0000-4000-8000-000000000015', 'c3f38f99-cab5-4e3b-89f6-ba3d4d3edb60', 88, 'Bìa đẹp, gáy chắc chắn.', 86000.00, 'AVAILABLE', NOW()),

  -- 12. Bạch Dạ Hành ('480915b1-1ff0-4c62-9b72-09933cca4cb8') - 1 bản
  ('d9200001-0000-4000-8000-000000000016', '480915b1-1ff0-4c62-9b72-09933cca4cb8', 92, 'Sách dày, còn đẹp, không viết vẽ.', 95000.00, 'AVAILABLE', NOW()),

  -- 13. Kiêu Hãnh Và Định Kiến ('ddd5baa5-765e-4caf-93dc-d0d09265a42c') - 2 bản
  ('d9200001-0000-4000-8000-000000000017', 'ddd5baa5-765e-4caf-93dc-d0d09265a42c', 94, 'Bìa đẹp, giấy trắng sạch sẽ.', 89000.00, 'AVAILABLE', NOW()),
  ('d9200001-0000-4000-8000-000000000018', 'ddd5baa5-765e-4caf-93dc-d0d09265a42c', 79, 'Bìa hơi quăn nhẹ ở góc dưới.', 65000.00, 'AVAILABLE', NOW())
ON CONFLICT ("CopyID") DO NOTHING;

INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES
  -- Bài 1: Nhà Giả Kim ('5cfc6059-c51d-4a82-906c-286d522a76e8')
  ('b9100001-0000-4000-8000-000000000001', '5cfc6059-c51d-4a82-906c-286d522a76e8', '19187589-9cf0-4eeb-83b8-6e4625dd4c68', NULL,
   'Đọc lại Nhà Giả Kim lúc trưởng thành thấy thông điệp lắng nghe trái tim và dám đi theo hành trình của riêng mình vẫn rất chạm.',
   'PUBLISHED', NOW() - INTERVAL '5 days', NOW() - INTERVAL '5 days'),

  -- Bài 2: 1984 ('4d1ca733-c0ca-4703-8389-c5e3d568cccf')
  ('b9100001-0000-4000-8000-000000000002', '4d1ca733-c0ca-4703-8389-c5e3d568cccf', '8d02a84e-6d54-4791-b269-179c2f99899d', NULL,
   '1984 tạo cảm giác ngột ngạt và lạnh gáy ngay từ những chương đầu. Một cuốn kinh điển khiến người đọc phải suy nghĩ rất lâu về ngôn ngữ và kiểm soát.',
   'PUBLISHED', NOW() - INTERVAL '4 days', NOW() - INTERVAL '4 days'),

  -- Bài 3: Dune ('d008b8c4-2964-48e0-a678-8231ac268ab0')
  ('b9100001-0000-4000-8000-000000000003', 'd008b8c4-2964-48e0-a678-8231ac268ab0', '8aace06a-fa7b-4812-b564-ab0bab2e580b', NULL,
   'Xây dựng thế giới sa mạc Arrakis trong Dune quá đồ sộ và chi tiết. Ai thích khoa học viễn tưởng chính trị - sinh thái đọc cuốn này rất cuốn.',
   'PUBLISHED', NOW() - INTERVAL '3 days', NOW() - INTERVAL '3 days'),

  -- Bài 4: Hoàng Tử Bé ('877746e8-bb26-4790-9fcf-99ebc2a063e0')
  ('b9100001-0000-4000-8000-000000000004', '877746e8-bb26-4790-9fcf-99ebc2a063e0', 'd0438ba9-beb7-490f-8e0f-0938664b1c5d', NULL,
   'Mỗi lần mở Hoàng Tử Bé ra đọc lại là thấy một tầng ý nghĩa khác. Ngắn gọn, nhẹ nhàng nhưng nhiều câu khiến mình phải dừng lại chiêm nghiệm.',
   'PUBLISHED', NOW() - INTERVAL '2 days', NOW() - INTERVAL '2 days'),

  -- Bài 5: Kiêu Hãnh Và Định Kiến ('ddd5baa5-765e-4caf-93dc-d0d09265a42c')
  ('b9100001-0000-4000-8000-000000000005', 'ddd5baa5-765e-4caf-93dc-d0d09265a42c', 'e90851a4-1b00-4cab-9c66-37f59e75afd9', NULL,
   'Hội thoại dí dỏm và cách Elizabeth với Darcy thay đổi góc nhìn về nhau làm Kiêu Hãnh Và Định Kiến đọc mượt và giải trí cực kỳ.',
   'PUBLISHED', NOW() - INTERVAL '1 day', NOW() - INTERVAL '1 day')
ON CONFLICT ("PostID") DO NOTHING;

-- 2. Thêm các comment (ParentID trỏ tới bài viết tương ứng ở trên)
INSERT INTO public."BlogPosts" ("PostID", "BookID", "UserID", "ParentID", "Content", "Status", "CreatedAt", "UpdatedAt") VALUES
  -- Comment cho bài 1 (Nhà Giả Kim)
  ('b9100002-0000-4000-8000-000000000001', '5cfc6059-c51d-4a82-906c-286d522a76e8', '3c66779b-232b-452e-88ae-5c022e93f615', 'b9100001-0000-4000-8000-000000000001',
   'Mình cũng đọc lại cuốn này hồi năm cuối đại học, cảm giác khác hẳn lúc mới đọc.',
   'PUBLISHED', NOW() - INTERVAL '4 days 20 hours', NOW() - INTERVAL '4 days 20 hours'),
  ('b9100002-0000-4000-8000-000000000002', '5cfc6059-c51d-4a82-906c-286d522a76e8', '6226d42e-bc15-43d7-adba-e22480d14727', 'b9100001-0000-4000-8000-000000000001',
   'Đoạn ông thợ pha lê và Santiago trò chuyện là một trong những đoạn mình nhớ nhất.',
   'PUBLISHED', NOW() - INTERVAL '4 days 12 hours', NOW() - INTERVAL '4 days 12 hours'),

  -- Comment cho bài 2 (1984)
  ('b9100002-0000-4000-8000-000000000003', '4d1ca733-c0ca-4703-8389-c5e3d568cccf', '8aace06a-fa7b-4812-b564-ab0bab2e580b', 'b9100001-0000-4000-8000-000000000002',
   'Công nhận phần phụ lục về Newspeak càng đọc càng thấy đáng sợ.',
   'PUBLISHED', NOW() - INTERVAL '3 days 18 hours', NOW() - INTERVAL '3 days 18 hours'),

  -- Comment cho bài 3 (Dune)
  ('b9100002-0000-4000-8000-000000000004', 'd008b8c4-2964-48e0-a678-8231ac268ab0', '19187589-9cf0-4eeb-83b8-6e4625dd4c68', 'b9100001-0000-4000-8000-000000000003',
   'Đoạn đầu hơi nhiều thuật ngữ nhưng qua khỏi phần giới thiệu là cuốn hẳn.',
   'PUBLISHED', NOW() - INTERVAL '2 days 15 hours', NOW() - INTERVAL '2 days 15 hours'),
  ('b9100002-0000-4000-8000-000000000005', 'd008b8c4-2964-48e0-a678-8231ac268ab0', 'e90851a4-1b00-4cab-9c66-37f59e75afd9', 'b9100001-0000-4000-8000-000000000003',
   'Mình thích cách mô tả văn hóa người Fremen trên sa mạc.',
   'PUBLISHED', NOW() - INTERVAL '2 days 8 hours', NOW() - INTERVAL '2 days 8 hours'),

  -- Comment cho bài 4 (Hoàng Tử Bé)
  ('b9100002-0000-4000-8000-000000000006', '877746e8-bb26-4790-9fcf-99ebc2a063e0', '8d02a84e-6d54-4791-b269-179c2f99899d', 'b9100001-0000-4000-8000-000000000004',
   'Đoạn nói về "thuần hóa" và sự gắn bó luôn làm mình thấy ấm áp.',
   'PUBLISHED', NOW() - INTERVAL '1 day 20 hours', NOW() - INTERVAL '1 day 20 hours'),

  -- Comment cho bài 5 (Kiêu Hãnh Và Định Kiến)
  ('b9100002-0000-4000-8000-000000000007', 'ddd5baa5-765e-4caf-93dc-d0d09265a42c', '3c66779b-232b-452e-88ae-5c022e93f615', 'b9100001-0000-4000-8000-000000000005',
   'Mấy màn đối đáp châm biếm của bà Bennet với Mr. Bennet cười không nhặt được mồm.',
   'PUBLISHED', NOW() - INTERVAL '18 hours', NOW() - INTERVAL '18 hours'),
  ('b9100002-0000-4000-8000-000000000008', 'ddd5baa5-765e-4caf-93dc-d0d09265a42c', 'd0438ba9-beb7-490f-8e0f-0938664b1c5d', 'b9100001-0000-4000-8000-000000000005',
   'Đồng ý, đọc nhẹ nhàng mà nhân vật phát triển tâm lý rất thuyết phục.',
   'PUBLISHED', NOW() - INTERVAL '10 hours', NOW() - INTERVAL '10 hours')
ON CONFLICT ("PostID") DO NOTHING;

-- 3. Thêm lượt thích (Likes) cho các bài viết (tùy chọn từng user, không bắt buộc like hết)
INSERT INTO public."Likes" ("UserID", "PostID") VALUES
  -- Bài 1 (Nhà Giả Kim)
  ('19187589-9cf0-4eeb-83b8-6e4625dd4c68', 'b9100001-0000-4000-8000-000000000001'),
  ('3c66779b-232b-452e-88ae-5c022e93f615', 'b9100001-0000-4000-8000-000000000001'),
  ('6226d42e-bc15-43d7-adba-e22480d14727', 'b9100001-0000-4000-8000-000000000001'),

  -- Bài 2 (1984)
  ('8d02a84e-6d54-4791-b269-179c2f99899d', 'b9100001-0000-4000-8000-000000000002'),
  ('8aace06a-fa7b-4812-b564-ab0bab2e580b', 'b9100001-0000-4000-8000-000000000002'),

  -- Bài 3 (Dune)
  ('8aace06a-fa7b-4812-b564-ab0bab2e580b', 'b9100001-0000-4000-8000-000000000003'),
  ('19187589-9cf0-4eeb-83b8-6e4625dd4c68', 'b9100001-0000-4000-8000-000000000003'),
  ('e90851a4-1b00-4cab-9c66-37f59e75afd9', 'b9100001-0000-4000-8000-000000000003'),

  -- Bài 4 (Hoàng Tử Bé)
  ('d0438ba9-beb7-490f-8e0f-0938664b1c5d', 'b9100001-0000-4000-8000-000000000004'),
  ('8d02a84e-6d54-4791-b269-179c2f99899d', 'b9100001-0000-4000-8000-000000000004'),
  ('6226d42e-bc15-43d7-adba-e22480d14727', 'b9100001-0000-4000-8000-000000000004'),

  -- Bài 5 (Kiêu Hãnh Và Định Kiến)
  ('e90851a4-1b00-4cab-9c66-37f59e75afd9', 'b9100001-0000-4000-8000-000000000005'),
  ('3c66779b-232b-452e-88ae-5c022e93f615', 'b9100001-0000-4000-8000-000000000005'),
  ('d0438ba9-beb7-490f-8e0f-0938664b1c5d', 'b9100001-0000-4000-8000-000000000005')
ON CONFLICT ("UserID", "PostID") DO NOTHING;
