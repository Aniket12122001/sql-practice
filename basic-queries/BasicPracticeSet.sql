SELECT * FROM employee;

-- Assignment Questions
--Q1: Retrieve all employees’ first_name and their departments.
SELECT 
first_name,department 
FROM employee;

--Q2: Update the salary of all employees in the 'IT' department by increasing it by 10%.
UPDATE employee 
SET salary=salary+(salary*0.1) 
WHERE department='IT';

--Q3: Delete all employees who are older than 34 years.
DELETE FROM employee WHERE age>34;

--Q4: Add a new column `email` to the `employees` table.
ALTER TABLE employee 
ADD COLUMN email VARCHAR(50);

--Q5: Rename the `department` column to `dept_name`.
ALTER TABLE employee RENAME COLUMN DEPARTMENT TO dept_name;

SELECT * FROM employee;

--Q6: Retrieve the names of employees who joined after January 1, 2021.
SELECT first_name,last_name,joining_date FROM employee WHERE joining_date > '2021-01-01';

--Q7: Change the data type of the `salary` column to `INTEGER`.
ALTER TABLE employee ALTER COLUMN salary TYPE INTEGER USING salary::INTEGER;

--Q8: List all employees with their age and salary in descending order of salary.
SELECT first_name,age,salary FROM employee ORDER BY salary DESC;

--Q9: Insert a new employee with the following details: 
		-- ('Raj', 'Singh', 'Marketing', 60000, '2023-09-15', 30)

INSERT INTO employee(first_name, last_name, dept_name, salary, joining_date, age)
VALUES('Raj', 'Singh', 'Marketing', 60000, '2023-09-15', 30);		

--Q10: Update age of employee +1 to every employee 
UPDATE employee SET age=age+1 
