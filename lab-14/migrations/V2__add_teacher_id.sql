ALTER TABLE college.courses ADD COLUMN teacher_id INTEGER;

INSERT INTO college.departments (code, name)
VALUES ('IT', 'Інформаційні технології')
ON CONFLICT (code) DO NOTHING;

INSERT INTO college.teachers (department_id, full_name, email)
SELECT department_id, 'Координатор навчальних курсів', 'registry@example.test'
FROM college.departments WHERE code = 'IT'
ON CONFLICT (email) DO NOTHING;

UPDATE college.courses AS c
SET teacher_id = COALESCE(
    (
        SELECT t.teacher_id
        FROM college.teachers AS t
        WHERE t.department_id = c.department_id AND t.email <> 'registry@example.test'
        ORDER BY t.email, t.teacher_id LIMIT 1
    ),
    (SELECT teacher_id FROM college.teachers WHERE email = 'registry@example.test')
)
WHERE c.teacher_id IS NULL;

ALTER TABLE college.courses
    ALTER COLUMN teacher_id SET NOT NULL,
    ADD CONSTRAINT fk_courses_teacher FOREIGN KEY (teacher_id)
        REFERENCES college.teachers ON DELETE RESTRICT;
