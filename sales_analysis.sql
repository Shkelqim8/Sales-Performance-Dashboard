-- 1. Revenue by Region
SELECT "Region",
       SUM("Revenue") AS total_revenue
FROM sales_data
GROUP BY "Region"
ORDER BY total_revenue DESC;


-- 2. Revenue by Category
SELECT "Category",
       SUM("Revenue") AS total_revenue
FROM sales_data
GROUP BY "Category"
ORDER BY total_revenue DESC;


-- 3. Profit by Sales Rep
SELECT "Sales_Rep",
       SUM("Revenue" - "Cost") AS total_profit
FROM sales_data
GROUP BY "Sales_Rep"
ORDER BY total_profit DESC;


-- 4. Monthly Revenue Trend
SELECT DATE_TRUNC('month', TO_DATE("Order_Date",'DD/MM/YYYY')) AS month,
       SUM("Revenue") AS total_revenue
FROM sales_data
GROUP BY month
ORDER BY month;


-- 5. Profit by Region
SELECT "Region",
       SUM("Revenue" - "Cost") AS total_profit
FROM sales_data
GROUP BY "Region"
ORDER BY total_profit DESC;


-- 6. Profit Margin by Category
SELECT "Category",
       SUM("Revenue") AS revenue,
       SUM("Revenue" - "Cost") AS profit,
       ROUND(SUM("Revenue" - "Cost") / SUM("Revenue") * 100, 2) AS profit_margin_percent
FROM sales_data
GROUP BY "Category"
ORDER BY profit_margin_percent DESC;