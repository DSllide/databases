BEGIN;
CREATE SCHEMA normalization;

CREATE TABLE normalization.students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL
);

CREATE TABLE normalization.departments (
    department_code TEXT PRIMARY KEY,
    department_name TEXT NOT NULL
);

CREATE TABLE normalization.courses (
    course_code TEXT PRIMARY KEY,
    department_code TEXT NOT NULL REFERENCES normalization.departments
);

CREATE TABLE normalization.teachers (
    teacher_id INTEGER PRIMARY KEY,
    course_code TEXT NOT NULL REFERENCES normalization.courses
);

CREATE TABLE normalization.student_teachers (
    student_id INTEGER REFERENCES normalization.students,
    teacher_id INTEGER REFERENCES normalization.teachers,
    grade SMALLINT NOT NULL CHECK (grade BETWEEN 0 AND 100),
    PRIMARY KEY (student_id, teacher_id)
);

INSERT INTO normalization.students VALUES (101, 'Коваль'), (102, 'Бондар');
INSERT INTO normalization.departments VALUES ('IT', 'Інформатика');
INSERT INTO normalization.courses VALUES ('DB', 'IT'), ('WEB', 'IT');
INSERT INTO normalization.teachers VALUES (1, 'DB'), (2, 'WEB');
INSERT INTO normalization.student_teachers VALUES (101, 1, 90), (102, 1, 84), (101, 2, 73);

UPDATE normalization.departments
SET department_name = 'Інформаційні технології'
WHERE department_code = 'IT';

SELECT c.course_code, d.department_name
FROM normalization.courses AS c JOIN normalization.departments AS d USING (department_code)
ORDER BY c.course_code;

SELECT st.student_id, t.course_code, COUNT(*) AS assignments
FROM normalization.student_teachers AS st
JOIN normalization.teachers AS t USING (teacher_id)
GROUP BY st.student_id, t.course_code
HAVING COUNT(*) > 1;

COMMIT;
