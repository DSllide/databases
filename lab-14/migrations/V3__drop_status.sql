CREATE TABLE college.enrollment_status_archive (
    student_id INTEGER,
    course_id INTEGER,
    status TEXT NOT NULL CHECK (status IN ('enrolled', 'completed')),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id, course_id)
        REFERENCES college.enrollments (student_id, course_id) ON DELETE CASCADE
);

INSERT INTO college.enrollment_status_archive
SELECT student_id, course_id, status FROM college.enrollments;

ALTER TABLE college.enrollments DROP COLUMN status;
