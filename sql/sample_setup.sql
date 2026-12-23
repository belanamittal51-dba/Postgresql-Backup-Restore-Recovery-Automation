-- Run ONLY in your PostgreSQL practice database.
CREATE TABLE IF NOT EXISTS departments (
 department_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 department_name text NOT NULL UNIQUE
);
CREATE TABLE IF NOT EXISTS employees (
 employee_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 employee_name text NOT NULL,
 department_id integer REFERENCES departments(department_id),
 salary numeric(10,2) CHECK (salary >= 0),
 joining_date date DEFAULT CURRENT_DATE
);
INSERT INTO departments(department_name)
VALUES ('DBA'), ('Development'), ('Reporting')
ON CONFLICT(department_name) DO NOTHING;
INSERT INTO employees(employee_name, department_id, salary)
SELECT 'Practice Employee', department_id, 35000
FROM departments WHERE department_name='DBA'
AND NOT EXISTS (SELECT 1 FROM employees WHERE employee_name='Practice Employee');
