CREATE DATABASE Ex06;
USE Ex06;

CREATE TABLE Score (
    Student_id INT NOT NULL,
    Subject_id INT NOT NULL,
    Mid_score FLOAT CHECK (Mid_score BETWEEN 0 AND 10),
    Final_score FLOAT CHECK (Final_score BETWEEN 0 AND 10),
    PRIMARY KEY (Student_id, Subject_id),
    FOREIGN KEY (Student_id) REFERENCES Student(Student_id),
    FOREIGN KEY (Subject_id) REFERENCES Subject(Subject_id)
);

INSERT INTO Score (Student_id, Subject_id, Mid_score, Final_score)
VALUES
(1, 1, 7.5, 8.0),
(1, 2, 6.0, 7.0),
(2, 1, 8.0, 9.0),
(2, 3, 5.5, 6.5);

UPDATE Score
SET Final_score = 9.5
WHERE Student_id = 1
AND Subject_id = 1;

SELECT Student_id, Subject_id, Mid_score, Final_score
FROM Score;

SELECT Student_id, Subject_id, Mid_score, Final_score
FROM Score
WHERE Final_score >= 8;
