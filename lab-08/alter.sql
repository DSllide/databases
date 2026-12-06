BEGIN;

CREATE TEMP TABLE courses_demo (LIKE college.courses INCLUDING DEFAULTS);
ALTER TABLE courses_demo ADD COLUMN description TEXT;
ALTER TABLE courses_demo ALTER COLUMN description SET DEFAULT 'опис відсутній';
INSERT INTO courses_demo (course_id, code, title, credits)
VALUES (1, 'TMP', 'Тестовий курс', 2);
SELECT code, description FROM courses_demo;
ALTER TABLE courses_demo DROP COLUMN description;

CREATE TEMP TABLE truncate_demo (id INTEGER PRIMARY KEY);
INSERT INTO truncate_demo VALUES (1), (2), (3);
SELECT COUNT(*) AS before_truncate FROM truncate_demo;
TRUNCATE TABLE truncate_demo;
SELECT COUNT(*) AS after_truncate FROM truncate_demo;
DROP TABLE truncate_demo;
SELECT to_regclass('pg_temp.truncate_demo') IS NULL AS table_removed;

CREATE TEMP TABLE ddl_parent (id INTEGER PRIMARY KEY);
CREATE TEMP TABLE ddl_child (parent_id INTEGER REFERENCES ddl_parent);

DO $block$
BEGIN
    DROP TABLE ddl_parent;
    RAISE EXCEPTION 'Очікувалося, що DROP TABLE буде заборонено';
EXCEPTION WHEN dependent_objects_still_exist THEN
    RAISE NOTICE 'SQLSTATE %: %', SQLSTATE, SQLERRM;
END;
$block$;

ROLLBACK;
