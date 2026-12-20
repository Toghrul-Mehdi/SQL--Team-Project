-- Telebelerin kurslara qeydiyyati - bazanin sxemi
-- DBMS: PostgreSQL

-- kohne cedvelleri silirik (evvelce asili olanlar)
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS departments;

-- fakulteler
CREATE TABLE departments (
    dept_id    SERIAL       PRIMARY KEY,
    dept_name  VARCHAR(100) NOT NULL UNIQUE,
    building   VARCHAR(50)  NOT NULL
);

-- muellimler
CREATE TABLE instructors (
    instructor_id SERIAL       PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    dept_id       INT          NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments (dept_id)
);

-- telebeler
CREATE TABLE students (
    student_id VARCHAR(10)  PRIMARY KEY,
    full_name  VARCHAR(100) NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE
);

-- telebe telefonlari (bir telebenin bir nece nomresi ola biler)
CREATE TABLE student_phones (
    student_id VARCHAR(10) NOT NULL,
    phone      VARCHAR(20) NOT NULL,
    PRIMARY KEY (student_id, phone),
    FOREIGN KEY (student_id) REFERENCES students (student_id) ON DELETE CASCADE
);

-- kurslar
CREATE TABLE courses (
    course_code   VARCHAR(10)  PRIMARY KEY,
    title         VARCHAR(100) NOT NULL,
    credits       INT          NOT NULL CHECK (credits BETWEEN 1 AND 6),
    dept_id       INT          NOT NULL,
    instructor_id INT          NOT NULL,
    FOREIGN KEY (dept_id)       REFERENCES departments (dept_id),
    FOREIGN KEY (instructor_id) REFERENCES instructors (instructor_id)
);

-- qeydiyyatlar (telebe ve kurs arasinda cox-cox elaqe)
-- bu acar eyni telebeni eyni semestrde eyni kursa iki defe yazmaga qoymur
CREATE TABLE enrollments (
    student_id  VARCHAR(10) NOT NULL,
    course_code VARCHAR(10) NOT NULL,
    semester    VARCHAR(20) NOT NULL,
    grade       INT         CHECK (grade BETWEEN 0 AND 100),
    PRIMARY KEY (student_id, course_code, semester),
    FOREIGN KEY (student_id)  REFERENCES students (student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_code) REFERENCES courses (course_code)
);
