CREATE DATABASE  SchoolDB;
USE SchoolDB;

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY, 
    full_name VARCHAR(100) NOT NULL,    
    date_of_birth DATE,                 
    email VARCHAR(100) UNIQUE           
);

INSERT INTO Student (student_id, full_name, date_of_birth, email) 
VALUES 
    ('SV001', 'Nguyen Van A', '2005-05-15', 'nguyenvana@email.com'),
    ('SV002', 'Tran Thi B', '2006-08-20', 'tranthib@email.com'),
    ('SV003', 'Le Van C', '2005-12-01', 'levanc@email.com');


INSERT INTO Student (student_id, full_name, email) 
VALUES ('SV005', 'Sinh Vien Nhap Nham', 'wrong@email.com');


UPDATE Student 
SET email = 'update_new_email@email.com' 
WHERE student_id = 'SV003';


UPDATE Student 
SET date_of_birth = '2000-01-01' 
WHERE student_id = 'SV002';


DELETE FROM Student 
WHERE student_id = 'SV005';


SELECT * FROM Student;
    
    