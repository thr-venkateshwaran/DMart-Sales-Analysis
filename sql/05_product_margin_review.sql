-- D-Mart sample retail dataset (not real company data) | SQLite
-- File 05: Product margin review (which products sell well but earn a low margin)

-- Company margin %. Expected: 17.17
SELECT ROUND(SUM(PROFIT) * 100.0 / SUM("TOTAL SALES"), 2) AS company_margin
FROM sales;

-- Average sales per product. Expected: about 9123
SELECT ROUND(SUM("TOTAL SALES") / COUNT(DISTINCT "PRODUCT ID"), 2) AS avg_sales_per_product
FROM sales;

-- Part A: 5 products with the lowest margin
SELECT p.product,
       ROUND(SUM(s."TOTAL SALES"), 2) AS total_sales,
       ROUND(SUM(s.PROFIT), 2) AS total_profit,
       ROUND(SUM(s.PROFIT) * 100.0 / SUM(s."TOTAL SALES"), 2) AS margin_pct
FROM sales s
JOIN products p ON s."PRODUCT ID" = p.product_id
GROUP BY p.product
ORDER BY margin_pct ASC
LIMIT 5;

-- Part B: products with above-average sales but below-average margin. Expected: 9 rows
-- 9123 = average sales per product, 17.17 = company margin % (from the two queries above)
SELECT p.product,
       ROUND(SUM(s."TOTAL SALES"), 2) AS total_sales,
       ROUND(SUM(s.PROFIT), 2) AS total_profit,
       ROUND(SUM(s.PROFIT) * 100.0 / SUM(s."TOTAL SALES"), 2) AS margin_pct
FROM sales s
JOIN products p ON s."PRODUCT ID" = p.product_id
GROUP BY p.product
HAVING total_sales > 9123 AND margin_pct < 17.17
ORDER BY margin_pct ASC;
