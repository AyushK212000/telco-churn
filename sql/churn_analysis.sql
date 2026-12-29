use teleco_churn;
-- SELECT * from customers;

-- 1a) Show 1st 10 rows of customers
-- SELECT * FROM customers LIMIT 10;

-- 1b) Check every customer is unique
-- SELECT COUNT(*) AS total_rows, COUNT(DISTINCT customerID) AS unique_customers FROM customers;

-- 1c) List the different values in Contract, with how many customers have each
-- SELECT Contract, COUNT(*) from customers
-- GROUP BY Contract;


-- 2) What is the overall churn rate?
/* SELECT COUNT(*) AS total_customers,
SUM(Churn = 'Yes') AS churned,
ROUND(SUM(Churn = 'Yes') / COUNT(*) * 100, 1) AS churned_rate_pct 
FROM customers;
*/

-- 3) Churn rate by contract type
/*
SELECT Contract, COUNT(*) AS total_customers,
SUM(Churn = 'Yes') AS churned,
ROUND(SUM(Churn = 'Yes') / COUNT(*) * 100, 1) AS churned_rate_pct 
FROM customers
GROUP BY Contract
ORDER BY churned_rate_pct DESC;
*/

-- 4) Churn rate by payment method
/*
SELECT PaymentMethod, COUNT(*) AS total_customers,
SUM(Churn = 'Yes') AS churned,
ROUND(SUM(Churn = 'Yes') / COUNT(*) * 100, 1) AS churned_rate_pct 
FROM customers
GROUP BY PaymentMethod
ORDER BY churned_rate_pct DESC;
*/
-- Finding: electronic check customers churn at 45.3%, about 3x the rate of
-- automatic payers (bank transfer 16.7%, credit card 15.2%).

-- 5) Churn by contract and internet service
/*
SELECT Contract, InternetService, COUNT(*) AS total_customers,
SUM(Churn = 'Yes') AS churned,
ROUND(SUM(Churn = 'Yes') / COUNT(*) * 100, 1) AS churned_rate_pct 
FROM customers
GROUP BY Contract, InternetService
ORDER BY churned_rate_pct DESC; 
*/
-- Finding: month-to-month fibre customers churn at 54.6% and make up 62% of all
-- churners (1,162 of 1,869) despite being 30% of customers. Fibre churns more than
-- DSL within every contract type.

-- 6) Churn by tenure group
/*
SELECT 
CASE 
    WHEN tenure <= 12 THEN '0-12 Months'
    WHEN tenure <= 24 THEN '13-24 Months'
    WHEN tenure <= 36 THEN '25-36 Months'
    WHEN tenure <= 48 THEN '37-48 Months'
    WHEN tenure <= 60 THEN '49-60 Months'
    WHEN tenure <= 72 THEN '61-72 Months'
    END AS tenure_group,
SUM(Churn = 'Yes') AS churned,
ROUND(SUM(Churn = 'Yes') / COUNT(*) * 100, 1) AS churned_rate_pct 
FROM customers
GROUP BY tenure_group
ORDER BY tenure_group ;
*/
-- Finding: churn is highest in the first year. 47.4% of customers with 0-12 months'
-- tenure churn, falling steadily to 6.6% after 5 years (60-72 months).
-- 1,037 of 1,869 churners (55%) leave within their first 12 months.
-- Retention efforts should focus on new customers (onboarding, early check-ins,
-- moving them onto longer contracts before the first year ends).


-- 7) Comparing monthly charges of churned vs retained customers
/*
select Churn, Count(*) as customers,
ROUND(AVG(MonthlyCharges),2) AS avg_monthly_charges,
ROUND(AVG(tenure),1) AS avg_tenure
from customers
GROUP BY Churn;
*/
-- Finding: churned customers paid $74.44/month on average vs $61.27 for retained
-- customers ($13.17, ~21% more). Higher monthly bills are linked to higher churn,
-- consistent with fibre (the most expensive service) having the highest churn.
-- Churned customers also had much shorter average tenure (18.0 vs 37.6 months).

-- 8) monthly revenue lost to churn
/*
SELECT ROUND(SUM(MonthlyCharges),2) as total_monthly_charges,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END) , 2) AS revenue_lost,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END) / SUM(MonthlyCharges)  * 100, 2) AS pct_revenue_lost
FROM customers;
*/
-- Finding: churned customers accounted for $139,130.85 of $456,116.60 in monthly
-- revenue (30.5%). This is higher than their 26.5% share of customers, because
-- churners paid more per month on average ($74.44 vs $61.27).

-- 9) What share of all churners comes from each contract type?
/*
SELECT Contract, 
COUNT(*) AS total_customers,
ROUND(SUM(Churn = 'Yes') / COUNT(*) * 100 ,2) as pct_churned,
ROUND(SUM(Churn = 'Yes') / SUM(SUM(Churn = 'Yes')) OVER() * 100 , 2) as share_of_pct_churned
FROM customers
GROUP BY Contract
ORDER BY share_of_pct_churned DESC ;
*/
-- Finding: month-to-month customers make up 55% of all customers (3,875 of 7,043)
-- but 88.6% of all churners, with a churn rate of 42.7%. One-year contracts churn
-- at 11.3% (8.9% of churners) and two-year at 2.8% (2.6% of churners).
-- Moving customers onto longer contracts is the biggest retention lever.