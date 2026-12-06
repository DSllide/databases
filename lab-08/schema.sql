CREATE SCHEMA IF NOT EXISTS college;

CREATE TABLE college.departments (
    department_id INTEGER GENERATED ALWAYS AS IDENTITY,
    code VARCHAR(10) NOT NULL,
    name TEXT NOT NULL CHECK (btrim(name) <> ''),
    CONSTRAINT pk_departments PRIMARY KEY (department_id),
    CONSTRAINT uq_departments_code UNIQUE (code),
    CONSTRAINT ck_departments_code CHECK (btrim(code) <> '')
);

CREATE TABLE college.courses (
    course_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_id INTEGER REFERENCES college.departments ON DELETE RESTRICT,
    code VARCHAR(12) NOT NULL CHECK (btrim(code) <> ''),
    title TEXT NOT NULL CHECK (btrim(title) <> ''),
    credits SMALLINT NOT NULL CONSTRAINT ck_courses_credits CHECK (credits BETWEEN 1 AND 30),
    tuition_fee NUMERIC(10, 2) NOT NULL DEFAULT 0 CHECK (tuition_fee >= 0),
    CONSTRAINT uq_courses_code UNIQUE NULLS NOT DISTINCT (department_id, code)
);

CREATE TABLE college.students (
    student_id INTEGER PRIMARY KEY CHECK (student_id > 0),
    last_name TEXT NOT NULL CHECK (btrim(last_name) <> ''),
    first_name TEXT NOT NULL CHECK (btrim(first_name) <> ''),
    group_code VARCHAR(12) NOT NULL CHECK (btrim(group_code) <> '')
);

CREATE TABLE college.enrollments (
    student_id INTEGER REFERENCES college.students ON DELETE RESTRICT,
    course_id INTEGER REFERENCES college.courses ON DELETE RESTRICT,
    enrolled_on DATE NOT NULL DEFAULT CURRENT_DATE,
    status TEXT NOT NULL DEFAULT 'enrolled',
    grade SMALLINT,
    CONSTRAINT pk_enrollments PRIMARY KEY (student_id, course_id),
    CONSTRAINT ck_enrollments_status CHECK (status IN ('enrolled', 'completed')),
    CONSTRAINT ck_enrollments_grade CHECK (grade BETWEEN 0 AND 100)
);

CREATE TABLE college.teachers (
    teacher_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES college.departments ON DELETE RESTRICT,
    full_name TEXT NOT NULL CHECK (btrim(full_name) <> ''),
    email TEXT NOT NULL UNIQUE CHECK (btrim(email) <> '')
);
