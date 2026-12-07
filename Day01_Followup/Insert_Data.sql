/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Database Creation followon
Purpose      : use database named college_db
Author       : Sreenath J
Date         : 04-12-2026
--------------------------------------------------
*/

USE college_db;

INSERT INTO department(department_name,building)
VALUES
('Science','Block C'),
('Arts','Block D');

INSERT INTO student(Student_Name,email,age,Admission_date,Department_id)
VALUES 
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);

INSERT INTO course (course_name, course_code, course_duration, course_fee, course_status) 
VALUES 
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

SELECT * FROM student;
