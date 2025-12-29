CREATE DATABASE Ex05;
USE Ex05;

CREATE TABLE Student (
    Student_id INT AUTO_INCREMENT PRIMARY KEY,
    Student_name VARCHAR(100) NOT NULL
);

CREATE TABLE Subject (
    Subject_id INT AUTO_INCREMENT PRIMARY KEY,
    Subject_name VARCHAR(100) NOT NULL
);

CREATE TABLE Enrollment (
    Student_id INT NOT NULL,
    Subject_id INT NOT NULL,
    Enroll_date DATE NOT NULL,
    PRIMARY KEY (Student_id, Subject_id),
    FOREIGN KEY (Student_id) REFERENCES Student(Student_id),
    FOREIGN KEY (Subject_id) REFERENCES Subject(Subject_id)
);

INSERT INTO Student (Student_name)
VALUES ('Nguyen Van A'), ('Tran Thi B');

INSERT INTO Subject (Subject_name)
VALUES ('Co so du lieu'), ('Lap trinh C'), ('Mang may tinh');

INSERT INTO Enrollment (Student_id, Subject_id, Enroll_date)
VALUES 
(1, 1, '2025-01-10'),
(1, 2, '2025-01-11'),
(2, 1, '2025-01-12'),
(2, 3, '2025-01-13');

SELECT Student_id, Subject_id, Enroll_date
FROM Enrollment;

SELECT Student_id, Subject_id, Enroll_date
FROM Enrollment
WHERE Student_id = 1;
