INSERT INTO school (school_name) VALUES 
('School of Engineering'), 
('School of Arts and Sciences');

INSERT INTO department (dept_name, school_code) VALUES 
('Information Technology', 1), 
('Mechanical Engineering', 1), 
('Marketing', 2);

INSERT INTO building (bldg_name, bldg_location) VALUES 
('Innovation Hall', 'North Campus'), 
('Technology Center', 'Main Campus');

INSERT INTO room (room_type, bldg_code) VALUES 
('Lecture', 1), 
('Computer Lab', 1), 
('Seminar Room', 2);

INSERT INTO semester (semester_year, semester_term, semester_start_date, semester_end_date) VALUES 
('2025', 'First Semester', '2026-02-17', '2026-05-15'), 
('2026', 'Second Semester', '2026-08-20', '2026-12-10');

INSERT INTO courses (dept_code, crs_title, crs_description, crs_credits) VALUES 
(1, 'Web Development', 'Frontend and Backend Development', 3), 
(1, 'Data Structures', 'Fundamental Data Structures', 3), 
(2, 'Thermodynamics', 'Heat and Energy Systems', 4), 
(3, 'Digital Marketing', 'Online Marketing Strategies', 3);

INSERT INTO professor 
(dept_code, prof_specialty, prof_rank, prof_lnum, prof_fnum, prof_Inial, prof_email) 
VALUES 
(1, 'Web Technologies', 'Associate Professor', 'Santos', 'Luis', 'L', 'luis.santos@univ.edu'), 
(1, 'Data Science', 'Professor', 'Garcia', 'Elena', 'E', 'elena.garcia@univ.edu'), 
(2, 'Mechanical Systems', 'Assistant Professor', 'Tan', 'Marco', 'M', 'marco.tan@univ.edu');

INSERT INTO Student 
(dept_code, stu_lname, stu_fname, stu_initial, stu_email, prof_num) 
VALUES 
(1, 'Madhannan', 'Lancey', 'B', 'madhannanlancey.edu', 1), 
(1, 'Madhannan', 'Yusop', 'B', 'yusopmadhannan.edu', 2), 
(2, 'Madhannan', 'Alih', 'B', 'alihmadhannan.edu', 3);

INSERT INTO class 
(class_Section, class_Time, crs_code, prof_num, room_code, semester_code) 
VALUES 
('A', 'MWF 09:00-10:00', 1, 1, 1, 1), 
('B', 'TTh 10:30-12:00', 2, 2, 1, 1), 
('A', 'MWF 13:00-14:30', 3, 3, 3, 1);

INSERT INTO enroll 
(class_code, stu_num, enroll_date, enroll_grade) 
VALUES 
(1, 1, '2026-01-12', 90), 
(1, 2, '2026-01-12', 89), 
(2, 2, '2026-01-13', 87), 
(3, 3, '2026-01-14', 85);

UPDATE enroll 
SET enroll_grade = '90' 
WHERE enroll_date = '2026-01-14';

