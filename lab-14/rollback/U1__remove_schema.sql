BEGIN;
DROP TABLE college.enrollments, college.teachers, college.courses, college.students, college.departments;
DELETE FROM public.college_migration_history WHERE version = 1;
COMMIT;
