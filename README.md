<img width="1956" height="1006" alt="image" src="https://github.com/user-attachments/assets/31d5241c-f860-4636-9836-f67a67c3669b" />

# Bank Marketing Campaign Analysis | SQL Portfolio Project

## Project overview

This project analyses a bank marketing dataset using **MySQL 8.0+**. The goal is to explore customer demographics and financial profiles, segment customers, and evaluate term-deposit subscription patterns to support marketing decisions.

This repository currently documents the work completed through **Levels 1–4** of the project: SQL fundamentals, aggregation, customer segmentation, and subqueries.

## Business problem

The bank wants to understand:

- Who its customers are and how they are distributed across demographic groups.
- How customer balances and loan status vary by customer segment.
- Which job, age, education, and marital groups show stronger subscription outcomes.
- How campaign contact history relates to subscription behaviour.
- Which customers or segments stand above relevant averages.

## Dataset

- File: `data/bank_market.csv`
- Rows: 45,211
- Columns: 18
- Subscription outcome: `y` (`yes` / `no`)
- Subscribers: 5,289
- Non-subscribers: 39,922
- Overall subscription rate: **11.70%**
- Duplicate full rows detected: 0
- Missing values detected: 0

See [`docs/data_dictionary.md`](docs/data_dictionary.md) for column definitions and data notes. The value `unknown` is used as a category in some fields; it should not automatically be treated as SQL `NULL`.

## Tools and SQL concepts

**Tools:** MySQL 8.0+, MySQL Workbench, Git, GitHub.

**SQL concepts covered:**

- `SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`, `LIMIT`
- Comparison operators, `AND`, `OR`, `BETWEEN`, `IN`
- Aggregate functions: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
- `GROUP BY` and `HAVING`
- `CASE WHEN` for customer segmentation
- Conditional aggregation for subscription rates
- Scalar, nested, and correlated subqueries

## Repository structure

```text
bank-marketing-sql-project/
├── data/
│   └── bank_market.csv
├── docs/
│   └── data_dictionary.md
├── sql/
│   ├── 00_create_database_and_table.sql
│   ├── 01_beginner_and_aggregation.sql
│   ├── 02_customer_segmentation.sql
│   └── 03_subqueries.sql
├── .gitignore
└── README.md
```

## How to run the project

1. Install MySQL 8.0 or later and open MySQL Workbench.
2. Run `sql/00_create_database_and_table.sql` to create the database and table.
3. Import `data/bank_market.csv` into `bank_marketing_analytics.bank_market` using MySQL Workbench's **Table Data Import Wizard**. Ensure the first row is treated as headers and the columns are mapped in their original order.
4. Run the validation queries at the bottom of the setup script. Confirm that the table contains 45,211 records and that `Cust_num` is unique.
5. Execute the SQL files in numerical order.

> If you use a different MySQL import method, adjust the file path and local-infile permissions for your own environment. Do not commit database passwords or credentials.

## Business requirements completed

| Level | Focus | Requirement IDs |
|---|---|---|
| 1 | SQL fundamentals and filtering | BR-01 to BR-15 |
| 2 | Aggregations and grouped analysis | BR-16 to BR-30 |
| 3 | Customer segmentation and conditional analysis | BR-31 to BR-45 |
| 4 | Subqueries and comparative analysis | BR-46 to BR-55 |

The SQL files contain a reproducible reference solution set for these requirements. Review each query against the business definition and adapt it if your own interpretation or database environment differs.

## Initial observations

- The dataset contains 45,211 customer records.
- 5,289 customers subscribed, representing approximately 11.70% of the dataset.
- 39,922 customers did not subscribe.
- No duplicate full rows or missing values were detected in the supplied CSV.

These are descriptive observations, not evidence that any customer attribute causes subscription. Campaign duration is recorded after contact and should not be treated as a pre-contact targeting variable.

## Future improvements

The next project phase can add:

- Level 5: CTEs and window functions.
- Level 6: Campaign performance deep dive.
- Level 7: Indexing, `EXPLAIN`, transactions, and query optimisation.
- Level 8: Final management report and recommendations.
- A Power BI dashboard based on validated SQL views or query outputs.

## Important data-use note

Before making this repository public, verify that you have permission to redistribute the exact CSV file and include any attribution or licence required by its original source. If redistribution is not permitted, remove `data/bank_market.csv` from the repository and add instructions explaining where authorised users can obtain it.

## Author

**Varun Krishna Gopu**  
SQL | Data Analytics | MySQL | Business Analysis
