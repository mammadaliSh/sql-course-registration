-- =====================================================================
-- Hissə 3: Verilənlər bazasının yaradılması (schema.sql)
-- Layihə : Tələbələrin kurslara qeydiyyatı
-- DBMS   : PostgreSQL
-- Ardıcıllıq: schema.sql -> data.sql -> queries.sql
-- =====================================================================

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
