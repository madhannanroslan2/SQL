-- CREATE DATABASE tiny_bag;
-- CREATE TABLE building(
--     bldg_code SERIAL PRIMARY KEY,
--     bldg_name VARCHAR(50) NOT NULL,
--     bldg_location VARCHAR(255)
-- );
-- CREATE TABLE semester(
--     semester_code SERIAL PRIMARY KEY,
--     semester_term VARCHAR(50) NOT NULL,
--     semester_start_date DATE NOT NULL,
--     semester_end_date DATE NOT NULL
-- );

-- CREATE TABLE room(
--     room_code SERIAL PRIMARY KEY,
--     room_type VARCHAR(50) NOT NULL,
--     room_capacity INT NOT NULL,
--     bldg_code INT,
--     FOREIGN KEY (bldg_code) REFERENCES building(bldg_code)
-- );

-- CREATE TABLE school (
--     school_code SERIAL PRIMARY KEY,
--     school_name VARCHAR(100) NOT NULL,
--     prof_num INT
-- );

-- CREATE TABLE department (
--     dept_code SERIAL PRIMARY KEY,
--     dept_name VARCHAR(100) NOT NULL,
--     school_code INT
-- );

-- CREATE TABLE professor (
--     prof_num SERIAL PRIMARY KEY,
--     dept_code INT,
--     prof_speciality VARCHAR(255) NOT NULL,
--     prof_rank VARCHAR(100) NOT NULL,
--     prof_lname VARCHAR(100) NOT NULL,
--     prof_fname VARCHAR(100) NOT NULL,
--     prof_initial VARCHAR(10),
--     prof_email VARCHAR(100)
-- );

-- CREATE TABLE course (
--     crs_code SERIAL PRIMARY KEY,
--     dept_code INT,
--     crs_title VARCHAR(100) NOT NULL,
--     crs_description VARCHAR(255),
--     crs_credit INT
-- );

-- CREATE TABLE student (
--     student_num SERIAL PRIMARY KEY,
--     student_fname VARCHAR(100),
--     student_lname VARCHAR(100),
--     student_email VARCHAR(100)
-- );

-- CREATE TABLE class (
--     class_code SERIAL PRIMARY KEY,
--     class_section VARCHAR(20),
--     class_time VARCHAR(50),
--     crs_code INT,
--     prof_num INT,
--     room_code INT,
--     semester_code INT,
--     FOREIGN KEY (crs_code) REFERENCES course(crs_code),
--     FOREIGN KEY (prof_num) REFERENCES professor(prof_num),
--     FOREIGN KEY (room_code) REFERENCES room(room_code),
--     FOREIGN KEY (semester_code) REFERENCES semester(semester_code)
-- );

-- CREATE TABLE enroll (
--     class_code INT,
--     student_num INT,
--     enroll_date DATE NOT NULL,
--     enroll_grade VARCHAR(5),
--     PRIMARY KEY (class_code, student_num),
--     FOREIGN KEY (class_code) REFERENCES class(class_code),
--     FOREIGN KEY (student_num) REFERENCES student(student_num)
-- );

-- ALTER TABLE department
-- ADD CONSTRAINT fk_dept_school
-- FOREIGN KEY (school_code)
-- REFERENCES school(school_code);

-- ALTER TABLE professor
-- ADD CONSTRAINT fk_prof_dept
-- FOREIGN KEY (dept_code)
-- REFERENCES department(dept_code);

-- ALTER TABLE course
-- ADD CONSTRAINT fk_course_dept
-- FOREIGN KEY (dept_code)
-- REFERENCES department(dept_code);

-- ALTER TABLE school
-- ADD CONSTRAINT fk_school_prof
-- FOREIGN KEY (prof_num)
-- REFERENCES professor(prof_num);
