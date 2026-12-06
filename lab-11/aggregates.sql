SELECT d.code, COUNT(c.course_id) AS course_count
FROM college.departments AS d
LEFT JOIN college.courses AS c USING (department_id)
GROUP BY d.department_id ORDER BY d.code;

SELECT round(AVG(credits), 2) AS average_credits FROM college.courses;

SELECT MIN(grade) AS lowest_grade, MAX(grade) AS highest_grade
FROM college.enrollments;

SELECT c.title, COUNT(*) AS enrollments
FROM college.enrollments AS e
JOIN college.courses AS c USING (course_id)
GROUP BY c.course_id HAVING COUNT(*) >= 2 ORDER BY c.title;

SELECT c.title, COUNT(*) AS graded_enrollments
FROM college.enrollments AS e JOIN college.courses AS c USING (course_id)
WHERE e.grade >= 80
GROUP BY c.course_id ORDER BY c.title;

SELECT c.title, COUNT(*) AS enrollments
FROM college.enrollments AS e JOIN college.courses AS c USING (course_id)
GROUP BY c.course_id HAVING COUNT(*) FILTER (WHERE e.grade >= 80) >= 2
ORDER BY c.title;

CREATE TEMP VIEW it_codes AS
SELECT c.code FROM college.courses AS c JOIN college.departments AS d USING (department_id)
WHERE d.code = 'IT';

CREATE TEMP VIEW physics_codes AS
SELECT c.code FROM college.courses AS c JOIN college.departments AS d USING (department_id)
WHERE d.code = 'FIZ';

SELECT code FROM it_codes UNION SELECT code FROM physics_codes ORDER BY code;
SELECT code FROM it_codes UNION ALL SELECT code FROM physics_codes ORDER BY code;
SELECT code FROM it_codes INTERSECT SELECT code FROM physics_codes ORDER BY code;
SELECT code FROM it_codes EXCEPT SELECT code FROM physics_codes ORDER BY code;

SELECT c.title, COUNT(DISTINCT e.student_id) AS students
FROM college.courses AS c LEFT JOIN college.enrollments AS e USING (course_id)
GROUP BY c.course_id ORDER BY students DESC, c.title LIMIT 3;
