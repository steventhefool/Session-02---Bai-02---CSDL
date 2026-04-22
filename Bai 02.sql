create database CustomerDB;
use CustomerDb;

create table CUSTOMER (
	CustomerID INT PRIMARY KEY,
    FullName varchar(100),
    Email varchar(100),
    Age int
);
-- Thiếu đi 3 ràng buộc, email not null, email phải là độc nhất và số tuổi không được âm
-- Nếu email là null và unique thì không thể thực hiện được chiến dịch gửi email để chúc mừng sinh nhật nếu như không có email hoặc 2 người nhập trùng email thì tuy khác ngày sinh nhưng lại gửi chúc mừng sinh nhật 2 lần, còn tuổi thì không âm được
Alter table customer
modify Email varchar(100) not null;

Alter table customer
add constraint U_Email unique (email);

Alter table customer
add constraint CheckAge Check (age > 0 and age <150)
