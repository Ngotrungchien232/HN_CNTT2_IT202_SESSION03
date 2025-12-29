
CREATE database  Ex03;
USE Ex03;

CREATE TABLE Subject (
    subject_id VARCHAR(10) PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credit INT CHECK (credit > 0) 
);

INSERT INTO Subject (subject_id, subject_name, credit)
VALUES 
    ('MH01', 'Toan Cao Cap', 3),
    ('MH02', 'Lap Trinh C', 4),
    ('MH03', 'Co So Du Lieu', 3);

UPDATE Subject 
SET credit = 4 
WHERE subject_id = 'MH01'; 

UPDATE Subject 
SET subject_name = 'Lap Trinh C++' 
WHERE subject_id = 'MH02'; 

SELECT * FROM Subject; 