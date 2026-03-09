SET SERVEROUTPUT ON;

CREATE TABLE HangSX (
MaHangSX VARCHAR2(10) CONSTRAINT pk_hangsx PRIMARY KEY,
TenHang VARCHAR2(30) NOT NULL,
DiaChi VARCHAR2(50),
SoDT VARCHAR2(15),

Email VARCHAR2(50)
);
CREATE TABLE SanPham (
MaSP VARCHAR2(10) CONSTRAINT pk_sanpham PRIMARY KEY,
MaHangSX VARCHAR2(10) REFERENCES HangSX(MaHangSX),
TenSP VARCHAR2(50) NOT NULL,
SoLuong NUMBER(10),
MauSac VARCHAR2(20),
GiaBan NUMBER(15,2),
DonViTinh VARCHAR2(15),
MoTa CLOB
);
CREATE TABLE NhanVien (
MaNV VARCHAR2(10) CONSTRAINT pk_nhanvien PRIMARY KEY,
TenNV VARCHAR2(50) NOT NULL,
GioiTinh VARCHAR2(10),
DiaChi VARCHAR2(100),
SoDT VARCHAR2(15),
Email VARCHAR2(50),
TenPhong VARCHAR2(30)
);
CREATE TABLE PNhap (
SoHDN VARCHAR2(10) CONSTRAINT pk_pnhap PRIMARY KEY,
NgayNhap DATE,
MaNV VARCHAR2(10) REFERENCES NhanVien(MaNV)
);
CREATE TABLE Nhap (
SoHDN VARCHAR2(10) REFERENCES PNhap(SoHDN),
MaSP VARCHAR2(10) REFERENCES SanPham(MaSP),
SoLuongN NUMBER(10),
DonGiaN NUMBER(15,2),
CONSTRAINT pk_nhap PRIMARY KEY (SoHDN, MaSP)
);
CREATE TABLE PXuat (
SoHDX VARCHAR2(10) CONSTRAINT pk_pxuat PRIMARY KEY,
NgayXuat DATE,
MaNV VARCHAR2(10) REFERENCES NhanVien(MaNV)
);
CREATE TABLE Xuat (
SoHDX VARCHAR2(10) REFERENCES PXuat(SoHDX),
MaSP VARCHAR2(10) REFERENCES SanPham(MaSP),
SoLuongX NUMBER(10),
CONSTRAINT pk_xuat PRIMARY KEY (SoHDX, MaSP)
);

INSERT INTO HangSX VALUES ('HSX01','Samsung','Hàn Quốc','0901111111','samsung@gmail.com');
INSERT INTO HangSX VALUES ('HSX02','Apple','Mỹ','0902222222','apple@gmail.com');
INSERT INTO HangSX VALUES ('HSX03','Xiaomi','Trung Quốc','0903333333','xiaomi@gmail.com');
INSERT INTO HangSX VALUES ('HSX04','Sony','Nhật Bản','0904444444','sony@gmail.com');
INSERT INTO HangSX VALUES ('HSX05','Dell','Mỹ','0905555555','dell@gmail.com');
INSERT INTO SanPham VALUES ('SP01','HSX01','Galaxy S23',50,'Đen',20000000,'Chiếc','Điện thoại Samsung');
INSERT INTO SanPham VALUES ('SP02','HSX02','iPhone 15',40,'Trắng',30000000,'Chiếc','Điện thoại Apple');
INSERT INTO SanPham VALUES ('SP03','HSX03','Xiaomi 13',60,'Xanh',15000000,'Chiếc','Điện thoại Xiaomi');
INSERT INTO SanPham VALUES ('SP04','HSX04','Sony Headphone',30,'Đen',5000000,'Cái','Tai nghe Sony');
INSERT INTO SanPham VALUES ('SP05','HSX05','Dell XPS 13',20,'Bạc',35000000,'Chiếc','Laptop Dell');
INSERT INTO NhanVien VALUES ('NV01','Nguyễn Văn A','Nam','Hà Nội','0911111111','nva@gmail.com','Kế toán');
INSERT INTO NhanVien VALUES ('NV02','Trần Thị B','Nữ','TP.HCM','0922222222','ttb@gmail.com','Kinh doanh');
INSERT INTO NhanVien VALUES ('NV03','Lê Văn C','Nam','Đà Nẵng','0933333333','lvc@gmail.com','Kho');
INSERT INTO NhanVien VALUES ('NV04','Phạm Thị D','Nữ','Cần Thơ','0944444444','ptd@gmail.com','Nhân sự');
INSERT INTO PNhap VALUES ('HDN01',DATE '2025-03-01','NV03');
INSERT INTO PNhap VALUES ('HDN02',DATE '2025-03-02','NV03');
INSERT INTO PNhap VALUES ('HDN03',DATE '2025-03-03','NV01');
INSERT INTO Nhap VALUES ('HDN01','SP01',20,18000000);
INSERT INTO Nhap VALUES ('HDN01','SP03',15,13000000);
INSERT INTO Nhap VALUES ('HDN02','SP02',10,28000000);
INSERT INTO Nhap VALUES ('HDN03','SP05',5,33000000);
INSERT INTO PXuat VALUES ('HDX01',DATE '2025-03-05','NV02');
INSERT INTO PXuat VALUES ('HDX02',DATE '2025-03-06','NV02');
INSERT INTO Xuat VALUES ('HDX01','SP01',5);
INSERT INTO Xuat VALUES ('HDX01','SP02',3);
INSERT INTO Xuat VALUES ('HDX02','SP03',4);
COMMIT;

SELECT * FROM HangSX;
SELECT * FROM SanPham;
SELECT * FROM NhanVien;
SELECT * FROM PNhap;
SELECT * FROM Nhap;
SELECT * FROM PXuat;
SELECT * FROM Xuat;

CREATE OR REPLACE PROCEDURE sp_NhapHangSX(
    p_MaHangSX VARCHAR2,
    p_TenHang VARCHAR2,
    p_DiaChi VARCHAR2,
    p_SoDT VARCHAR2,
    p_Email VARCHAR2
)
AS
    v_count NUMBER;
BEGIN

    SELECT COUNT(*) INTO v_count
    FROM HangSX
    WHERE TenHang = p_TenHang;

    IF v_count > 0 THEN
        DBMS_OUTPUT.PUT_LINE('Ten hang da ton tai');
    ELSE
        INSERT INTO HangSX
        VALUES(p_MaHangSX, p_TenHang, p_DiaChi, p_SoDT, p_Email);

        DBMS_OUTPUT.PUT_LINE('Them hang san xuat thanh cong');
    END IF;

END;
/


CREATE OR REPLACE PROCEDURE sp_NhapSP(
    p_MaSP VARCHAR2,
    p_TenHang VARCHAR2,
    p_TenSP VARCHAR2,
    p_SoLuong NUMBER,
    p_MauSac VARCHAR2,
    p_GiaBan NUMBER,
    p_DonViTinh VARCHAR2,
    p_MoTa CLOB
)
AS
    v_MaHangSX VARCHAR2(10);
    v_count NUMBER;
BEGIN
    SELECT MaHangSX INTO v_MaHangSX
    FROM HangSX
    WHERE TenHang = p_TenHang;
    SELECT COUNT(*) INTO v_count
    FROM SanPham
    WHERE MaSP = p_MaSP;
    IF v_count > 0 THEN
        UPDATE SanPham
        SET TenSP = p_TenSP,
            SoLuong = p_SoLuong,
            MauSac = p_MauSac,
            GiaBan = p_GiaBan,
            DonViTinh = p_DonViTinh,
            MoTa = p_MoTa
        WHERE MaSP = p_MaSP;
        DBMS_OUTPUT.PUT_LINE('Cap nhat san pham');
    ELSE
        INSERT INTO SanPham
        VALUES(p_MaSP, v_MaHangSX, p_TenSP, p_SoLuong, p_MauSac, p_GiaBan, p_DonViTinh, p_MoTa);
        DBMS_OUTPUT.PUT_LINE('Them san pham');
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Ten hang khong ton tai');
END;
/

CREATE OR REPLACE PROCEDURE sp_xoaHangSX(
    p_TenHang VARCHAR2
)
AS
    v_MaHangSX VARCHAR2(10);
BEGIN

    SELECT MaHangSX INTO v_MaHangSX
    FROM HangSX
    WHERE TenHang = p_TenHang;

    DELETE FROM SanPham
    WHERE MaHangSX = v_MaHangSX;

    DELETE FROM HangSX
    WHERE MaHangSX = v_MaHangSX;

    DBMS_OUTPUT.PUT_LINE('Da xoa hang san xuat');

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Ten hang khong ton tai');

END;
/

CREATE OR REPLACE PROCEDURE sp_NhapNhanVien(
    p_MaNV VARCHAR2,
    p_TenNV VARCHAR2,
    p_GioiTinh VARCHAR2,
    p_DiaChi VARCHAR2,
    p_SoDT VARCHAR2,
    p_Email VARCHAR2,
    p_TenPhong VARCHAR2,
    p_Flag NUMBER
)
AS
BEGIN

    IF p_Flag = 0 THEN

        UPDATE NhanVien
        SET TenNV = p_TenNV,
            GioiTinh = p_GioiTinh,
            DiaChi = p_DiaChi,
            SoDT = p_SoDT,
            Email = p_Email,
            TenPhong = p_TenPhong
        WHERE MaNV = p_MaNV;

        DBMS_OUTPUT.PUT_LINE('Cap nhat nhan vien');

    ELSE

        INSERT INTO NhanVien
        VALUES(p_MaNV, p_TenNV, p_GioiTinh, p_DiaChi, p_SoDT, p_Email, p_TenPhong);

        DBMS_OUTPUT.PUT_LINE('Them nhan vien');

    END IF;

END;
/

CREATE OR REPLACE PROCEDURE sp_NhapHang(
    p_SoHDN VARCHAR2,
    p_MaSP VARCHAR2,
    p_MaNV VARCHAR2,
    p_NgayNhap DATE,
    p_SoLuongN NUMBER,
    p_DonGiaN NUMBER
)
AS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count FROM SanPham WHERE MaSP = p_MaSP;
    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('MaSP khong ton tai');
        RETURN;
    END IF;
    SELECT COUNT(*) INTO v_count FROM NhanVien WHERE MaNV = p_MaNV;
    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('MaNV khong ton tai');
        RETURN;
    END IF;
    SELECT COUNT(*) INTO v_count FROM PNhap WHERE SoHDN = p_SoHDN;
    IF v_count > 0 THEN
        UPDATE Nhap
        SET SoLuongN = p_SoLuongN,
            DonGiaN = p_DonGiaN
        WHERE SoHDN = p_SoHDN
        AND MaSP = p_MaSP;
    ELSE
        INSERT INTO PNhap
        VALUES(p_SoHDN, p_NgayNhap, p_MaNV);

        INSERT INTO Nhap
        VALUES(p_SoHDN, p_MaSP, p_SoLuongN, p_DonGiaN);
    END IF;
END;
/

CREATE OR REPLACE PROCEDURE sp_NhapHang(
    p_SoHDN VARCHAR2,
    p_MaSP VARCHAR2,
    p_MaNV VARCHAR2,
    p_NgayNhap DATE,
    p_SoLuongN NUMBER,
    p_DonGiaN NUMBER
)
AS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count FROM SanPham WHERE MaSP = p_MaSP;
    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('MaSP khong ton tai');
        RETURN;
    END IF;

    SELECT COUNT(*) INTO v_count FROM NhanVien WHERE MaNV = p_MaNV;
    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('MaNV khong ton tai');
        RETURN;
    END IF;
    SELECT COUNT(*) INTO v_count FROM PNhap WHERE SoHDN = p_SoHDN;
    IF v_count > 0 THEN
        UPDATE Nhap
        SET SoLuongN = p_SoLuongN,
            DonGiaN = p_DonGiaN
        WHERE SoHDN = p_SoHDN
        AND MaSP = p_MaSP;
    ELSE
        INSERT INTO PNhap
        VALUES(p_SoHDN, p_NgayNhap, p_MaNV);
        INSERT INTO Nhap
        VALUES(p_SoHDN, p_MaSP, p_SoLuongN, p_DonGiaN);
    END IF;
END;
/

CREATE OR REPLACE PROCEDURE sp_XuatHang(
    p_SoHDX VARCHAR2,
    p_MaSP VARCHAR2,
    p_MaNV VARCHAR2,
    p_NgayXuat DATE,
    p_SoLuongX NUMBER
)
AS
    v_count NUMBER;
    v_soluong NUMBER;
BEGIN

    SELECT SoLuong INTO v_soluong
    FROM SanPham
    WHERE MaSP = p_MaSP;

    IF p_SoLuongX > v_soluong THEN
        DBMS_OUTPUT.PUT_LINE('Khong du hang');
        RETURN;
    END IF;

    SELECT COUNT(*) INTO v_count FROM PXuat WHERE SoHDX = p_SoHDX;

    IF v_count > 0 THEN

        UPDATE Xuat
        SET SoLuongX = p_SoLuongX
        WHERE SoHDX = p_SoHDX
        AND MaSP = p_MaSP;

    ELSE

        INSERT INTO PXuat
        VALUES(p_SoHDX, p_NgayXuat, p_MaNV);

        INSERT INTO Xuat
        VALUES(p_SoHDX, p_MaSP, p_SoLuongX);

    END IF;

END;
/

CREATE OR REPLACE PROCEDURE sp_XoaNhanVien(
    p_MaNV VARCHAR2
)
AS
    v_count NUMBER;
BEGIN

    SELECT COUNT(*) INTO v_count
    FROM NhanVien
    WHERE MaNV = p_MaNV;

    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Nhan vien khong ton tai');
        RETURN;
    END IF;

    DELETE FROM Nhap WHERE SoHDN IN
        (SELECT SoHDN FROM PNhap WHERE MaNV = p_MaNV);

    DELETE FROM Xuat WHERE SoHDX IN
        (SELECT SoHDX FROM PXuat WHERE MaNV = p_MaNV);

    DELETE FROM PNhap WHERE MaNV = p_MaNV;

    DELETE FROM PXuat WHERE MaNV = p_MaNV;

    DELETE FROM NhanVien WHERE MaNV = p_MaNV;

END;
/

CREATE OR REPLACE PROCEDURE sp_XoaSanPham(
    p_MaSP VARCHAR2
)
AS
    v_count NUMBER;
BEGIN

    SELECT COUNT(*) INTO v_count
    FROM SanPham
    WHERE MaSP = p_MaSP;

    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('San pham khong ton tai');
        RETURN;
    END IF;

    DELETE FROM Nhap WHERE MaSP = p_MaSP;

    DELETE FROM Xuat WHERE MaSP = p_MaSP;

    DELETE FROM SanPham WHERE MaSP = p_MaSP;

END;
/
CREATE OR REPLACE PROCEDURE sp_ThemNhanVien(
    p_MaNV VARCHAR2,
    p_TenNV VARCHAR2,
    p_GioiTinh VARCHAR2,
    p_DiaChi VARCHAR2,
    p_SoDT VARCHAR2,
    p_Email VARCHAR2,
    p_TenPhong VARCHAR2,
    p_Flag NUMBER,
    p_KQ OUT NUMBER
)
AS
BEGIN

    IF p_GioiTinh <> 'Nam' AND p_GioiTinh <> 'Nữ' THEN
        p_KQ := 1;
        RETURN;
    END IF;

    IF p_Flag = 0 THEN

        INSERT INTO NhanVien
        VALUES(p_MaNV,p_TenNV,p_GioiTinh,p_DiaChi,p_SoDT,p_Email,p_TenPhong);

    ELSE

        UPDATE NhanVien
        SET TenNV = p_TenNV,
            GioiTinh = p_GioiTinh,
            DiaChi = p_DiaChi,
            SoDT = p_SoDT,
            Email = p_Email,
            TenPhong = p_TenPhong
        WHERE MaNV = p_MaNV;

    END IF;

    p_KQ := 0;

END;
/

CREATE OR REPLACE PROCEDURE sp_ThemNhanVien(
    p_MaNV VARCHAR2,
    p_TenNV VARCHAR2,
    p_GioiTinh VARCHAR2,
    p_DiaChi VARCHAR2,
    p_SoDT VARCHAR2,
    p_Email VARCHAR2,
    p_TenPhong VARCHAR2,
    p_Flag NUMBER,
    p_KQ OUT NUMBER
)
AS
BEGIN
    IF p_GioiTinh <> 'Nam' AND p_GioiTinh <> 'Nữ' THEN
        p_KQ := 1;
        RETURN;
    END IF;
    IF p_Flag = 0 THEN
        INSERT INTO NhanVien
        VALUES(p_MaNV,p_TenNV,p_GioiTinh,p_DiaChi,p_SoDT,p_Email,p_TenPhong);

    ELSE
        UPDATE NhanVien
        SET TenNV = p_TenNV,
            GioiTinh = p_GioiTinh,
            DiaChi = p_DiaChi,
            SoDT = p_SoDT,
            Email = p_Email,
            TenPhong = p_TenPhong
        WHERE MaNV = p_MaNV;

    END IF;
    p_KQ := 0;
END;
/

CREATE OR REPLACE PROCEDURE sp_ThemMoiSP(
    p_MaSP VARCHAR2,
    p_TenHang VARCHAR2,
    p_TenSP VARCHAR2,
    p_SoLuong NUMBER,
    p_MauSac VARCHAR2,
    p_GiaBan NUMBER,
    p_DonViTinh VARCHAR2,
    p_MoTa CLOB,
    p_Flag NUMBER,
    p_KQ OUT NUMBER
)
AS
    v_MaHangSX VARCHAR2(10);
BEGIN
    SELECT MaHangSX
    INTO v_MaHangSX
    FROM HangSX
    WHERE TenHang = p_TenHang;
    IF p_SoLuong < 0 THEN
        p_KQ := 2;
        RETURN;
    END IF;
    IF p_Flag = 0 THEN
        INSERT INTO SanPham
        VALUES(p_MaSP,v_MaHangSX,p_TenSP,p_SoLuong,p_MauSac,p_GiaBan,p_DonViTinh,p_MoTa);
    ELSE
        UPDATE SanPham
        SET TenSP = p_TenSP,
            SoLuong = p_SoLuong,
            MauSac = p_MauSac,
            GiaBan = p_GiaBan,
            DonViTinh = p_DonViTinh,
            MoTa = p_MoTa
        WHERE MaSP = p_MaSP;
    END IF;
    p_KQ := 0;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        p_KQ := 1;
END;
/

CREATE OR REPLACE PROCEDURE sp_XoaNhanVien(
    p_MaNV VARCHAR2,
    p_KQ OUT NUMBER
)
AS
    v_count NUMBER;
BEGIN

    SELECT COUNT(*) INTO v_count
    FROM NhanVien
    WHERE MaNV = p_MaNV;

    IF v_count = 0 THEN
        p_KQ := 1;
        RETURN;
    END IF;

    DELETE FROM Nhap
    WHERE SoHDN IN (SELECT SoHDN FROM PNhap WHERE MaNV = p_MaNV);

    DELETE FROM Xuat
    WHERE SoHDX IN (SELECT SoHDX FROM PXuat WHERE MaNV = p_MaNV);

    DELETE FROM PNhap WHERE MaNV = p_MaNV;
    DELETE FROM PXuat WHERE MaNV = p_MaNV;

    DELETE FROM NhanVien WHERE MaNV = p_MaNV;

    p_KQ := 0;

END;
/

CREATE OR REPLACE PROCEDURE sp_XoaSanPham(
    p_MaSP VARCHAR2,
    p_KQ OUT NUMBER
)
AS
    v_count NUMBER;
BEGIN

    SELECT COUNT(*) INTO v_count
    FROM SanPham
    WHERE MaSP = p_MaSP;

    IF v_count = 0 THEN
        p_KQ := 1;
        RETURN;
    END IF;

    DELETE FROM Nhap WHERE MaSP = p_MaSP;
    DELETE FROM Xuat WHERE MaSP = p_MaSP;

    DELETE FROM SanPham WHERE MaSP = p_MaSP;

    p_KQ := 0;

END;
/

CREATE OR REPLACE PROCEDURE sp_NhapHangSX(
    p_MaHangSX VARCHAR2,
    p_TenHang VARCHAR2,
    p_DiaChi VARCHAR2,
    p_SoDT VARCHAR2,
    p_Email VARCHAR2,
    p_KQ OUT NUMBER
)
AS
    v_count NUMBER;
BEGIN

    SELECT COUNT(*) INTO v_count
    FROM HangSX
    WHERE TenHang = p_TenHang;

    IF v_count > 0 THEN
        p_KQ := 1;
        RETURN;
    END IF;

    INSERT INTO HangSX
    VALUES(p_MaHangSX,p_TenHang,p_DiaChi,p_SoDT,p_Email);

    p_KQ := 0;

END;
/

CREATE OR REPLACE PROCEDURE sp_NhapHangSX(
    p_MaHangSX VARCHAR2,
    p_TenHang VARCHAR2,
    p_DiaChi VARCHAR2,
    p_SoDT VARCHAR2,
    p_Email VARCHAR2,
    p_KQ OUT NUMBER
)
AS
    v_count NUMBER;
BEGIN

    SELECT COUNT(*) INTO v_count
    FROM HangSX
    WHERE TenHang = p_TenHang;

    IF v_count > 0 THEN
        p_KQ := 1;
        RETURN;
    END IF;

    INSERT INTO HangSX
    VALUES(p_MaHangSX,p_TenHang,p_DiaChi,p_SoDT,p_Email);

    p_KQ := 0;

END;
/

CREATE OR REPLACE PROCEDURE sp_NhapHang(
    p_SoHDN VARCHAR2,
    p_MaSP VARCHAR2,
    p_MaNV VARCHAR2,
    p_NgayNhap DATE,
    p_SoLuongN NUMBER,
    p_DonGiaN NUMBER,
    p_KQ OUT NUMBER
)
AS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count FROM SanPham WHERE MaSP = p_MaSP;
    IF v_count = 0 THEN
        p_KQ := 1;
        RETURN;
    END IF;
    SELECT COUNT(*) INTO v_count FROM NhanVien WHERE MaNV = p_MaNV;
    IF v_count = 0 THEN
        p_KQ := 2;
        RETURN;
    END IF;
    SELECT COUNT(*) INTO v_count FROM PNhap WHERE SoHDN = p_SoHDN;
    IF v_count > 0 THEN
        UPDATE Nhap
        SET SoLuongN = p_SoLuongN,
            DonGiaN = p_DonGiaN
        WHERE SoHDN = p_SoHDN
        AND MaSP = p_MaSP;
    ELSE
        INSERT INTO PNhap VALUES(p_SoHDN,p_NgayNhap,p_MaNV);
        INSERT INTO Nhap VALUES(p_SoHDN,p_MaSP,p_SoLuongN,p_DonGiaN);
    END IF;
    p_KQ := 0;
END;
/
CREATE OR REPLACE PROCEDURE sp_XuatHang(
    p_SoHDX VARCHAR2,
    p_MaSP VARCHAR2,
    p_MaNV VARCHAR2,
    p_NgayXuat DATE,
    p_SoLuongX NUMBER,
    p_KQ OUT NUMBER
)
AS
    v_count NUMBER;
    v_ton NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count FROM SanPham WHERE MaSP = p_MaSP;
    IF v_count = 0 THEN
        p_KQ := 1;
        RETURN;
    END IF;
    SELECT COUNT(*) INTO v_count FROM NhanVien WHERE MaNV = p_MaNV;
    IF v_count = 0 THEN
        p_KQ := 2;
        RETURN;
    END IF;
    SELECT SoLuong INTO v_ton FROM SanPham WHERE MaSP = p_MaSP;
    IF p_SoLuongX > v_ton THEN
        p_KQ := 3;
        RETURN;
    END IF;
    SELECT COUNT(*) INTO v_count FROM PXuat WHERE SoHDX = p_SoHDX;
    IF v_count > 0 THEN
        UPDATE Xuat
        SET SoLuongX = p_SoLuongX
        WHERE SoHDX = p_SoHDX
        AND MaSP = p_MaSP;
    ELSE
        INSERT INTO PXuat VALUES(p_SoHDX,p_NgayXuat,p_MaNV);
        INSERT INTO Xuat VALUES(p_SoHDX,p_MaSP,p_SoLuongX);
    END IF;
    p_KQ := 0;
END;
/

CREATE OR REPLACE PROCEDURE sp_XuatHang(
    p_SoHDX VARCHAR2,
    p_MaSP VARCHAR2,
    p_MaNV VARCHAR2,
    p_NgayXuat DATE,
    p_SoLuongX NUMBER,
    p_KQ OUT NUMBER
)
AS
    v_count NUMBER;
    v_ton NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count FROM SanPham WHERE MaSP = p_MaSP;
    IF v_count = 0 THEN
        p_KQ := 1;
        RETURN;
    END IF;
    SELECT COUNT(*) INTO v_count FROM NhanVien WHERE MaNV = p_MaNV;
    IF v_count = 0 THEN
        p_KQ := 2;
        RETURN;
    END IF;
    SELECT SoLuong INTO v_ton FROM SanPham WHERE MaSP = p_MaSP;
    IF p_SoLuongX > v_ton THEN
        p_KQ := 3;
        RETURN;
    END IF;
    SELECT COUNT(*) INTO v_count FROM PXuat WHERE SoHDX = p_SoHDX;
    IF v_count > 0 THEN
        UPDATE Xuat
        SET SoLuongX = p_SoLuongX
        WHERE SoHDX = p_SoHDX
        AND MaSP = p_MaSP;
    ELSE
        INSERT INTO PXuat VALUES(p_SoHDX,p_NgayXuat,p_MaNV);
        INSERT INTO Xuat VALUES(p_SoHDX,p_MaSP,p_SoLuongX);
    END IF;
    p_KQ := 0;
END;
/

SET SERVEROUTPUT ON;


DECLARE
    v_kq NUMBER;
BEGIN
    sp_ThemNhanVien(
        'NV10',
        'Le Van E',
        'Nam',
        'Hue',
        '0999999999',
        'e@gmail.com',
        'IT',
        0,
        v_kq
    );

    DBMS_OUTPUT.PUT_LINE('Ket qua: ' || v_kq);
END;
/

DECLARE
    v_kq NUMBER;
BEGIN
    sp_ThemMoiSP(
        'SP10',
        'Samsung',
        'Galaxy S30',
        20,
        'Den',
        25000000,
        'Chiec',
        'Dien thoai moi',
        0,
        v_kq
    );

    DBMS_OUTPUT.PUT_LINE('Ket qua: ' || v_kq);
END;
/

DECLARE
    v_kq NUMBER;
BEGIN
    sp_XoaNhanVien(
        'NV10',
        v_kq
    );

    DBMS_OUTPUT.PUT_LINE('Ket qua: ' || v_kq);
END;
/

DECLARE
    v_kq NUMBER;
BEGIN

    sp_XoaSanPham(
        'SP10',
        v_kq
    );

    DBMS_OUTPUT.PUT_LINE('Ket qua: ' || v_kq);

END;


DECLARE
    v_kq NUMBER;
BEGIN
    sp_NhapHangSX(
        'HSX10',
        'Asus',
        'Dai Loan',
        '0908888888',
        'asus@gmail.com',
        v_kq
    );

    DBMS_OUTPUT.PUT_LINE('Ket qua: ' || v_kq);
END;
/
DECLARE
    v_kq NUMBER;
BEGIN
    sp_NhapHang(
        'HDN10',
        'SP01',
        'NV01',
        SYSDATE,
        10,
        19000000,
        v_kq
    );

    DBMS_OUTPUT.PUT_LINE('Ket qua: ' || v_kq);
END;
/
DECLARE
    v_kq NUMBER;
BEGIN
    sp_XuatHang(
        'HDX10',
        'SP01',
        'NV02',
        SYSDATE,
        2,
        v_kq
    );

    DBMS_OUTPUT.PUT_LINE('Ket qua: ' || v_kq);
END;
/

BEGIN
    sp_NhapHangSX(
        'HSX10',
        'Asus',
        'Dai Loan',
        '0908888888',
        'asus@gmail.com'
    );
END;
/