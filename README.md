# 🏦 Bank Marketing Campaign Analysis Using SQL

## 📌 Project Overview

This project focuses on analysing banking customer data using **MySQL** to identify customer behaviour, financial patterns, customer segments, and marketing campaign subscription trends.

The primary objective is to solve real-world business requirements using SQL queries and transform raw customer data into meaningful business insights.

This project follows a client-based approach, where business requirements are translated into SQL queries and analytical solutions.

## 🎯 Business Objectives

- Understand customer demographics and financial behaviour.
- Analyse customer distribution across different job categories.
- Identify high-value customers based on account balances.
- Segment customers based on age, balance, education, and loan status.
- Analyse term deposit subscription patterns.
- Identify customer categories with higher subscription counts.
- Evaluate marketing campaign performance.
- Practise SQL querying, data aggregation, and advanced analytical techniques.

## 📂 Dataset Information

**Dataset Name:** Bank Marketing Dataset

**Table Name:** `bank_market`

**Total Records:** 45,211

**Total Columns:** 18

### Dataset Columns

| Column Name | Description |
|---|---|
| Cust_num | Unique customer identification number |
| age | Age of the customer |
| job | Customer's occupation |
| marital | Marital status |
| education | Education qualification |
| default | Credit default status |
| balance | Average yearly account balance |
| housing | Housing loan status |
| loan | Personal loan status |
| contact | Communication contact type |
| day | Last contact day of the month |
| month | Last contact month |
| duration | Last contact duration in seconds |
| campaign | Number of contacts during the current campaign |
| pdays | Days since the customer was previously contacted |
| previous | Number of contacts before the current campaign |
| poutcome | Outcome of the previous campaign |
| y | Term deposit subscription status (yes/no) |

## 🛠️ Technologies Used

- **MySQL** – Database management and querying.
- **SQL** – Data extraction, transformation, aggregation, and analysis.
- **GitHub** – Project documentation and version control.

## 📊 Dataset Overview

Initial dataset exploration identified:

- Total customers: 45,211
- Subscribed customers: 5,289
- Non-subscribed customers: 39,922
- Duplicate records: 0
- Missing values: 0

## 📚 SQL Concepts Implemented

This project covers four levels of SQL business analytics.

### Level 1 – SQL Fundamentals

- SELECT and FROM
- WHERE
- DISTINCT
- AND, OR, NOT
- IN and BETWEEN
- ORDER BY
- LIMIT
- Comparison operators

### Level 2 – Aggregate Functions and Grouping

- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()
- GROUP BY
- HAVING
- Aggregate filtering
- Sorting aggregated results

### Level 3 – Customer Segmentation and Business Analysis

- CASE WHEN
- Conditional filtering
- Customer age segmentation
- Account balance categorisation
- Loan-based customer segmentation
- Subscription rate analysis
- Multi-column grouping
- Conditional aggregation

### Level 4 – Subqueries and Nested Analysis

- Single-row subqueries
- Multi-row subqueries
- Nested subqueries
- Correlated subqueries
- Subqueries with WHERE
- Subqueries with HAVING
- Derived tables
- Comparing individual customers against group averages

## 💼 Business Requirements Solved

A total of **55 business requirements** have been covered across the first four levels.

Some key business questions addressed include:

1. What is the total number of customers in the bank?
2. Which job categories have the highest customer count?
3. Which customers have the highest account balances?
4. What is the average account balance across different occupations?
5. Which age groups have higher subscription counts?
6. Which customer segments have higher subscription rates?
7. Which job categories have subscription counts above the overall average?
8. Who are the customers with balances among the top five distinct balances?
9. Which customers have subscribed and have balances above the average balance of subscribers?
10. Which month recorded the highest number of subscriptions?

## 📁 Project Structure

```text
bank-marketing-sql-analysis/
│
├── data/
│   └── bank_market.csv
│
├── sql/
│   ├── 01_beginner_queries.sql
│   ├── 02_aggregate_functions.sql
│   ├── 03_customer_segmentation.sql
│   └── 04_subqueries.sql
│
├── docs/
│   └── business_requirements.md
│
├── README.md
└── LICENSE
```

## 🚀 How to Run This Project

1. Clone or download this GitHub repository.
2. Open MySQL Workbench.
3. Create a database for the project.
4. Import the `bank_market.csv` dataset into MySQL.
5. Create the table using the appropriate column names and data types.
6. Execute the SQL scripts available in the `sql` folder.
7. Review the query outputs and analyse the results.

## 📈 Learning Outcomes

Through this project, I have gained practical experience in:

- Translating business requirements into SQL queries.
- Analysing structured banking customer data.
- Performing data aggregation and segmentation.
- Writing nested and correlated subqueries.
- Solving real-world business problems using SQL.
- Developing analytical and logical problem-solving skills.

## 🔮 Future Enhancements

I plan to extend this project by implementing:

- Level 5: Common Table Expressions (CTEs) and Window Functions.
- Level 6: Advanced Marketing Campaign Performance Analysis.
- Level 7: SQL Query Optimisation, Indexing and Performance Analysis.
- Level 8: Final Business Intelligence and Management Reporting.
- Power BI Dashboard for interactive campaign performance visualisation.

## 👨‍💻 Author

**Varun Krishna Gopu**

B.Tech – Computer Science and Data Science

**Areas of Interest:** Data Analytics | Data Science | SQL | Power BI | Business Intelligence

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback!

**This project is part of my continuous journey towards becoming a skilled Data Analyst.**
