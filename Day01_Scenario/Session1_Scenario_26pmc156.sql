CREATE DATABASE citycare_db;

USE citycare_db;

CREATE TABLE department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);

CREATE TABLE doctor (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    medical_reg_no VARCHAR(30) NOT NULL UNIQUE,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
        REFERENCES department(department_id)
);

CREATE TABLE patient (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,
    CHECK (blood_group IN
    ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);

CREATE TABLE appointment (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled',
    FOREIGN KEY (doctor_id)
        REFERENCES doctor(doctor_id),
    FOREIGN KEY (patient_id)
        REFERENCES patient(patient_id),
    CHECK (status IN ('Scheduled', 'Completed', 'Cancelled'))
);

SHOW TABLES;

DESCRIBE department;

DESCRIBE doctor;

DESCRIBE patient;

DESCRIBE appointment;

INSERT INTO department (department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3),
('Orthopedics', 1),
('General Medicine', 4);

INSERT INTO doctor
(medical_reg_no, doctor_name, specialization, email, department_id)
VALUES
('MED101', 'Arun Kumar', 'Cardiologist',
 'arun@citycare.com', 1),

('MED102', 'Priya Sharma', 'Pediatrician',
 'priya@citycare.com', 2),

('MED103', 'Rahul Das', 'Orthopedic Surgeon',
 'rahul@citycare.com', 3);

 INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Amit Singh', '1995-05-12', '9876543210', 'A+'),

('Sneha Nair', '2000-08-20', '9876543211', 'B+'),

('Vijay Kumar', '1988-11-15', '9876543212', 'O-');

INSERT INTO appointment
(appointment_date, appointment_time, doctor_id, patient_id)
VALUES
('2026-12-15', '10:00:00', 1, 1),

('2026-12-16', '11:30:00', 2, 2),

('2026-12-17', '14:00:00', 3, 3);

INSERT INTO doctor
(medical_reg_no, doctor_name, specialization, email, department_id)
VALUES
('MED104', 'John Mathew', 'Cardiologist',
 'john@citycare.com', 99);

 INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Ravi Kumar', '1990-03-10', '9876543213', 'C+');

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Anu Thomas', '1998-04-12', '9876543214', 'A+');

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Manu Thomas', '1996-07-15', '9876543214', 'B+');

INSERT INTO doctor
(medical_reg_no, specialization, email, department_id)
VALUES
('MED105', 'Cardiologist', 'test@citycare.com', 1);

 SELECT * FROM department;

 SELECT * FROM doctor;

SELECT * FROM patient;

SELECT * FROM appointment;

