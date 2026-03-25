--------------------------------------------------
-- DỮ LIỆU CHO TẤT CẢ CÁC BẢNG
--------------------------------------------------

-- NguoiDung
INSERT INTO NguoiDung VALUES
('ND001', N'Nguyễn Văn A', 'a@example.com', 'mk123', N'User', GETDATE()),
('ND002', N'Trần Thị B', 'b@example.com', 'mk123', N'User', GETDATE()),
('ND003', N'Lê Văn C', 'c@example.com', 'mk123', N'Admin', GETDATE()),
('ND004', N'Phạm Thị D', 'd@example.com', 'mk123', N'User', GETDATE());

--------------------------------------------------

-- ChatHistory
INSERT INTO ChatHistory VALUES
('CH001', 'ND001', N'Xin chào', N'Chào bạn', GETDATE()),
('CH002', 'ND002', N'Hỏi thông tin', N'Tôi sẽ hỗ trợ', GETDATE()),
('CH003', 'ND003', N'Cập nhật dữ liệu', N'Đã xử lý', GETDATE()),
('CH004', 'ND004', N'Tour nào hot', N'Có tour Bà Nà', GETDATE());

--------------------------------------------------

-- KnowledgeBase
INSERT INTO KnowledgeBase VALUES
('KB001', N'Giới thiệu Đà Nẵng', N'Thông tin', NULL, GETDATE()),
('KB002', N'Lịch sử thành phố', N'Lịch sử', NULL, GETDATE()),
('KB003', N'Ẩm thực đặc sản', N'Ẩm thực', NULL, GETDATE()),
('KB004', N'Các điểm du lịch nổi bật', N'Du lịch', NULL, GETDATE());

--------------------------------------------------

-- LienHe
INSERT INTO LienHe VALUES
('LH001', 'ND001', N'Nguyễn Văn A', 'a@example.com', N'Tôi cần hỗ trợ', GETDATE()),
('LH002', 'ND002', N'Trần Thị B', 'b@example.com', N'Không đăng nhập được', GETDATE()),
('LH003', 'ND003', N'Lê Văn C', 'c@example.com', N'Lỗi tour', GETDATE()),
('LH004', 'ND004', N'Phạm Thị D', 'd@example.com', N'Thanh toán bị lỗi', GETDATE());

--------------------------------------------------

-- DiaDiem
INSERT INTO DiaDiem VALUES
('DD001', N'Bà Nà Hills', N'Khu du lịch nổi tiếng', 'bana.jpg', 'bana360.mp4', N'Đà Nẵng'),
('DD002', N'Biển Mỹ Khê', N'Bãi biển đẹp', 'mykhe.jpg', 'mykhe360.mp4', N'Đà Nẵng'),
('DD003', N'Ngũ Hành Sơn', N'Danh thắng tự nhiên', 'nguhanhson.jpg', 'nguhanhson360.mp4', N'Đà Nẵng'),
('DD004', N'Asia Park', N'Công viên giải trí', 'asiapark.jpg', 'asiapark360.mp4', N'Đà Nẵng');

--------------------------------------------------

-- AmThuc
INSERT INTO AmThuc VALUES
('AT001', 'DD001', N'Bánh mì Bà Nà', N'Đặc sản tại Bà Nà', 'banhmi.jpg'),
('AT002', 'DD002', N'Hải sản Mỹ Khê', N'Tươi ngon', 'haisan.jpg'),
('AT003', 'DD003', N'Mì Quảng', N'Đặc sản miền Trung', 'miquang.jpg'),
('AT004', 'DD004', N'Kem Hàn Quốc', N'Có tại Asia Park', 'kem.jpg');

--------------------------------------------------

-- AdminLog
INSERT INTO AdminLog VALUES
('AL001', 'ND003', N'Thêm địa điểm mới', GETDATE(), '192.168.1.1'),
('AL002', 'ND003', N'Xóa tour', GETDATE(), '192.168.1.1'),
('AL003', 'ND003', N'Sửa thông tin người dùng', GETDATE(), '192.168.1.1'),
('AL004', 'ND003', N'Xem báo cáo', GETDATE(), '192.168.1.1');

--------------------------------------------------

-- Tour
INSERT INTO Tour VALUES
('T001', 'DD001', N'Tour Bà Nà 1 ngày', N'Trải nghiệm cáp treo', 850000, GETDATE(), 30, 10),
('T002', 'DD002', N'Tour biển Mỹ Khê', N'Tắm biển và ăn hải sản', 500000, GETDATE(), 25, 8),
('T003', 'DD003', N'Tour Ngũ Hành Sơn', N'Tham quan động và chùa', 400000, GETDATE(), 20, 5),
('T004', 'DD004', N'Tour Asia Park', N'Vé vào cổng + trò chơi', 600000, GETDATE(), 40, 12);

--------------------------------------------------

-- Ve
INSERT INTO Ve VALUES
('V001', 'T001', 'ND001', 2, 850000, N'Da thanh toan', GETDATE()),
('V002', 'T002', 'ND002', 1, 500000, N'Cho thanh toan', GETDATE()),
('V003', 'T003', 'ND003', 3, 400000, N'Da thanh toan', GETDATE()),
('V004', 'T004', 'ND004', 1, 600000, N'Cho thanh toan', GETDATE());

--------------------------------------------------

-- ThanhToan
INSERT INTO ThanhToan VALUES
('TT001', 'V001', 'ND001', N'Momo', N'Thanh cong', GETDATE(), 1700000),
('TT002', 'V002', 'ND002', N'ZaloPay', N'That bai', GETDATE(), 500000),
('TT003', 'V003', 'ND003', N'Cash', N'Thanh cong', GETDATE(), 1200000),
('TT004', 'V004', 'ND004', N'VNPay', N'Cho xu ly', GETDATE(), 600000);

--------------------------------------------------

-- TourImages
INSERT INTO TourImages VALUES
('IMG001', 'T001', 'bana1.jpg'),
('IMG002', 'T002', 'mykhe1.jpg'),
('IMG003', 'T003', 'nguhanhson1.jpg'),
('IMG004', 'T004', 'asiapark1.jpg');

--------------------------------------------------

-- DanhGia
INSERT INTO DanhGia VALUES
('DG001', 'T001', 'ND001', 5, N'Tuyệt vời', GETDATE()),
('DG002', 'T002', 'ND002', 4, N'Rất tốt', GETDATE()),
('DG003', 'T003', 'ND003', 5, N'Đáng trải nghiệm', GETDATE()),
('DG004', 'T004', 'ND004', 3, N'Ổn', GETDATE());
