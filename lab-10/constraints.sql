BEGIN;

CREATE TEMP TABLE departments_demo (
    id INTEGER PRIMARY KEY,
    code TEXT UNIQUE NOT NULL,
    short_name TEXT UNIQUE
);

CREATE TEMP TABLE courses_demo (
    id INTEGER PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments_demo ON DELETE RESTRICT,
    credits SMALLINT NOT NULL DEFAULT 4 CHECK (credits BETWEEN 1 AND 30)
);

CREATE TEMP TABLE course_notes (
    note_id INTEGER PRIMARY KEY,
    course_id INTEGER NOT NULL REFERENCES courses_demo ON DELETE CASCADE,
    body TEXT NOT NULL
);

INSERT INTO departments_demo VALUES (1, 'IT', NULL), (2, 'PHY', NULL);
INSERT INTO courses_demo (id, department_id) VALUES (1, 1);
INSERT INTO course_notes VALUES (1, 1, 'Перший запис'), (2, 1, 'Другий запис');

DO $block$
DECLARE
    example RECORD;
BEGIN
    FOR example IN SELECT * FROM (VALUES
        ('PRIMARY KEY', '23505', 'INSERT INTO departments_demo VALUES (1, ''MATH'', NULL)'),
        ('FOREIGN KEY', '23503', 'INSERT INTO courses_demo VALUES (2, 99, 4)'),
        ('UNIQUE', '23505', 'INSERT INTO departments_demo VALUES (3, ''IT'', NULL)'),
        ('NOT NULL', '23502', 'INSERT INTO departments_demo VALUES (3, NULL, NULL)'),
        ('CHECK', '23514', 'INSERT INTO courses_demo VALUES (2, 1, 0)'),
        ('RESTRICT', '23503', 'DELETE FROM departments_demo WHERE id = 1')
    ) AS examples(rule_name, expected_state, command) LOOP
        BEGIN
            EXECUTE example.command;
            RAISE EXCEPTION 'Очікувалася помилка для %', example.rule_name;
        EXCEPTION WHEN integrity_constraint_violation THEN
            IF SQLSTATE <> example.expected_state THEN
                RAISE;
            END IF;
            RAISE NOTICE '% | % | %', example.rule_name, SQLSTATE, SQLERRM;
        END;
    END LOOP;
END;
$block$;

SELECT COUNT(*) AS null_short_names FROM departments_demo WHERE short_name IS NULL;
SELECT credits AS default_credits FROM courses_demo WHERE id = 1;
SELECT COUNT(*) AS notes_before FROM course_notes;
DELETE FROM courses_demo WHERE id = 1 RETURNING id;
SELECT COUNT(*) AS notes_after FROM course_notes;

ROLLBACK;
