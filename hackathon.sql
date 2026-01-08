
-- tạo database
create database hakathon1;
use hakathon1;

-- tạo bảng User
create table User (
user_id varchar(5) primary key,
user_name varchar(100) not null,
user_email varchar(100) unique not null,
user_phone varchar(15) unique not null
);

-- Tạo bảng Product
create table Product (
product_id varchar(5) primary key,
product_name varchar(150) not null,
product_price decimal(10,2) not null,
stock_quantity int not null
);

-- tạo bảng Orders
create table Orders (
order_id int auto_increment primary key,
user_id varchar(5) not null,
order_date date not null,
total_price decimal(10,2) not null,
order_status varchar(20) not null,
foreign key (user_id) references User(user_id)
);

-- tạo bảng Order_Detail
create table Order_Detail (
order_detail_id int auto_increment primary key,
order_id int not null,
product_id varchar(5) not null,
quantity int not null,
unit_price decimal(10,2) not null,
foreign key (order_id) references Orders(order_id),
foreign key (product_id) references Product(product_id)
);

-- thêm dữ liệu vào bảng User
insert into User (user_id, user_name, user_email, user_phone)
values
('U001','Nguyễn Văn An', 'an.nguyen@gmail.com', '0912345678'),
('U002','Trần Thị Bích', 'bich.tran@gmail.com', '0923456789'),
('U003','Lê Hoàng Minh', 'minh.le@gmail.com', '0934567890'),
('U004','Phạm Thu Hà', 'ha.pham@gmail.com', '0945678901'),
('U005','Võ Quốc Huy', 'huy.vo@gmail.com', '0956789012');

-- thêm dữ liệu vào bảng Product
insert into Product (product_id, product_name, product_price, stock_quantity)
values
('P001','Áo thun nam',199000,50),
('P002','Quần jean nữ',399000,40),
('P003','Giày sneaker',899000,30),
('P004','Túi xách thời trang',599000,20),
('P005','Đồng hồ đeo tay',1299000,15);

-- thêm dữ liệu vào bảng Orders
insert into Orders (order_id, user_id, order_date, total_price, order_status)
values
(1,'U001','2025-03-01',1098000,'Completed'),
(2,'U002','2025-03-02',399000,'Completed'),
(3,'U003','2025-03-03',1798000,'Processing'),
(4,'U001','2025-03-04',599000,'Cancelled'),
(5,'U004','2025-03-05',1299000,'Pending');

-- thêm dữ liệu vào bảng Order_Detail
insert into Order_Detail (order_detail_id, order_id, product_id, quantity, unit_price)
values
(1, 1, 'P001', 2, 199000),
(2, 2, 'P003', 1, 899000),
(3, 3, 'P002', 1, 399000),
(4, 4, 'P005', 1, 1299000),
(5, 5, 'P004', 1, 599000);

-- cập nhật số điện thoại của User có id U003 thành 096532628
update User 
set user_phone = '096532628'
where user_id = 'U003';

-- cập nhật order_status thành "Cancelled" của đơn hàng có order_id = 3
update Orders 
set order_status = 'Cancelled' 
where order_id = '3';

-- xóa tất cả các bản ghi trong bảng Orders có order_status là "Cancelled" và order_date trước ngày "2025-03-04"
delete from Orders 
where order_status = 'Cancelled' 
and order_date < '2025-03-04';

-- Liệt kê danh sách các đơn hàng gồm id, date, status có trạng thái là 'Completed' và ngày đặt hàng sau ngày "2025-03-01"
select order_id, order_date, order_status from Orders 
where order_status = 'Completed' 
and order_date > '2025-03-01';

-- lấy name, phone, email của những người có số điện thoại bắt đầu bằng '09'
select user_name, user_phone, user_email from User 
where user_phone LIKE '09%';

-- hiển thị danh sách đơn hàng gồm order_id, user_id, order_date sắp xếp giảm dần
select order_id, user_id, order_date from Orders 
order by order_date DESC;

-- lấy 3 bản đầu tiên có status = 'Completed'
select order_id, user_id, order_date, total_price from Orders 
where order_status = 'Completed' 
limit 3;

-- lấy id, name từ bảng User bỏ qua 2 bản đầu và lấy 3 bản tiếp theo
select user_id, user_name from User 
limit 3 offset 2;

-- hiển thị danh sách đơn hàng gồm id, name (User), date, price (Orders) có status = 'Completed'
select o.order_id, u.user_name, o.order_date, o.total_price from Orders o 
join User u 
on o.user_id = u.user_id 
where o.order_status = 'Completed';  

-- liệt kê tất cả sản phẩm đang có
select p.product_id, p.product_name, od.order_id from Product p 
left join Order_Detail od 
on p.product_id = od.product_id;

-- tính tổng đơn hàng theo từng status hiển thị theo 2 cột order_status và Total_Order
select order_status, COUNT(*) as Total_Order
from Orders
group by order_status;

-- thống kê số lượng đơn hàng của người dùng có từ 2 đơn hàng trở lên
select u.user_id, COUNT(o.order_id) as Count_Order
from User u
join Orders o on u.user_id = o.user_id
group by u.user_id
having COUNT(o.order_id) >= 2;

-- lấy thông tin đơn hàng gồm id, date, price có price lớn hơn giá trung bình
select o.order_id, o.order_date, o.total_price
from Orders o
where o.total_price > (select avg(total_price) from Orders);

-- hiển thị name và phone của người đã mua Giày sneaker
select u.user_name, u.user_phone
from User u
join Orders o on u.user_id = o.user_id
join Order_Detail od on o.order_id = od.order_id
join Product p on od.product_id = p.product_id
where p.product_name = 'Giày sneaker';

-- hiển thị thông tin tổng hợp gồm: order_id, user_name, product_name, quantity và unit_price
select o.order_id, u.user_name, p.product_name, od.quantity, od.unit_price
from Orders o
join User u on o.user_id = u.user_id
join Order_Detail od on o.order_id = od.order_id
join Product p on od.product_id = p.product_id;