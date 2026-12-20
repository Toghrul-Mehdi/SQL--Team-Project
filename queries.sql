-- sorgular
-- evvelce schema.sql, sonra data.sql isledilmelidir

-- Q1: butun telebeleri ada gore sirala (A -> Z)
SELECT student_id, full_name, email
FROM students
ORDER BY full_name ASC;

-- Q2: krediti 4 ve daha cox olan kurslari goster
SELECT course_code, title, credits
FROM courses
WHERE credits >= 4;

-- Q3: adi 'A' herfi ile baslayan telebeleri tap
SELECT student_id, full_name
FROM students
WHERE full_name LIKE 'A%';

-- Q4: her qeydiyyati telebe adi, kurs adi, semestr ve qiymet ile goster
SELECT s.full_name AS student_name,
       c.title     AS course_title,
       e.semester,
       e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c  ON e.course_code = c.course_code
ORDER BY s.full_name, e.semester;

-- Q5: her kursu muellimin adi ve fakultenin adi ile goster
SELECT c.course_code,
       c.title,
       i.full_name AS instructor_name,
       d.dept_name
FROM courses c
JOIN instructors i ON c.instructor_id = i.instructor_id
JOIN departments d ON c.dept_id = d.dept_id
ORDER BY c.course_code;

-- Q6: her kursdaki telebe sayini goster (0 telebesi olan kurslar da daxil)
SELECT c.course_code,
       c.title,
       COUNT(e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON c.course_code = e.course_code
GROUP BY c.course_code, c.title
ORDER BY student_count DESC;

-- Q7: her kursun orta qiymetini goster (yalniz en azi 3 telebesi olan kurslar)
SELECT c.course_code,
       c.title,
       ROUND(AVG(e.grade), 2) AS avg_grade
FROM courses c
JOIN enrollments e ON c.course_code = e.course_code
GROUP BY c.course_code, c.title
HAVING COUNT(e.student_id) >= 3
ORDER BY avg_grade DESC;

-- Q8: Payiz 2026 semestrinde 3-den cox kurs goturen telebeleri tap
SELECT s.student_id,
       s.full_name,
       COUNT(*) AS course_count
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
WHERE e.semester = 'Payiz 2026'
GROUP BY s.student_id, s.full_name
HAVING COUNT(*) > 3;

-- Q9: orta qiymeti butun telebelerin orta qiymetinden yuksek olan telebeleri tap
SELECT s.student_id,
       s.full_name,
       ROUND(AVG(e.grade), 2) AS avg_grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY avg_grade DESC;

-- Q10: her telebenin Payiz 2026 semestrinde goturduyu umumi krediti goster (coxdan aza)
SELECT s.student_id,
       s.full_name,
       SUM(c.credits) AS total_credits
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c  ON e.course_code = c.course_code
WHERE e.semester = 'Payiz 2026'
GROUP BY s.student_id, s.full_name
ORDER BY total_credits DESC;

-- Q11: UPDATE - qiymet sehv yazilib, S102 telebesinin CS101 kursundaki qiymetini duzelt
UPDATE enrollments
SET grade = 75
WHERE student_id = 'S102'
  AND course_code = 'CS101'
  AND semester = 'Payiz 2026';

-- yoxlama
SELECT * FROM enrollments
WHERE student_id = 'S102' AND course_code = 'CS101';

-- Q12: DELETE - S105 telebesi Yaz 2026 semestrinde CS101 kursundan cixir
DELETE FROM enrollments
WHERE student_id = 'S105'
  AND course_code = 'CS101'
  AND semester = 'Yaz 2026';

-- yoxlama (bos netice qaytarmalidir)
SELECT * FROM enrollments
WHERE student_id = 'S105' AND course_code = 'CS101';
