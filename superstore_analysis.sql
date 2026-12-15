CREATE TABLE raw_superstore (
    ship_mode VARCHAR(50),
    segment VARCHAR(50),
    country VARCHAR(50),
    city VARCHAR(50),
    state VARCHAR(50),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    sales NUMERIC(10,4),
    quantity INT,
    discount NUMERIC(5,2),
    profit NUMERIC(10,4)
);

SELECT * FROM raw_superstore LIMIT 5;

DROP TABLE raw_superstore;

CREATE TABLE clean_superstore AS
SELECT DISTINCT
    "Ship Mode" AS ship_mode,
    "Segment" AS segment,
    "Country" AS country,
    "City" AS city,
    "State" AS state,
    "Postal Code"::VARCHAR AS postal_code,
    "Region" AS region,
    "Category" AS category,
    "Sub-Category" AS sub_category,
    "Sales"::NUMERIC(10,4) AS sales,
    "Quantity"::INT AS quantity,
    "Discount"::NUMERIC(5,2) AS discount,
    "Profit"::NUMERIC(10,4) AS profit,
    ROUND(("Profit"::NUMERIC / NULLIF("Sales"::NUMERIC, 0)) * 100, 2) AS profit_margin_pct
FROM raw_superstore;

SELECT 
    COUNT(*) AS total_transactions,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS overall_profit_margin_pct
FROM clean_superstore;

SELECT 
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS margin_pct
FROM clean_superstore
GROUP BY category, sub_category
ORDER BY total_profit ASC;

SELECT 
    CASE 
        WHEN discount = 0 THEN 'No Discount (0%)'
        WHEN discount <= 0.20 THEN 'Low (1-20%)'
        WHEN discount <= 0.40 THEN 'Medium (21-40%)'
        ELSE 'High (>40%)'
    END AS discount_tier,
    COUNT(*) AS total_transactions,
    ROUND(AVG(profit), 2) AS avg_profit,
    ROUND(SUM(profit), 2) AS total_profit
FROM clean_superstore
GROUP BY 1
ORDER BY avg_profit DESC;

SELECT 
    region,
    segment,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS margin_pct
FROM clean_superstore
GROUP BY region, segment
ORDER BY total_profit DESC;



