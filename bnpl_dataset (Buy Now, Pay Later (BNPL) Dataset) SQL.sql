/*
1 Which age group generates the highest BNPL transaction volume?

2 What is the average credit score by age group?

3 Do younger customers default more frequently than older customers?

4 What percentage of transactions come from customers earning below $40,000?

5 Is there a difference in repayment behavior between genders?

6 How does repayment status vary across credit score bands?

7 What is the average purchase amount by repayment status?

8 Which income group shows the highest late payment rate?

9 Do customers with high credit scores (>700) ever default?

10 What is the combined impact of low income and low credit score?

11 Which purchase category has the highest late payment rate?

12 What is the average purchase amount by category?

13 Are high-value purchases (>1500) more likely to result in late payment?

14 Which category contributes the highest defaulted amount?

15 Do BNPL users make larger purchases in certain categories?

16 Which BNPL provider has the highest transaction volume?

17 Which BNPL provider has the highest late payment rate?

18 What is the average purchase amount per BNPL provider?

19 Do certain providers attract lower-credit customers?

20 Which provider contributes the highest total default loss?

*/



SELECT * FROM bnpl_data.bnpl_data;

# 1 Which age group generates the highest BNPL transaction volume?
select
case when Customer_Age>=18 and Customer_Age<=27 then "18-27"
when Customer_Age>=28 and Customer_Age<=37 then "28-37"
when Customer_Age>=38 and Customer_Age <=47 then "38-47"
when Customer_Age>=48 and Customer_Age<=57 then "48-57"
else "58+" end as age_group,
count(*) as transaction_volume
from bnpl_data.bnpl_data
group by age_group
order by transaction_volume desc ;


# 2 What is the average credit score by age group?
SELECT
CASE 
WHEN Customer_Age BETWEEN 18 AND 27 THEN '18-27'
WHEN Customer_Age BETWEEN 28 AND 37 THEN '28-37'
WHEN Customer_Age BETWEEN 38 AND 47 THEN '38-47'
WHEN Customer_Age BETWEEN 48 AND 57 THEN '48-57'
ELSE '58+'
END AS age_group,
round(avg(Credit_Score),2) as Avg_Credit_Score
from bnpl_data.bnpl_data
where Credit_Score Is not null and Customer_Age is not null
group by age_group
order by Avg_Credit_Score desc ;

# 3 Do younger customers default more frequently than older customers?
select 
case when Customer_Age <30 then "Young Customers (<30)"
else "Old Customers" end as Age_Category,
sum(case when LOWER(Repayment_Status)='defaulted' then 1 else 0 end) as defaulted_numbers,
Count(*) as total_transactions,
round(sum(case when LOWER(Repayment_Status)='defaulted' then 1 else 0 end)*100.0/Count(*),2) as pct_defaulted
from bnpl_data.bnpl_data
where Customer_Age is not null and Repayment_Status is not null
group by Age_Category;

#4 What percentage of transactions come from customers earning below $40,000?
select 
case when Annual_Income<40000 then "Below 40000"
else ">=40000" end earning_group,
round((count(*)*100.0)/(select count(*) from  bnpl_data.bnpl_data),2) as pct_distribution
from bnpl_data.bnpl_data
where Annual_Income is not null
group by earning_group;


# 5 Is there a difference in repayment behavior between genders?
SELECT 
Gender,
Repayment_Status,
COUNT(*) AS transactions,
ROUND(
COUNT(*) * 100.0 /
SUM(COUNT(*)) OVER (PARTITION BY Gender), 
2
) AS percentage
FROM bnpl_data.bnpl_data
GROUP BY Gender, Repayment_Status
ORDER BY Gender, Repayment_Status;



# 6 How does repayment status vary across credit score bands?
select
CASE
WHEN Credit_Score BETWEEN 300 AND 399 THEN '300-399'
WHEN Credit_Score BETWEEN 400 AND 499 THEN '400-499'
WHEN Credit_Score BETWEEN 500 AND 599 THEN '500-599'
WHEN Credit_Score BETWEEN 600 AND 699 THEN '600-699'
WHEN Credit_Score BETWEEN 700 AND 799 THEN '700-799'
ELSE '800+'
END as credit_band,
Repayment_Status,count(*) as transaction_volume
FROM bnpl_data.bnpl_data
GROUP BY credit_band, Repayment_Status
ORDER BY credit_band, Repayment_Status;


# 7 What is the average purchase amount by repayment status?
select
Repayment_Status,
round(avg(Purchase_Amount),2) as Avg_Purchase_Amount
from bnpl_data.bnpl_data
where Repayment_Status is not null and Purchase_Amount is not null and Purchase_Amount>0
group by Repayment_Status
order by Avg_Purchase_Amount desc ;


# 8 Which income group shows the highest late payment rate?
select 
case
WHEN Annual_Income BETWEEN 20000 AND 39999 THEN '20k-40k'
WHEN Annual_Income BETWEEN 40000 AND 59999 THEN '40k-60k'
WHEN Annual_Income BETWEEN 60000 AND 79999 THEN '60k-80k'
WHEN Annual_Income BETWEEN 80000 AND 99999 THEN '80k-100k'
ELSE '100k+'
END AS Income_Band,
count(*) as transaction_volume,
round(sum(case when lower(Repayment_Status)="late payment" then 1 else 0 end)*100.0/count(*),2) as pct_late_payment
from bnpl_data.bnpl_data
where Annual_Income is not null and Repayment_Status is not null 
group by Income_Band
order by pct_late_payment desc ;


# 9 Do customers with high credit scores (>700) ever default?
select 
case when Credit_Score >700 then ">700"
else "<=700" end as Credit_Band,
sum(case when LOWER(Repayment_Status)='defaulted' then 1 else 0 end) as defaulted_numbers,
Count(*) as total_transactions,
round(sum(case when LOWER(Repayment_Status)='defaulted' then 1 else 0 end)*100.0/Count(*),2) as pct_defaulted
from bnpl_data.bnpl_data
where Credit_Score is not null and Credit_Score is not null
group by Credit_Band
order by pct_defaulted desc;

# 10 What is the combined impact of low income and low credit score?
SELECT 
CASE 
WHEN Annual_Income < 25000 AND Credit_Score < 580 
THEN 'Low Income & Low Credit'
ELSE 'Other Customers'
END AS risk_segment,
COUNT(*) AS transactions,
SUM(CASE WHEN Repayment_Status='Defaulted' THEN 1 ELSE 0 END) AS defaults,
ROUND(
SUM(CASE WHEN Repayment_Status='Defaulted' THEN 1 ELSE 0 END) 
*100.0 / COUNT(*)
,2) AS default_rate
FROM bnpl_data.bnpl_data
GROUP BY risk_segment;


# 11 Which purchase category has the highest late payment rate?
SELECT 
Purchase_Category,
COUNT(*) AS total_transaction,

SUM(CASE 
WHEN LOWER(Repayment_Status)="late payment" 
THEN 1 ELSE 0 END) AS total_late_payments,

ROUND(
SUM(CASE 
WHEN LOWER(Repayment_Status)="late payment" 
THEN 1 ELSE 0 END)*100.0/COUNT(*)
,2) AS pct_late_payment

FROM bnpl_data.bnpl_data

WHERE Annual_Income IS NOT NULL 
AND Repayment_Status IS NOT NULL 

GROUP BY Purchase_Category
ORDER BY pct_late_payment DESC;

# 12 What is the average purchase amount by category?
SELECT
Purchase_Category,
ROUND(AVG(Purchase_Amount),2) AS Avg_Purchase_Amount
FROM bnpl_data.bnpl_data
WHERE Purchase_Category IS NOT NULL 
AND Purchase_Amount IS NOT NULL 
AND Purchase_Amount > 0
GROUP BY Purchase_Category
ORDER BY Avg_Purchase_Amount DESC;

# 13 Are high-value purchases (>1500) more likely to result in late payment?
SELECT 
CASE 
WHEN Purchase_Amount >1500 THEN ">1500"
ELSE "<=1500"
END AS purchase_amount_category,

COUNT(*) AS total_transaction,

SUM(
CASE 
WHEN LOWER(Repayment_Status)="late payment" 
THEN 1 ELSE 0 
END
) AS total_late_payments,

ROUND(
SUM(CASE WHEN LOWER(Repayment_Status)="late payment" THEN 1 ELSE 0 END)
*100.0 / COUNT(*)
,2) AS pct_late_payment

FROM bnpl_data.bnpl_data
WHERE Purchase_Amount IS NOT NULL 
AND Repayment_Status IS NOT NULL 

GROUP BY purchase_amount_category
ORDER BY pct_late_payment DESC;

# 14 Which category contributes the highest defaulted amount?
SELECT 
Purchase_Category,
SUM(CASE WHEN Repayment_Status='Defaulted' 
THEN Purchase_Amount ELSE 0 END) AS Default_Loss
FROM bnpl_data.bnpl_data
GROUP BY Purchase_Category
ORDER BY Default_Loss DESC; 

# 15 Do BNPL users make larger purchases in certain categories?
SELECT Purchase_Category,
CASE 
WHEN Purchase_Amount >1500 THEN ">1500"
ELSE "<=1500"
END AS purchase_amount_category,
COUNT(*) AS total_transaction,
ROUND(AVG(Purchase_Amount),2) AS Avg_Purchase_Amount
FROM bnpl_data.bnpl_data
WHERE Purchase_Amount IS NOT NULL 
AND Repayment_Status IS NOT NULL 
GROUP BY Purchase_Category, purchase_amount_category
ORDER BY Purchase_Category,Avg_Purchase_Amount DESC;

# 16 Which BNPL provider has the highest transaction volume?
select
BNPL_Provider,
count(*) as transaction_volume
from bnpl_data.bnpl_data
group by BNPL_Provider
order by transaction_volume desc ;

# 17 Which BNPL provider has the highest late payment rate?
SELECT BNPL_Provider,
COUNT(*) AS transactions,
SUM(CASE WHEN Lower(Repayment_Status)='late payment' THEN 1 ELSE 0 END) AS late_payments,
ROUND(
SUM(CASE WHEN Lower(Repayment_Status)='late payment' THEN 1 ELSE 0 END) 
*100.0 / COUNT(*)
,2) AS pct_late_payments
FROM bnpl_data.bnpl_data
GROUP BY BNPL_Provider
order by pct_late_payments desc ;

# 18 What is the average purchase amount per BNPL provider?
SELECT
BNPL_Provider,
ROUND(AVG(Purchase_Amount),2) AS Avg_Purchase_Amount
FROM bnpl_data.bnpl_data
WHERE BNPL_Provider IS NOT NULL 
AND Purchase_Amount IS NOT NULL 
AND Purchase_Amount > 0
GROUP BY BNPL_Provider
ORDER BY Avg_Purchase_Amount DESC;

# 19 Do certain providers attract lower-credit customers?
SELECT 
BNPL_Provider,
COUNT(*) AS transactions,
SUM(CASE WHEN Credit_Score BETWEEN 300 AND 500 THEN 1 ELSE 0 END) AS low_credit_customers,
ROUND(
SUM(CASE WHEN Credit_Score BETWEEN 300 AND 500 THEN 1 ELSE 0 END)
*100.0 / COUNT(*),2) AS pct_low_credit
FROM bnpl_data.bnpl_data
GROUP BY BNPL_Provider
ORDER BY pct_low_credit DESC;

# 20 Which provider contributes the highest total default loss?
SELECT 
BNPL_Provider,
SUM(CASE WHEN Repayment_Status='Defaulted' 
THEN Purchase_Amount ELSE 0 END) AS Default_Loss
FROM bnpl_data.bnpl_data
GROUP BY BNPL_Provider
ORDER BY Default_Loss DESC; 





















