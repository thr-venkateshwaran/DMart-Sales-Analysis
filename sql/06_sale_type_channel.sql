-- D-Mart sample retail dataset (not real company data) | SQLite
-- File 06: Sale type (channel) analysis
-- All columns are in the sales table, so no JOIN is needed.

-- Sales 2021 vs 2022 and growth % by sale type
-- Expected: Wholesaler +40.28%, Direct Sales +19.37%, Online -2.2%
SELECT "SALE TYPE",
       ROUND(SUM(CASE WHEN strftime('%Y', DATE) = '2021' THEN "TOTAL SALES" ELSE 0 END), 2) AS sales_2021,
       ROUND(SUM(CASE WHEN strftime('%Y', DATE) = '2022' THEN "TOTAL SALES" ELSE 0 END), 2) AS sales_2022,
       ROUND((SUM(CASE WHEN strftime('%Y', DATE) = '2022' THEN "TOTAL SALES" ELSE 0 END)
            - SUM(CASE WHEN strftime('%Y', DATE) = '2021' THEN "TOTAL SALES" ELSE 0 END))
            * 100.0
            / SUM(CASE WHEN strftime('%Y', DATE) = '2021' THEN "TOTAL SALES" ELSE 0 END), 2) AS growth_pct
FROM sales
GROUP BY "SALE TYPE"
ORDER BY growth_pct DESC;

-- Total sales, profit and margin % by sale type
-- Expected margins: Wholesaler 17.79, Direct Sales 17.41, Online 16.52
SELECT "SALE TYPE",
       ROUND(SUM("TOTAL SALES"), 2) AS total_sales,
       ROUND(SUM(PROFIT), 2) AS total_profit,
       ROUND(SUM(PROFIT) * 100.0 / SUM("TOTAL SALES"), 2) AS margin_pct
FROM sales
GROUP BY "SALE TYPE"
ORDER BY margin_pct DESC;
