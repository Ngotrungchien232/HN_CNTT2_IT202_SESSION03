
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


SELECT * FROM Student;


SELECT student_id, full_name FROM Student;