create database StudentManagement;
use StudentManagement;

create table students(
student_id int auto_increment primary key,
student_name varchar(100) not null,
email varchar(100) unique not null,
phone varchar(15),
address varchar(225)
);

create table courses(
course_id int auto_increment primary key,
course_name varchar(100) not null,
description text,
credits int check(credits>0)
);

create table enrollments(
enrollment_id int auto_increment primary key,
student_id int,
foreign key(student) references student_id(student),
course_id int,
foreign key(course) references course_id(course),
score decimal(4,2) check (score in (0 and 10)),
enrollment_date date
);

insert into students
values
('Vu Thi Bao Ngoc', 'an@example.com', '0901111111', 'Ha Noi'),
('Trinh Bao Chau', 'bich@example.com', '0902222222', 'Hai Phong'),
('Vu Thi Thu Hoa', 'cuong@example.com', '0903333333', 'Da Nang'),
('Dao Quynh Trang', 'dung@example.com', '0904444444', 'Hue'),
('Lanh Thai Ngoc', 'em@example.com', '0905555555', 'TP HCM'),
('Le Thi Thanh Van', 'phuong@example.com', '0906666666', 'Can Tho'),
('Cu Mai Uyen', 'giang@example.com', '0907777777', 'Ha Noi'),
('Nguyen Bao Chau', 'hoa@example.com', '0908888888', 'Nam Dinh'),
('Tran Minh Cuong', 'hung@example.com', '0909999999', 'Ha Noi'),
('Le Thanh Ngoc', 'khoi@example.com', '0910000000', 'TP HCM');

insert into courses
values
('Co so du lieu', 'Nhap mon SQL', 3),
('Lap trinh Web', 'HTML, CSS, JS', 3),
('Cau truc du lieu', 'Giai thuat C++', 4),
('He dieu hanh', 'Linux, Windows', 3),
('Mang may tinh', 'TCP/IP', 3),
('Tri tue nhan tao', 'AI basics', 4),
('Ky thuat phan mem', 'Quan ly du an', 3),
('Toan cao cap', 'Toan A1', 4),
('Kinh te Vi mo', 'Vat ly co ban', 3),
('Lich su my thuat', 'Mon tu chon', 2);

insert into enrollments
values
(1, 1, 8.5, '2024-01-10'),
(2, 2, 7.0, '2024-01-11'),
(3, 3, 9.0, '2024-01-12'),
(4, 4, 6.5, '2024-01-13'),
(5, 5, 8.0, '2024-01-14'),
(6, 6, 5.5, '2024-01-15'),
(7, 7, 9.5, '2024-01-16'),
(8, 8, 4.0, '2024-01-17'),
(9, 9, 7.5, '2024-01-18'),
(10, 10, 1.5, '2024-01-19');

update credits
set credit='Lap trinh Web'
where score=9.0;

update score
set student_id=1 
where student_id=1;


delete from Enrollments
where score<=2.0;


delete from course 
where course_id=10;


select * from students
where address='Ha Noi';

select * from courses
where credits>=3;

select * from courses
where course_name like'C%';

select * from enrollments
where score in(6.0,8.0);

select students
order by student_id desc;

select student_name,course_name
from students,course
join students s on d.student_name=s.student_name
join courses c on d.course_name=c.course_score;

select student_name,student_address
from students
join students s on d.student_name = s.student_name
join students s on d.student_address = s.student_address;
--
select avg(score) asenrollment_score
from enrollments
order by enrollments_score desc;

select student_address,count(*)as Ha_Noi
from students
group by student_address;
















