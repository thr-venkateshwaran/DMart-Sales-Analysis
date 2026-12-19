-- D-Mart sample retail dataset (not real company data) | SQLite
-- File 07: Payment mode analysis (Cash vs Online payments)
-- All columns are in the sales table, so no JOIN is needed.

-- Sales, profit and margin % by payment mode
SELECT "PAYMENT MODE",
       ROUND(SUM("TOTAL SALES"), 2) AS total_sales,
       ROUND(SUM(PROFIT), 2) AS total_profit,
       ROUND(SUM(PROFIT) * 100.0 / SUM("TOTAL SALES"), 2) AS margin_pct
FROM sales
GROUP BY "PAYMENT MODE"
ORDER BY total_sales DESC;

-- Share of total sales (%) by payment mode
SELECT "PAYMENT MODE",
       ROUND(SUM("TOTAL SALES"), 2) AS total_sales,
       ROUND(SUM("TOTAL SALES") * 100.0 / (SELECT SUM("TOTAL SALES") FROM sales), 2) AS share_pct
FROM sales
GROUP BY "PAYMENT MODE"
ORDER BY share_pct DESC;

-- Sales 2021 vs 2022 and growth % by payment mode
SELECT "PAYMENT MODE",
       ROUND(SUM(CASE WHEN strftime('%Y', DATE) = '2021' THEN "TOTAL SALES" ELSE 0 END), 2) AS sales_2021,
       ROUND(SUM(CASE WHEN strftime('%Y', DATE) = '2022' THEN "TOTAL SALES" ELSE 0 END), 2) AS sales_2022,
       ROUND((SUM(CASE WHEN strftime('%Y', DATE) = '2022' THEN "TOTAL SALES" ELSE 0 END)
            - SUM(CASE WHEN strftime('%Y', DATE) = '2021' THEN "TOTAL SALES" ELSE 0 END))
            * 100.0
            / SUM(CASE WHEN strftime('%Y', DATE) = '2021' THEN "TOTAL SALES" ELSE 0 END), 2) AS growth_pct
FROM sales
GROUP BY "PAYMENT MODE"
ORDER BY growth_pct DESC;

-- Sales records, units and average sale value by payment mode
SELECT "PAYMENT MODE",
       COUNT(*) AS sales_records,
       SUM(QUANTITY) AS units,
       ROUND(AVG("TOTAL SALES"), 2) AS avg_sale_value
FROM sales
GROUP BY "PAYMENT MODE"
ORDER BY sales_records DESC;
