-- CÂU 1 TẠO CSDL VÀ CÁC BẢNG
create database QuanLyChamCong;
use QuanLyChamCong;
create table NhanVien(
    MaNV varchar(10) primary key,
    HoTen varchar(100) not null,
    ChucVu varchar(50),
    LuongCoBan decimal(10,2)
    );
    create table CaLamViec(
       MaCa varchar(10) primary key,
       TenCa varchar(50),
       GioBatDau time,
       GioKetThuc time
       );
create table ChamCong(
	MaNV varchar(10),
    foreign key (MaNV) references NhanVien (MaNV),
    MaCa varchar(10),
    foreign key (MaCa) references CaLamViec (MaCa),
    NgayLamViec date,
    TrangThai enum('DungGio','DiMuon','NghiPhep'),
    primary key (MaNV,Maca,NgayLamViec)
    );
    
-- CÂU 2 THÊM DỮ LIỆU
insert into NhanVien(MaNV,HoTen,ChucVu,LuongCoBan) values 
('NV01', 'Nguyen Van A', 'Truong Phong', 15000000),
('NV02', 'Tran Thi B', 'Nhan Vien', 8000000),
('NV03', 'Le Van C', 'Nhan Vien', 8000000),
('NV04', 'Pham Thi D', 'Thu Ky', 9000000),
('NV05', 'Hoang Van E', 'Bao Ve', 6000000);

insert into CaLamViec(MaCa,TenCa,GioBatDau,GioKetThuc) values
('C01', 'Ca Sang', '08:00:00', '12:00:00'),
('C02', 'Ca Chieu', '13:00:00', '17:00:00'),
('C03', 'Ca Toi', '18:00:00', '22:00:00');

insert into ChamCong(MaNV,MaCa,NgayLamViec,TrangThai) values
('NV01', 'C01', '2023-11-01', 'DungGio'),
('NV02', 'C01', '2023-11-01', 'DiMuon'),
('NV02', 'C02', '2023-11-01', 'DungGio'),
('NV03', 'C01', '2023-11-02', 'NghiPhep'),
('NV03', 'C02', '2023-11-02', 'DungGio'),
('NV04', 'C01', '2023-11-03', 'DungGio'),
('NV05', 'C03', '2023-11-03', 'DungGio');

-- CÂU 3 CẬP NHẬT DỮ LIỆU
update CaLamViec
set GioBatDau ='07:30:00'
where TenCa = 'Ca Sang' and MaCa = 'C01';
update ChamCong
set TrangThai = 'DungGio'
where MaNV = 'NV02' and MaCa = 'C01' and NgayLamViec = '2023-11-01';
delete from ChamCong
where MaNV ='NV03' and NgayLamViec = '2023-11-02' and MaCa = 'C01';
 
-- CÂU 4 TRUY VẤN CƠ BẢN 
select MaNV ,HoTen,LuongCoBan
from NhanVien
where ChucVu = 'Nhan Vien';
select TenCa,GioKetThuc
from CaLamViec
where GioKetThuc >'17:00:00';
select MaNV, NgayLamViec, TrangThai
from ChamCong
where TrangThai= 'DiMuon';
select *
from NhanVien
where HoTen like '%Nguyen%';
select *
from NhanVien
order by LuongCoBan DESC;
select *
from ChamCong
order by NgayLamViec DESC
limit 3;

-- CÂU 5 TRUY VẤN NÂNG CAO
select ChucVu,
    SUM(LuongCoBan) AS TongLuongCoBan
from NhanVien
group by ChucVu;
select NgayLamViec,
    COUNT(MaNV) AS SoLuongNhanVien
from ChamCong
group by NgayLamViec
order by NgayLamViec;
select MaNV
from ChamCong
group by MaNV
having COUNT(*) >= 2;





