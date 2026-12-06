INSERT INTO college.departments (code, name) VALUES
    ('IT', 'Інформаційні технології'),
    ('FIZ', 'Фізика'),
    ('LANG', 'Іноземні мови');

INSERT INTO college.courses (department_id, code, title, credits, tuition_fee)
SELECT d.department_id, v.code, v.title, v.credits, v.fee
FROM (VALUES
    ('IT', 'DB', 'Бази даних', 4, 1200.00),
    ('IT', 'WEB', 'Вебтехнології', 5, 1800.00),
    ('IT', 'ALG', 'Алгоритми', 6, 2200.00),
    ('IT', 'NET', 'Мережі', 4, 1000.00),
    ('FIZ', 'PHY', 'Загальна фізика', 3, 900.00),
    ('FIZ', 'DB', 'Дані експериментів', 5, 1500.00),
    (NULL, 'SEM', 'Вступний семінар', 2, 0.00)
) AS v(department_code, code, title, credits, fee)
LEFT JOIN college.departments AS d ON d.code = v.department_code;

INSERT INTO college.students (student_id, last_name, first_name, group_code) VALUES
    (101, 'Коваль', 'Олена', 'ІПЗ-41'),
    (102, 'Бондар', 'Андрій', 'ІПЗ-41'),
    (103, 'Ткач', 'Марія', 'ІВТ-41'),
    (104, 'Гнатюк', 'Петро', 'ІВТ-41');

INSERT INTO college.teachers (department_id, full_name, email)
SELECT d.department_id, v.full_name, v.email
FROM (VALUES
    ('IT', 'Олена Мельник', 'melnyk@example.test'),
    ('IT', 'Ігор Коваленко', 'kovalenko@example.test'),
    ('FIZ', 'Леся Лисенко', 'lysenko@example.test')
) AS v(department_code, full_name, email)
JOIN college.departments AS d ON d.code = v.department_code;

INSERT INTO college.enrollments (student_id, course_id, enrolled_on, grade)
SELECT v.student_id, c.course_id, DATE '2026-10-01', v.grade
FROM (VALUES
    (101, 'IT', 'DB', 90),
    (102, 'IT', 'DB', 84),
    (103, 'IT', 'DB', NULL),
    (101, 'IT', 'WEB', 73),
    (104, 'IT', 'WEB', 94),
    (103, 'FIZ', 'PHY', 80),
    (102, 'FIZ', 'DB', 88)
) AS v(student_id, department_code, course_code, grade)
JOIN college.departments AS d ON d.code = v.department_code
JOIN college.courses AS c ON c.department_id = d.department_id AND c.code = v.course_code
RETURNING student_id, course_id, grade;
