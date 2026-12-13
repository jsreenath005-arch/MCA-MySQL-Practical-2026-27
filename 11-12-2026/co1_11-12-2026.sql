USE college_db;

CREATE INDEX idx_student_name
ON student(student_name);

SHOW INDEX FROM student;

CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

SHOW INDEX FROM course;

CREATE INDEX idx_dept_status
ON student(department_id, status);

SHOW INDEX FROM student;

DROP INDEX idx_student_name
ON student;

SHOW INDEX FROM student;

ALTER TABLE student
ADD COLUMN phone VARCHAR(15);

DESCRIBE student;

ALTER TABLE student
MODIFY COLUMN phone VARCHAR(20)
AFTER email;

DESCRIBE student;

ALTER TABLE student
RENAME COLUMN phone TO mobile_number;

DESCRIBE student;

ALTER TABLE student
CHANGE COLUMN phone mobile_number VARCHAR(20);

ALTER TABLE student
ADD CONSTRAINT chk_age_max
CHECK (age <= 60);

INSERT INTO student
(student_name, email, age, department_id, status)
VALUES
('Test Student', 'test@example.com', 65, 1, 'Active');


ALTER TABLE department
ALTER COLUMN building
SET DEFAULT 'Main Block';

INSERT INTO department
(department_id, department_name)
VALUES
(10, 'Management');

SELECT * FROM department;

ALTER TABLE student
DROP COLUMN mobile_number;

DESCRIBE student;

ALTER TABLE course
RENAME TO course_master;

SHOW TABLES;

ALTER TABLE course_master
RENAME TO course;

SHOW TABLES;

 CREATE TABLE department_copy AS
SELECT * FROM department;

INSERT INTO department_copy
(department_id, department_name, building)
VALUES
(901, 'Computer Science', 'Block A'),
(902, 'Commerce', 'Block B'),
(903, 'Management', 'Block C');

SELECT * FROM department_copy;

TRUNCATE TABLE department_copy;

SELECT COUNT(*) FROM department_copy;

TRUNCATE TABLE department;

DELETE FROM student;

DELETE FROM department;

CREATE TABLE temp_test (
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

INSERT INTO temp_test
VALUES (1, 'Testing temporary table');

SELECT * FROM temp_test;

DROP TABLE temp_test;

SHOW TABLES;

DROP TABLE IF EXISTS department_copy;

DROP TABLE department;

ALTER TABLE student
DROP FOREIGN KEY foreign_key_name;

DROP TABLE department;

SHOW CREATE TABLE student;

