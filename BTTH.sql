drop database  btth;
create database btth;
use btth;

create table student (
    student_id varchar(10) primary key,
    student_name varchar(50) not null,
    date_of_birth date not null,
    gender bit not null,
    email varchar(50) not null unique,
    class_name varchar(50) not null,
    phone_number varchar(10)
);

create table subject (
    subject_id varchar(10) primary key,
    credit_hour int not null check(credit_hour > 0),
    subject_name varchar(50) not null
);

create table enrollment (
    student_id varchar(10),
    subject_id varchar(10),
    primary key (student_id, subject_id),
    foreign key (student_id) references student(student_id) on update cascade on delete cascade,
    foreign key (subject_id) references subject(subject_id) on update cascade on delete cascade
);

insert into student(student_id, student_name, date_of_birth, gender, email, class_name, phone_number)
values
('s01','nguyen van a','2000-01-01',1,'vana@gmail.com','cntt','0123456789'),
('s02','tran thi b','2000-02-02',0,'thib@gmail.com','qtkd','0987654321'),
('s03','le van c','2000-03-03',1,'vanc@gmail.com','cntt','0912345678'),
('s04','pham thi d','2000-04-04',0,'thid@gmail.com','kt','0934567890'),
('s05','hoang van e','2000-05-05',1,'vane@gmail.com','cntt','0945678901');

insert into subject(subject_id, credit_hour, subject_name)
values
('sub01',3,'database'),
('sub02',2,'english'),
('sub03',4,'programming'),
('sub04',3,'marketing'),
('sub05',2,'math');

insert into enrollment(student_id, subject_id)
values
('s01','sub01'),
('s01','sub02'),
('s02','sub03'),
('s03','sub04'),
('s04','sub05');

update student
set student_id = 's10'
where student_id = 's01';

update student
set email = concat(email, '@yahoo.com')
where gender = 1;

delete from enrollment
where student_id = 's02' and subject_id = 'sub03';

delete from enrollment
where subject_id = 'sub05';

-- câu lệnh SELECT lấy dữ liệu 

-- nâng coa thử áp dụng select với where thì điều gì sẽ xảy ra 
