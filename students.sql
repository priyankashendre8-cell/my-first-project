CREATE DATABASE school;
USE school;
CREATE TABLE students(
name VARCHAR(50),
marks INT,
city VARCHAR(50)
);
INSERT INTO students VALUES('Priya',85,'Wardha');
INSERT INTO students VALUES('Rahul',35,'Nagpur');
INSERT INTO students VALUES('Sneha',72,'Wardha');
INSERT INTO students VALUES('Amit',90,'Nagpur');
SELECT*FROM students;
SELECT*FROM students WHERE city='Wardha';
SELECT*FROM students WHERE marks>60 ORDER BY marks DESC;
SELECT*FROM students WHERE city='Nagpur' AND marks<40;
SELECT city,COUNT(*) FROM students GROUP BY city;
SELECT city , AVG(marks) FROM students GROUP BY city;
SET SQL_SAFE_UPDATES=0;
UPDATE students SET marks=50 WHERE name='Rahul';
SELECT*FROM students;
DELETE FROM students WHERE name ='Amit';

---Day 3-JOIN Practice---

USE school;
SHOW TABLES;
CREATE TABLE marks(
student_id INT,
subject VARCHAR(50),
marks INT);
INSERT INTO marks VALUES
(1,'SQL',95),
(2,'SQL',88),
(3,'SQL',92);
SELECT * FROM marks;
DESCRIBE students;
ALTER TABLE students ADD id INT AUTO_INCREMENT PRIMARY KEY FIRST;
SELECT students.name,marks.subject,marks.marks
FROM students 
JOIN marks ON students.id=marks.student_id;


---Day 3-LEFT JOIN Practice---

INSERT INTO students (name,marks,city) VALUES('Amit',0,'Pune');
SELECT students.name,marks.subject,marks.marks
FROM students
LEFT JOIN marks ON students.id=marks.student_id;
