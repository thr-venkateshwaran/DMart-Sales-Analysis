-- D-Mart sample retail dataset (not real company data) | SQLite
-- File 04: Category performance, 2021 vs 2022 (JOIN with products)
-- Dates are stored as text, so the year is taken with strftime('%Y', DATE).

-- Category sales 2021 vs 2022 and growth %
SELECT p.category,
       ROUND(SUM(CASE WHEN strftime('%Y', s.DATE) = '2021' THEN s."TOTAL SALES" ELSE 0 END), 2) AS sales_2021,
       ROUND(SUM(CASE WHEN strftime('%Y', s.DATE) = '2022' THEN s."TOTAL SALES" ELSE 0 END), 2) AS sales_2022,
       ROUND((SUM(CASE WHEN strftime('%Y', s.DATE) = '2022' THEN s."TOTAL SALES" ELSE 0 END)
            - SUM(CASE WHEN strftime('%Y', s.DATE) = '2021' THEN s."TOTAL SALES" ELSE 0 END))
            * 100.0
            / SUM(CASE WHEN strftime('%Y', s.DATE) = '2021' THEN s."TOTAL SALES" ELSE 0 END), 2) AS growth_pct
FROM sales s
JOIN products p ON s."PRODUCT ID" = p.product_id
GROUP BY p.category
ORDER BY growth_pct DESC;
