UPDATE STUDENT
SET department_id = 2
WHERE student_name = 'Arun Kumar';

SELECT * FROM STUDENT
WHERE student_name = 'Arun Kumar';

UPDATE COURSE
SET course_fee = course_fee * 1.10;


DELETE FROM STUDENT
WHERE student_name = 'Amit Singh';

DELETE FROM DEPARTMENT
WHERE department_id = 3;

ALTER TABLE STUDENT
ADD phone_number VARCHAR(15);

ALTER TABLE STUDENT
MODIFY student_name VARCHAR(100);

ALTER TABLE DEPARTMENT
DROP COLUMN building;

SELECT *
FROM STUDENT
WHERE age > 20 AND department_id = 1;

SELECT *
FROM STUDENT
WHERE email LIKE '%@gmail.com';

SELECT *
FROM STUDENT
ORDER BY admission_date DESC;

SELECT COUNT(*) AS total_students
FROM STUDENT;

SELECT department_id, COUNT(*) AS total_students
FROM STUDENT
GROUP BY department_id;

SELECT 
    s.student_name,
    s.email,
    d.department_name
FROM STUDENT s
INNER JOIN DEPARTMENT d
ON s.department_id = d.department_id;