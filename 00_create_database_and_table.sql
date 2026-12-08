-- Project: Bank Marketing Campaign Analysis
-- Database: MySQL 8.0+

CREATE DATABASE IF NOT EXISTS bank_marketing_analytics;
USE bank_marketing_analytics;

DROP TABLE IF EXISTS bank_market;

CREATE TABLE bank_market (
    Cust_num INT NOT NULL,
    age INT NOT NULL,
    job VARCHAR(30) NOT NULL,
    marital VARCHAR(15) NOT NULL,
    education VARCHAR(20) NOT NULL,
    `default` VARCHAR(5) NOT NULL,
    balance INT NOT NULL,
    housing VARCHAR(5) NOT NULL,
    loan VARCHAR(5) NOT NULL,
    contact VARCHAR(15) NOT NULL,
    `day` TINYINT NOT NULL,
    `month` VARCHAR(3) NOT NULL,
    duration INT NOT NULL,
    campaign INT NOT NULL,
    pdays INT NOT NULL,
    previous INT NOT NULL,
    poutcome VARCHAR(15) NOT NULL,
    y VARCHAR(3) NOT NULL,
    PRIMARY KEY (Cust_num),
    CONSTRAINT chk_age CHECK (age >= 0),
    CONSTRAINT chk_subscription CHECK (y IN ('yes', 'no'))
);

-- Import data/bank_market.csv into this table using MySQL Workbench:
-- 1. Right-click the table > Table Data Import Wizard.
-- 2. Select data/bank_market.csv.
-- 3. Confirm that the first row contains column names.
-- 4. Map columns in the same order as the CREATE TABLE statement.
-- 5. Finish the import, then run the validation queries below.

SELECT COUNT(*) AS total_rows FROM bank_market;
SELECT COUNT(DISTINCT Cust_num) AS unique_customers FROM bank_market;
SELECT y, COUNT(*) AS customer_count
FROM bank_market
GROUP BY y;
