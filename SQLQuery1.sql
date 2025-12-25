
CREATE DATABASE HassaniaSchoolOfTechnologySMS;

use HassaniaSchoolOfTechnologySMS;

CREATE TABLE Teachers (
    teacher_id INT IDENTITY(1,1) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(20),
    department VARCHAR(100)
);


CREATE TABLE Students (
    student_id INT IDENTITY(1,1) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    date_of_birth DATE,
    address VARCHAR(150),
    email VARCHAR(100)
);


CREATE TABLE Courses (
    course_id INT IDENTITY(1,1) PRIMARY KEY,
    course_name VARCHAR(100),
    credit_hours INT,
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES Teachers(teacher_id)
);


CREATE TABLE Enrollments (
    enrollment_id INT IDENTITY(1,1) PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);



CREATE TABLE Grades (
    grade_id INT IDENTITY(1,1) PRIMARY KEY,
    enrollment_id INT NOT NULL,
    score INT NOT NULL,            
    grade VARCHAR(2) NULL,
    remarks VARCHAR(255),
    FOREIGN KEY (enrollment_id) REFERENCES Enrollments(enrollment_id)
);



/* Teachers */

INSERT INTO Teachers (first_name, last_name, email, phone, department) VALUES
('James','Smith','jsmith@hassania.edu','077000001','ICT Department'),
('Linda','Johnson','ljohnson@hassania.edu','077000002','Computer Science'),
('Robert','Brown','rbrown@hassania.edu','077000003','Information Systems'),
('Patricia','Miller','pmiller@hassania.edu','077000004','Networking'),
('Michael','Wilson','mwilson@hassania.edu','077000005','Cyber Security'),
('Sarah','Davis','sdavis@hassania.edu','077000006','Software Engineering'),
('Daniel','Moore','dmoore@hassania.edu','077000007','Database Administration'),
('Emily','Taylor','etaylor@hassania.edu','077000008','Cloud Technology'),
('William','Anderson','wanderson@hassania.edu','077000009','Web Development'),
('Grace','Thomas','gthomas@hassania.edu','077000010','Programming');

Select * from Teachers


/* Students */


INSERT INTO Students (first_name, last_name, gender, date_of_birth, address, email) VALUES
('John','Doe','Male','2005-02-11','Brewerville, Liberia','john.doe@gmail.com'),
('Mary','Johnson','Female','2006-06-21','Caldwell, Liberia','mary.j@gmail.com'),
('Peter','Smith','Male','2004-11-03','Sinkor, Liberia','peter.smith@gmail.com'),
('Sarah','Brown','Female','2005-09-15','Barnersville, Liberia','sarah.b@gmail.com'),
('Samuel','Kollie','Male','2006-01-29','Paynesville, Liberia','samuel.k@gmail.com'),
('Ruth','Donnor','Female','2005-04-18','Gardnersville, Liberia','ruth.d@gmail.com'),
('Joseph','Wesseh','Male','2006-07-12','Congo Town, Liberia','joseph.w@gmail.com'),
('Anna','Mensah','Female','2004-12-25','New Kru Town, Liberia','anna.m@gmail.com'),
('Daniel','Kamara','Male','2005-03-30','Logan Town, Liberia','daniel.k@gmail.com'),
('Esther','Nabieu','Female','2006-09-02','Duport Road, Liberia','esther.n@gmail.com');

Select * from Students

/* Courses */

INSERT INTO Courses (course_name, credit_hours, teacher_id) VALUES
('Web Design',3,9),
('Programming',4,10),
('Database',4,7),
('Networking',3,4),
('Cyber Security',4,5),
('Cloud Technology',4,8);

Select * from Courses


/* Enrollments */

INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES
(1,1,'2025-01-10'),
(2,2,'2025-01-11'),
(3,3,'2025-01-12'),
(4,4,'2025-01-13'),
(5,5,'2025-01-14'),
(6,6,'2025-01-15'),
(7,1,'2025-01-16'),
(8,2,'2025-01-17'),
(9,3,'2025-01-18'),
(10,4,'2025-01-19');

Select * from Enrollments


/*Grades*/

INSERT INTO Grades (enrollment_id, score, grade, remarks)
VALUES
(1, 95, 'A', 'Excellent'),
(2, 83, 'B', 'Very Good'),
(3, 92, 'A', 'Outstanding'),
(4, 74, 'C', 'Average'),
(5, 88, 'B', 'Good Work'),
(6, 93, 'A', 'Strong Performance'),
(7, 70, 'C', 'Satisfactory'),
(8, 85, 'B', 'Consistent'),
(9, 98, 'A', 'Top Performance'),
(10, 60, 'D', 'Needs Improvement');

Select * from Grades









/*•	Write a query to retrieve all students and their courses.*/

SELECT 
    s.student_id,
    s.first_name,
    s.last_name,
    c.course_name
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id;


/*•	Write a query to retrieve all students’ courses and the Teacher for each Course.*/

SELECT 
    s.first_name AS StudentFirstName,
    s.last_name AS StudentLastName,
    c.course_name,
    t.first_name AS TeacherFirstName,
    t.last_name AS TeacherLastName
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
INNER JOIN Teachers t ON c.teacher_id = t.teacher_id;


/*•	Write a query to retrieve all students’ courses and the Grade for each Course.*/

SELECT 
    s.first_name,
    s.last_name,
    c.course_name,
    g.grade,
    g.remarks
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
INNER JOIN Grades g ON e.enrollment_id = g.enrollment_id;


/*•	Write a query to retrieve the first three students with the highest cumulative scores.*/

SELECT TOP 3
    s.student_id,
    s.first_name,
    s.last_name,
    SUM(g.score) AS cumulative_score
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Grades g ON e.enrollment_id = g.enrollment_id
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY cumulative_score DESC;
