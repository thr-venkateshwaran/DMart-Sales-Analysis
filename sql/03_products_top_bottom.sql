-- D-Mart sample retail dataset (not real company data) | SQLite
-- File 03: Top and bottom 5 products by sales and by profit (JOIN with products)

-- Top 5 products by sales
SELECT p.product,
       ROUND(SUM(s."TOTAL SALES"), 2) AS total_sales
FROM sales s
JOIN products p ON s."PRODUCT ID" = p.product_id
GROUP BY p.product
ORDER BY total_sales DESC
LIMIT 5;

-- Bottom 5 products by sales
SELECT p.product,
       ROUND(SUM(s."TOTAL SALES"), 2) AS total_sales
FROM sales s
JOIN products p ON s."PRODUCT ID" = p.product_id
GROUP BY p.product
ORDER BY total_sales ASC
LIMIT 5;

-- Top 5 products by profit (profit = quantity x (sale price - purchase price))
SELECT p.product,
       ROUND(SUM(s.QUANTITY * (s."SALE PRICE" - p.purchase_price)), 2) AS total_profit
FROM sales s
JOIN products p ON s."PRODUCT ID" = p.product_id
GROUP BY p.product
ORDER BY total_profit DESC
LIMIT 5;

-- Bottom 5 products by profit
SELECT p.product,
       ROUND(SUM(s.QUANTITY * (s."SALE PRICE" - p.purchase_price)), 2) AS total_profit
FROM sales s
JOIN products p ON s."PRODUCT ID" = p.product_id
GROUP BY p.product
ORDER BY total_profit ASC
LIMIT 5;
