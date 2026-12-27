# Banking & Credit Card Default Risk Analysis

## 1. Project Overview

This project analyses credit card customer data to identify patterns associated with payment defaults and understand customer repayment behaviour.

The objective is to explore customer demographics, credit limits, repayment status, billing amounts and payment amounts to identify potential indicators of credit risk.

The project uses SQL for business analysis, Python for exploratory data analysis (EDA), and Tableau for interactive data visualization.

## 2. Business Problem

Credit card defaults create financial risks for banks and financial institutions.

Understanding customer repayment behaviour and identifying patterns associated with default can help financial institutions improve their credit risk monitoring and customer management strategies.

This project addresses the following business questions:

- What percentage of customers default on their credit card payments?
- Which customer groups show higher default rates?
- How does credit limit relate to default behaviour?
- Does repayment status indicate increased default risk?
- How do payment amounts differ between defaulting and non-defaulting customers?

## 3. Project Objectives

- Understand and validate the dataset.
- Perform data cleaning and quality checks.
- Analyse customer default patterns using SQL.
- Conduct exploratory data analysis using Python.
- Build an interactive Tableau dashboard.
- Identify important business insights and provide recommendations.

## 4. Dataset Information

**Dataset:** Default of Credit Card Clients

**Source:** UCI Machine Learning Repository

Dataset link: https://archive.ics.uci.edu/dataset/350/default+of+credit+card+clients

Dataset details:

- Total records: 30,000 customers
- Total columns: 25
- Target variable: `default payment next month`
- Default status:
  - 0 = No default
  - 1 = Default

The dataset contains customer demographics, credit limits, repayment status, bill amounts and payment amounts.

## 5. Tools and Technologies

| Tool | Purpose |
|------|---------|
| Python | Data cleaning and exploratory analysis |
| Pandas | Data manipulation |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| MySQL | Business analysis and SQL queries |
| Tableau | Dashboard development |
| Jupyter Notebook | Python analysis |
| GitHub | Project documentation and portfolio |

## 6. Project Workflow

### Day 1 – Data Understanding and Cleaning

- Imported the original Excel dataset.
- Inspected dataset structure and column names.
- Checked data types and missing values.
- Checked duplicate records.
- Validated customer IDs.
- Examined categorical distributions.
- Investigated negative bill amounts.

**Result:**
- 30,000 records and 25 columns.
- No missing values.
- No duplicate rows.
- Customer IDs were unique.
- No unnecessary records were removed.

Negative bill amounts were retained because they are not automatically data errors.

### Day 2 – SQL Business Analysis

Used MySQL to perform business analysis.

SQL concepts applied:

- SELECT and WHERE
- GROUP BY and HAVING
- Aggregate functions
- CASE statements
- Joins
- Subqueries
- Common Table Expressions (CTEs)
- Window functions
- DENSE_RANK and ROW_NUMBER

Completed 20 business analysis questions.

### Day 3 – Python Exploratory Data Analysis

Used Python libraries to explore customer default patterns.

Analysis included:

- Customer default distribution
- Default rate by gender
- Default rate by age group
- Default rate by education
- Default rate by marital status
- Default rate by credit limit
- Repayment status analysis
- Average bill and payment comparisons
- Correlation analysis

### Day 4 – Tableau Dashboard

Created 12 worksheets and assembled them into a dashboard.

Dashboard sections:

**Customer Risk Overview**
- Total Customers
- Defaulted Customers
- Default Rate
- Average Credit Limit

**Customer Demographics**
- Default Rate by Gender
- Default Rate by Age Group
- Default Rate by Education
- Default Rate by Marital Status

**Credit and Repayment Behaviour**
- Default Rate by Credit Limit
- Default Rate by Repayment Status
- Average Payment by Default Status
- Average Bill by Default Status

### Day 5 – Documentation and Portfolio Preparation

- Documented project objectives and findings.
- Prepared business recommendations.
- Organised project files.
- Prepared the project for GitHub publication.

## 7. Key Business Findings

### Overall Default Distribution

| Customer Category | Customers | Percentage |
|-------------------|----------:|-----------:|
| No Default        | 23,364    |     77.88% |
| Default           | 6,636     |     22.12% |
| Total             |    30,000 |       100% |

The overall customer default rate was 22.12%.

### Default Rate by Gender

| Gender Code | Default Rate |
|-------------|-------------:|
| 1           |       24.17% |
| 2           |       20.78% |

Gender code 1 showed a higher default rate than gender code 2.

### Default Rate by Age Group

| Age Group | Default Rate |
|-----------|-------------:|
| 21–30     |       22.44% |
| 31–40     |       20.43% |
| 41–50     |       23.30% |
| 51–60     |       25.24% |
| Above 60  |       26.84% |

The older age groups generally showed higher default rates. The above-60 category had a relatively small customer count.

### Default Rate by Education

| Education Code | Default Rate |
|----------------|-------------:|
| 1              |       19.23% |
| 2              |       23.73% |
| 3              |       25.16% |

Education codes 2 and 3 showed higher default rates than code 1.

### Default Rate by Credit Limit

| Credit Limit Range | Default Rate |
|--------------------|-------------:|
| Below ₹50,000      | 36.07%       |
| ₹50,000–₹150,000   | 24.44%       |
| ₹150,000–₹300,000  | 16.84%       |
| Above ₹300,000     | 13.26%       |

Customers with lower credit limits showed higher default rates in the SQL segmentation analysis.

### Repayment Status Analysis

Customers with higher positive repayment-status codes generally showed higher default rates.

For example:
- PAY_0 = 0: 12.81%
- PAY_0 = 1: 33.95%
- PAY_0 = 2: 69.14%
- PAY_0 = 3: 75.78%

### Average Payment Comparison

| Customer Category | Average Payment |
|-------------------|----------------:|
| No Default        | 6,307.34        |
| Default           | 3,397.04        |

Customers who defaulted made substantially lower average payments than customers who did not default.

### Average Bill Amount Comparison

| Customer Category | Average Bill Amount |
|-------------------|--------------------:|
| No Default        | 51,994.23           |
| Default           | 48,509.16           |

The average bill amount was slightly lower among customers who defaulted.

## 8. Business Recommendations

Based on the analysis:

1. **Monitor repayment behaviour:** Customers with repeated positive repayment-status codes should receive closer monitoring.

2. **Improve early risk identification:** Financial institutions can investigate repayment patterns to identify potentially high-risk accounts.

3. **Monitor lower credit-limit segments:** Customers in lower credit-limit groups showed higher observed default rates.

4. **Encourage timely payments:** Payment reminders and customer communication may help improve repayment behaviour.

5. **Use multiple indicators:** Credit limits, repayment status and payment behaviour should be considered together rather than relying on a single variable.

These recommendations are exploratory and should be validated using additional data before implementation.

## 9. Project Folder Structure

```text
Banking & Credit Card Default Risk Analysis/
│
├── Data/
│   ├── Raw_Data/
│   │   └── default of credit card clients.xls
│   └── Processed_Data/
│       └── cleaned_credit_card_data.csv
│
├── SQL_Analysis/
│   ├── 01_Data_Validation.sql
│   ├── 02_Business_Analysis.sql
│   └── 03_Advanced_SQL_Analysis.sql
│
├── Notebooks/
│   ├── 01_Data_Validation_and_Cleaning.ipynb
│   └── 02_Python_EDA.ipynb
│
├── Tableau_Dashboard/
│   └── Banking_Credit_Card_Default_Risk_Analysis.twbx
│
└── README.md
```

## 10. Limitations

- The analysis identifies associations, not causal relationships.
- The dataset represents a particular historical customer population.
- Some categorical codes require reference documentation for interpretation.
- Some categories have relatively small customer counts.
- The analysis is exploratory and is not a production credit-scoring model.

## 11. Conclusion

This project demonstrates an end-to-end data analysis workflow using SQL, Python and Tableau.

Through data validation, business analysis, exploratory data analysis and dashboard development, the project identifies patterns associated with credit card default behaviour.

The findings provide useful insights into repayment behaviour, customer segments and credit risk indicators.

**Skills demonstrated:** SQL | Python | Pandas | NumPy | Data Cleaning | EDA | MySQL | Tableau | Business Analysis | Data Visualization