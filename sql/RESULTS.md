# SQL Results

Outputs of the queries in this folder (SQLite, DB Browser). Sample D-Mart style dataset, not real company data.
All results were cross-checked against my Excel analysis.

## Overall totals (01_overall_and_yearly_totals.sql)

```
sales_records  units  total_sales  total_profit
527            4280   401411.92    68907.92
```

## Yearly totals (01_overall_and_yearly_totals.sql)

```
year  total_sales  total_profit  margin_pct
2021  187284.32    30315.32      16.19
2022  214127.60    38592.60      18.02
```

## Top and bottom 5 products (03_products_top_bottom.sql, matches Excel)

```
Top 5 by sales            Bottom 5 by sales
Product41  22952.16       Product09  581.64
Product30  22945.92       Product25  599.76
Product42  20574.00       Product35  703.50
Product19  20160.00       Product15  1839.24
Product10  16428.00       Product16  1996.80

Top 5 by profit           Bottom 5 by profit
Product30  6073.92        Product25  95.76
Product19  5760.00        Product09  137.64
Product42  5334.00        Product35  178.50
Product41  4736.16        Product07  227.04
Product32  3958.72        Product15  435.24
```

## Monthly trend: peak and weakest month (02_monthly_trend.sql)

```
year  peak_month  sales      weakest_month  sales
2021  2021-10     20453.90   2021-05        7957.46
2022  2022-11     26421.67   2022-04        11326.68
```

## Category sales growth, 2021 vs 2022 (04_category_performance.sql)

```
category    sales_2021  sales_2022  growth_pct
Category02  37778.72    55185.15    46.07
Category01  28240.69    41021.26    45.26
Category04  39523.99    55745.41    41.04
Category05  43780.88    47836.31    9.26
Category03  37960.04    14339.47    -62.22
```

## Products with above-average sales but below-average margin (05_product_margin_review.sql)

Company margin: 17.17%. Average sales per product: 9123.0.

```
product    total_sales  total_profit  margin_pct
Product01  9764.72      552.72        5.66
Product23  12853.56     727.56        5.66
Product44  16333.92     1209.92       7.41
Product24  10202.40     842.40        8.26
Product10  16428.00     1628.00       9.91
Product08  10502.82     1289.82       12.28
Product05  15716.61     2283.61       14.53
Product17  9877.14      1435.14       14.53
Product22  9909.90      1439.90       14.53
```

## Sale type / channel (06_sale_type_channel.sql)

Sales growth:

```
sale_type     sales_2021  sales_2022  growth_pct
Wholesaler    24699.36    34648.54    40.28
Direct Sales  94879.24    113260.91   19.37
Online        67705.72    66218.15    -2.2
```

Sales, profit and margin:

```
sale_type     total_sales  total_profit  margin_pct
Wholesaler    59347.90     10556.90      17.79
Direct Sales  208140.15    36230.15      17.41
Online        133923.87    22120.87      16.52
```

## Payment mode (07_payment_mode_analysis.sql)

```
payment_mode  total_sales  total_profit  margin_pct
Online        201895.02    33787.02      16.73
Cash          199516.90    35120.90      17.60

payment_mode  share_pct
Online        50.3
Cash          49.7

payment_mode  sales_2021  sales_2022  growth_pct
Cash          89015.30    110501.60   24.14
Online        98269.02    103626.00   5.45

payment_mode  sales_records  units  avg_sale_value
Cash          264            2053   755.75
Online        263            2227   767.66
```

## Location (08_location_analysis.sql)

Top 5 by sales:

```
location       total_sales  total_profit  margin_pct
California     101142.72    17281.72      17.09
Texas          64057.11     11990.11      18.72
New York       41685.92     6091.92       14.61
Pennsylvania   29126.18     4991.18       17.14
Minnesota      26435.72     4288.72       16.22
```

Bottom 5 by sales (small sales, so margins are less reliable):

```
location        total_sales  total_profit  margin_pct
Wisconsin       1656.48      272.48        16.45
Oregon          2582.20      224.20        8.68
South Carolina  3174.15      591.15        18.62
Virginia        3181.61      642.61        20.20
Washington      3221.70      599.70        18.61
```

New York by category (JOIN with products):

```
category    total_sales  total_profit  margin_pct
Category04  8411.57      828.57        9.85
Category03  3513.24      526.24        14.98
Category05  13938.66     2118.66       15.20
Category01  5600.71      916.71        16.37
Category02  10221.74     1701.74       16.65
```

## JOIN practice (09_join_practice.sql)

```
J2 total profit via JOIN:      68907.92 (matches sales.PROFIT total)
J3 products that never sold:   0 rows (all 44 products have sales)

J4 category margin:
Category02  18.88
Category04  18.46
Category05  18.19
Category01  14.42
Category03  13.61
```
