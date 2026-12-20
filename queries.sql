-- =====================================================================
-- Hissə 5: Sorğular (queries.sql)
-- DBMS: PostgreSQL. schema.sql və data.sql-dən SONRA işlədilir.
-- =====================================================================
SET client_encoding = 'UTF8';

-- Q1: Bütün tələbələri ada görə sıralayın (A → Z).
SELECT student_id, first_name, last_name, email
FROM students
ORDER BY first_name, last_name;

-- Q2: Krediti 4 və daha çox olan bütün kursları göstərin.
SELECT course_code, course_title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code;

-- Q3: Adı verilmiş hərflə ('N') başlayan tələbələri tapın (LIKE).
SELECT student_id, first_name, last_name
FROM students
WHERE first_name LIKE 'N%'
ORDER BY first_name;

-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə birlikdə göstərin (JOIN).
SELECT s.first_name || ' ' || s.last_name AS student_name,
       c.course_title,
       e.semester,
       e.grade
FROM enrollments e
JOIN students s ON s.student_id  = e.student_id
JOIN courses  c ON c.course_code = e.course_code
ORDER BY e.semester, student_name, c.course_title;

-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstərin.
SELECT c.course_code,
       c.course_title,
       i.first_name || ' ' || i.last_name AS instructor_name,
       d.dept_name
FROM courses c
JOIN instructors i ON i.instructor_id = c.instructor_id
JOIN departments d ON d.dept_id       = c.dept_id
ORDER BY d.dept_name, c.course_code;

-- Q6: Hər kursdakı tələbələrin sayını göstərin, 0 tələbəsi olan kurslar da daxil olmaqla
--     (LEFT JOIN + GROUP BY). Eyni kursu iki dəfə götürən tələbə bir dəfə sayılır.
SELECT c.course_code,
       c.course_title,
       COUNT(DISTINCT e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.course_title
ORDER BY student_count DESC, c.course_code;

-- Q7: Hər kursun orta qiymətini göstərin, yalnız ən azı 3 tələbəsi olan kurslar üçün (HAVING).
SELECT c.course_code,
       c.course_title,
       COUNT(DISTINCT e.student_id) AS student_count,
       ROUND(AVG(e.grade), 2)       AS avg_grade
FROM courses c
JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.course_title
HAVING COUNT(DISTINCT e.student_id) >= 3
ORDER BY avg_grade DESC;

-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tapın.
SELECT s.student_id,
       s.first_name || ' ' || s.last_name AS student_name,
       COUNT(*) AS course_count
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.first_name, s.last_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC, s.student_id;

-- Q9: Orta qiyməti bütün tələbələrin orta qiymətindən yüksək olan tələbələri tapın (alt sorğu).
SELECT s.student_id,
       s.first_name || ' ' || s.last_name AS student_name,
       ROUND(AVG(e.grade), 2) AS student_avg
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY student_avg DESC;

-- Q10: Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza doğru göstərin.
SELECT s.student_id,
       s.first_name || ' ' || s.last_name AS student_name,
       SUM(c.credits) AS total_credits
FROM enrollments e
JOIN students s ON s.student_id  = e.student_id
JOIN courses  c ON c.course_code = e.course_code
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY total_credits DESC, s.student_id;

-- Q11: UPDATE — qiymət səhv daxil edilib: Orxan Hacıyevin (S104) Payız 2026-da
--      CS230 kursundakı qiyməti 59 yox, 65 olmalıdır.
UPDATE enrollments
SET grade = 65
WHERE student_id  = 'S104'
  AND course_code = 'CS230'
  AND semester    = 'Payız 2026'
RETURNING student_id, course_code, semester, grade;

-- Q12: DELETE — tələbə kursdan çıxır: Murad Əsgərov (S112) Payız 2026-da
--      ENG150 kursundan çıxır, həmin bir qeydiyyat silinir.
DELETE FROM enrollments
WHERE student_id  = 'S112'
  AND course_code = 'ENG150'
  AND semester    = 'Payız 2026'
RETURNING student_id, course_code, semester, grade;
