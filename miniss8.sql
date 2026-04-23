CREATE DATABASE BookStoreDB;
USE BookStoreDB;
CREATE TABLE Category(
category_id int auto_increment primary key,
category_name varchar(100) not null,
description varchar(255)
);
CREATE TABLE Book(
book_id int auto_increment primary key,
title varchar(150) not null,
status int default 1,
publish_date date,
price decimal (10,2),
category_id int not null,
foreign key (category_id) references Category (category_id)  on delete cascade
);
CREATE table BookOrder(
order_id int primary key auto_increment,
customer_name varchar(100) not null,
book_id int ,
order_date date default(current_date()),
delivery_date date,
foreign key (book_id) references Book (book_id) on delete cascade
);

-- them cot
alter table Book 
add author_name varchar(100) not null ;

-- sua kieu du lieu
alter table BookOrder
modify customer_name varchar(200);

-- them rang buoc
alter table BookOrder
add constraint  check_date
check (delivery_date >= order_date);

-- cau 3 
-- them moi du lieu

-- bang category
insert into Category (category_name , description)
values
('IT & Tech','Sách lập trình'),
('Business','Sách kinh doanh'),
('Novel','Tiểu thuyết');
-- bảng Book
insert into Book (book_id, title, status, publish_date, price, category_id, author_name) 
values
(1, 'Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C. Martin'),
(2, 'Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
(3, 'JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
(4, 'Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');
-- Bảng bookorder
insert into BookOrder (order_id, customer_name, book_id, order_date, delivery_date) 
values
(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
(103, 'Le Hoang Yen', 4, '2025-03-12', NULL);
-- cập nhật dữ liệu
SET SQL_SAFE_UPDATES = 0;
update Book
set price = price + 50000
where category_id= ( SELECT category_id
    FROM Category 
    WHERE category_id = 1);
    
update BookOrder
set delivery_date = '2025-12-31'
where delivery_date = null;

-- xóa dữ liệu
delete from BookOrder 
where delivery_date < '2025-02-01';

-- câu 4
SELECT title, author_name,
CASE status
    WHEN 1 THEN 'Còn hàng'
    ELSE 'Hết hàng'
END AS check_status
FROM Book;

-- ham hệ thống
SELECT 
    UPPER(title) AS title_uppercase, 
    author_name,
    TIMESTAMPDIFF(YEAR, publish_date, CURDATE()) AS years_since_publication
FROM Book;

SELECT b.title, b.price, c.category_name
FROM Book b
INNER JOIN Category c ON b.category_id = c.category_id;

SELECT title, price
FROM Book
ORDER BY price DESC
LIMIT 2;

SELECT c.category_name, COUNT(b.book_id) AS total_books
FROM Category c
JOIN Book b ON c.category_id = b.category_id
GROUP BY c.category_name
HAVING COUNT(b.book_id) >= 2;
-- tìm sách
SELECT title, price
FROM Book
WHERE price > (SELECT AVG(price) FROM Book);
-- IN Operator Subquery
SELECT * 
FROM Book
WHERE book_id IN (SELECT DISTINCT book_id FROM BookOrder);

















