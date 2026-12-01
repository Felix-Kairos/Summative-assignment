CREATE DATABASE IF NOT EXISTS abc_university_registration;
USE abc_university_registration;

-- 1. Create the tables

CREATE TABLE department (
    department_id INT PRIMARY KEY,
    department_code VARCHAR(10) NOT NULL UNIQUE,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    contact_email VARCHAR(100)
);

CREATE TABLE lecturer (
    lecturer_id INT PRIMARY KEY,
    lecturer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    department_id INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

CREATE TABLE student (
    student_id INT PRIMARY KEY,
    student_number VARCHAR(20) NOT NULL UNIQUE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    department_id INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

CREATE TABLE course (
    1INT PRIMARY KEY,
    course_code VARCHAR(15) NOT NULL UNIQUE,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL,
    department_id INT NOT NULL,
    lecturer_id INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES department(department_id),
    FOREIGN KEY (lecturer_id) REFERENCES lecturer(lecturer_id)
);

CREATE TABLE semester (
    semester_id INT PRIMARY KEY,
    semester_name VARCHAR(30) NOT NULL,
    academic_year VARCHAR(9) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL
);

CREATE TABLE registration (
    registration_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    semester_id INT NOT NULL,
    registration_date DATE NOT NULL,
    registration_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id),
    FOREIGN KEY (semester_id) REFERENCES semester(semester_id),
    UNIQUE (student_id, course_id, semester_id)
);

CREATE TABLE result (
    result_id INT PRIMARY KEY,
    registration_id INT NOT NULL UNIQUE,
    score DECIMAL(5,2) NOT NULL,
    grade VARCHAR(2) NOT NULL,
    FOREIGN KEY (registration_id) REFERENCES registration(registration_id)
);

-- 2. Add sample records

INSERT INTO department
    (department_id, department_code, department_name, office_location, contact_email)
VALUES
(1, 'COMP', 'Computing', 'Block C, Level 2', 'computing@abc.edu.mm'),
(2, 'BUS', 'Business', 'Block B, Level 1', 'business@abc.edu.mm'),
(3, 'ENG', 'Engineering', 'Block E, Level 3', 'engineering@abc.edu.mm'),
(4, 'HSC', 'Health Sciences', 'Block H, Level 2', 'health@abc.edu.mm'),
(5, 'ART', 'Arts', 'Block A, Level 1', 'arts@abc.edu.mm');

INSERT INTO lecturer VALUES
(1, 'May Thu', 'may.thu@abc.edu.mm', 1),
(2, 'Hla Win', 'hla.win@abc.edu.mm', 2),
(3, 'Khin Myat', 'khin.myat@abc.edu.mm', 3),
(4, 'Nandar Aye', 'nandar.aye@abc.edu.mm', 4),
(5, 'Poe Ei', 'poe.ei@abc.edu.mm', 5);

INSERT INTO student VALUES
(1, 'ABC2026001', 'Aye', 'Thiri', 'aye.thiri@abc.edu.mm', 1),
(2, 'ABC2026002', 'Htet', 'Aung', 'htet.aung@abc.edu.mm', 2),
(3, 'ABC2026003', 'Thazin', 'Nwe', 'thazin.nwe@abc.edu.mm', 5),
(4, 'ABC2026004', 'Kyaw', 'Min', 'kyaw.min@abc.edu.mm', 4),
(5, 'ABC2026005', 'Ei Ei', 'Mon', 'ei.ei.mon@abc.edu.mm', 3),
(6, 'ABC2026006', 'Aung', 'Ko', 'aung.ko@abc.edu.mm', 1);

INSERT INTO course VALUES
(1, 'COMP101', 'Database Fundamentals', 3, 1, 1),
(2, 'COMP201', 'Data Structures', 4, 1, 1),
(3, 'BUS101', 'Principles of Management', 3, 2, 2),
(4, 'HSC110', 'Introduction to Public Health', 3, 4, 4),
(5, 'ART105', 'Visual Communication', 3, 5, 5),
(6, 'ENG110', 'Introduction to Engineering', 3, 3, 3);

INSERT INTO semester
    (semester_id, semester_name, academic_year, start_date, end_date)
VALUES
(1, 'Semester 1', '2025-2026', '2025-09-01', '2026-01-15'),
(2, 'Semester 1', '2026-2027', '2026-09-01', '2027-01-15');

INSERT INTO registration VALUES
(1, 1, 1, 1, '2025-08-05', 'Completed'),
(2, 1, 2, 1, '2025-08-05', 'Completed'),
(3, 2, 3, 1, '2025-08-08', 'Completed'),
(4, 3, 5, 1, '2025-08-10', 'Completed'),
(5, 4, 4, 1, '2025-08-12', 'Completed'),
(6, 5, 6, 2, '2026-08-05', 'Registered'),
(7, 2, 1, 2, '2026-08-02', 'Registered');

INSERT INTO result VALUES
(1, 1, 88.50, 'B'),
(2, 2, 91.00, 'A'),
(3, 3, 76.00, 'C'),
(4, 4, 84.25, 'B'),
(5, 5, 93.00, 'A');
