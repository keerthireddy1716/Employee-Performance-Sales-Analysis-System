----------------------------------------------------
-- 1. CREATE DATABASE
----------------------------------------------------
CREATE DATABASE CompanyDB;
USE CompanyDB;

----------------------------------------------------
-- 2. CREATE TABLES
----------------------------------------------------

-- Department Table
CREATE TABLE Departments(
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

-- Employee Table
CREATE TABLE Employees(
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    salary INT,
    join_date DATE,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

-- Monthly Sales Table
CREATE TABLE Sales(
    sale_id INT PRIMARY KEY,
    emp_id INT,
    sale_month VARCHAR(10),
    sale_amount INT,
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
);

----------------------------------------------------
-- 3. INSERT SAMPLE DATA
----------------------------------------------------

INSERT INTO Departments VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Sales');

INSERT INTO Employees VALUES
(101, 'Riya', 1, 55000, '2022-01-10'),
(102, 'Arjun', 3, 45000, '2021-11-20'),
(103, 'Manoj', 3, 47000, '2023-03-05'),
(104, 'Sneha', 2, 40000, '2021-06-15'),
(105, 'Dev', 1, 60000, '2020-09-25');

INSERT INTO Sales VALUES
(1, 102, 'Jan', 70000),
(2, 102, 'Feb', 65000),
(3, 103, 'Jan', 30000),
(4, 103, 'Feb', 45000),
(5, 101, 'Jan', 20000),
(6, 101, 'Feb', 30000),
(7, 105, 'Jan', 50000),
(8, 105, 'Feb', 55000);

----------------------------------------------------
-- 4. BUSINESS QUERIES
----------------------------------------------------

-- Q1: List all employees with their department names
SELECT e.emp_id, e.emp_name, d.dept_name, e.salary
FROM Employees e
JOIN Departments d ON e.dept_id = d.dept_id;

-- Q2: Find total sales done by each employee
SELECT e.emp_name, SUM(s.sale_amount) AS total_sales
FROM Employees e
JOIN Sales s ON e.emp_id = s.emp_id
GROUP BY e.emp_name
ORDER BY total_sales DESC;

-- Q3: Show highest earning employee in each department
SELECT d.dept_name, e.emp_name, e.salary
FROM Employees e
JOIN Departments d ON e.dept_id = d.dept_id
WHERE e.salary = (
    SELECT MAX(salary)
    FROM Employees
    WHERE dept_id = d.dept_id
);

-- Q4: Get employees who joined after 2022
SELECT emp_name, join_date
FROM Employees
WHERE join_date > '2022-01-01';

-- Q5: Department-wise average salary
SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM Employees e
JOIN Departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

-- Q6: Identify top performer (max sales overall)
SELECT e.emp_name, SUM(s.sale_amount) AS total_sales
FROM Employees e
JOIN Sales s ON e.emp_id = s.emp_id
GROUP BY e.emp_name
ORDER BY total_sales DESC
LIMIT 1;

-- Q7: Monthly sales comparison for each employee
SELECT e.emp_name, s.sale_month, s.sale_amount
FROM Employees e
JOIN Sales s ON e.emp_id = s.emp_id
ORDER BY e.emp_name, s.sale_month;

----------------------------------------------------
-- END OF PROJECT
----------------------------------------------------
