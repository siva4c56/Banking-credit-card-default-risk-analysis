USE credit_card_analysis;

-- BUSINESS QUESTION 16:
-- Which customers have a higher number of delayed payments?

SELECT
    ID,

    AGE,

    LIMIT_BAL,

    PAY_0,

    PAY_2,

    PAY_3,

    PAY_4,

    PAY_5,

    PAY_6,

    (CASE WHEN PAY_0 > 0 THEN 1 ELSE 0 END +
     CASE WHEN PAY_2 > 0 THEN 1 ELSE 0 END +
     CASE WHEN PAY_3 > 0 THEN 1 ELSE 0 END +
     CASE WHEN PAY_4 > 0 THEN 1 ELSE 0 END +
     CASE WHEN PAY_5 > 0 THEN 1 ELSE 0 END +
     CASE WHEN PAY_6 > 0 THEN 1 ELSE 0 END) AS delayed_months,

    `default payment next month` AS default_status

FROM credit_card_customers
ORDER BY delayed_months DESC
LIMIT 20;

### Business Finding 16: Customers with Repeated Payment Delays
-- The analysis identified customers who experienced repayment delays across all six recorded periods. 
-- However, some of these customers did not default in the next month.
-- This indicates that repeated repayment delays are an important risk signal, but they do not guarantee future default.

-- BUSINESS QUESTION 17:
-- What is the default rate for customers with and without repeated payment delays?

SELECT
    CASE
        WHEN
            (CASE WHEN PAY_0 > 0 THEN 1 ELSE 0 END +
             CASE WHEN PAY_2 > 0 THEN 1 ELSE 0 END +
             CASE WHEN PAY_3 > 0 THEN 1 ELSE 0 END +
             CASE WHEN PAY_4 > 0 THEN 1 ELSE 0 END +
             CASE WHEN PAY_5 > 0 THEN 1 ELSE 0 END +
             CASE WHEN PAY_6 > 0 THEN 1 ELSE 0 END) >= 3
        THEN 'Repeated Payment Delays'
        ELSE 'Low or No Repeated Delays'
    END AS payment_delay_category,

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
GROUP BY payment_delay_category;

### Business Finding 17: Default Risk Based on Repeated Payment Delays
-- Customers with repeated payment delays had a default rate of 59.99%, compared with 16.72% among customers with low or no repeated delays.
-- The difference of 43.27 percentage points indicates that repeated repayment delays are an important indicator associated with credit default risk.

-- BUSINESS QUESTION 18:
-- Which customers have the highest average repayment delay status?

WITH customer_delay AS (

    SELECT
        ID,

        AGE,

        LIMIT_BAL,

        ROUND(
            (PAY_0 + PAY_2 + PAY_3 + PAY_4 + PAY_5 + PAY_6) / 6.0,
            2
        ) AS average_delay_status,

        `default payment next month` AS default_status

    FROM credit_card_customers

)

SELECT
    ID,

    AGE,

    LIMIT_BAL,

    average_delay_status,

    default_status

FROM customer_delay
ORDER BY average_delay_status DESC
LIMIT 20;

###  Business Finding 18: Customers with Highest Average Repayment Status
-- The analysis identified customers with high average repayment status values across six recorded periods.
-- Customer ID 8655 recorded the highest average status of 6.00, while most other top-ranked customers recorded 5.50.
-- Both defaulted and non-defaulted customers appeared in this group, indicating that repayment status should be evaluated alongside other customer characteristics.

-- BUSINESS QUESTION 19:
-- Rank customers based on their credit limit.

SELECT
    ID,

    AGE,

    LIMIT_BAL,

    RANK() OVER (
        ORDER BY LIMIT_BAL DESC
    ) AS credit_limit_rank,

    `default payment next month` AS default_status

FROM credit_card_customers
ORDER BY credit_limit_rank
LIMIT 20;

### Business Finding 19: Customer Ranking by Credit Limit
-- The analysis ranked customers according to their credit limits. Customer ID 2198 had the highest credit limit of 1,000,000.
-- Customers with identical credit limits received the same rank.
-- Most of the top-ranked customers did not default, although a few defaulted customers were also present.
-- Therefore, a higher credit limit does not guarantee that a customer will avoid default.

-- BUSINESS QUESTION 20:
-- Rank customer groups based on their default rate by education level.

WITH education_risk AS (

    SELECT
        EDUCATION,

        COUNT(*) AS total_customers,

        SUM(
            CASE
                WHEN `default payment next month` = 1 THEN 1
                ELSE 0
            END
        ) AS defaulted_customers,

        ROUND(
            SUM(
                CASE
                    WHEN `default payment next month` = 1 THEN 1
                    ELSE 0
                END
            ) * 100.0 / COUNT(*),
            2
        ) AS default_rate_percentage

    FROM credit_card_customers
    GROUP BY EDUCATION

)

SELECT
    EDUCATION,

    total_customers,

    defaulted_customers,

    default_rate_percentage,

    DENSE_RANK() OVER (
        ORDER BY default_rate_percentage DESC
    ) AS default_risk_rank

FROM education_risk
ORDER BY default_risk_rank;

### Business Finding 20: Default Risk Ranking by Education Level
-- The analysis ranked education categories according to their default rates.
-- High-school customers recorded the highest default rate at 25.16%, followed by university customers at 23.73% and graduate-school customers at 19.23%.
-- This suggests differences in default rates across the major education categories. However,
-- education alone should not be used to determine credit risk, and smaller categories require cautious interpretation.

