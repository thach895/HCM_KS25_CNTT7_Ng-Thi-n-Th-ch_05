create database Quanlykhohang;
use Quanlykhohang;

create table products(
	product_id int primary key auto_increment,
    product_name varchar(100) not null,
    sku_code varchar(100) unique not null,
    category varchar(100) not null,
    manufacture_date date 
);

create table employees(
	employee_id int primary key auto_increment,
    full_name varchar(50) not null,
    role varchar(50) not null,
    phone_number varchar(15) unique not null,
    performance_score decimal(5,1) default 5.0
);
drop table stock_orders;
create table stock_orders(
	order_id int primary key auto_increment,
    product_id int,
    employee_id int,
    order_time datetime not null,
    quantity int check(quantity>0),
    status varchar(50),
    foreign key(product_id) references products(product_id),
    foreign key(employee_id) references employees(employee_id)
);
drop table transaction_logs;
create table transaction_logs(
	log_id int primary key auto_increment,
	detail_id int,
    employee_id int,
    log_time datetime not null,
    note text ,
    foreign key(detail_id) references order_details(detail_id),
    foreign key(employee_id) references employees(employee_id)
);
drop table order_details;
create table order_details(
	detail_id int primary key auto_increment,
    order_id int,
    storage_zone varchar(50) not null,
    condition_check varchar(50) not null,
    handling_method text,
    detail_date datetime default current_timestamp,
    foreign key(order_id) references stock_orders(order_id)
);

insert into products(product_name, sku_code, category, manufacture_date)
values
('Laptop DELL XPS','DELL01','Điện tử','2023-12-03'),
('Bàn phím cơ','KEY02','Phụ Kiện','1996-11-25'),
('Chuột Logitech','LOG03','Phụ Kiện','2001-07-08'),
('Màn hình LG 27 inch','LG04','Điện tử','1998-01-19'),
('Tai nghe Sony','SONY05','Âm thanh','2000-09-30');

insert into employees(full_name, role, phone_number, performance_score)
values
('Nguyễn Văn Hải', 'Chủ kho', '0931112223',4.8),
('Trần Thu Hà', 'Thủ kho', '0932223334',5),
('Lê Quốc Tuấn', 'Tài xế', '0933334445',4.6),
('Phạm Minh Châu', 'Kiểm kê', '0934445556',4.9),
('Hoàng Gia Bảo', 'Thủ Kho', '0935556667',4.9);

insert into stock_orders(order_id, product_id, employee_id, order_time, quantity, status)
values
(7001,1,1,'2024-05-20 08:00', 200,'Pending'),
(7002,2,2,'2024-05-20 09:30', 250,'Completed'),
(7003,3,3,'2024-05-20 10:15', 300,'Pending'),
(7004,4,5,'2024-05-21 07:00', 350,'Completed'),
(7005,5,4,'2024-05-21 08:45', 220,'Cancelled');

insert into order_details
values
(8001, 7002 , 'Khu A1', 'Bao bì nguyên vẹn', 'Nhập kho', '2024-05-20 10:00'),
(8002, 7004 , 'Khu B2', 'Thùng  móp nhẹ', 'Kiểm tra kỹ + nhập', '2024-05-21 08:00'),
(8003, 7001 , 'Khu C1', 'Đang tháo dỡ', 'Phân loại', '2024-05-20 09:00'),
(8004, 7003 , 'Khu A2', 'Chờ xe nâng', 'Sắp xếp pallet', '2024-05-20 11:00'),
(8005, 7005 , 'Khu D1', 'Sai mã hàng', 'Trả về NCC', '2024-05-21 09:00');

insert into transaction_logs
values
(1, 8003, 1, '2024-05-20 09:05', 'Bắt đầu dỡ hàng'),
(2, 8001, 2, '2024-05-20 10:05', 'Hoàn tất nhập kho'),
(3, 8004, 3, '2024-05-20 11:10', 'Đang vận chuyển nội bộ'),
(4, 8002, 5, '2024-05-21 08:10', 'Chờ phê duyệt ngoại lệ'),
(5, 8005, 4, '2024-05-21 09:05', 'Hủy do sai mã');

update stock_orders
set quantity =quantity+quantity*0.1
where status='Completed' and order_time <'2000-05-20 08:00';

delete from transaction_logs
where log_time <'2024-05-20';

select full_name, role, performance_score from employees
where performance_score > 4.7 and role ='Thủ kho';

select product_name, sku_code from products
where manufacture_date between '1998-01-01' and '2001-12-31' and sku_code like 'L%';

select order_id, order_time, quantity from stock_orders
order by quantity desc 
limit 2 offset 2;

select product_name, full_name, role, quantity, order_time from products p 
join stock_orders o 
on p.product_id= o.product_id 
join employees e
on o.employee_id=e.employee_id;

select full_name, quantity from employees e 
join stock_orders o
on o.employee_id=e.employee_id
where status ='Completed' and quantity>500;

select employee_id, full_name, performance_score from employees
where performance_score=(select max(performance_score) from employees );

create index index_stock_orders
on stock_orders(status,quantity);

