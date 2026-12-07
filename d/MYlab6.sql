CREATE TABLE locations(
  location_id SERIAL PRIMARY KEY,
  street_address VARCHAR(25),
  postal_code VARCHAR(12),
  city VARCHAR(30),
  state_province VARCHAR(12)
);

CREATE TABLE departments(
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(50) UNIQUE,
  budget INTEGER,
  location_id INTEGER REFERENCES locations
);

CREATE TABLE employees(
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  email VARCHAR(50),
  phone_number VARCHAR(20),
  salary INTEGER,
  manager_id INTEGER REFERENCES employees,
  department_id INTEGER REFERENCES departments
);


CREATE TABLE job_grades(
  grade CHAR(1),
  lowest_salary INTEGER,
  highets_salary INTEGER
);

SELECT first_name, last_name, department_name, city, state_province FROM employees
    INNER JOIN departments ON employees.department_id=departments.department_id
    INNER JOIN locations ON employees.employee_id IS  NOT NULL;

SELECT first_name, last_name, salary, grade FROM employees
INNER JOIN job_grades ON employee_id IS NOT NULL;

SELECT employees.first_name, employees.last_name, employees.salary FROM employees
INNER JOIN employees e ON e.employee_id=120
WHERE employees.salary>e.salary;

SELECT employees.first_name FROM employees
INNER JOIN employees e on employees.manager_id = e.employee_id;

SELECT first_name, last_name, departments.department_id FROM employees
LEFT OUTER JOIN departments ON employees.employee_id=departments.department_id;