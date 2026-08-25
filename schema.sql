
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses;

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    program TEXT NOT NULL
);


CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_code TEXT NOT NULL UNIQUE,
    course_name TEXT NOT NULL,
    units INTEGER NOT NULL
);


CREATE TABLE enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    grade REAL,

    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);


INSERT INTO students (student_id, first_name, last_name, program)
VALUES
    (1, 'Liam', 'Ramos', 'Computer Engineering'),
    (2, 'John', 'Santos', 'Computer Engineering'),
    (3, 'Maria', 'Cruz', 'Information Technology'),
    (4, 'Anna', 'Reyes', 'Computer Engineering');


INSERT INTO courses (course_id, course_code, course_name, units)
VALUES
    (1, 'CPE106L', 'Software Design Laboratory', 1),
    (2, 'CPE103', 'Data Structures and Algorithms', 3),
    (3, 'CPE104', 'Computer Architecture', 3),
    (4, 'MATH101', 'Calculus', 3);


INSERT INTO enrollments (enrollment_id, student_id, course_id, grade)
VALUES
    (1, 1, 1, 95.0),
    (2, 1, 2, 89.0),
    (3, 1, 3, 91.0),
    (4, 2, 1, 88.0),
    (5, 2, 2, 85.0),
    (6, 3, 1, 92.0),
    (7, 4, 1, 97.0),
    (8, 4, 4, 90.0);


SELECT * FROM students;


SELECT * FROM courses;

SELECT
    students.first_name,
    students.last_name,
    courses.course_code,
    courses.course_name,
    enrollments.grade
FROM enrollments
JOIN students
    ON enrollments.student_id = students.student_id
JOIN courses
    ON enrollments.course_id = courses.course_id
ORDER BY students.student_id;