-- LEVEL 4: SUBQUERIES - BR-46 to BR-55
USE bank_marketing_analytics;

-- BR-46: Customers with balance above the overall customer average.
SELECT Cust_num, age, job, balance
FROM bank_market
WHERE balance > (SELECT AVG(balance) FROM bank_market);

-- BR-47: Customers whose balance is above their own job category's average.
SELECT b.Cust_num, b.job, b.balance
FROM bank_market AS b
WHERE b.balance > (
    SELECT AVG(x.balance)
    FROM bank_market AS x
    WHERE x.job = b.job
);

-- BR-48: Job category/categories with the highest average balance.
SELECT job, AVG(balance) AS average_balance
FROM bank_market
GROUP BY job
HAVING AVG(balance) = (
    SELECT MAX(job_average)
    FROM (
        SELECT AVG(balance) AS job_average
        FROM bank_market GROUP BY job
    ) AS job_averages
);

-- BR-49: All customers whose balance is among the five highest DISTINCT balance values.
SELECT Cust_num, age, job, balance
FROM bank_market
WHERE balance IN (
    SELECT DISTINCT balance
    FROM bank_market
    ORDER BY balance DESC
    LIMIT 5
)
ORDER BY balance DESC, Cust_num;

-- BR-50: Subscribers whose balance is above the average balance of subscribers.
SELECT Cust_num, age, job, balance, y
FROM bank_market
WHERE y = 'yes'
  AND balance > (
      SELECT AVG(balance)
      FROM bank_market
      WHERE y = 'yes'
  );

-- BR-51: Customers never contacted in a previous campaign.
-- In this dataset, previous = 0 indicates no previous contacts.
SELECT Cust_num, age, job, previous, poutcome
FROM bank_market
WHERE previous = 0;

-- BR-52: Jobs whose subscriber count exceeds the average subscriber count per job.
SELECT job, COUNT(*) AS subscriber_count
FROM bank_market
WHERE y = 'yes'
GROUP BY job
HAVING COUNT(*) > (
    SELECT AVG(job_subscriber_count)
    FROM (
        SELECT COUNT(*) AS job_subscriber_count
        FROM bank_market
        WHERE y = 'yes'
        GROUP BY job
    ) AS per_job_counts
)
ORDER BY subscriber_count DESC;

-- BR-53: Customers whose balance is above the average for their marital category.
SELECT b.Cust_num, b.marital, b.balance
FROM bank_market AS b
WHERE b.balance > (
    SELECT AVG(x.balance)
    FROM bank_market AS x
    WHERE x.marital = b.marital
);

-- BR-54: Month(s) with the highest number of subscriptions (returns ties).
SELECT `month`, COUNT(*) AS subscribers
FROM bank_market
WHERE y = 'yes'
GROUP BY `month`
HAVING COUNT(*) = (
    SELECT MAX(monthly_subscribers)
    FROM (
        SELECT COUNT(*) AS monthly_subscribers
        FROM bank_market
        WHERE y = 'yes'
        GROUP BY `month`
    ) AS monthly_counts
)
;

-- BR-55: Customers contacted more times than the overall average campaign frequency.
SELECT Cust_num, age, job, campaign
FROM bank_market
WHERE campaign > (SELECT AVG(campaign) FROM bank_market)
ORDER BY campaign DESC;
