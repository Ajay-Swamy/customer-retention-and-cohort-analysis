--Retention analysis
-- customers who haven't made a purchase in last 6 months will be categorised as churn 
--And those who made a purchase in last 6 months will be categorised as Active

WITH customer_last_purchase AS(
SELECT 
    customerkey,
    cleaned_name,
    orderdate,
    ROW_NUMBER() OVER (PARTITION BY customerkey ORDER BY  orderdate DESC) as rn,
    first_purchase_date,
    cohort_year 
FROM
    cohort_analysis
),churned_customers AS (
    SELECT 
        customerkey,
        cleaned_name,
        first_purchase_date,
        orderdate AS last_purchase_date,
        CASE
            WHEN orderdate<((SELECT max(orderdate) from customer_last_purchase)::date-INTERVAL '6 months') THEN 'Churned'
            ELSE 'Active'
        END AS customer_status,
        cohort_year
    FROM
        customer_last_purchase
    WHERE rn=1
    and
    first_purchase_date<(SELECT max(orderdate) from customer_last_purchase)::date-INTERVAL '6 months'
)

SELECT
    cohort_year ,
    customer_status,
    count(customerkey) as num_of_customers,
    SUM(count(customerkey)) OVER (PARTITION BY cohort_year) as total_customers,
    round(count(customerkey)/SUM(count(customerkey)) OVER (PARTITION BY cohort_year),2)*100 AS status_percentage
FROM
    churned_customers
GROUP BY
    cohort_year,customer_status