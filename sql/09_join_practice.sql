-- D-Mart sample retail dataset (not real company data) | SQLite
-- File 09: JOIN practice (sales and products tables)

-- J2: Recompute total profit using JOIN. Expected: 68907.92 (same as SUM(PROFIT))
SELECT ROUND(SUM(s.QUANTITY * (s."SALE PRICE" - p.purchase_price)), 2) AS total_profit
FROM sales s
JOIN products p ON s."PRODUCT ID" = p.product_id;

-- J3: Products that never sold, using LEFT JOIN. Expected: 0 rows (all 44 products have sales)
SELECT p.product_id, p.product
FROM products p
LEFT JOIN sales s ON p.product_id = s."PRODUCT ID"
WHERE s."PRODUCT ID" IS NULL;

-- J4: Category-wise margin % using JOIN. Expected: Category04 = 18.46
SELECT p.category,
       ROUND(SUM(s.PROFIT) * 100.0 / SUM(s."TOTAL SALES"), 2) AS margin_pct
FROM sales s
JOIN products p ON s."PRODUCT ID" = p.product_id
GROUP BY p.category
ORDER BY margin_pct DESC;
