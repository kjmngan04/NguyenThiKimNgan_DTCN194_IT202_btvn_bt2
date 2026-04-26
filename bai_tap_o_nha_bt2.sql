create database kimNgan;
use kimNgan;
create table category (
    category_id int primary key auto_increment,
    category_name varchar(100) not null
);

 create table product (
    product_id int primary key auto_increment,
    product_name varchar(100) not null,
    price int not null,
    stock int default 0,
    category_id int not null,
    foreign key (category_id) references category(category_id)
);

create table customer (
    customer_id int primary key auto_increment,
    fullname varchar(100) not null,
    address varchar(100),
    email varchar(100) unique
);

create table orders (
    order_id int primary key auto_increment,
    order_date datetime,
    order_status varchar(100),
    customer_id int,
	foreign key (customer_id) references customer(customer_id)
);

create table order_Detail (
    order_Detail int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int not null,
    price int not null,
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references product(product_id)
);

insert into category (category_name) 
values
('Nước giải khát'),
('Bánh kẹo'),
('Đồ gia dụng');

insert into product (product_name, price, stock, category_id) 
values
('Coca Cola', 10000, 50, 1),
('Pepsi', 12000, 30, 1),
('Trà xanh 0 độ', 15000, 0, 1),
('Bánh Oreo', 20000, 40, 2),
('Kẹo dẻo', 8000, 100, 2),
('Nồi cơm điện', 500000, 10, 3);

insert into customer (fullname, address, email)
values
('Nguyễn Văn A', 'Hà Nội', 'a@gmail.com'),
('Trần Thị B', 'Hồ Chí Minh', 'b@gmail.com'),
('Nguyễn Văn C', 'Đà Nẵng', 'c@gmail.com'),
('Lê Văn D', 'Hà Nội', 'd@gmail.com'),
('Phạm Thị E', 'Huế', 'e@gmail.com');

insert into orders (order_date, order_status, customer_id)
values
('2026-04-01', 'Đã giao', 1),
('2026-04-02', 'Đang xử lý', 2),
('2026-04-03', 'Đã giao', 1),
('2026-04-04', 'Đã hủy', 4);

insert into order_Detail (order_id, product_id, quantity, price)
values
(1, 1, 2, 10000),
(1, 4, 1, 20000),
(2, 2, 3, 12000),
(3, 1, 1, 10000),
(3, 5, 5, 8000),
(4, 6, 1, 500000);

select p.product_id, p.product_name, p.price, p.stock
from product p
join category c ON p.category_id = c.category_id   
where c.category_name = 'Nước giải khát'
and p.price between 10000 and 50000 and p.stock > 0;                                 

select *
from customer
where fullname like 'Nguyễn%' or address like '%Hà Nội%';   

select o.order_id,o.order_date,o.order_status,c.fullname
from orders o
join customer c on o.customer_id = c.customer_id
order by o.order_date desc;        
