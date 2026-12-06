SELECT d.name AS department,
       COUNT(DISTINCT c.course_id) AS courses,
       COUNT(e.student_id) AS enrollments
FROM college.departments AS d
LEFT JOIN college.courses AS c USING (department_id)
LEFT JOIN college.enrollments AS e USING (course_id)
GROUP BY d.department_id
ORDER BY enrollments DESC, d.code;

SELECT s.student_id, s.last_name, round(AVG(e.grade), 2) AS average_grade
FROM college.students AS s
JOIN college.enrollments AS e USING (student_id)
GROUP BY s.student_id
HAVING COUNT(e.grade) >= 1
ORDER BY s.student_id;

SELECT c.title
FROM college.courses AS c
LEFT JOIN college.enrollments AS e USING (course_id)
WHERE e.student_id IS NULL
ORDER BY c.title;

SELECT c.title FROM college.courses AS c
WHERE NOT EXISTS (
    SELECT 1 FROM college.enrollments AS e WHERE e.course_id = c.course_id
)
ORDER BY c.title;

WITH workload AS (
    SELECT t.teacher_id, t.full_name, COUNT(c.course_id) AS courses
    FROM college.teachers AS t
    LEFT JOIN college.courses AS c USING (teacher_id)
    GROUP BY t.teacher_id
)
SELECT full_name, courses FROM workload
WHERE courses = (SELECT MAX(courses) FROM workload)
ORDER BY full_name;

SELECT s.last_name, c.title AS course, e.grade,
       (
           SELECT round(AVG(peer.grade), 2)
           FROM college.enrollments AS peer WHERE peer.course_id = e.course_id
       ) AS course_average
FROM college.enrollments AS e
JOIN college.students AS s USING (student_id)
JOIN college.courses AS c USING (course_id)
WHERE e.grade > (
    SELECT AVG(peer.grade)
    FROM college.enrollments AS peer
    WHERE peer.course_id = e.course_id
)
ORDER BY c.title, s.student_id;

SELECT c.code AS course_code
FROM college.courses AS c JOIN college.departments AS d USING (department_id)
WHERE d.code = 'IT'
INTERSECT
SELECT c.code AS course_code
FROM college.courses AS c JOIN college.departments AS d USING (department_id)
WHERE d.code = 'FIZ'
ORDER BY course_code;
