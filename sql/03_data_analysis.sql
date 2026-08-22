-- department_region Analysis
SELECT
    department_region,
    COUNT(*) AS employee_count,
    ROUND(AVG(salary), 2) AS average_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employees_cleaned
GROUP BY department_region
ORDER BY average_salary DESC;

-- employee status Analysis
SELECT
    status,
    COUNT(*) AS employee_count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage_of_employees
FROM employees_cleaned
GROUP BY status
ORDER BY employee_count DESC;

-- Salary Analysis by Performance
SELECT
    performance,
    COUNT(salary) AS employees_with_salary,
    ROUND(AVG(salary), 2) AS average_salary,
    ROUND(
        PERCENTILE_CONT(0.5) 
        WITHIN GROUP (ORDER BY salary)::numeric,
        2
    ) AS median_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employees_cleaned
WHERE salary IS NOT NULL
GROUP BY performance
ORDER BY average_salary DESC;

-- Salary Analysis by Remote Work
SELECT
    remote_work,
    COUNT(salary) AS employees_with_salary,
    ROUND(AVG(salary), 2) AS average_salary,
    ROUND(
        PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY salary)::numeric,
        2
    ) AS median_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employees_cleaned
WHERE salary IS NOT NULL
GROUP BY remote_work
ORDER BY average_salary DESC;

-- Salary Analysis by Status
SELECT
    status,
    COUNT(salary) AS employees_with_salary,
    ROUND(AVG(salary), 2) AS average_salary,
    ROUND(
        PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY salary)::numeric,
        2
    ) AS median_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employees_cleaned
WHERE salary IS NOT NULL
GROUP BY status
ORDER BY average_salary DESC;

-- Salary Analysis by Age
SELECT
    age,
    COUNT(salary) AS employees_with_salary,
    ROUND(AVG(salary), 2) AS average_salary,
    ROUND(
        PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY salary)::numeric,
        2
    ) AS median_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employees_cleaned
WHERE age IS NOT NULL
  AND salary IS NOT NULL
GROUP BY age
ORDER BY age;