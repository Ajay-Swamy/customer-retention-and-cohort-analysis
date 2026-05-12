--Cohort Analysis
--Yearly Cohort Analysis
--how do different groups generate revenue

SELECT 
    cohort_year,
    count(DISTINCT customerkey ) as total_customers,
    sum(total_net_price) as total_revenue,
    sum(total_net_price)/count(DISTINCT customerkey ) as customer_revenue 

FROM
    cohort_analysis
WHERE
    orderdate=first_purchase_date
GROUP BY
    cohort_year;
 