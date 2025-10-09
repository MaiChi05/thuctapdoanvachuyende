-- Tạo cơ sở dữ liệu
CREATE DATABASE SHOPDUNGCUNHABEP2;
USE SHOPDUNGCUNHABEP2;



-- ======================
-- TẠO CƠ SỞ DỮ LIỆU
-- ======================
IF DB_ID('ShopDoDungNhaBep2') IS NOT NULL
    DROP DATABASE ShopDoDungNhaBep2;
GO
CREATE DATABASE ShopDoDungNhaBep2;
GO
USE ShopDoDungNhaBep2;
GO

-- ======================
-- BẢNG NGUOIDUNG
-- ======================
CREATE TABLE NguoiDung (
    MaNguoiDung INT IDENTITY(1,1) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) UNIQUE NOT NULL,
    MatKhau NVARCHAR(255) NOT NULL,
    VaiTro NVARCHAR(20) CHECK (VaiTro IN ('KhachHang', 'QuanTri', 'NguoiBan')),
    NgayTao DATETIME DEFAULT GETDATE()
);
GO

-- ======================
-- BẢNG DANHMUC
-- ======================
CREATE TABLE DanhMuc (
    MaDanhMuc INT IDENTITY(1,1) PRIMARY KEY,
    TenDanhMuc NVARCHAR(100) NOT NULL
);
GO

-- ======================
-- BẢNG SANPHAM
-- ======================
CREATE TABLE SanPham (
    MaSanPham INT IDENTITY(1,1) PRIMARY KEY,
    TenSanPham NVARCHAR(200) NOT NULL,
    Gia DECIMAL(12,2) NOT NULL,
    SoLuong INT DEFAULT 0,
    MaDanhMuc INT,
    MaNguoiBan INT,
    HinhAnh NVARCHAR(255),
    MoTa NVARCHAR(1000),
    NgayTao DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (MaDanhMuc) REFERENCES DanhMuc(MaDanhMuc),
    FOREIGN KEY (MaNguoiBan) REFERENCES NguoiDung(MaNguoiDung)
);
GO

-- ======================
-- BẢNG DONHANG
-- ======================
CREATE TABLE DonHang (
    MaDonHang INT IDENTITY(1,1) PRIMARY KEY,
    MaKhachHang INT NOT NULL,
    NgayDat DATETIME DEFAULT GETDATE(),
    TrangThai NVARCHAR(50) DEFAULT 'ChoXacNhan',
    TongTien DECIMAL(12,2) DEFAULT 0,
    DiaChiGiaoHang NVARCHAR(255),
    FOREIGN KEY (MaKhachHang) REFERENCES NguoiDung(MaNguoiDung)
);
GO

-- ======================
-- BẢNG CHITIETDONHANG
-- ======================
CREATE TABLE ChiTietDonHang (
    MaChiTiet INT IDENTITY(1,1) PRIMARY KEY,
    MaDonHang INT NOT NULL,
    MaSanPham INT NOT NULL,
    SoLuong INT NOT NULL,
    Gia DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (MaDonHang) REFERENCES DonHang(MaDonHang),
    FOREIGN KEY (MaSanPham) REFERENCES SanPham(MaSanPham)
);
GO

-- ======================
-- BẢNG DANHGIA
-- ======================
CREATE TABLE DanhGia (
    MaDanhGia INT IDENTITY(1,1) PRIMARY KEY,
    MaSanPham INT NOT NULL,
    MaNguoiDung INT NOT NULL,
    SoSao INT CHECK (SoSao BETWEEN 1 AND 5),
    BinhLuan NVARCHAR(1000),
    NgayDanhGia DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (MaSanPham) REFERENCES SanPham(MaSanPham),
    FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung)
);
GO

-- ======================
-- BẢNG KHUYENMAI
-- ======================
CREATE TABLE KhuyenMai (
    MaKhuyenMai INT IDENTITY(1,1) PRIMARY KEY,
    TenKhuyenMai NVARCHAR(100),
    MoTa NVARCHAR(500),
    PhanTramGiam INT CHECK (PhanTramGiam BETWEEN 0 AND 100),
	NgayBatDau DATETIME,
    NgayKetThuc DATETIME
);
GO

-- ======================
-- BẢNG SANPHAM_KHUYENMAI
-- ======================
CREATE TABLE SanPham_KhuyenMai (
    MaSPKM INT IDENTITY(1,1) PRIMARY KEY,
    MaSanPham INT NOT NULL,
    MaKhuyenMai INT NOT NULL,
    NgayApDung DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (MaSanPham) REFERENCES SanPham(MaSanPham),
    FOREIGN KEY (MaKhuyenMai) REFERENCES KhuyenMai(MaKhuyenMai),
    CONSTRAINT UQ_SP_KM UNIQUE (MaSanPham, MaKhuyenMai)
);
GO

-- ======================
-- DỮ LIỆU MẪU
-- ======================

-- Người dùng
INSERT INTO NguoiDung (HoTen, Email, MatKhau, VaiTro) VALUES
(N'Phạm Thị D', 'd@email.com', '123456', 'KhachHang'),  -- ID = 1
(N'Trần Văn A', 'a@email.com', '654321', 'KhachHang'),  -- ID = 2
(N'Admin', 'admin@example.com', 'admin123', 'QuanTri'), -- ID = 3
(N'Nguyễn Văn Bán 1', 'ban1@example.com', '123456', 'NguoiBan'), -- ID = 4
(N'Nguyễn Văn Bán 2', 'ban2@example.com', '123456', 'NguoiBan'); -- ID = 5

-- Danh mục
INSERT INTO DanhMuc (TenDanhMuc) VALUES
(N'Nồi cơm điện'),
(N'Chảo chống dính'),
(N'Dao bếp'),
(N'Bàn ăn'),
(N'Tủ lạnh');

-- Sản phẩm
INSERT INTO SanPham (TenSanPham, Gia, SoLuong, MaDanhMuc, MaNguoiBan, MoTa, HinhAnh) VALUES
(N'Nồi cơm điện Sharp', 1500000, 20, 1, 4, N'Nồi cơm điện dung tích 1.8L', NULL), -- ID = 1
(N'Chảo chống dính Sunhouse', 500000, 50, 2, 4, N'Chảo chống dính bền đẹp', NULL), -- ID = 2
(N'Dao bếp inox', 120000, 100, 3, 5, N'Dao bếp sắc bén', NULL), -- ID = 3
(N'Bàn ăn gỗ', 2500000, 10, 4, 5, N'Bàn ăn gia đình 6 người', NULL), -- ID = 4
(N'Tủ lạnh Kangaroo', 8000000, 5, 5, 4, N'Tủ lạnh 181 lít tiết kiệm điện', NULL); -- ID = 5

-- Đơn hàng
INSERT INTO DonHang (MaKhachHang, TrangThai, TongTien, DiaChiGiaoHang) VALUES
(1, 'ChoXacNhan', 1500000, N'Hà Nội'),     -- ID = 1
(1, 'DangGiao', 5120000, N'Hồ Chí Minh');  -- ID = 2

-- Chi tiết đơn hàng
INSERT INTO ChiTietDonHang (MaDonHang, MaSanPham, SoLuong, Gia) VALUES
(1, 1, 1, 1500000),  -- Nồi cơm điện Sharp
(2, 2, 2, 500000),   -- Chảo chống dính Sunhouse
(2, 3, 1, 120000);   -- Dao bếp inox

-- Đánh giá
INSERT INTO DanhGia (MaSanPham, MaNguoiDung, SoSao, BinhLuan) VALUES
(1, 1, 5, N'Nồi cơm nấu cơm ngon'),
(2, 1, 4, N'Chảo chống dính tốt, dễ vệ sinh'),
(3, 1, 5, N'Dao sắc, cắt thịt rất tốt');

-- Khuyến mãi
INSERT INTO KhuyenMai (TenKhuyenMai, MoTa, PhanTramGiam, NgayBatDau, NgayKetThuc) VALUES
(N'Giảm giá hè cho đồ bếp', N'Áp dụng cho các sản phẩm nhà bếp mùa hè', 10, '2025-06-01', '2025-06-30'),
(N'Black Friday Dụng cụ bếp', N'Ưu đãi lớn dịp Black Friday cho toàn bộ dụng cụ bếp', 50, '2025-11-25', '2025-11-30');

-- Gán khuyến mãi cho sản phẩm
INSERT INTO SanPham_KhuyenMai (MaSanPham, MaKhuyenMai) VALUES
(1, 1), -- Nồi cơm điện Sharp -> Giảm giá hè
(2, 1), -- Chảo chống dính Sunhouse -> Giảm giá hè
(3, 2), -- Dao bếp inox -> Black Friday
(4, 2), -- Bàn ăn gỗ -> Black Friday
(5, 2); -- Tủ lạnh Kangaroo -> Black Friday
GO

-- Kiểm tra
SELECT * FROM NguoiDung;
SELECT * FROM SanPham;
SELECT * FROM DonHang;
SELECT * FROM ChiTietDonHang;
SELECT * FROM DanhGia;
SELECT * FROM KhuyenMai;
SELECT * FROM SanPham_KhuyenMai;