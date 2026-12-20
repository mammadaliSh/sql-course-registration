-- =====================================================================
-- Hissə 4: Nümunə məlumatların daxil edilməsi (data.sql)
-- DBMS: PostgreSQL. schema.sql-dən SONRA işlədilir.
-- Məlumatlar uydurmadır.
-- =====================================================================
SET client_encoding = 'UTF8';

-- ---------------------------------------------------------------------
-- 1) Fakültələr (5). dept_id avtomatik verilir: 1, 2, 3, ...
-- ---------------------------------------------------------------------
INSERT INTO departments (dept_name, building) VALUES
    ('Kompüter elmləri', 'A korpusu'),     -- 1
    ('Riyaziyyat',       'C korpusu'),     -- 2
    ('İqtisadiyyat',     'B korpusu'),     -- 3
    ('Fizika',           'D korpusu'),     -- 4
    ('Xarici dillər',    'E korpusu');     -- 5

-- ---------------------------------------------------------------------
-- 2) Müəllimlər (7). instructor_id avtomatik: 1, 2, 3, ...
-- ---------------------------------------------------------------------
INSERT INTO instructors (first_name, last_name, dept_id) VALUES
    ('Rauf',     'Nəbiyev',   1),          -- 1
    ('Kamran',   'Səfərov',   1),          -- 2
    ('Səbinə',   'Orucova',   2),          -- 3
    ('Tofiq',    'Babayev',   2),          -- 4
    ('Ülviyyə',  'Qasımova',  3),          -- 5
    ('Elşən',    'Mirzəyev',  4),          -- 6
    ('Aytən',    'Kazımova',  5);          -- 7

-- ---------------------------------------------------------------------
-- 3) Tələbələr (16)
-- ---------------------------------------------------------------------
INSERT INTO students (student_id, first_name, last_name, email) VALUES
    ('S101', 'Nərmin',  'Abbasova',     'nermin.abbasova@uni.edu'),
    ('S102', 'Nihad',   'Bayramov',     'nihad.bayramov@uni.edu'),
    ('S103', 'Nigar',   'Səmədova',     'nigar.semedova@uni.edu'),
    ('S104', 'Orxan',   'Hacıyev',      'orxan.haciyev@uni.edu'),
    ('S105', 'Günay',   'Rəhimova',     'gunay.rehimova@uni.edu'),
    ('S106', 'Elnur',   'Məlikov',      'elnur.melikov@uni.edu'),
    ('S107', 'Səadət',  'Vəliyeva',     'seadet.veliyeva@uni.edu'),
    ('S108', 'Kənan',   'Paşayev',      'kenan.pasayev@uni.edu'),
    ('S109', 'Fidan',   'Mustafayeva',  'fidan.mustafayeva@uni.edu'),
    ('S110', 'Rəşad',   'Allahverdiyev','resad.allahverdiyev@uni.edu'),
    ('S111', 'Zəhra',   'Novruzova',    'zehra.novruzova@uni.edu'),
    ('S112', 'Murad',   'Əsgərov',      'murad.esgerov@uni.edu'),
    ('S113', 'Lamiyə',  'Sultanova',    'lamiye.sultanova@uni.edu'),
    ('S114', 'Toğrul',  'İbrahimov',    'togrul.ibrahimov@uni.edu'),
    ('S115', 'Ayan',    'Şirinova',     'ayan.sirinova@uni.edu'),
    ('S116', 'Vüsal',   'Hümbətov',     'vusal.humbetov@uni.edu');

-- ---------------------------------------------------------------------
-- 4) Tələbə telefonları (bəzi tələbələrin iki nömrəsi var)
-- ---------------------------------------------------------------------
INSERT INTO student_phones (student_id, phone) VALUES
    ('S101', '050-214-37-82'),
    ('S101', '055-608-91-24'),
    ('S102', '070-331-56-19'),
    ('S103', '051-742-08-63'),
    ('S104', '077-195-44-30'),
    ('S104', '050-862-17-05'),
    ('S105', '099-407-23-58'),
    ('S106', '055-519-62-74'),
    ('S107', '070-286-90-41'),
    ('S108', '051-634-15-97'),
    ('S108', '010-723-48-16'),
    ('S109', '050-958-31-02'),
    ('S110', '077-340-67-25'),
    ('S111', '055-472-19-88'),
    ('S112', '099-813-05-36'),
    ('S113', '050-127-74-59'),
    ('S114', '070-566-28-13'),
    ('S115', '051-390-82-47'),
    ('S115', '055-245-63-70'),
    ('S116', '077-681-50-94');

-- ---------------------------------------------------------------------
-- 5) Kurslar (12). (course_code, ad, kredit, dept_id, instructor_id)
-- ---------------------------------------------------------------------
INSERT INTO courses (course_code, course_title, credits, dept_id, instructor_id) VALUES
    ('CS101',   'Proqramlaşdırmaya giriş',              4, 1, 1),
    ('CS205',   'Verilənlər bazası',                    3, 1, 2),
    ('CS230',   'Alqoritmlər və məlumat strukturları',  4, 1, 1),
    ('MATH101', 'Riyazi analiz I',                      5, 2, 3),
    ('MATH201', 'Xətti cəbr',                           3, 2, 4),
    ('MATH210', 'Ehtimal nəzəriyyəsi və statistika',    3, 2, 3),
    ('ECON110', 'Mikroiqtisadiyyat',                    3, 3, 5),
    ('ECON220', 'Makroiqtisadiyyat',                    3, 3, 5),
    ('PHYS101', 'Ümumi fizika',                         4, 4, 6),
    ('PHYS250', 'Kvant fizikasına giriş',               5, 4, 6),
    ('ENG150',  'Akademik ingilis dili',                2, 5, 7),
    ('ENG210',  'Texniki yazı',                         2, 5, 7);
