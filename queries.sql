-- 1. Revenue and profit by category
SELECT category, ROUND(SUM(sales),2) AS revenue, ROUND(SUM(profit),2) AS profit
FROM RetailData GROUP BY category ORDER BY revenue DESC;

-- 2. Average profit by discount level, with order counts
SELECT discount, COUNT(*) AS orders, ROUND(AVG(profit),2) AS avg_profit
FROM RetailData GROUP BY discount ORDER BY discount;

-- 3. Loss making cities
SELECT city, ROUND(SUM(profit),2) AS total_profit
FROM RetailData GROUP BY city ORDER BY total_profit ASC LIMIT 10;

-- 4. Returned vs not returned
SELECT returned, COUNT(*) AS orders, ROUND(SUM(profit),2) AS total_profit
FROM RetailData GROUP BY returned;

-- 5. Monthly revenue, highest first
SELECT substr(order_date,7,4) AS yr, substr(order_date,4,2) AS mth, ROUND(SUM(sales),2) AS revenue
FROM RetailData GROUP BY yr, mth ORDER BY revenue DESC LIMIT 12;

-- 5.1 Monthly revenue, lowest first
SELECT substr(order_date,7,4) AS yr, substr(order_date,4,2) AS mth, ROUND(SUM(sales),2) AS revenue
FROM RetailData GROUP BY yr, mth ORDER BY revenue ASC LIMIT 12;
