-- CREATE DATABASE ccc151b_database;
CREATE TABLE professor (
prof_num SERIAL PRIMARY KEY,
dept_code INT,
prof_specialty VARCHAR(100) NOT NULL,
prof_rank VARCHAR(50) NOT NULL,
prof_lnum VARCHAR(50) NOT NULL,
prof_fnum VARCHAR(50) NOT NULL,
prof_Inial VARCHAR(50) NOT NULL,
prof_email VARCHAR(50) NOT NULL
);

CREATE TABLE school (
school_code Serial PRIMARY KEY,
school_name VARCHAR (100) NOT NULL
);

CREATE TABLE building (
bldg_code SERIAL PRIMARY KEY,
bldg_name VARCHAR (50),
bldg_location VARCHAR (955)
);

CREATE TABLE room (
room_code SERIAL PRIMARY KEY,
room_type VARCHAR(50) NOT NULL,
bldg_code INT NOT NULL,
FOREIGN KEY (bldg_code) REFERENCES 
building(bldg_code)
);

CREATE TABLE semester (
semester_code SERIAL PRIMARY KEY,
semester_year VARCHAR(50) NOT NULL,
semester_term VARCHAR (50) NOT NULL,
semester_start_date DATE NOT NULL,
semester_end_date DATE NOT NULL
);

CREATE TABLE department(
dept_code SERIAL PRIMARY KEY,
dept_name VARCHAR (50) NOT NULL,
school_code INT
);

CREATE TABLE courses (
crs_code SERIAL PRIMARY KEY,
dept_code INT,
FOREIGN KEY (dept_code) REFERENCES
department(dept_code),
crs_title VARCHAR (50) NOT NULL,
crs_description VARCHAR (50),
crs_credits INT
);

CREATE TABLE Student (
stu_num SERIAL PRIMARY KEY,
dept_code INT,
stu_lname VARCHAR (50) NOT NULL,
stu_fname VARCHAR (50) NOT NULL,
stu_initial VARCHAR (50) NOT NULL,
stu_email VARCHAR (100) NOT NULL,
prof_num INT,
FOREIGN KEY (prof_num) REFERENCES
professor(prof_num),
FOREIGN KEY (dept_code) REFERENCES
department(dept_code)
);

CREATE TABLE class (
class_code SERIAL PRIMARY KEY,
class_Section VARCHAR(30),
class_Time VARCHAR(50),
crs_code INT,
prof_num INT,
room_code INT,
semester_code INT,
FOREIGN KEY (crs_code) REFERENCES
courses (crs_code),
FOREIGN KEY (prof_num) REFERENCES
professor (prof_num),
FOREIGN KEY (room_code) REFERENCES
room (room_code),
FOREIGN KEY (semester_code) REFERENCES
semester (semester_code)
);

CREATE TABLE enroll (
class_code INT ,
stu_num INT,
enroll_date DATE NOT NULL,
enroll_grade VARCHAR (10),
PRIMARY KEY (class_code, stu_num),
FOREIGN KEY (class_code) REFERENCES
class ( class_code),
FOREIGN KEY (stu_num) REFERENCES
Student (stu_num)
);

ALTER TABLE department
ADD CONSTRAINT fk_dept_school
FOREIGN KEY (school_code)
REFERENCES school(school_code);

ALTER TABLE professor
ADD CONSTRAINT fk_prof_dept
FOREIGN KEY (dept_code)
REFERENCES department(dept_code);

ALTER TABLE courses
ADD CONSTRAINT fk_course_dept
FOREIGN KEY (dept_code)
REFERENCES department(dept_code);

ALTER TABLE school
ADD COLUMN prof_num INT,
ADD CONSTRAINT fk_school_prof
FOREIGN KEY (prof_num)
REFERENCES professor(prof_num);

