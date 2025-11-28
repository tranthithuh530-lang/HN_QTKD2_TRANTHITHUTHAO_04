create database LibraryDB;
use LibraryDB;

-- tạo bảng readers

create table Readers(
reader_id int auto_increment primary key,
reader_name  VARCHAR(100) not null,
phone_number  VARCHAR(15),
email VARCHAR(100) unique,
address VARCHAR(255)
);

-- tạo bảng book

create table Books(
book_id int auto_increment primary key,
book_title  VARCHAR(100) not null,
author  VARCHAR(100),
category  VARCHAR(50),
price  DECIMAL(10, 2)
);

-- tạo bảng BorrowRecords

create table BorrowRecords(
borrow_id int auto_increment primary key,
reader_id  INT,
foreign key (reader_id) references Readers(reader_id),
book_id  INT,
foreign key (book_id) references Books(book_id),
borrow_date  DATE,
return_date  DATE
);

-- thêm dữ liệu--

insert into Readers(reader_name,phone_number,email,address)
values('Nguyen Van An', '0901111111', 'an.nguyen@email.com', 'Ha Noi'),
('Tran Thi Binh', '0902222222', 'binh.tran@email.com', 'Hai Phong'),
('Le Van Cuong', '0903333333', 'cuong.le@email.com', 'Da Nang'),
('Pham Thi Dung', '0904444444', 'dung.pham@email.com', 'Ha Noi'),
('Hoang Van Em', '0905555555', 'em.hoang@email.com', 'Can Tho'),
('Do Thi Hoa', '0906666666', 'hoa.do@email.com', 'TP HCM'),
('Vu Van Giang', '0907777777', 'giang.vu@email.com', 'Ha Noi'),
('Bui Thi Hang', '0908888888', 'hang.bui@email.com', 'Nghe An'),
('Ngo Van Hung', '0909999999', 'hung.ngo@email.com', 'Thanh Hoa'),
('Trinh Thi Khoi', '0910000000', 'khoi.trinh@email.com', 'TP HCM');

insert into Books(book_title,author,category,price)
values('Nha Gia Kim', 'Paulo Coelho', 'Van Hoc', 150000),
('Dac Nhan Tam', 'Dale Carnegie', 'Ky Nang', 120000),
('Tuoi Tre Dang Gia Bao Nhieu', 'Rosie Nguyen', 'Ky Nang', 100000),
('Harry Potter', 'J.K. Rowling', 'Van Hoc', 250000),
('Cha Giau Cha Ngheo', 'Robert Kiyosaki', 'Kinh Te', 180000),
('Code Dao Ky Su', 'Pham Huy Hoang', 'Cong Nghe', 130000),
('Toi Thay Hoa Vang Tren Co Xanh', 'Nguyen Nhat Anh', 'Van Hoc', 110000),
('Clean Code', 'Robert C. Martin', 'Cong Nghe', 300000),
('Giai Thich Ngu Phap', 'Mai Lan Huong', 'Giao Duc', 90000),
('Mat Biec', 'Nguyen Nhat Anh', 'Van Hoc', 100000);

insert into BorrowRecords(reader_id,book_id,borrow_date,return_date)
values(1, 1, '2024-01-05', '2024-01-12'),
(2, 2, '2024-01-10', '2024-01-17'),
(3, 3, '2024-02-01', '2024-02-08'),
(4, 4, '2024-02-15', '2024-02-22'),
(5, 5, '2024-03-01', '2024-03-08'),
(6, 6, '2024-03-10', '2024-03-17'),
(7, 7, '2024-04-01', '2024-04-08'),
(8, 8, '2024-04-15', '2024-04-22'),
(9, 9, '2024-05-01', '2024-05-08'),
(10, 10, '2023-12-01', '2023-12-08');

-- cập nhật dữ liệu--
update Books
set price = 170000
where book_title = 'Nha Gia Kim';
set sql_safe_updates=0;

update BorrowRecords
set return_date='2024-01-20'
where borrow_id = 1;

delete from BorrowRecords
where borrow_date =2023;

delete from Books
where book_title = ' Mat Biec';


-- truy vấn dữ liệu cơ bản--
select*
from Readers
where address ='Ha Noi';

select*
from Books
where category='Van Hoc';

select*
from Books
where price between 100000 and 200000;

select*
from Books
where book_title like'%Code%';

select*
from Readers
order by reader_id  asc limit 3 ;

-- truy vấn nhiều bảng--
select r.reader_name, b.book_title, br.borrow_date
from BorrowRecords br
join Readers r on br.reader_id = r.reader_id
join Books b on br.book_id = b.book_id;

select b.book_title, b.author
from  BorrowRecords br
join Readers r on br.reader_id = r.reader_id
join Books b on br.book_id = b.book_id
where r.reader_name = 'Nguyen Van An';

select r.reader_name, b.book_title
from BorrowRecords br
join Readers r on br.reader_id = r.reader_id
join Books b on br.book_id = b.book_id
where br.borrow_date > '2024-03-01';


SELECT B.book_title, R.reader_name
FROM BorrowRecords BR
JOIN Readers R ON BR.reader_id = R.reader_id
JOIN Books B ON BR.book_id = B.book_id
WHERE B.category = 'Cong Nghe';


