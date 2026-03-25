-- ==========================
-- TABLE: NguoiDung
-- ==========================
CREATE TABLE NguoiDung (
    MaNguoiDung NVARCHAR(50) PRIMARY KEY,
    HoTen NVARCHAR(100),
    Email NVARCHAR(100),
    MatKhau NVARCHAR(200),
    VaiTro NVARCHAR(20),
    NgayTao DATETIME
);

-- ==========================
-- TABLE: ChatHistory
-- ==========================
CREATE TABLE ChatHistory (
    MaChat NVARCHAR(50) PRIMARY KEY,
    MaNguoiDung NVARCHAR(50),
    TinNhanNguoiDung NVARCHAR(MAX),
    PhanHoiAI NVARCHAR(MAX),
    ThoiGian DATETIME,
    FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung)
);

-- ==========================
-- TABLE: KnowledgeBase
-- ==========================
CREATE TABLE KnowledgeBase (
    MaData NVARCHAR(50) PRIMARY KEY,
    NoiDung NVARCHAR(MAX),
    LoaiData NVARCHAR(50),
    MaThamChieu NVARCHAR(50),
    NgayCapNhat DATETIME
);

-- ==========================
-- TABLE: LienHe
-- ==========================
CREATE TABLE LienHe (
    MaLienHe NVARCHAR(50) PRIMARY KEY,
    MaNguoiDung NVARCHAR(50),
    Ten NVARCHAR(100),
    Email NVARCHAR(100),
    NoiDung NVARCHAR(MAX),
    NgayGui DATETIME,
    FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung)
);

-- ==========================
-- TABLE: DiaDiem
-- ==========================
CREATE TABLE DiaDiem (
    MaDiaDiem NVARCHAR(50) PRIMARY KEY,
    TenDiaDiem NVARCHAR(200),
    NoiDung NVARCHAR(MAX),
    HinhAnhChinh NVARCHAR(255),
    Video360 NVARCHAR(255),
    ViTri NVARCHAR(200)
);

-- ==========================
-- TABLE: AmThuc
-- ==========================
CREATE TABLE AmThuc (
    MaMon NVARCHAR(50) PRIMARY KEY,
    MaDiaDiem NVARCHAR(50),
    TenMon NVARCHAR(200),
    MoTa NVARCHAR(MAX),
    HinhAnh NVARCHAR(255),
    FOREIGN KEY (MaDiaDiem) REFERENCES DiaDiem(MaDiaDiem)
);

-- ==========================
-- TABLE: AdminLog
-- ==========================
CREATE TABLE AdminLog (
    MaLog NVARCHAR(50) PRIMARY KEY,
    MaNguoiDung NVARCHAR(50),
    HanhDong NVARCHAR(200),
    ThoiGian DATETIME,
    DiaChiIP NVARCHAR(50),
    FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung)
);

-- ==========================
-- TABLE: Tour
-- ==========================
CREATE TABLE Tour (
    MaTour NVARCHAR(50) PRIMARY KEY,
    MaDiaDiem NVARCHAR(50),
    TenTour NVARCHAR(200),
    MoTa NVARCHAR(MAX),
    Gia FLOAT,
    NgayKhoiHanh DATETIME,
    SoCho INT,
    SoChoDaDat INT,
    FOREIGN KEY (MaDiaDiem) REFERENCES DiaDiem(MaDiaDiem)
);

-- ==========================
-- TABLE: Ve
-- ==========================
CREATE TABLE Ve (
    MaVe NVARCHAR(50) PRIMARY KEY,
    MaTour NVARCHAR(50),
    MaNguoiDung NVARCHAR(50),
    SoLuong INT,
    GiaTaiThoiDiemMua FLOAT,
    TrangThai NVARCHAR(20),
    NgayDat DATETIME,
    FOREIGN KEY (MaTour) REFERENCES Tour(MaTour),
    FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung)
);

-- ==========================
-- TABLE: ThanhToan
-- ==========================
CREATE TABLE ThanhToan (
    MaThanhToan NVARCHAR(50) PRIMARY KEY,
    MaVe NVARCHAR(50),
    MaNguoiDung NVARCHAR(50),
    PhuongThuc NVARCHAR(50),
    TrangThai NVARCHAR(20),
    NgayThanhToan DATETIME,
    SoTien FLOAT,
    FOREIGN KEY (MaVe) REFERENCES Ve(MaVe),
    FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung)
);

-- ==========================
-- TABLE: TourImages
-- ==========================
CREATE TABLE TourImages (
    MaAnh NVARCHAR(50) PRIMARY KEY,
    MaTour NVARCHAR(50),
    UrlAnh NVARCHAR(255),
    FOREIGN KEY (MaTour) REFERENCES Tour(MaTour)
);

-- ==========================
-- TABLE: DanhGia
-- ==========================
CREATE TABLE DanhGia (
    MaDanhGia NVARCHAR(50) PRIMARY KEY,
    MaTour NVARCHAR(50),
    MaNguoiDung NVARCHAR(50),
    Sao INT,
    NoiDung NVARCHAR(MAX),
    NgayDanhGia DATETIME,
    FOREIGN KEY (MaTour) REFERENCES Tour(MaTour),
    FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung)
);
