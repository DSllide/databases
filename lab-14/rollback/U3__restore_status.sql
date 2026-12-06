BEGIN;
ALTER TABLE college.enrollments ADD COLUMN status TEXT NOT NULL DEFAULT 'enrolled';

UPDATE college.enrollments AS e
SET status = a.status
FROM college.enrollment_status_archive AS a
WHERE e.student_id = a.student_id AND e.course_id = a.course_id;

ALTER TABLE college.enrollments
    ADD CONSTRAINT ck_enrollments_status CHECK (status IN ('enrolled', 'completed'));
DROP TABLE college.enrollment_status_archive;
DELETE FROM public.college_migration_history WHERE version = 3;
COMMIT;
