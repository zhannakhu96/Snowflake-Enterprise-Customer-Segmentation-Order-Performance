# Snowflake-Enterprise-Customer-Segmentation-Order-Performance
Enterprise Customer Segmentation &amp; Order Performance with SQL usinf Snowflake 


# B2B Customer Segmentation & Revenue Analysis (Snowflake SQL)

## 📌 Project Overview
This project analyzes enterprise retail and supply chain data using **Snowflake SQL** to evaluate customer purchasing behavior across different market segments. By joining multi-million-row customer and order tables, this analysis identifies which industries generate the highest revenue and order volume.

## 🎯 Business Questions Answered
1. Which market segments (`AUTOMOBILE`, `BUILDING`, `FURNITURE`, `MACHINERY`, `HOUSEHOLD`) generate the highest total revenue?
2. How many unique customers and total orders exist within each segment?
3. What is the average order volume per customer across different industries?

## 🛠️ Tools & Dataset
* **Database / Cloud Data Warehouse:** Snowflake
* **Language:** SQL
* **Dataset:** Snowflake Sample Data (`SNOWFLAKE_SAMPLE_DATA.TPCH_SF1`)
  * `CUSTOMER`: Contains customer IDs, market segments, and demographic details.
  * `ORDERS`: Contains order IDs, customer keys, order dates, and total order prices.

## 💻 SQL Query
```sql
-- Calculate unique customers, total orders, and revenue by market segment
SELECT 
    c.C_MKTSEGMENT AS market_segment,
    COUNT(DISTINCT c.C_CUSTKEY) AS total_customers,
    COUNT(o.O_ORDERKEY) AS total_orders,
    ROUND(SUM(o.O_TOTALPRICE), 2) AS total_revenue
FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.CUSTOMER c
JOIN SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.ORDERS o 
    ON c.C_CUSTKEY = o.O_CUSTKEY
GROUP BY c.C_MKTSEGMENT
ORDER BY total_revenue DESC;
```

## 📊 Key Findings
*(Run the query in Snowflake and paste your top numbers here!)*
* **Top Revenue Segment:** `[Insert Top Segment, e.g., BUILDING]` generated the highest revenue at `$[Insert Amount]`.
* **Customer Distribution:** Across all 5 segments, active customer counts averaged approximately `[Insert Number]` unique buyers per industry.
* **Order Volume:** `[Insert Segment]` placed the highest total number of orders (`[Insert Count]`).

## 🚀 Next Steps
* Expand analysis to include regional performance by joining the `NATION` and `REGION` tables.
* Connect Snowflake to Python (`demo.ipynb`) using the Snowflake Connector to build data visualizations.
