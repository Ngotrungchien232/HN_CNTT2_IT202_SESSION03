
CREATE DATABASE  Ex04;
USE Ex04;

CREATE TABLE Enrollment (
    student_id VARCHAR(10),
    subject_id VARCHAR(10),
    enroll_date DATE DEFAULT (CURRENT_DATE),
    
    PRIMARY KEY (student_id, subject_id),
    
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

INSERT INTO Enrollment (student_id, subject_id, enroll_date)
VALUES 
    ('SV001', 'MH01', '2025-01-10'),
    ('SV001', 'MH02', '2025-01-12'),
    ('SV002', 'MH02', '2025-01-15');

SELECT * FROM Enrollment;

SELECT * FROM Enrollment 
WHERE student_id = 'SV001';