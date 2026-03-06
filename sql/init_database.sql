-- Script tạo Database và Tables cho ứng dụng Quản Lý Bán Hàng
CREATE DATABASE IF NOT EXISTS LTRWIN;
USE LTRWIN;

-- Bảng Thành Phố
CREATE TABLE IF NOT EXISTS ThanhPho (
    MaThanhPho VARCHAR(10) NOT NULL,
    TenThanhPho NVARCHAR(100) NOT NULL,
    PRIMARY KEY (MaThanhPho)
);

-- Bảng Khách Hàng
CREATE TABLE IF NOT EXISTS KhachHang (
    MaKH VARCHAR(10) NOT NULL,
    TenCty NVARCHAR(100) NOT NULL,
    DiaChi NVARCHAR(200),
    MaThanhPho VARCHAR(10),
    DienThoai VARCHAR(20),
    PRIMARY KEY (MaKH),
    FOREIGN KEY (MaThanhPho) REFERENCES ThanhPho(MaThanhPho)
);

-- Bảng Nhân Viên
CREATE TABLE IF NOT EXISTS NhanVien (
    MaNV VARCHAR(10) NOT NULL,
    Ho NVARCHAR(50) NOT NULL,
    Ten NVARCHAR(50) NOT NULL,
    Nu BIT DEFAULT 0,
    NgayNV DATE,
    DiaChi NVARCHAR(200),
    DienThoai VARCHAR(20),
    Hinh NVARCHAR(255), -- Đường dẫn hình ảnh hoặc base64
    PRIMARY KEY (MaNV)
);

-- Bảng Sản Phẩm
CREATE TABLE IF NOT EXISTS SanPham (
    MaSP VARCHAR(10) NOT NULL,
    TenSP NVARCHAR(100) NOT NULL,
    DonViTinh NVARCHAR(20),
    DonGia DECIMAL(18, 2) DEFAULT 0,
    Hinh NVARCHAR(255),
    PRIMARY KEY (MaSP)
);

-- Bảng Hóa Đơn
CREATE TABLE IF NOT EXISTS HoaDon (
    MaHD VARCHAR(10) NOT NULL,
    MaKH VARCHAR(10) NOT NULL,
    MaNV VARCHAR(10) NOT NULL,
    NgayLapHD DATE DEFAULT (CURRENT_DATE),
    NgayNhanHang DATE,
    PRIMARY KEY (MaHD),
    FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH),
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);

-- Bảng Chi Tiết Hóa Đơn
CREATE TABLE IF NOT EXISTS ChiTietHoaDon (
    MaHD VARCHAR(10) NOT NULL,
    MaSP VARCHAR(10) NOT NULL,
    SoLuong INT DEFAULT 1,
    DonGia DECIMAL(18, 2) DEFAULT 0, -- Lưu giá tại thời điểm bán
    PRIMARY KEY (MaHD, MaSP),
    FOREIGN KEY (MaHD) REFERENCES HoaDon(MaHD),
    FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP)
);

-- Dữ liệu mẫu (Mock Data)
INSERT INTO ThanhPho (MaThanhPho, TenThanhPho) VALUES 
('TP01', 'Hồ Chí Minh'),
('TP02', 'Hà Nội'),
('TP03', 'Đà Nẵng');

INSERT INTO NhanVien (MaNV, Ho, Ten, Nu, NgayNV, DiaChi, DienThoai) VALUES 
('NV01', 'Nguyễn', 'Văn A', 0, '2023-01-01', '123 Lê Lợi, Q1', '0901234567'),
('NV02', 'Trần', 'Thị B', 1, '2023-02-15', '456 Nguyễn Huệ, Q1', '0909876543');

INSERT INTO KhachHang (MaKH, TenCty, DiaChi, MaThanhPho, DienThoai) VALUES 
('KH01', 'Công ty ABC', '789 CMT8, Q3', 'TP01', '02838383838'),
('KH02', 'Công ty XYZ', '101 Hai Bà Trưng, Q1', 'TP01', '02839393939');

INSERT INTO SanPham (MaSP, TenSP, DonViTinh, DonGia) VALUES 
('SP01', 'Laptop Dell', 'Cái', 15000000),
('SP02', 'Chuột Logitech', 'Cái', 250000),
('SP03', 'Bàn phím cơ', 'Cái', 1200000);
