\set ON_ERROR_STOP on
BEGIN;
\ir ../sample-data.sql

SELECT e.student_id, c.title, e.status AS status_before
FROM college.enrollments AS e
JOIN college.courses AS c USING (course_id)
JOIN college.departments AS d USING (department_id)
WHERE d.code = 'IT' AND c.code = 'DB' AND e.student_id = 101;

UPDATE college.enrollments AS e
SET status = 'completed'
FROM college.courses AS c
JOIN college.departments AS d USING (department_id)
WHERE e.course_id = c.course_id AND d.code = 'IT' AND c.code = 'DB'
  AND e.student_id = 101
RETURNING e.student_id, c.title, e.status AS status_after;

DELETE FROM college.enrollments AS e
USING college.courses AS c, college.departments AS d
WHERE e.course_id = c.course_id AND c.department_id = d.department_id
  AND d.code = 'IT' AND c.code = 'WEB' AND e.student_id = 104
RETURNING e.student_id, c.title;

SELECT student_id AS number, concat_ws(' ', last_name, first_name) AS student, group_code
FROM college.students ORDER BY last_name, student_id;

SELECT title AS course, credits, credits * 30 AS estimated_hours
FROM college.courses ORDER BY credits DESC, title;

SELECT title AS course, tuition_fee AS fee, round(tuition_fee * 0.90, 2) AS fee_with_discount
FROM college.courses ORDER BY tuition_fee DESC, title;

SELECT e.student_id, c.title AS course, e.grade AS score, 100 - e.grade AS gap_to_max
FROM college.enrollments AS e
JOIN college.courses AS c USING (course_id)
ORDER BY e.grade DESC NULLS LAST, e.student_id, c.course_id;

SELECT c.title AS course, e.student_id, upper(e.status) AS status
FROM college.enrollments AS e
JOIN college.courses AS c USING (course_id)
ORDER BY c.title, e.student_id;

COMMIT;
