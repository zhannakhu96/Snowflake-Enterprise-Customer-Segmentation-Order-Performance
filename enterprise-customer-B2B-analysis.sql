/* 
Project: Retail Sales Analysis
Author: Zhanna Khuranova 
Goal: Identify top-performing customer segments
*/
SELECT * 
FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.CUSTOMER 
LIMIT 10;


SELECT 
    c.C_MKTSEGMENT AS market_segment, // renaming the column for convinience 
    COUNT(DISTINCT c.C_CUSTKEY) AS total_customers, // contemplate he colums
    COUNT(o.O_ORDERKEY) AS total_orders, // 
    ROUND(SUM(o.O_TOTALPRICE), 2) AS total_revenue // 
FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.CUSTOMER c // 
JOIN SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.ORDERS o 
    ON c.C_CUSTKEY = o.O_CUSTKEY
GROUP BY c.C_MKTSEGMENT
ORDER BY total_revenue DESC;

