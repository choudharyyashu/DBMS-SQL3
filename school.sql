CREATE DATABASE School;
USE School;

CREATE TABLE students( student_id INT PRIMARY KEY, 
 name VARCHAR(20),
  age INT, class VARCHAR(20)
);

CREATE TABLE subjects( subject_id INT PRIMARY KEY, 
 subject_name VARCHAR(20)
);

CREATE TABLE Teachers ( teacher_id INT  PRIMARY KEY,
 name VARCHAR(20), subject_id INT ,
 FOREIGN KEY(subject_id) REFERENCES Subjects(subject_id)
);

CREATE TABLE ClassTeacher( class VARCHAR(10),
 teacher_id INT, 
 FOREIGN KEY(teacher_id) REFERENCES Teachers(teacher_id)
);

-- INSERT

INSERT INTO Students VALUES (5, 'Ravi', 14, '9B');
INSERT INTO Students VALUES (6, 'Priya', 15, '10A');
INSERT INTO Students VALUES (7, 'Karan', 16, '10B');
INSERT INTO Students VALUES (8, 'Pooja', 14, '9A');
INSERT INTO Students VALUES (9, 'Arjun', 15, '10A');
INSERT INTO Students VALUES (10, 'Sneha', 14, '9B');

INSERT INTO Subjects VALUES (104, 'Physics');
INSERT INTO Subjects VALUES (105, 'Chemistry');
INSERT INTO Subjects VALUES (106, 'Biology');
INSERT INTO Subjects VALUES (107, 'History');
INSERT INTO Subjects VALUES (108, 'Geography');

INSERT INTO Teachers VALUES (4, 'Mr. Verma', 104);
INSERT INTO Teachers VALUES (5, 'Ms. Singh', 105);
INSERT INTO Teachers VALUES (6, 'Mr. Roy', 106);
INSERT INTO Teachers VALUES (7, 'Mrs. Das', 107);
INSERT INTO Teachers VALUES (8, 'Mr. Paul', 108);

INSERT INTO ClassTeacher VALUES ('9B', 4);
INSERT INTO ClassTeacher VALUES ('10A', 5);
INSERT INTO ClassTeacher VALUES ('10B', 6);
INSERT INTO ClassTeacher VALUES ('9A', 7);
INSERT INTO ClassTeacher VALUES ('11A', 8);

INSERT INTO Students VALUES (11, 'Deepak', 17, '11A');
INSERT INTO Students VALUES (12, 'Meena', 16, '10B');
INSERT INTO Students VALUES (13, 'Rohit', 15, '9A');
INSERT INTO Students VALUES (14, 'Kavita', 14, '9B');
INSERT INTO Students VALUES (15, 'Vikas', 16, '10A');
INSERT INTO Students VALUES (16, 'Nisha', 15, '10B');
INSERT INTO Students VALUES (17, 'Aarti', 14, '9A');
INSERT INTO Students VALUES (18, 'Manoj', 17, '11A');
INSERT INTO Students VALUES (19, 'Suman', 16, '10B');
INSERT INTO Students VALUES (20, 'Gaurav', 15, '9B');

-- UPDATE

UPDATE Students SET age = 18 WHERE student_id = 11;
UPDATE Students SET class = '11B' WHERE name = 'Deepak';
UPDATE Students SET age = age + 1 WHERE class = '10A';
UPDATE Students SET age = 15 WHERE name = 'Pooja';
UPDATE Students SET class = '10C' WHERE student_id = 6;

UPDATE Teachers SET name = 'Dr. Verma' WHERE teacher_id = 4;
UPDATE Teachers SET subject_id = 105 WHERE teacher_id = 6;
UPDATE Teachers SET name = 'Prof. Singh' WHERE teacher_id = 5;

UPDATE Subjects SET subject_name = 'Phy' WHERE subject_id = 104;
UPDATE Subjects SET subject_name = 'Chem' WHERE subject_id = 105;

UPDATE Students SET age = 16 WHERE student_id = 12;
UPDATE Students SET age = 17 WHERE student_id = 13;
UPDATE Students SET age = 18 WHERE student_id = 14;
UPDATE Students SET age = 15 WHERE student_id = 15;

UPDATE Students SET class = '12A' WHERE student_id = 16;
UPDATE Students SET class = '11B' WHERE student_id = 17;
UPDATE Students SET class = '10C' WHERE student_id = 18;

UPDATE Teachers SET name = 'Dr. Roy' WHERE teacher_id = 6;
UPDATE Teachers SET name = 'Dr. Das' WHERE teacher_id = 7;
UPDATE Teachers SET name = 'Dr. Paul' WHERE teacher_id = 8;

UPDATE Subjects SET subject_name = 'Bio' WHERE subject_id = 106;
UPDATE Subjects SET subject_name = 'Hist' WHERE subject_id = 107;
UPDATE Subjects SET subject_name = 'Geo' WHERE subject_id = 108;

UPDATE Students SET age = age + 2 WHERE class = '9A';
UPDATE Students SET age = age - 1 WHERE class = '9B';

UPDATE Students SET name = 'Rahul Kumar' WHERE student_id = 1;
UPDATE Students SET name = 'Anjali Sharma' WHERE student_id = 2;

UPDATE Teachers SET subject_id = 106 WHERE teacher_id = 5;
UPDATE Teachers SET subject_id = 107 WHERE teacher_id = 4;
UPDATE Teachers SET subject_id = 108 WHERE teacher_id = 7;

----------- JOIN  -----------

SELECT s.name, t.name
FROM Students s
JOIN ClassTeacher ct ON s.class = ct.class
JOIN Teachers t ON ct.teacher_id = t.teacher_id;

SELECT t.name, sub.subject_name
FROM Teachers t
JOIN Subjects sub ON t.subject_id = sub.subject_id;

SELECT s.name, sub.subject_name
FROM Students s
JOIN ClassTeacher ct ON s.class = ct.class
JOIN Teachers t ON ct.teacher_id = t.teacher_id
JOIN Subjects sub ON t.subject_id = sub.subject_id;

SELECT s.name, t.name
FROM Students s
LEFT JOIN ClassTeacher ct ON s.class = ct.class
LEFT JOIN Teachers t ON ct.teacher_id = t.teacher_id;

SELECT s.name, t.name
FROM Students s
RIGHT JOIN ClassTeacher ct ON s.class = ct.class
RIGHT JOIN Teachers t ON ct.teacher_id = t.teacher_id;

SELECT s1.name, s2.name
FROM Students s1
JOIN Students s2 ON s1.class = s2.class AND s1.student_id != s2.student_id;

SELECT class, COUNT(*) 
FROM Students
GROUP BY class;

----------- DELETE -----------

DELETE FROM Students WHERE student_id = 20;
DELETE FROM Students WHERE student_id = 19;
DELETE FROM Students WHERE student_id = 18;

DELETE FROM Students WHERE age < 15;
DELETE FROM Students WHERE class = '9A';

DELETE FROM Teachers WHERE teacher_id = 8;
DELETE FROM Teachers WHERE teacher_id = 7;

DELETE FROM Subjects WHERE subject_id = 108;
DELETE FROM Subjects WHERE subject_id = 107;

DELETE FROM ClassTeacher WHERE class = '11A';
DELETE FROM ClassTeacher WHERE class = '10C';

DELETE FROM Students WHERE name = 'Ravi';
DELETE FROM Students WHERE name = 'Priya';

DELETE FROM Students WHERE student_id = 17;
DELETE FROM Students WHERE student_id = 16;

DELETE FROM Teachers WHERE name = 'Dr. Paul';
DELETE FROM Teachers WHERE name = 'Dr. Das';

DELETE FROM Students WHERE class = '10B';
DELETE FROM Students WHERE age > 17;

DELETE FROM Subjects WHERE subject_name = 'Geo';
DELETE FROM Subjects WHERE subject_name = 'Hist';

DELETE FROM ClassTeacher WHERE teacher_id = 6;
DELETE FROM ClassTeacher WHERE teacher_id = 5;

DELETE FROM Students WHERE student_id BETWEEN 10 AND 12;

DELETE FROM Students WHERE name LIKE 'A%';

DELETE FROM Students WHERE class = '11B';

DELETE FROM Students WHERE student_id = 13;
DELETE FROM Students WHERE student_id = 14;

DELETE FROM Students;