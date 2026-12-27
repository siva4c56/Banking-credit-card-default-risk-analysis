USE credit_card_analysis;

-- BUSINESS QUESTION 1:
-- What percentage of customers defaulted?

SELECT
    COUNT(*) AS total_customers,
    SUM(CASE
        WHEN `default payment next month` = 1 THEN 1
        ELSE 0
    END) AS defaulted_customers,

    ROUND(
        SUM(CASE
            WHEN `default payment next month` = 1 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS default_rate_percentage

FROM credit_card_customers;

-- BUSINESS QUESTION 2:
-- What is the default rate by gender?

SELECT
    SEX,
    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN `default payment next month` = 1 THEN 1
        ELSE 0
    END) AS defaulted_customers,

    ROUND(
        SUM(CASE
            WHEN `default payment next month` = 1 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS default_rate_percentage

FROM credit_card_customers
GROUP BY SEX
ORDER BY SEX;

### Business Finding 2: Default Rate by Gender

-- The analysis shows that male customers have an observed default rate of 24.17%,
-- compared with 20.78% among female customers.
-- This represents a difference of 3.39 percentage points. Gender-based differences may be useful for further investigation, 
-- but gender alone should not be treated as a cause of credit default or as a sufficient basis for lending decisions.


-- BUSINESS QUESTION 3:
-- Which age group has the highest default rate?

SELECT
    CASE
        WHEN AGE BETWEEN 21 AND 30 THEN '21-30'
        WHEN AGE BETWEEN 31 AND 40 THEN '31-40'
        WHEN AGE BETWEEN 41 AND 50 THEN '41-50'
        WHEN AGE BETWEEN 51 AND 60 THEN '51-60'
        ELSE 'Above 60'
    END AS age_group,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN `default payment next month` = 1 THEN 1
        ELSE 0
    END) AS defaulted_customers,

    ROUND(
        SUM(CASE
            WHEN `default payment next month` = 1 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS default_rate_percentage

FROM credit_card_customers
GROUP BY age_group
ORDER BY MIN(AGE);

### Business Finding 3: Default Rate by Age Group

-- The age-group analysis shows that customers above 60 have the highest observed default rate (26.84%), while customers aged 31–40 have the lowest (20.43%).
-- The 21–30 age group contributes the highest number of defaulted customers (2,471), reflecting its larger customer population.
-- The above-60 group has a relatively small sample size of 272 customers, so its higher default rate should be interpreted cautiously. 
-- Age-group differences indicate associations, not causation.

-- BUSINESS QUESTION 4:
-- What is the default rate by education level?

SELECT
    EDUCATION,
    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN `default payment next month` = 1 THEN 1
        ELSE 0
    END) AS defaulted_customers,

    ROUND(
        SUM(CASE
            WHEN `default payment next month` = 1 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS default_rate_percentage

FROM credit_card_customers
GROUP BY EDUCATION
ORDER BY EDUCATION;

### Business Finding 4: Default Rate by Education Level

-- Among the three largest education categories, customers with high-school education have the highest observed default rate (25.16%),
-- followed by university customers (23.73%) and graduate-school customers (19.23%).
-- The smaller education categories contain relatively few observations. Their default percentages should therefore be interpreted cautiously.
-- These findings show an association between education categories and observed default rates, not a causal relationship.

-- BUSINESS QUESTION 5:
-- What is the default rate by marital status?

SELECT
    MARRIAGE,
    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN `default payment next month` = 1 THEN 1
        ELSE 0
    END) AS defaulted_customers,

    ROUND(
        SUM(CASE
            WHEN `default payment next month` = 1 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS default_rate_percentage

FROM credit_card_customers
GROUP BY MARRIAGE
ORDER BY MARRIAGE;

### Business Finding 5: Default Rate by Marital Status

-- Customers in the Others category show the highest observed default rate (26.01%), followed by married customers (23.47%) and single customers (20.93%).
-- However, the Others and unspecified categories have relatively small sample sizes. Their default rates should be interpreted cautiously.
-- The analysis identifies differences across marital-status categories but does not establish a causal relationship.

-- BUSINESS QUESTION 6:
-- What is the default rate by credit limit?

SELECT
    CASE
        WHEN LIMIT_BAL < 50000 THEN 'Below 50K'
        WHEN LIMIT_BAL <= 150000 THEN '50K-150K'
        WHEN LIMIT_BAL <= 300000 THEN '150K-300K'
        ELSE 'Above 300K'
    END AS credit_limit_group,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN `default payment next month` = 1 THEN 1
        ELSE 0
    END) AS defaulted_customers,

    ROUND(
        SUM(CASE
            WHEN `default payment next month` = 1 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS default_rate_percentage

FROM credit_card_customers
GROUP BY credit_limit_group
ORDER BY MIN(LIMIT_BAL);

### Business Finding 6: Default Rate by Credit Limit

-- Customers with credit limits below 50,000 have the highest observed default rate (36.07%). 
-- In comparison, customers with credit limits above 300,000 have the lowest rate (13.26%).
-- The analysis shows a decreasing default rate across higher credit-limit segments. 
-- This suggests that credit-limit segments are useful for examining differences in customer risk.
-- However, this relationship does not establish that increasing a customer's credit limit reduces default risk.
-- Other customer characteristics and repayment behaviour should also be considered.

-- BUSINESS QUESTION 7:
-- What is the default rate by most recent repayment status?

SELECT
    PAY_0 AS repayment_status,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN `default payment next month` = 1 THEN 1
        ELSE 0
    END) AS defaulted_customers,

    ROUND(
        SUM(CASE
            WHEN `default payment next month` = 1 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS default_rate_percentage

FROM credit_card_customers
GROUP BY PAY_0
ORDER BY PAY_0;

### Business Finding 7: Default Rate by Recent Repayment Status

-- The analysis shows a strong association between repayment delays and subsequent default.
-- Customers with repayment status 2 have an observed default rate of 69.14%, while status 3 has a rate of 75.78%.
-- The highest rate occurs in status 7 (77.78%), but this category contains only nine customers and should not be overinterpreted.
-- Overall, recent repayment behaviour appears to be an important indicator for understanding customer default risk.

-- BUSINESS QUESTION 8:
-- What is the average credit limit by default status?

SELECT
    `default payment next month` AS default_status,

    COUNT(*) AS total_customers,

    ROUND(AVG(LIMIT_BAL), 2) AS average_credit_limit,

    MIN(LIMIT_BAL) AS minimum_credit_limit,

    MAX(LIMIT_BAL) AS maximum_credit_limit

FROM credit_card_customers
GROUP BY `default payment next month`
ORDER BY default_status;

### Business Finding 8: Average Credit Limit by Default Status

-- Customers who did not default had an average credit limit of 178,099.73, compared with 130,109.66 among customers who defaulted.
-- This represents an average difference of approximately 47,990. The result indicates that defaulted customers had lower average credit limits in this dataset.
-- Further analysis of repayment behaviour and customer characteristics is necessary before drawing conclusions about credit risk.

-- BUSINESS QUESTION 9:
-- What is the average age by default status?

SELECT
    `default payment next month` AS default_status,

    COUNT(*) AS total_customers,

    ROUND(AVG(AGE), 2) AS average_age,

    MIN(AGE) AS minimum_age,

    MAX(AGE) AS maximum_age

FROM credit_card_customers
GROUP BY `default payment next month`
ORDER BY default_status;

### Business Finding 9: Average Age by Default Status

-- Customers who did not default had an average age of 35.42 years, compared with 35.73 years among customers who defaulted.
-- The average age difference was only 0.31 years, indicating that the average age was nearly identical between the two groups.
-- This suggests that average age alone may not be a strong indicator of credit default risk in this dataset.

-- BUSINESS QUESTION 10:
-- What is the average bill amount by default status?

SELECT
    `default payment next month` AS default_status,

    COUNT(*) AS total_customers,

    ROUND(AVG(BILL_AMT1), 2) AS average_bill_amount,

    ROUND(AVG(BILL_AMT2), 2) AS previous_month_bill_amount,

    MIN(BILL_AMT1) AS minimum_bill_amount,

    MAX(BILL_AMT1) AS maximum_bill_amount

FROM credit_card_customers
GROUP BY `default payment next month`
ORDER BY default_status;

### Business Finding 10: Average Bill Amount by Default Status
-- Customers who did not default had an average latest bill amount of 51,994.23, compared with 48,509.16 among customers who defaulted.
-- The difference was approximately 3,485.07, indicating that non-defaulted customers had a slightly higher average bill amount in this dataset.
-- This finding alone does not establish a relationship between bill amount and default risk. Further analysis of payment behaviour is required.

-- BUSINESS QUESTION 11:
-- What is the average payment amount by default status?

SELECT
    `default payment next month` AS default_status,

    COUNT(*) AS total_customers,

    ROUND(AVG(PAY_AMT1), 2) AS average_payment_amount,

    ROUND(AVG(PAY_AMT2), 2) AS previous_month_payment_amount,

    MIN(PAY_AMT1) AS minimum_payment_amount,

    MAX(PAY_AMT1) AS maximum_payment_amount

FROM credit_card_customers
GROUP BY `default payment next month`
ORDER BY default_status;

### Business Finding 11: Average Payment Amount by Default Status
-- Customers who did not default had an average payment amount of 6,307.34, compared with 3,397.04 among customers who defaulted.
-- The average payment amount among non-defaulted customers was approximately 2,910.30 higher than that of defaulted customers.
-- This indicates a difference in payment behaviour between the two groups. Further analysis of repayment delays and payment patterns can help understand credit default risk

-- BUSINESS QUESTION 12:
-- What is the average outstanding bill amount across all six months by default status?

SELECT
    `default payment next month` AS default_status,

    COUNT(*) AS total_customers,

    ROUND(AVG(
        (BILL_AMT1 + BILL_AMT2 + BILL_AMT3 +
         BILL_AMT4 + BILL_AMT5 + BILL_AMT6) / 6.0
    ), 2) AS average_six_month_bill_amount,

    MIN(BILL_AMT1) AS minimum_latest_bill,

    MAX(BILL_AMT1) AS maximum_latest_bill

FROM credit_card_customers
GROUP BY `default payment next month`
ORDER BY default_status;

### Business Finding 12: Average Six-Month Bill Amount by Default Status
-- Customers who did not default had an average six-month bill amount of 45,404.82, compared with 43,470.49 among customers who defaulted.
-- The difference was approximately 1,934.33. This indicates that the average bill amount across six months was relatively similar between the two groups.
-- Further analysis of repayment behaviour and payment patterns is necessary to understand default risk.

-- BUSINESS QUESTION 13:
-- What is the total payment amount across all six months by default status?

SELECT
    `default payment next month` AS default_status,

    COUNT(*) AS total_customers,

    ROUND(AVG(
        (PAY_AMT1 + PAY_AMT2 + PAY_AMT3 +
         PAY_AMT4 + PAY_AMT5 + PAY_AMT6) / 6.0
    ), 2) AS average_six_month_payment,

    ROUND(SUM(
        PAY_AMT1 + PAY_AMT2 + PAY_AMT3 +
        PAY_AMT4 + PAY_AMT5 + PAY_AMT6
    ), 2) AS total_six_month_payment

FROM credit_card_customers
GROUP BY `default payment next month`
ORDER BY default_status;

### Business Finding 13: Six-Month Payment Behaviour by Default Status

-- Customers who did not default had an average monthly payment of 5,828.24 across the six-month period, compared with 3,328.22 among customers who defaulted.
-- The average payment difference was approximately 2,500.02, indicating that non-defaulted customers made higher average payments.
-- This suggests that payment behaviour is an important factor to investigate when assessing credit default risk.


-- BUSINESS QUESTION 14:
-- How many customers belong to each default risk category based on PAY_0?

SELECT
    CASE
        WHEN PAY_0 <= 0 THEN 'No Payment Delay'
        WHEN PAY_0 = 1 THEN '1 Month Delay'
        WHEN PAY_0 = 2 THEN '2 Months Delay'
        WHEN PAY_0 >= 3 THEN '3+ Months Delay'
    END AS repayment_risk_category,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN `default payment next month` = 1 THEN 1
        ELSE 0
    END) AS defaulted_customers,

    ROUND(
        SUM(CASE
            WHEN `default payment next month` = 1 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS default_rate_percentage

FROM credit_card_customers
GROUP BY repayment_risk_category
ORDER BY MIN(PAY_0);

### Business Finding 14: Default Risk by Repayment Delay Category
-- Customers without payment delays had a default rate of 13.83%,
-- while customers with one-month delays had a rate of 33.95%.
-- The rate increased significantly to 69.14% for customers with two-month delays and 71.92% for those with three or more months of delays.
-- This indicates that repayment delays are strongly associated with credit default risk. Therefore,
-- repayment behaviour can be an important factor in identifying potentially high-risk customers.

-- BUSINESS QUESTION 15:
-- How does default rate vary across credit-limit risk categories?

SELECT
    CASE
        WHEN LIMIT_BAL < 50000 THEN 'Low Credit Limit'
        WHEN LIMIT_BAL < 150000 THEN 'Medium Credit Limit'
        WHEN LIMIT_BAL < 300000 THEN 'High Credit Limit'
        ELSE 'Very High Credit Limit'
    END AS credit_limit_category,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN `default payment next month` = 1 THEN 1
        ELSE 0
    END) AS defaulted_customers,

    ROUND(
        SUM(CASE
            WHEN `default payment next month` = 1 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS default_rate_percentage

FROM credit_card_customers
GROUP BY credit_limit_category
ORDER BY MIN(LIMIT_BAL);

### Business Finding 15: Default Risk by Credit-Limit Category
-- Customers with low credit limits had the highest default rate of 36.07%, compared with 13.68% among customers with very high credit limits.
-- The results show a decreasing default rate across higher credit-limit categories.
-- This indicates that credit-limit level may be useful when analysing customer default risk, alongside repayment behaviour and other customer characteristics.
