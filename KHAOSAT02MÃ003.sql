create database monter;
-- câu 1 , câu 2
use monter;
create table FuelTypes(
	fuel_type_id VARCHAR(5) primary key not null,
    fuel_name VARCHAR(100) not null,
    supplier VARCHAR(100) not null,
    current_stock DECIMAL(10,2) not null,
    price_per_liter DECIMAL(10,2) not null check(price_per_liter>0),
    status VARCHAR(20) not null
);
create table Pumps(
	pump_id VARCHAR(5) primary key not null,
    pump_location VARCHAR(100) not null,
    fuel_type_id VARCHAR(5) not null,
    foreign key(fuel_type_id) references FuelTypes(fuel_type_id),
    last_maintenance DATE not null,
    pump_type VARCHAR(50) not null
);
create table Transactions(
	transaction_id int primary key not null,
    pump_id VARCHAR(5)not null, 
    foreign key(pump_id) references Pumps(pump_id),
    customer_name VARCHAR(100) not null,
    transaction_date DATETIME not null,
    liters_sold DECIMAL(10,2) not null ,
    total_amount DECIMAL(12,2) 
);
create table Staff(
	staff_id VARCHAR(5) primary key not null,
    full_name VARCHAR(100) not null,
    shift_type VARCHAR(50) not null,
    phone VARCHAR(15) not null,
    base_salary DECIMAL(10,2) not null
);
-- câu 3
insert into FuelTypes(fuel_type_id,fuel_name,supplier,current_stock,price_per_liter,status)
values ('F01', 'Xăng A95', 'Petrolimex', 5000.00, 24000.00, 'Available'), 
('F02', 'Xăng E5', 'PV Oil', 3000.00, 22500.00, 'Available'), 
('F03', 'Dầu Diesel', 'Petrolimex', 2000.00, 21000.00, 'Available'), 
('F04', 'Xăng A97', 'SGS', 500.00, 28000.00, 'Out of stock'), 
('F05', 'Dầu Hỏa', 'PV Oil', 1000.00, 19000.00, 'Maintenance');
insert into Pumps(pump_id,pump_location,fuel_type_id,last_maintenance,pump_type)
values ('P01', 'Khu A1', 'F01', '2025-01-10', 'Digital'), 
('P02', 'Khu A2', 'F02', '2025-01-12', 'Digital'), 
('P03', 'Khu B1', 'F03', '2025-02-15', 'High-Speed'), 
('P04', 'Khu B2', 'F01', '2025-03-01', 'Analog'), 
('P05', 'Khu C1', 'F02', '2025-03-10', 'Digital') ;
insert into Transactions(transaction_id,pump_id,customer_name,transaction_date,liters_sold,total_amount)
values (1, 'P01', 'Nguyễn Văn An', '2025-11-10 08:30:00', 10.50, 252000.00),
(2, 'P03', 'Trần Thị Bình', '2025-11-12 14:00:00', 50.00, 1050000.00), 
(3, 'P05', 'Lê Minh Tâm', '2025-11-15 19:30:00', 5.00, 112500.00), 
(4, 'P01', 'Nguyễn Thu Hà', '2025-12-01 07:45:00', 20.00, 480000.00),
(5, 'P02', 'Phạm Bảo Nam', '2025-12-05 10:20:00', 15.00, 337500.00), 
(6, 'P03', 'Nguyễn Văn An', '2025-12-10 16:15:00', 40.00, 840000.00);  
insert into Staff(staff_id,full_name,shift_type,phone,base_salary)
values ('S01', 'Nguyễn Hùng Dũng', 'Morning', '0912345678', 8000000.00), 
('S02', 'Trần Hoài Nam', 'Afternoon', '0987654321', 8500000.00), 
('S03', 'Lê Thu Thủy', 'Night', '0978123456', 9500000.00), 
('S04', 'Phạm Minh Tú', 'Morning', '0909876543', 8000000.00), 
('S05', 'Hoàng Bảo Long', 'Afternoon', '0911222333', 8500000.00);  
-- câu 4
update Staff
set shift_type ='Night'
where staff_id='S02';
-- câu 5
update FuelTypes
set price_per_liter =price_per_liter*0.02
where supplier='Petrolimex';
-- câu 6 
delete from Transactions
where liters_sold<=10;
-- câu 7
update FuelTypes
set status='Out of stock'
where current_stock <=1000;
-- câu 8
update Transactions
set  customer_name= 'Khách vãng lai'
where 
month(transaction_date)=11
and year(transaction_date)=2025 
and customer_name ='null';
-- truy vấn dữ liệu cơ bản
-- câu 9 
select *
from FuelTypes
where price_per_liter between 20000.00 and 25000.00;
-- câu 10 
select full_name, phone
from Staff
where full_name like '%Nguyễn%';
-- câu 11
select fuel_name, supplier
from FuelTypes
order by current_stock desc;
-- câu 12
select *
from Staff
order by base_salary desc
limit 3;
-- câu 13
select *
from Transactions
where month(transaction_date)=11
and year(transaction_date)=2025 ;
-- câu 14 
select *
from  FuelTypes
where fuel_name like 'Xăng%' or fuel_name like '%Diesel';
-- câu 15 
select *
from Transactions 
where liters_sold between 15 and 45;
-- câu 16 
select *
from Staff
order by full_name asc;
-- truy vấn dữ liệu nâng cao 
-- câu 17 
select t.transaction_id, t.customer_name, f.fuel_name, t.total_amount 
from Transactions t
join  Pumps p on p.pump_id = t.pump_id
join  FuelTypes f on p.fuel_type_id = f.fuel_type_id
where pump_type='Digital';
-- câu 18
select supplier, count(fuel_name) as 'loại nhiên liệu'
from FuelTypes
group by supplier;
-- câu 19
select p.pump_id ,sum(liters_sold) as 'tổng số đã bán'
from Pumps p
left join Transactions t
on t.pump_id=p.pump_id
group by p.pump_id;

-- câu 23
select fuel_name,price_per_liter
from FuelTypes
where price_per_liter = (select max(price_per_liter) from FuelTypes);


SET SQL_SAFE_UPDATES = 0;