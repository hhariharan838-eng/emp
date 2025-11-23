use pd;

CREATE TABLE employeess (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

INSERT INTO employeess VALUES
(101, 'Rahul', 'IT', 50000),
(102, 'Priya', 'HR', 45000),
(103, 'Karan', 'IT', 52000),
(104, 'Meena', 'Finance', 60000);

CREATE VIEW it_employees AS
SELECT emp_id, emp_name, salary
FROM employeess
WHERE department = 'IT';

select * from it_employees;

UPDATE it_employees
SET salary = 55000
WHERE emp_id = 101;

select * from employeess where emp_id ='101';

CREATE VIEW hr_view AS
SELECT emp_id, emp_name, department, salary
FROM employeess
WHERE department = 'HR';

UPDATE hr_view
SET salary = 48000
WHERE emp_id = 102;