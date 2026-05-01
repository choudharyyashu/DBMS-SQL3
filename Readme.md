Constraints Explained

· AUTO_INCREMENT : Automatically generates a unique number for each row.

. PRIMARY KEY : Uniquely identifies each row in the table.

. NOT NULL : Ensures a column cannot have a NULL value.

· UNIQUE : Ensures all values in a column are different.I

. DEFAULT : Sets a default value for a column if no value is provided. eg.
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP , is_active 

BOOLEAN

DEFAULT TRUE

----------------------------code ------------------
CREATE TABLE users

id INT AUTO_INCREMENT PRIMARY KEY,

name VARCHAR(100) NOT NULL,

email VARCHAR(100) UNIQUE NOT NULL,

gender ENUM('Male', 'Female', 'Other' ),

date_of_birth DATE,

created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

(

);


------------------xxxxxxxxxx-----------------------------------

SELECT * from users; =>  table all coloum show hoge 
SELECT email , gender from user; => specific colum show hoge email and gender

RENAME TABLE users to programers => table ka name change ho jayega users se programers ho jayega dobara se bhi ise rename kr sakte hai ham 

_________________________xx____________________________

ALTERING A TABLE 


ALTER TABLE users ADD coulum  is_active BOLEAN DEFAULT true; => TABLE ME COLOUM ADD KR SAKTE HAI HAM 

______________-xx-_______________________________________

School Database Management System (MySQL)

This is a simple school database project made using MySQL. I created this to practice basic SQL concepts like insert, update, delete and joins.

Database name is School.

Tables used in this project are Students, Subjects, Teachers and ClassTeacher.

Students table has student_id, name, age and class.
Subjects table has subject_id and subject_name.
Teachers table has teacher_id, name and subject_id.
ClassTeacher table has class and teacher_id.

In this project I practiced creating database and tables, inserting data, updating records, deleting data and using joins.

I used different types of joins like inner join, left join, right join and full join using union.

Sample query:

SELECT s.name AS student, t.name AS teacher
FROM Students s
JOIN ClassTeacher ct ON s.class = ct.class
JOIN Teachers t ON ct.teacher_id = t.teacher_id;
