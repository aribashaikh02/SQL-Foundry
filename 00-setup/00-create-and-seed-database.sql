-- SQL Foundry sample database
-- Dialect: SQLite
-- Run this file once to create the practice tables and sample records.

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS movies;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;

CREATE TABLE movies (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    director TEXT,
    year INTEGER CHECK (year BETWEEN 1888 AND 2100),
    length_minutes INTEGER CHECK (length_minutes > 0),
    genre TEXT,
    rating REAL CHECK (rating BETWEEN 0 AND 10)
);

INSERT INTO movies (id, title, director, year, length_minutes, genre, rating) VALUES
(1, 'Toy Story', 'John Lasseter', 1995, 81, 'Animation', 8.3),
(2, 'A Bug''s Life', 'John Lasseter', 1998, 95, 'Animation', 7.2),
(3, 'Toy Story 2', 'John Lasseter', 1999, 92, 'Animation', 7.9),
(4, 'Monsters, Inc.', 'Pete Docter', 2001, 92, 'Animation', 8.1),
(5, 'Finding Nemo', 'Andrew Stanton', 2003, 100, 'Animation', 8.2),
(6, 'The Incredibles', 'Brad Bird', 2004, 115, 'Action', 8.0),
(7, 'Cars', 'John Lasseter', 2006, 117, 'Animation', 7.2),
(8, 'Ratatouille', 'Brad Bird', 2007, 111, 'Animation', 8.1),
(9, 'WALL-E', 'Andrew Stanton', 2008, 98, 'Sci-Fi', 8.4),
(10, 'Up', 'Pete Docter', 2009, 96, 'Adventure', 8.3),
(11, 'Brave', 'Brenda Chapman', 2012, 93, 'Adventure', 7.1),
(12, 'Inside Out', 'Pete Docter', 2015, 95, 'Animation', 8.1);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);

INSERT INTO departments VALUES
(1, 'Engineering'),
(2, 'Security'),
(3, 'Marketing'),
(4, 'Human Resources');

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL,
    department_id INTEGER,
    manager_id INTEGER,
    salary NUMERIC NOT NULL CHECK (salary >= 0),
    hire_date TEXT NOT NULL, -- ISO format: YYYY-MM-DD
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

INSERT INTO employees VALUES
(101, 'Aarav', 1, NULL, 85000, '2021-04-12'),
(102, 'Mira', 1, 101, 72000, '2022-06-01'),
(103, 'Kabir', 2, NULL, 90000, '2020-09-15'),
(104, 'Sara', 2, 103, 68000, '2023-01-20'),
(105, 'Ishaan', 3, NULL, 60000, '2022-02-10'),
(106, 'Anaya', NULL, 101, 50000, '2024-03-05');

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT UNIQUE,
    city TEXT
);

INSERT INTO students VALUES
(1, 'Aisha', 'aisha@example.com', 'Mumbai'),
(2, 'Rohan', 'rohan@example.com', 'Pune'),
(3, 'Meera', 'meera@example.com', 'Mumbai'),
(4, 'Dev', NULL, 'Nashik'),
(5, 'Zoya', 'zoya@example.com', NULL);

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL,
    fee NUMERIC NOT NULL CHECK (fee >= 0)
);

INSERT INTO courses VALUES
(10, 'SQL Basics', 1500),
(20, 'Database Design', 2200),
(30, 'Python', 1800),
(40, 'Cybersecurity', 2500);

CREATE TABLE enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    enrolled_on TEXT NOT NULL,
    score INTEGER CHECK (score BETWEEN 0 AND 100),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    UNIQUE (student_id, course_id)
);

INSERT INTO enrollments VALUES
(1, 1, 10, '2025-01-10', 92),
(2, 1, 20, '2025-02-10', 85),
(3, 2, 10, '2025-01-12', 74),
(4, 2, 30, '2025-02-15', 81),
(5, 3, 10, '2025-01-15', 88),
(6, 3, 40, '2025-03-01', 95),
(7, 4, 20, '2025-03-05', NULL);
