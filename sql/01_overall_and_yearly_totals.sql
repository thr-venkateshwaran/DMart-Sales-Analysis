-- D-Mart sample retail dataset (not real company data) | SQLite
-- File 01: Overall and yearly totals
-- Note: there is no order ID, so COUNT(*) counts sales records, not orders.

-- Overall totals
-- Expected from Excel: 527 records, 4,280 units, 401,411.92 sales, 68,907.92 profit
SELECT COUNT(*) AS sales_records,
       SUM(QUANTITY) AS units,
       SUM("TOTAL SALES") AS total_sales,
       SUM(PROFIT) AS total_profit
FROM sales;

-- Yearly totals: 2021
-- Expected from Excel: sales 187,284.32, profit 30,315.32, margin 16.19%
SELECT SUM("TOTAL SALES") AS total_sales,
       SUM(PROFIT) AS total_profit,
       ROUND(SUM(PROFIT) * 100.0 / SUM("TOTAL SALES"), 2) AS profit_margin
FROM sales
WHERE strftime('%Y', DATE) = '2021';

-- Yearly totals: 2022
-- Expected from Excel: sales 214,127.60, profit 38,592.60, margin 18.02%
SELECT SUM("TOTAL SALES") AS total_sales,
       SUM(PROFIT) AS total_profit,
       ROUND(SUM(PROFIT) * 100.0 / SUM("TOTAL SALES"), 2) AS profit_margin
FROM sales
WHERE strftime('%Y', DATE) = '2022';
