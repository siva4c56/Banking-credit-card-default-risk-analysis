# Create a database
CREATE DATABASE credit_card_analysis;

USE credit_card_analysis;

-- STEP 1: DATABASE VALIDATION

# Verify the imported data
SELECT *
FROM credit_card_customers
LIMIT 10;

-- Task 1: Total Records
SELECT COUNT(*)
FROM credit_card_customers;

-- Task 2: Duplicate Customer IDs
SELECT
    ID,
    COUNT(*) AS id_count
FROM credit_card_customers
GROUP BY ID
HAVING COUNT(*) > 1;

-- Task 3: Missing Values
SELECT
    COUNT(*) AS total_records,
    COUNT(ID) AS available_ids,
    COUNT(LIMIT_BAL) AS available_credit_limits,
    COUNT(AGE) AS available_ages,
    COUNT(`default payment next month`) AS available_target
FROM credit_card_customers;

-- Task 4: Default Distribution
SELECT
    `default payment next month` AS default_status,
    COUNT(*) AS customer_count
FROM credit_card_customers
GROUP BY `default payment next month`
ORDER BY default_status;


