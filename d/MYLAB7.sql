CREATE INDEX cn_index ON countries(name);

CREATE INDEX salary_index ON employees(name,surname);

CREATE UNIQUE INDEX salary2_index ON employees(salary) WHERE salary<5000 AND salary>1000;

CREATE INDEX name_sbstr_index ON employees(substring(name from 1 for 4));

CREATE INDEX department_id_index ON employees(employees.department_id, employees.salary)
include(department.department_id, department.budget);