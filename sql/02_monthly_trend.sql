-- D-Mart sample retail dataset (not real company data) | SQLite
-- File 02: Monthly sales trend, 2021 vs 2022, with peak and weakest month
-- Dates are stored as text, so the month is taken with strftime('%Y-%m', DATE).

-- Monthly sales, profit and margin %
SELECT strftime('%Y-%m', DATE) AS year_month,
       ROUND(SUM("TOTAL SALES"), 2) AS total_sales,
       ROUND(SUM(PROFIT), 2) AS total_profit,
       ROUND(SUM(PROFIT) * 100.0 / SUM("TOTAL SALES"), 2) AS margin_pct
FROM sales
GROUP BY strftime('%Y-%m', DATE)
ORDER BY year_month;

-- Peak month (highest sales) in 2021
SELECT strftime('%Y-%m', DATE) AS year_month,
       ROUND(SUM("TOTAL SALES"), 2) AS total_sales
FROM sales
WHERE strftime('%Y', DATE) = '2021'
GROUP BY strftime('%Y-%m', DATE)
ORDER BY total_sales DESC
LIMIT 1;

-- Weakest month (lowest sales) in 2021
SELECT strftime('%Y-%m', DATE) AS year_month,
       ROUND(SUM("TOTAL SALES"), 2) AS total_sales
FROM sales
WHERE strftime('%Y', DATE) = '2021'
GROUP BY strftime('%Y-%m', DATE)
ORDER BY total_sales ASC
LIMIT 1;

-- Peak month (highest sales) in 2022
SELECT strftime('%Y-%m', DATE) AS year_month,
       ROUND(SUM("TOTAL SALES"), 2) AS total_sales
FROM sales
WHERE strftime('%Y', DATE) = '2022'
GROUP BY strftime('%Y-%m', DATE)
ORDER BY total_sales DESC
LIMIT 1;

-- Weakest month (lowest sales) in 2022
SELECT strftime('%Y-%m', DATE) AS year_month,
       ROUND(SUM("TOTAL SALES"), 2) AS total_sales
FROM sales
WHERE strftime('%Y', DATE) = '2022'
GROUP BY strftime('%Y-%m', DATE)
ORDER BY total_sales ASC
LIMIT 1;
