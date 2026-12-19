-- =====================================================================
-- Hissə 3: Verilənlər bazasının yaradılması (schema.sql)
-- Layihə : Tələbələrin kurslara qeydiyyatı
-- DBMS   : PostgreSQL
-- Ardıcıllıq: schema.sql -> data.sql -> queries.sql
-- =====================================================================

-- Fayl UTF-8 kodlaşmasındadır (Azərbaycan hərfləri üçün)
SET client_encoding = 'UTF8';

-- Faylı bir neçə dəfə işlətmək üçün əvvəlcə köhnə cədvəlləri silirik.
-- Ardıcıllıq yaradılmanın TƏRSİdir: əvvəl başqa cədvələ istinad edənlər.
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS departments;

-- ---------------------------------------------------------------------
-- 1) Fakültələr: bina fakültədən asılıdır (3NF), ona görə burada saxlanılır
-- ---------------------------------------------------------------------
CREATE TABLE departments (
    dept_id    SERIAL       PRIMARY KEY,
    dept_name  VARCHAR(100) NOT NULL UNIQUE,   -- eyni fakültə iki yazılışla daxil edilə bilməz
    building   VARCHAR(50)  NOT NULL
);

-- ---------------------------------------------------------------------
-- 2) Müəllimlər: hər müəllim bir fakültəyə aiddir (N:1)
-- ---------------------------------------------------------------------
CREATE TABLE instructors (
    instructor_id SERIAL      PRIMARY KEY,
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    dept_id       INT         NOT NULL,
    CONSTRAINT fk_instructors_dept
        FOREIGN KEY (dept_id) REFERENCES departments (dept_id)
);

-- ---------------------------------------------------------------------
-- 3) Tələbələr
-- ---------------------------------------------------------------------
CREATE TABLE students (
    student_id VARCHAR(10)  PRIMARY KEY,           -- məsələn: S101
    first_name VARCHAR(50)  NOT NULL,
    last_name  VARCHAR(50)  NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE,
    CONSTRAINT chk_students_email CHECK (email LIKE '%_@_%._%')
);

-- ---------------------------------------------------------------------
-- 4) Tələbə telefonları: çoxqiymətli "Phones" sütunu ayrı cədvələ çıxarılıb (1NF)
-- ---------------------------------------------------------------------
CREATE TABLE student_phones (
    student_id VARCHAR(10) NOT NULL,
    phone      VARCHAR(20) NOT NULL,
    CONSTRAINT pk_student_phones PRIMARY KEY (student_id, phone),
    CONSTRAINT fk_phones_student
        FOREIGN KEY (student_id) REFERENCES students (student_id)
        ON DELETE CASCADE                       -- tələbə silinsə, telefonları da silinir
);

-- ---------------------------------------------------------------------
-- 5) Kurslar: hər kurs bir fakültəyə aiddir və onu bir müəllim tədris edir
-- ---------------------------------------------------------------------
CREATE TABLE courses (
    course_code   VARCHAR(10)  PRIMARY KEY,          -- məsələn: CS101
    course_title  VARCHAR(100) NOT NULL,
    credits       SMALLINT     NOT NULL,
    dept_id       INT          NOT NULL,
    instructor_id INT          NOT NULL,
    CONSTRAINT chk_courses_credits CHECK (credits BETWEEN 1 AND 6),
    CONSTRAINT fk_courses_dept
        FOREIGN KEY (dept_id) REFERENCES departments (dept_id),
    CONSTRAINT fk_courses_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructors (instructor_id)
);

-- ---------------------------------------------------------------------
-- 6) Qeydiyyatlar: students <-> courses çox-çox əlaqəsinin birləşdirici cədvəli.
--    Mürəkkəb PK eyni tələbənin eyni semestrdə eyni kursa iki dəfə
--    yazılmasının qarşısını alır. Başqa semestrdə təkrar götürmək olar.
-- ---------------------------------------------------------------------
CREATE TABLE enrollments (
    student_id  VARCHAR(10) NOT NULL,
    course_code VARCHAR(10) NOT NULL,
    semester    VARCHAR(20) NOT NULL,                 -- məsələn: 'Payız 2026', 'Yaz 2026'
    grade       SMALLINT,                             -- NULL = qiymət hələ yazılmayıb
    CONSTRAINT pk_enrollments PRIMARY KEY (student_id, course_code, semester),
    CONSTRAINT chk_enrollments_grade CHECK (grade BETWEEN 0 AND 100),
    CONSTRAINT chk_enrollments_semester
        CHECK (semester ~ '^(Payız|Yaz) [0-9]{4}$'),
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id) REFERENCES students (student_id),
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_code) REFERENCES courses (course_code)
);
