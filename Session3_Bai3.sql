create database ss3_b3;
use ss3_b3;

create table CUSTOMERS(
	CustomerID int primary key auto_increment,
    FullName varchar(100),
    Email varchar(100),
    City varchar(50),
    LastPurchaseDate date,
    Status varchar(20),
    Gender varchar(10),
    DateOfBirth date,
    Points int, 
    Address varchar(255)
);

insert into CUSTOMERS(FullName, Email, City, LastPurchaseDate, Status)
values
	('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20','Active'),
	('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10','Active'),
	('Lê Văn C', NULL, 'Hà Nội', '2025-01-15','Active'),
	('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01','Locked'),
	('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01','Active');
    
/*
	Cần quét thông tin sếp cần là các cột: FullName và Email
    -> Trả ra thông tin cần lấy. 
    -> Phải lọc ra những tài khoản đang ở trạng thái "Active" đồng thời 
    phải không mua hàng hơn 6 tháng trước tính từ 01/04/2026.
     - Nếu dùng *select thì sẽ dính Crash sẽ vẽ sẽ lấy ra các tài khoản 
     không thỏa mãn yêu cầu trên.
*/

select Fullname, Email from CUSTOMERS where LastPurchaseDate < '2025-11-01' 
	and Status = 'Active' 
    and email IS NOT NULL;