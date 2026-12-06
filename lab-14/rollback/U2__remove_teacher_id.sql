BEGIN;
ALTER TABLE college.courses DROP COLUMN teacher_id;
DELETE FROM public.college_migration_history WHERE version = 2;
COMMIT;
