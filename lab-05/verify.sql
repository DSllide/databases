SELECT version();
SELECT current_database();
SELECT current_user;
CREATE SCHEMA IF NOT EXISTS college AUTHORIZATION college_lab;
SELECT schema_name FROM information_schema.schemata ORDER BY schema_name;
