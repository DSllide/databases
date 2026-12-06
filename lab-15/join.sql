SELECT d.name AS department, c.title AS course
FROM college.courses AS c
JOIN college.departments AS d USING (department_id)
ORDER BY d.code, c.title;

SELECT d.name AS department, c.title AS course
FROM college.departments AS d
LEFT JOIN college.courses AS c USING (department_id)
ORDER BY d.code, c.title;

SELECT d.name AS department, c.title AS course
FROM college.departments AS d
RIGHT JOIN college.courses AS c USING (department_id)
ORDER BY d.code NULLS LAST, c.title;

SELECT d.name AS department, c.title AS course
FROM college.departments AS d
FULL JOIN college.courses AS c USING (department_id)
ORDER BY d.code NULLS LAST, c.title;

SELECT concat_ws(' ', s.last_name, s.first_name) AS student, c.title AS course, e.grade
FROM college.enrollments AS e
JOIN college.students AS s USING (student_id)
JOIN college.courses AS c USING (course_id)
ORDER BY s.student_id, c.title;

SELECT *
FROM (VALUES (1, 'IT'), (2, 'LANG')) AS d(department_id, code)
LEFT JOIN (VALUES (1, 'SQL')) AS c(department_id, title) USING (department_id)
ORDER BY department_id;

SELECT *
FROM (VALUES (1, 'IT'), (2, 'LANG')) AS d(department_id, code)
LEFT JOIN (VALUES (1, 'SQL')) AS c(department_id, title)
    ON c.department_id = d.department_id
ORDER BY d.department_id;
