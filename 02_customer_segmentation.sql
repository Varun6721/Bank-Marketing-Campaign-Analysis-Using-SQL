-- LEVEL 3: CUSTOMER SEGMENTATION - BR-31 to BR-45
USE bank_marketing_analytics;

-- BR-31: Segment customers by age.
SELECT Cust_num, age,
       CASE WHEN age BETWEEN 18 AND 30 THEN 'Young (18-30)'
            WHEN age BETWEEN 31 AND 50 THEN 'Middle-aged (31-50)'
            WHEN age > 50 THEN 'Senior (above 50)'
            ELSE 'Under 18' END AS age_group
FROM bank_market;

-- BR-32: Segment customers by account balance.
SELECT Cust_num, balance,
       CASE WHEN balance < 1000 THEN 'Low'
            WHEN balance <= 5000 THEN 'Medium'
            ELSE 'High' END AS balance_segment
FROM bank_market;

-- BR-33: Customers with negative balances.
SELECT Cust_num, age, job, balance FROM bank_market WHERE balance < 0;

-- BR-34: Customers with any loan.
SELECT Cust_num, housing, loan,
       CASE WHEN housing = 'yes' OR loan = 'yes' THEN 'Has a loan'
            ELSE 'No loan recorded' END AS loan_status
FROM bank_market;

-- BR-35: Customers with both housing and personal loans.
SELECT Cust_num, age, job, housing, loan
FROM bank_market WHERE housing = 'yes' AND loan = 'yes';

-- BR-36: Subscriber count by age group.
SELECT age_group, COUNT(*) AS subscribers
FROM (
    SELECT CASE WHEN age BETWEEN 18 AND 30 THEN 'Young (18-30)'
                WHEN age BETWEEN 31 AND 50 THEN 'Middle-aged (31-50)'
                WHEN age > 50 THEN 'Senior (above 50)'
                ELSE 'Under 18' END AS age_group
    FROM bank_market WHERE y = 'yes'
) AS segmented_subscribers
GROUP BY age_group;

-- BR-37: Subscription rate by job category.
SELECT job,
       COUNT(*) AS total_customers,
       SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
       ROUND(100.0 * SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS subscription_rate_pct
FROM bank_market GROUP BY job ORDER BY subscription_rate_pct DESC;

-- BR-38: Marital category with average balance (highest first).
SELECT marital, AVG(balance) AS average_balance
FROM bank_market GROUP BY marital ORDER BY average_balance DESC;

-- BR-39: Customers contacted more than three times in the current campaign.
SELECT Cust_num, job, campaign FROM bank_market WHERE campaign > 3;

-- BR-40: Segment customers by current-campaign contact frequency.
SELECT Cust_num, campaign,
       CASE WHEN campaign BETWEEN 1 AND 2 THEN 'Low (1-2)'
            WHEN campaign BETWEEN 3 AND 5 THEN 'Medium (3-5)'
            ELSE 'High (above 5)' END AS contact_frequency_segment
FROM bank_market;

-- BR-41: Customers with a known previous campaign outcome.
SELECT Cust_num, poutcome, previous, pdays
FROM bank_market WHERE poutcome <> 'unknown';

-- BR-42: Subscription rates for customers with/without housing loans.
SELECT housing, COUNT(*) AS total_customers,
       SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
       ROUND(100.0 * SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS subscription_rate_pct
FROM bank_market GROUP BY housing;

-- BR-43: Subscription rate among customers with personal loans.
SELECT loan, COUNT(*) AS total_customers,
       SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
       ROUND(100.0 * SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS subscription_rate_pct
FROM bank_market WHERE loan = 'yes' GROUP BY loan;

-- BR-44: Subscription distribution by education and marital status.
SELECT education, marital, y, COUNT(*) AS customer_count
FROM bank_market GROUP BY education, marital, y
ORDER BY education, marital, y;

-- BR-45: High-balance customers who subscribed.
SELECT Cust_num, age, job, balance, y
FROM bank_market WHERE balance > 5000 AND y = 'yes';
