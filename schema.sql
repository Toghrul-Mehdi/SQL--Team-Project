-- numune melumatlar
-- evvelce schema.sql isledilmelidir

-- fakulteler
INSERT INTO departments (dept_name, building) VALUES
    ('Komputer elmleri', 'A korpusu'),
    ('Riyaziyyat', 'C korpusu'),
    ('Iqtisadiyyat', 'B korpusu'),
    ('Fizika', 'D korpusu'),
    ('Xarici diller', 'E korpusu');

-- muellimler
INSERT INTO instructors (full_name, dept_id) VALUES
    ('Rauf Hesenov', 1),
    ('Nihad Ismayilov', 1),
    ('Lale Eliyeva', 2),
    ('Kamran Babayev', 2),
    ('Farid Quliyev', 3),
    ('Sevda Rzayeva', 4),
    ('Gunel Abbasova', 5);

-- telebeler (S116 hec bir kursa yazilmayib)
INSERT INTO students (student_id, full_name, email) VALUES
    ('S101', 'Aysel Memmedova', 'aysel.memmedova@uni.edu'),
    ('S102', 'Tural Kerimov', 'tural.kerimov@uni.edu'),
    ('S103', 'Leyla Huseynova', 'leyla.huseynova@uni.edu'),
    ('S104', 'Elvin Aliyev', 'elvin.aliyev@uni.edu'),
    ('S105', 'Nigar Hasanli', 'nigar.hasanli@uni.edu'),
    ('S106', 'Murad Qasimov', 'murad.qasimov@uni.edu'),
    ('S107', 'Sebine Novruzova', 'sebine.novruzova@uni.edu'),
    ('S108', 'Orxan Ibrahimov', 'orxan.ibrahimov@uni.edu'),
    ('S109', 'Aytac Salmanova', 'aytac.salmanova@uni.edu'),
    ('S110', 'Kenan Mammadli', 'kenan.mammadli@uni.edu'),
    ('S111', 'Lamiye Yusifova', 'lamiye.yusifova@uni.edu'),
    ('S112', 'Ramil Huseynli', 'ramil.huseynli@uni.edu'),
    ('S113', 'Fidan Zeynalova', 'fidan.zeynalova@uni.edu'),
    ('S114', 'Eltun Agayev', 'eltun.agayev@uni.edu'),
    ('S115', 'Narmin Bagirova', 'narmin.bagirova@uni.edu'),
    ('S116', 'Samir Veliyev', 'samir.veliyev@uni.edu');

-- telebe telefonlari (bezi telebelerin 2 nomresi var)
INSERT INTO student_phones (student_id, phone) VALUES
    ('S101', '050-100-1020'),
    ('S101', '055-200-3040'),
    ('S102', '051-137-2327'),
    ('S103', '055-174-3634'),
    ('S104', '070-211-4941'),
    ('S104', '099-233-3343'),
    ('S105', '077-248-6248'),
    ('S106', '099-285-7555'),
    ('S107', '050-322-8862'),
    ('S107', '055-266-3646'),
    ('S108', '051-359-1169'),
    ('S109', '055-396-2476'),
    ('S110', '070-433-3783'),
    ('S110', '099-299-3949'),
    ('S111', '077-470-5090'),
    ('S112', '099-507-6397'),
    ('S113', '050-544-7624'),
    ('S113', '055-332-4252'),
    ('S114', '051-581-8931'),
    ('S115', '055-618-1238'),
    ('S116', '070-655-2545'),
    ('S116', '099-365-4555');

-- kurslar (CS301 kursuna hec kim yazilmayib)
INSERT INTO courses (course_code, title, credits, dept_id, instructor_id) VALUES
    ('CS101', 'Proqramlasdirmaya giris', 4, 1, 1),
    ('CS205', 'Verilenler bazasi', 3, 1, 2),
    ('CS210', 'Alqoritmler', 4, 1, 1),
    ('CS301', 'Emeliyyat sistemleri', 3, 1, 2),
    ('MATH101', 'Riyazi analiz', 5, 2, 3),
    ('MATH201', 'Xetti cebr', 3, 2, 3),
    ('MATH250', 'Ehtimal nezeriyyesi', 3, 2, 4),
    ('ECON110', 'Mikroiqtisadiyyat', 3, 3, 5),
    ('ECON210', 'Makroiqtisadiyyat', 3, 3, 5),
    ('PHYS101', 'Fizika I', 4, 4, 6),
    ('ENG101', 'Akademik yazi', 2, 5, 7);

-- qeydiyyatlar (2 semestr: Payiz 2026 ve Yaz 2026)
INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
    ('S101', 'CS101', 'Payiz 2026', 75),
    ('S101', 'MATH201', 'Payiz 2026', 64),
    ('S101', 'CS205', 'Payiz 2026', 80),
    ('S101', 'ENG101', 'Payiz 2026', 96),
    ('S101', 'MATH101', 'Yaz 2026', 58),
    ('S102', 'CS101', 'Payiz 2026', 59),
    ('S102', 'CS205', 'Payiz 2026', 89),
    ('S102', 'CS210', 'Payiz 2026', 61),
    ('S102', 'PHYS101', 'Payiz 2026', 78),
    ('S102', 'MATH101', 'Yaz 2026', 92),
    ('S103', 'MATH201', 'Payiz 2026', 58),
    ('S103', 'ECON110', 'Yaz 2026', 87),
    ('S103', 'ECON210', 'Payiz 2026', 68),
    ('S103', 'ENG101', 'Yaz 2026', 57),
    ('S104', 'CS101', 'Payiz 2026', 60),
    ('S104', 'MATH201', 'Payiz 2026', 82),
    ('S104', 'MATH250', 'Payiz 2026', 81),
    ('S104', 'ECON110', 'Payiz 2026', 59),
    ('S104', 'PHYS101', 'Yaz 2026', 70),
    ('S105', 'CS205', 'Payiz 2026', 60),
    ('S105', 'MATH250', 'Payiz 2026', 90),
    ('S105', 'CS101', 'Yaz 2026', 82),
    ('S106', 'ECON110', 'Payiz 2026', 58),
    ('S106', 'ECON210', 'Payiz 2026', 91),
    ('S106', 'MATH101', 'Yaz 2026', 62),
    ('S107', 'CS101', 'Payiz 2026', 69),
    ('S107', 'ENG101', 'Payiz 2026', 95),
    ('S107', 'MATH201', 'Yaz 2026', 95),
    ('S108', 'PHYS101', 'Payiz 2026', 92),
    ('S108', 'MATH201', 'Payiz 2026', 58),
    ('S108', 'CS101', 'Yaz 2026', 91),
    ('S109', 'ECON110', 'Payiz 2026', 92),
    ('S109', 'MATH250', 'Payiz 2026', 80),
    ('S109', 'ENG101', 'Yaz 2026', 58),
    ('S110', 'CS210', 'Payiz 2026', 69),
    ('S110', 'CS205', 'Yaz 2026', 57),
    ('S111', 'CS101', 'Payiz 2026', 90),
    ('S111', 'ECON210', 'Yaz 2026', 63),
    ('S112', 'PHYS101', 'Payiz 2026', 73),
    ('S112', 'MATH101', 'Yaz 2026', 81),
    ('S113', 'ENG101', 'Payiz 2026', 64),
    ('S113', 'ECON110', 'Yaz 2026', 89),
    ('S114', 'CS205', 'Payiz 2026', 62),
    ('S114', 'PHYS101', 'Yaz 2026', 91),
    ('S115', 'MATH101', 'Payiz 2026', 74),
    ('S115', 'CS210', 'Yaz 2026', 90);