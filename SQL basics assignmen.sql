-- ============================
-- Q1. Create Employees Table
-- ============================
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    hire_date DATE
);

-- ============================
-- Q2. Insert Employee Data
-- ============================
INSERT INTO employees (employee_id, first_name, last_name, department, salary, hire_date)
VALUES
(101, 'Amit', 'Sharma', 'HR', 50000, '2020-01-15'),
(102, 'Riya', 'Kapoor', 'Sales', 75000, '2019-03-22'),
(103, 'Raj', 'Mehta', 'IT', 90000, '2018-07-11'),
(104, 'Neha', 'Verma', 'IT', 85000, '2021-09-01'),
(105, 'Arjun', 'Singh', 'Finance', 60000, '2022-02-10');

-- ============================
-- Q3 to Q5. Sorting & Filtering
-- ============================
-- Q3. Sort by Salary (Lowest to Highest)
SELECT * FROM employees ORDER BY salary ASC;

-- Q4. Sort by Department (A-Z) and Salary (High-Low)
SELECT * FROM employees ORDER BY department ASC, salary DESC;

-- Q5. IT Employees Ordered by Newest Hire Date
SELECT * FROM employees WHERE department = 'IT' ORDER BY hire_date DESC;

-- ============================
-- Q6. Sales Table
-- ============================
CREATE TABLE sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(50),
    amount INT,
    sale_date DATE
);

INSERT INTO sales (customer_name, amount, sale_date)
VALUES
('Aditi', 1500, '2024-08-01'),
('Rohan', 2200, '2024-08-03'),
('Aditi', 3500, '2024-09-05'),
('Meena', 2700, '2024-09-15'),
('Rohan', 4500, '2024-09-25');

-- ============================
-- Q7 to Q8. Sales Queries
-- ============================
-- Q7. Sales Sorted by Amount (Highest to Lowest)
SELECT * FROM sales ORDER BY amount DESC;

-- Q8. Sales by Customer "Aditi"
SELECT * FROM sales WHERE customer_name = 'Aditi';

-- ============================
-- THEORY QUESTIONS
-- ============================

-- Q9. What is the Difference Between a Primary Key and a Foreign Key?
-- Answer: 
-- A Primary Key uniquely identifies every row in a table (like an ID card); it cannot be NULL.
-- A Foreign Key is a column that links to the Primary Key of another table to create a relationship.

-- Q10. What Are Constraints in SQL and Why Are They Used?
-- Answer: 
-- Constraints are rules applied to columns (like NOT NULL or UNIQUE) to restrict data types.
-- They are used to ensure data accuracy and reliability (Data Integrity).