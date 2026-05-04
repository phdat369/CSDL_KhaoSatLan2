-- Tạo CSDL
create database danh_gia_nang_luc_2;
use danh_gia_nang_luc_2;
-- Tạo bảng  FuelTypes (Loại xăng dầu)
create table fuelTypes (
   fuel_type_id varchar(5) primary key,
   fuel_name varchar(100) not null,
   supplier varchar(100) not null,
   current_stock decimal(10,2) not null,
   price_per_liter decimal(10,2) not null,
   status varchar(20) not null check (status in ('Available','Out of stock','Maintenance'))
);
-- Tạo bảng Pumps (Trụ bơm)
create table pumps (
   pump_id varchar(5) primary key,
   pump_location varchar(100) not null,
   fuel_type_id varchar(5) not null,
   last_maintenance date,
   pump_type varchar(50) not null check (pump_type in ('Digital','Analog','High-Speed')),
   foreign key (fuel_type_id) references fuelTypes (fuel_type_id)
);
-- Tạo bảng Transactions (Giao dịch bán hàng)
create table transactions (
   transaction_id int auto_increment primary key,
   pump_id varchar(5) not null,
   customer_name varchar(100),
   transaction_date datetime not null,
   liters_sold decimal(10,2) not null,
   total_amount decimal(10,2),
   foreign key (pump_id) references pumps (pump_id)
);
-- Tạo bảng Staff (Nhân viên trực ca)
create table staff (
   staff_id varchar(5) primary key,
   full_name varchar(100) not null,
   shift_type varchar(50) not null check (shift_type in ('Morning','Afternoon','Night')),
   phone varchar(50) not null,
   base_salary decimal(10,2) not null
);
-- Phần 1 Câu 1
alter table fuelTypes
add constraint price_per_liter check (price_per_liter > 0);
-- Phần 1 Câu 2
alter table fuelTypes
modify status varchar(20) not null default 'Available' check (status in ('Available','Out of stock','Maintenance'));
-- Phần 1 Câu 3
alter table staff
add column rating int check (rating between 1 and 5 );
-- Phần 2: Chèn dữ liệu vào các bảng:
-- Thêm dữ liệu vào bảng FuelTypes
insert into fuelTypes (fuel_type_id,fuel_name,supplier,current_stock,price_per_liter,status)
values ('F01', 'Xăng A95', 'Petrolimex', 5000.00, 24000.00, 'Available'),
       ('F02', 'Xăng E5', 'PV Oil', 3000.00, 22500.00, 'Available'),
       ('F03', 'Dầu Diesel', 'Petrolimex', 2000.00, 21000.00, 'Available'),
       ('F04', 'Xăng A97', 'SGS', 500.00, 28000.00, 'Out of stock'),
       ('F05', 'Dầu Hỏa', 'PV Oil', 1000.00, 19000.00, 'Maintenance');
-- Thêm dữ liệu vào bảng Pumps
insert into pumps (pump_id,pump_location,fuel_type_id,last_maintenance,pump_type)
values ('P01', 'Khu A1', 'F01', '2025-01-10', 'Digital'),
       ('P02', 'Khu A2', 'F02', '2025-01-12', 'Digital'),
       ('P03', 'Khu B1', 'F03', '2025-02-15', 'High-Speed'),
       ('P04', 'Khu B2', 'F01', '2025-03-01', 'Analog'),
       ('P05', 'Khu C1', 'F02', '2025-03-10', 'Digital');
-- Thêm dữ liệu vào bảng Transactions
insert into transactions (pump_id,customer_name,transaction_date,liters_sold,total_amount)
values ('P01', 'Nguyễn Văn An', '2025-11-10 08:30:00', 10.50, 252000.00),
       ('P03', 'Trần Thị Bình', '2025-11-12 14:00:00', 50.00, 1050000.00),
       ('P05', 'Lê Minh Tâm', '2025-11-15 19:30:00', 5.00, 112500.00),
       ('P01', 'Nguyễn Thu Hà', '2025-12-01 07:45:00', 20.00, 480000.00),
       ('P02', 'Phạm Bảo Nam', '2025-12-05 10:20:00', 15.00, 337500.00),
       ('P03', 'Nguyễn Văn An', '2025-12-10 16:15:00', 40.00, 840000.00);
-- Thêm dữ liệu vào bảng Staff
insert into staff (staff_id,full_name,shift_type,phone,base_salary)
values ('S01', 'Nguyễn Hùng Dũng', 'Morning', '0912345678', 8000000.00),
       ('S02', 'Trần Hoài Nam', 'Afternoon', '0987654321', 8500000.00),
       ('S03', 'Lê Thu Thủy', 'Night', '0978123456', 9500000.00),
       ('S04', 'Phạm Minh Tú', 'Morning', '0909876543', 8000000.00),
       ('S05', 'Hoàng Bảo Long', 'Afternoon', '0911222333', 8500000.00);
-- Phần 2: Thao tác với dữ liệu trong bảng
-- Cập nhật shift_type của nhân viên 'S02' thành 'Night'
update staff
set shift_type = 'Night'
where staff_id = 'S02';
-- Giảm giá mỗi lít (price_per_liter) đi 2% cho tất cả các loại nhiên liệu của nhà cung cấp 'Petrolimex'
update fueltypes
set price_per_liter = price_per_liter * 0.98
where supplier = 'Petrolimex';
-- Xóa các giao dịch (Transactions) có số lít bán (liters_sold) nhỏ hơn 10 lít
delete 
from transactions
where liters_sold < 10;
-- Cập nhật status của các loại nhiên liệu có tồn kho (current_stock) dưới 1000 lít thành 'Out of stock'
update fueltypes
set status = 'Out of stock'
where current_stock < 1000;
-- Cập nhật customer_name thành 'Khách vãng lai' cho tất cả giao dịch trong tháng 11/2025 mà tên khách hàng đang để trống (NULL)
update transactions 
set customer_name = 'Khách vãng lai'
where customer_name is null and (month(transaction_date) = '11');
-- Phần 3 Câu 1 Cơ Bản
select  fuel_name,price_per_liter
from fueltypes
where price_per_liter between 20000 and 25000;
-- Phần 3 Câu 2 Cơ Bản
select full_name,phone
from staff
where full_name like ('Nguyễn%');
-- Phần 3 Câu 3 Cơ Bản
select fuel_name,supplier
from fueltypes
order by current_stock desc;
-- Phần 3 Câu 4 Cơ Bản
select full_name
from staff
order by base_salary desc
limit 3;
-- Phần 3 Câu 5 Cơ Bản
select transaction_id,pump_id,customer_name,transaction_date,liters_sold,total_amount
from transactions
where month(transaction_date) = '11';
-- Phần 3 Câu 6 Cơ Bản
select fuel_name
from fueltypes
where fuel_name like ('Xăng%') or fuel_name like ('%Diesel');
-- Phần 3 Câu 7 Cơ Bản
select transaction_id,pump_id,customer_name,transaction_date,liters_sold,total_amount
from transactions
where liters_sold between 15 and 45;
-- Phần 3 Câu 8 Cơ Bản
select staff_id,full_name,shift_type,phone,base_salary
from staff
order by full_name asc;
-- Phần 3 Câu 1 Nâng Cao
select t.transaction_id,
       t.customer_name,
       f.fuel_name,
       t.total_amount
from pumps p
inner join transactions t
on t.pump_id = p.pump_id
inner join fueltypes f
on f.fuel_type_id = p.fuel_type_id
where pump_type = 'Digital';
-- Phần 3 Câu 2 Nâng Cao
select supplier,
       count(fuel_name) as 'Số loại nhiên liệu'
from fueltypes
group by supplier;
-- Phần 3 Câu 3 Nâng Cao
select p.pump_id, sum(liters_sold) as 'Tổng số lít xăng đã bán'
from transactions t
right join pumps p
on p.pump_id = t.pump_id
group by p.pump_id;
-- Phần 3 Câu 4 Nâng Cao
select f.fuel_name	
from pumps p 
left join fueltypes f
on f.fuel_type_id = p.fuel_type_id
where f.fuel_type_id not in (select f.fuel_type_id
                        from pumps p
						inner join transactions t 
                        on t.pump_id = p.pump_id
                        inner join fueltypes f
                        on f.fuel_type_id = p.pump_id);
-- Phần 3 Câu 5 Nâng Cao
select pump_id,sum(total_amount) as 'Tổng doanh thu'
from transactions
group by pump_id;
-- Phần 3 Câu 6 Nâng Cao
-- Phần 3 Câu 7 Nâng Cao
select fuel_name
from fueltypes
order by price_per_liter desc
limit 1;
-- Phần 3 Câu 8 Nâng Cao
select pump_id,pump_location,fuel_type_id,last_maintenance,pump_type
from pumps p 
where p.pump_location like ('Khu A%') and p.pump_id in (select t.pump_id
                                                        from transactions t);