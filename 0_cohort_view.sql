CREATE VIEW cohort_analysis1 AS
WITH customer_revenue AS(
    SELECT 
        s.customerkey,
        s.orderdate,
        sum(s.quantity*s.netprice*s.exchangerate) as total_net_price,
        count(s.orderkey) as count,
        c.countryfull,
        c.age,
        c.givenname,
        c.surname
    FROM
        sales s 
        LEFT JOIN
        customer c 
        ON c.customerkey=s.customerkey
    GROUP BY
        c.customerkey,
        s.customerkey,
        s.orderdate,
        c.countryfull,
        c.age,
        c.givenname,
        c.surname
)

SELECT 
    customerkey
    orderdate,
    total_net_price,
    count,
    countryfull,
    age,
    givenname,
    surname,
    min(cr.orderdate) OVER (PARTITION BY cr.customerkey) AS first_purchase_date,
    EXTRACT(YEAR FROM min(cr.orderdate) OVER (PARTITION BY cr.customerkey)) AS cohort_year
from 
    customer_revenue cr;


ALTER VIEW cohort_analysis1 RENAME COLUMN count to num_orders; 
ALTER VIEW cohort_analysis ADD COLUMN customerkey INT;
--
SELECT * from cohort_analysis
