-- Check total number of records
SELECT COUNT(*) AS total_rows
FROM employees_raw;

-- Check missing values in the age column
SELECT COUNT(*) AS missing_age
FROM employees_raw
WHERE age IS NULL;

-- Check missing values in all columns
SELECT
    COUNT(*) AS total_rows,
    COUNT(*) - COUNT(employee) AS missing_employee,
    COUNT(*) - COUNT(first_name) AS missing_first_name,
    COUNT(*) - COUNT(last_name) AS missing_last_name,
    COUNT(*) - COUNT(age) AS missing_age,
    COUNT(*) - COUNT(department_region) AS missing_department_region,
    COUNT(*) - COUNT(status) AS missing_status,
    COUNT(*) - COUNT(join_date) AS missing_join_date,
    COUNT(*) - COUNT(salary) AS missing_salary,
    COUNT(*) - COUNT(email) AS missing_email,
    COUNT(*) - COUNT(phone) AS missing_phone,
    COUNT(*) - COUNT(performance) AS missing_performance,
    COUNT(*) - COUNT(remote_work) AS missing_remote_work
FROM employees_raw;

-- Check for duplicate records
SELECT
    employee,
    first_name,
    last_name,
    age,
    department_region,
    status,
    join_date,
    salary,
    email,
    phone,
    performance,
    remote_work,
    COUNT(*) AS duplicate_count
FROM employees_raw
GROUP BY
    employee,
    first_name,
    last_name,
    age,
    department_region,
    status,
    join_date,
    salary,
    email,
    phone,
    performance,
    remote_work
HAVING COUNT(*) > 1;

-- Check employee identifier uniqueness
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT employee) AS unique_employees
FROM employees_raw;

-- Review distinct values and check for leading or trailing whitespace in department_region
SELECT
    department_region,
    COUNT(*) AS record_count
FROM employees_raw
GROUP BY department_region
ORDER BY record_count DESC;

SELECT
    department_region,
    LENGTH(department_region) AS original_length,
    LENGTH(TRIM(department_region)) AS trimmed_length
FROM employees_raw
WHERE LENGTH(department_region) <> LENGTH(TRIM(department_region));

-- Review distinct values and check for whitespace in status
SELECT
    status,
    COUNT(*) AS record_count
FROM employees_raw
GROUP BY status
ORDER BY record_count DESC;

SELECT
    status,
    LENGTH(status) AS original_length,
    LENGTH(TRIM(status)) AS trimmed_length
FROM employees_raw
WHERE LENGTH(status) <> LENGTH(TRIM(status));

-- Review performance values and check for whitespace in performance
SELECT
    performance,
    COUNT(*) AS record_count
FROM employees_raw
GROUP BY performance
ORDER BY record_count DESC;

SELECT
    performance,
    LENGTH(performance) AS original_length,
    LENGTH(TRIM(performance)) AS trimmed_length
FROM employees_raw
WHERE LENGTH(performance) <> LENGTH(TRIM(performance));

-- Review remote_work values and check for whitespace in remote_work
SELECT
    remote_work,
    COUNT(*) AS record_count
FROM employees_raw
GROUP BY remote_work
ORDER BY record_count DESC;

SELECT
    remote_work,
    LENGTH(remote_work) AS original_length,
    LENGTH(TRIM(remote_work)) AS trimmed_length
FROM employees_raw
WHERE LENGTH(remote_work) <> LENGTH(TRIM(remote_work));

-- Check for non-numeric salary values other than N/A
SELECT salary
FROM employees_raw
WHERE salary IS NOT NULL
  AND TRIM(salary) <> ''
  AND TRIM(salary) !~ '^[0-9]+(\.[0-9]+)?$'
  AND UPPER(TRIM(salary)) <> 'N/A';

-- Validate age range
SELECT
    MIN(age::INTEGER) AS minimum_age,
    MAX(age::INTEGER) AS maximum_age
FROM employees_raw
WHERE age IS NOT NULL;

-- Check whether phone values begin with a negative sign
SELECT
    CASE
        WHEN phone LIKE '-%' THEN 'Starts with -'
        ELSE 'Does not start with -'
    END AS phone_pattern,
    COUNT(*) AS record_count
FROM employees_raw
GROUP BY phone_pattern;

-- Check phone number digit lengths after removing non-numeric characters
SELECT
    LENGTH(REGEXP_REPLACE(phone, '[^0-9]', '', 'g')) AS digit_count,
    COUNT(*) AS record_count
FROM employees_raw
GROUP BY digit_count
ORDER BY digit_count;

-- Check for obviously invalid email formats
SELECT email
FROM employees_raw
WHERE email !~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$';

-- Check for missing or empty employee identifiers
SELECT
    employee,
    COUNT(*) AS record_count
FROM employees_raw
WHERE employee IS NULL
   OR TRIM(employee) = ''
GROUP BY employee;
