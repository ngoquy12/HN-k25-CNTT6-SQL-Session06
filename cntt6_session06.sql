create database cntt6_session06;

use cntt6_session06;

drop table categories;

create table categories(
	category_id int primary key auto_increment,
    category_name varchar(100) not null unique,
    category_description text
);

drop table products;
create table products(
	product_id int primary key auto_increment,
    product_name varchar(100) not null unique,
    price decimal(10, 2) not null,
    category_id int
);

-- Thêm dữ liệu vào bảng categories
insert into categories(category_name, category_description)
values 	('Quần áo nữ', 'Danh mục quần áo nữ'),
		('Quần áo nam', 'Danh mục quần áo nam'),
        ('Trang sức', 'Danh mục trang sức'),
        ('Phụ kiện điện thoại', 'Danh mục phụ kiện điện thoại'),
        ('Điện thoại di động', 'Danh mục điện thoại di động');
	
-- Thêm dữ liệu vào bảng products
insert into products(product_name, price, category_id)
values 	('Iphone 14 pro max', 15000, 5),
		('Iphone 13 pro max', 12000, 5),
        ('Nhẫn kim cương', 30000, 3),
        ('Tai nghe không dây', 11000, 4),
        ('Bộ vest nam', 15000, 2),
        ('Áo dài', 17000, 1);
        
-- SUM, COUNT, MIN, MAX, AVG
-- SUM: Tính tổng tất cả số tiền của toàn bộ sản phẩm trong bảng products
select sum(price) as total_price from products;

-- COUNT: Tính tổng số lượng tất cả các sản phẩm
select count(product_id) as total_product from products;

-- MIN, MAX: Tìm ra sản phẩm có giá nhỏ nhất và lớn nhất
select min(price), max(price) from products;

-- AVG: Tính trung bình giá tất cả sản phẩm
select avg(price) from products;

-- Nhóm tất cả các sản phẩm có chung danh mục lại với nhau
-- Lấy tổng tiền của tất cả các sản phẩm có chung danh mục
select category_id, sum(price)
from products
group by category_id;

-- Sau khi đã nhóm các sản phẩm có cùng danh mục và lấy ra tổng tiền của chúng
-- Lọc ra những danh mục có tổng tiền > 15000
select category_id, sum(price)
from products
group by category_id
having sum(price) > 15000;

-- INNER JOIN: Lấy ra danh sách sản phẩm và danh mục của chúng có cùng điểm chung
select 
	p.product_id,
    p.product_name,
    p.price,
    p.category_id,
    c.category_name,
    c.category_description
from products p
inner join categories c -- Xác định bảng cần join
on p.category_id = c.category_id; -- Điều kiện & điểm chung giữa 2 bảng

-- LEFT JOIN: Lấy ra tất cả các sản phẩm trong kho, kể cả những sản phẩm chưa được gán danh mục
select 
	p.product_id,
    p.product_name,
    p.price,
    p.category_id,
    c.category_name,
    c.category_description
from products p
left join categories c -- Xác định bảng cần join
on p.category_id = c.category_id; -- Điều kiện & điểm chung giữa 2 bảng

-- RIGHT JOIN: Xem danh sách tất cả các danh mục hiện có, để biết danh mục nào đang "trống"
select 
	p.product_id,
    p.product_name,
    p.price,
    p.category_id,
    c.category_name,
    c.category_description
from products p
right join categories c -- Xác định bảng cần join
on p.category_id = c.category_id; -- Điều kiện & điểm chung giữa 2 bảng

-- Bài tập tổng hợp
-- Tạo bảng Danh mục
CREATE TABLE post_categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

-- Tạo bảng Bài viết
CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    content TEXT,
    cat_id INT -- Khóa ngoại liên kết tới categories
);

-- Chèn dữ liệu mẫu cho Danh mục
INSERT INTO post_categories (category_name) VALUES 
('Công nghệ'),   -- ID: 1
('Đời sống'),    -- ID: 2
('Giáo dục'),    -- ID: 3
('Thể thao'),    -- ID: 4
('Ẩm thực');      -- ID: 5 (Danh mục trống)

-- Chèn dữ liệu mẫu cho Bài viết
INSERT INTO posts (title, cat_id) VALUES 
('Lộ diện iPhone 18', 1),
('AI thay đổi thế giới', 1),
('Cách nấu phở ngon', 2),
('Mẹo học tiếng Anh', 3),
('Bài viết không có danh mục 1', NULL), -- Post mồ côi
('Bài viết không có danh mục 2', NULL); -- Post mồ côi

-- Câu 1: Liệt kê danh sách các bài viết kèm theo tên danh mục của chúng. 
-- Chỉ hiển thị những bài viết nào đã được phân loại vào một danh mục cụ thể.
select 
	p.post_id,
    p.title,
    p.content,
    p.cat_id as category_id,
    pc.category_name
from posts p
inner join post_categories pc
on p.cat_id = pc.category_id;

-- Câu 2: Hiển thị tất cả các bài viết có trong cơ sở dữ liệu. Với những bài viết chưa được 
-- gán danh mục, cột "Tên danh mục" phải hiển thị giá trị NULL.
select 
	p.post_id,
    p.title,
    p.content,
    p.cat_id as category_id,
    pc.category_name as "Tên danh mục"
from posts p
left join post_categories pc
on p.cat_id = pc.category_id;

-- Câu 3: Liệt kê tất cả các danh mục có trong hệ thống, 
-- kèm theo tiêu đề các bài viết thuộc danh mục đó (nếu có).
select * 
from posts p
right join post_categories pc
on p.cat_id = pc.category_id;

-- Câu 4: Tìm ra những bài viết đang ở trạng thái "mồ côi" 
-- (những bài viết chưa được đưa vào bất kỳ danh mục nào).
select 
	p.post_id,
    p.title,
    p.content,
    p.cat_id as category_id
from posts p
where p.cat_id is null;

