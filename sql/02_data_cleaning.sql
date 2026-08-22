-- Create a cleaned version of the employee dataset

CREATE TABLE employees_cleaned AS
SELECT
    employee,
    first_name,
    last_name,

    -- Convert age to INTEGER while preserving missing values
    age::INTEGER AS age,

    department_region,
    status,

    -- Convert text to PostgreSQL DATE
    TO_DATE(join_date, 'MM/DD/YYYY') AS join_date,

    -- Convert N/A to NULL, then convert salary to NUMERIC
    NULLIF(salary, 'N/A')::NUMERIC AS salary,

    email,

    -- Remove the leading '-' from phone numbers
    LTRIM(phone, '-') AS phone,

    performance,
    remote_work

FROM employees_raw;

-- Remove the leading '-' from phone numbers
SELECT
    phone AS original_phone,
    LTRIM(phone, '-') AS cleaned_phone
FROM employees_raw;
