-- D-Mart sample retail dataset (not real company data) | SQLite
-- File 08: Location analysis

-- Top 5 locations by total sales (with profit and margin)
SELECT "LOCATION",
       ROUND(SUM("TOTAL SALES"), 2) AS total_sales,
       ROUND(SUM(PROFIT), 2) AS total_profit,
       ROUND(SUM(PROFIT) * 100.0 / SUM("TOTAL SALES"), 2) AS margin_pct
FROM sales
GROUP BY "LOCATION"
ORDER BY total_sales DESC
LIMIT 5;

-- Bottom 5 locations by total sales
-- Note: sales are very small here, so these margins are less reliable
SELECT "LOCATION",
       ROUND(SUM("TOTAL SALES"), 2) AS total_sales,
       ROUND(SUM(PROFIT), 2) AS total_profit,
       ROUND(SUM(PROFIT) * 100.0 / SUM("TOTAL SALES"), 2) AS margin_pct
FROM sales
GROUP BY "LOCATION"
ORDER BY total_sales ASC
LIMIT 5;

-- New York: category-wise sales and margin (JOIN with products)
-- Expected: Category04 has the lowest margin (9.85%)
SELECT p.category,
       s."LOCATION",
       ROUND(SUM(s."TOTAL SALES"), 2) AS total_sales,
       ROUND(SUM(s.PROFIT), 2) AS total_profit,
       ROUND(SUM(s.PROFIT) * 100.0 / SUM(s."TOTAL SALES"), 2) AS margin_pct
FROM sales s
JOIN products p ON s."PRODUCT ID" = p.product_id
WHERE s."LOCATION" = 'New York'
GROUP BY p.category, s."LOCATION"
ORDER BY margin_pct ASC;
