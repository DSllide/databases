SELECT title, tuition_fee
FROM college.courses
WHERE tuition_fee > (SELECT AVG(tuition_fee) FROM college.courses)
ORDER BY tuition_fee DESC;

SELECT student_id, last_name FROM college.students
WHERE student_id IN (
    SELECT e.student_id
    FROM college.enrollments AS e JOIN college.courses AS c USING (course_id)
    WHERE c.credits > 4
)
ORDER BY student_id;

CREATE TEMP VIEW physics_credits AS
SELECT credits
FROM college.courses AS c JOIN college.departments AS d USING (department_id)
WHERE d.code = 'FIZ';

SELECT title, credits FROM college.courses
WHERE credits > ANY (SELECT credits FROM physics_credits)
ORDER BY credits, title;

SELECT title, credits FROM college.courses
WHERE credits > ALL (SELECT credits FROM physics_credits)
ORDER BY credits, title;

SELECT d.code, d.name FROM college.departments AS d
WHERE EXISTS (
    SELECT 1
    FROM college.courses AS c JOIN college.enrollments AS e USING (course_id)
    WHERE c.department_id = d.department_id
)
ORDER BY d.code;

SELECT DISTINCT s.student_id, s.last_name
FROM college.students AS s JOIN college.enrollments AS e USING (student_id)
JOIN college.courses AS c USING (course_id)
WHERE c.credits > 4
ORDER BY s.student_id;

SELECT COALESCE(SUM(enrollment_count), 0) AS total_enrollments
FROM (
    SELECT course_id, COUNT(*) AS enrollment_count
    FROM college.enrollments
    GROUP BY course_id
) AS course_totals;
