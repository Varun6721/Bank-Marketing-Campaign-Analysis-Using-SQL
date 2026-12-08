-- LEVEL 1: BEGINNER - BR-01 to BR-15
USE bank_marketing_analytics;

-- BR-01: Display all customer records.
SELECT * FROM bank_market;

-- BR-02: Display selected customer details.
SELECT Cust_num, age, job, balance, y FROM bank_market;

-- BR-03: Customers aged above 40.
SELECT * FROM bank_market WHERE age > 40;

-- BR-04: Customers working in management.
SELECT * FROM bank_market WHERE job = 'management';

-- BR-05: Customers with balance greater than 5,000.
SELECT * FROM bank_market WHERE balance > 5000;

-- BR-06: Customers with a housing loan.
SELECT * FROM bank_market WHERE housing = 'yes';

-- BR-07: Customers with both housing and personal loans.
SELECT * FROM bank_market WHERE housing = 'yes' AND loan = 'yes';

-- BR-08: Customers with either a housing loan or a personal loan.
SELECT * FROM bank_market WHERE housing = 'yes' OR loan = 'yes';

-- BR-09: Customers aged between 25 and 45, inclusive.
SELECT * FROM bank_market WHERE age BETWEEN 25 AND 45;

-- BR-10: Customers in selected occupations.
SELECT * FROM bank_market WHERE job IN ('management', 'technician', 'admin.');

-- BR-11: Customers whose education is recorded as unknown.
SELECT * FROM bank_market WHERE education = 'unknown';

-- BR-12: Unique job categories.
SELECT DISTINCT job FROM bank_market ORDER BY job;

-- BR-13: Customers ordered by balance, highest first.
SELECT * FROM bank_market ORDER BY balance DESC;

-- BR-14: Top 10 customers by balance.
SELECT * FROM bank_market ORDER BY balance DESC LIMIT 10;

-- BR-15: Customers aged above 30 who subscribed.
SELECT * FROM bank_market WHERE age > 30 AND y = 'yes';


-- LEVEL 2: INTERMEDIATE - BR-16 to BR-30
-- BR-16: Total customers.
SELECT COUNT(*) AS total_customers FROM bank_market;

-- BR-17: Average customer age.
SELECT AVG(age) AS average_age FROM bank_market;

-- BR-18: Highest and lowest balances.
SELECT MAX(balance) AS highest_balance, MIN(balance) AS lowest_balance
FROM bank_market;

-- BR-19: Total customer balance.
SELECT SUM(balance) AS total_balance FROM bank_market;

-- BR-20: Customer count by job.
SELECT job, COUNT(*) AS total_customers
FROM bank_market GROUP BY job ORDER BY total_customers DESC;

-- BR-21: Average balance by job.
SELECT job, AVG(balance) AS average_balance
FROM bank_market GROUP BY job ORDER BY average_balance DESC;

-- BR-22: Customer count by marital status.
SELECT marital, COUNT(*) AS total_customers
FROM bank_market GROUP BY marital;

-- BR-23: Average balance by education.
SELECT education, AVG(balance) AS average_balance
FROM bank_market GROUP BY education ORDER BY average_balance DESC;

-- BR-24: Customer count by subscription outcome.
SELECT y, COUNT(*) AS customer_count
FROM bank_market GROUP BY y;

-- BR-25: Jobs with more than 2,000 customers.
SELECT job, COUNT(*) AS total_customers
FROM bank_market GROUP BY job HAVING COUNT(*) > 2000;

-- BR-26: Jobs with average balance above 1,000.
SELECT job, AVG(balance) AS average_balance
FROM bank_market GROUP BY job HAVING AVG(balance) > 1000;

-- BR-27: Top five jobs by average balance.
SELECT job, AVG(balance) AS average_balance
FROM bank_market GROUP BY job ORDER BY average_balance DESC LIMIT 5;

-- BR-28: Customer contacts by campaign month (all outcomes).
SELECT `month`, COUNT(*) AS contacted_customers
FROM bank_market GROUP BY `month`;

-- BR-29: Average number of current-campaign contacts by job.
SELECT job, AVG(campaign) AS average_campaign_contacts
FROM bank_market GROUP BY job ORDER BY average_campaign_contacts DESC;

-- BR-30: Subscribers by campaign month.
SELECT `month`, COUNT(*) AS subscribers
FROM bank_market WHERE y = 'yes' GROUP BY `month`
ORDER BY subscribers DESC;
