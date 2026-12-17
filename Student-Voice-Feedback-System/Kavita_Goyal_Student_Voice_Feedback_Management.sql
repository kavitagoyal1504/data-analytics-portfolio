-- Student: Kavita Goyal
-- College: St. Francis College, Brooklyn, New York
-- Course: IT-6004 Database Management
-- Professor: Prof. Sreeraj Chintham
-- Project: Student Voice and Feedback Management System
--
-- Student Voice and Feedback Management System
-- Database: campus_pulse_db
-- IT-6004 Database Management Final Project
-- Run on a NEW/empty campus_pulse_db database.
-- Do not rerun CREATE TABLE statements on top of existing tables.

CREATE DATABASE IF NOT EXISTS campus_pulse_db;
USE campus_pulse_db;

-- 1. Create tables
CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    enrollment_date DATE
);

CREATE TABLE Instructors (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department VARCHAR(100)
);

CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL,
    instructor_id INT NOT NULL,
    FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id)
);

CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    UNIQUE (student_id, course_id)
);

CREATE TABLE Feedback (
    feedback_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    rating INT NOT NULL,
    comments TEXT,
    submission_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    CHECK (rating BETWEEN 1 AND 5)
);

-- 2. Insert sample data
-- The first five students were already present in the user's database.
INSERT INTO Students
(first_name, last_name, email, enrollment_date)
VALUES
('Aarav', 'Shah', 'aarav.shah@example.com', '2026-01-10'),
('Priya', 'Patel', 'priya.patel@example.com', '2026-01-12'),
('Daniel', 'Brown', 'daniel.brown@example.com', '2026-01-15'),
('Maya', 'Wilson', 'maya.wilson@example.com', '2026-01-18'),
('Rohan', 'Mehta', 'rohan.mehta@example.com', '2026-01-20'),
('Emily', 'Johnson', 'emily.johnson@example.com', '2026-01-10'),
('Michael', 'Smith', 'michael.smith@example.com', '2026-01-12'),
('Olivia', 'Williams', 'olivia.williams@example.com', '2026-01-15'),
('James', 'Anderson', 'james.anderson@example.com', '2026-01-18'),
('Sophia', 'Miller', 'sophia.miller@example.com', '2026-01-20');

INSERT INTO Instructors
(first_name, last_name, email, department)
VALUES
('Robert', 'Taylor', 'robert.taylor@example.com', 'Computer Science'),
('Jennifer', 'Davis', 'jennifer.davis@example.com', 'Business'),
('William', 'Thomas', 'william.thomas@example.com', 'Information Technology'),
('Jessica', 'Moore', 'jessica.moore@example.com', 'Data Analytics'),
('David', 'Martin', 'david.martin@example.com', 'Computer Science');

INSERT INTO Courses
(course_code, course_name, credits, instructor_id)
VALUES
('IT6004', 'Database Management', 3, 1),
('BA6101', 'Business Analytics', 3, 2),
('IT6202', 'Information Technology', 3, 3),
('DA6301', 'Data Visualization', 3, 4),
('CS6401', 'Database Systems', 3, 5);

INSERT INTO Enrollments
(student_id, course_id, enrollment_date)
VALUES
(1, 1, '2026-01-15'),
(1, 2, '2026-01-15'),
(2, 1, '2026-01-16'),
(2, 3, '2026-01-16'),
(3, 2, '2026-01-17'),
(3, 4, '2026-01-17'),
(4, 3, '2026-01-18'),
(4, 5, '2026-01-18'),
(5, 1, '2026-01-19'),
(5, 4, '2026-01-19');

INSERT INTO Feedback
(student_id, course_id, rating, comments)
VALUES
(1, 1, 5, 'The instructor explains database concepts clearly.'),
(1, 2, 4, 'The course is useful, but some topics need more examples.'),
(2, 1, 4, 'I learned a lot about SQL and database design.'),
(2, 3, 3, 'The course content is good, but the pace is sometimes fast.'),
(3, 2, 5, 'The business examples make learning easier.'),
(3, 4, 4, 'The visual examples and projects are helpful.'),
(4, 3, 2, 'I would like more practical activities in this course.'),
(4, 5, 5, 'The database lessons are well organized.'),
(5, 1, 5, 'The assignments helped me understand SQL better.'),
(5, 4, 3, 'The course is interesting, but more practice would help.');

-- 3. Query 1: Retrieve student feedback using JOINs
SELECT
    f.feedback_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_code,
    c.course_name,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
    f.rating,
    f.comments,
    f.submission_date
FROM Feedback f
JOIN Students s ON f.student_id = s.student_id
JOIN Courses c ON f.course_id = c.course_id
JOIN Instructors i ON c.instructor_id = i.instructor_id
ORDER BY f.submission_date DESC;

-- 4. Query 2: Average feedback rating by course
SELECT
    c.course_code,
    c.course_name,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
    ROUND(AVG(f.rating), 2) AS average_rating,
    COUNT(f.feedback_id) AS feedback_count
FROM Courses c
JOIN Instructors i ON c.instructor_id = i.instructor_id
LEFT JOIN Feedback f ON c.course_id = f.course_id
GROUP BY
    c.course_id, c.course_code, c.course_name,
    i.first_name, i.last_name
ORDER BY average_rating DESC;

-- 5. Query 3: Identify highest- and lowest-rated courses
SELECT
    c.course_code,
    c.course_name,
    ROUND(AVG(f.rating), 2) AS average_rating,
    CASE
        WHEN AVG(f.rating) = (
            SELECT MAX(course_avg)
            FROM (
                SELECT AVG(rating) AS course_avg
                FROM Feedback
                GROUP BY course_id
            ) AS highest
        ) THEN 'Highest Rated'
        WHEN AVG(f.rating) = (
            SELECT MIN(course_avg)
            FROM (
                SELECT AVG(rating) AS course_avg
                FROM Feedback
                GROUP BY course_id
            ) AS lowest
        ) THEN 'Lowest Rated'
    END AS course_status
FROM Courses c
JOIN Feedback f ON c.course_id = f.course_id
GROUP BY c.course_id, c.course_code, c.course_name
HAVING course_status IS NOT NULL;
