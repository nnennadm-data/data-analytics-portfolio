SELECT *
FROM fabric_retail
LIMIT 10;

SELECT *
FROM fabric_retail
WHERE branch like 'Aba'
LIMIT 10;

SELECT *
FROM fabric_retail
WHERE branch = 'Aba' AND sales_channel = 'In-store'
LIMIT 10;

SELECT DISTINCT sales_channel
FROM fabric_retail
LIMIT 10;

-- What is our total revenue?
SELECT SUM(net_revenue_after_returns_ngn) as total_revenue
FROM fabric_retail;

-- What is our total profit?
SELECT SUM(net_profit_after_returns_ngn) as total_profit
FROM fabric_retail;

-- What is our total revenue?
SELECT SUM(net_revenue_after_returns_ngn) as total_revenue, month_name as 'Month'
FROM fabric_retail
GROUP BY month_name
LIMIT 10;

-- What is our total profit?
SELECT SUM(net_profit_after_returns_ngn) as total_profit, month_name as 'Month'
FROM fabric_retail
GROUP BY month_name
Limit 10;

SELECT SUM(net_revenue_after_returns_ngn)/COUNT(DISTINCT order_id) AS average_order_id,customer_segment
FROM fabric_retail
GROUP BY customer_segment;

SELECT SUM(gross_sales_ngn) as gross_sales,
SUM(discount_amount_ngn) as total_discount,
ROUND(SUM(discount_amount_ngn)/NULLIF(SUM(gross_sales_ngn),0)*100,2) AS discount_impact_percentage
FROM fabric_retail;

SELECT 
sales_channel,
SUM(net_revenue_after_returns_ngn) as total_revenue,
SUM(gross_sales_ngn) as gross_sales,
SUM(discount_amount_ngn) as total_discount,
ROUND(SUM(discount_amount_ngn)/NULLIF(SUM(gross_sales_ngn),0)*100,2) AS discount_impact_percentage
FROM fabric_retail
GROUP BY sales_channel
ORDER BY discount_impact_percentage DESC;

SELECT 
fabric_category,
SUM(net_revenue_after_returns_ngn) as total_revenue,
SUM(gross_sales_ngn) as gross_sales,
SUM(discount_amount_ngn) as total_discount,
ROUND(SUM(discount_amount_ngn)/NULLIF(SUM(gross_sales_ngn),0)*100,2) AS discount_impact_percentage
FROM fabric_retail
GROUP BY fabric_category
ORDER BY discount_impact_percentage DESC;

SELECT 
customer_segment,
SUM(net_revenue_after_returns_ngn) as total_revenue,
SUM(gross_sales_ngn) as gross_sales,
SUM(discount_amount_ngn) as total_discount,
ROUND(SUM(discount_amount_ngn)/NULLIF(SUM(gross_sales_ngn),0)*100,2) AS discount_impact_percentage
FROM fabric_retail
GROUP BY customer_segment
ORDER BY discount_impact_percentage DESC;

SELECT payment_method,SUM(net_revenue_after_returns_ngn) as total_revenue
FROM fabric_retail
GROUP BY payment_method
order by total_revenue DESC
limit 10;

SELECT payment_method,SUM(net_revenue_after_returns_ngn) as total_revenue
FROM fabric_retail
WHERE order_status = 'Completed'
GROUP BY payment_method
order by total_revenue DESC
limit 10;

SELECT fabric_category,
SUM(net_revenue_after_returns_ngn) as total_revenue
FROM fabric_retail
GROUP BY fabric_category
ORDER BY total_revenue DESC
LIMIT 10;

SELECT 
pattern,
sku,
fabric_category,
count(gross_sales_ngn) as total_sales
FROM fabric_retail
GROUP BY pattern,
sku,
fabric_category
ORDER BY total_sales ASC;

SELECT AVG(quantity_meters) as Avg_meters,fabric_category
FROM fabric_retail
GROUP BY fabric_category	
ORDER BY Avg_meters DESC;

SELECT unit_cost_ngn,fabric_category,SUM(net_revenue_after_returns_ngn) as total_revenue
FROM fabric_retail
GROUP BY fabric_category,unit_cost_ngn	
ORDER BY total_revenue DESC;

 select quality_tier 
 from fabric_retail;
 
 SELECT month_name,
 quality_tier,
 SUM(net_revenue_after_returns_ngn) as total_revenue
 FROM fabric_retail
 WHERE quality_tier = 'Premium'
 GROUP BY month_name,quality_tier
 ORDER BY total_revenue DESC;
 
 SELECT month_name,
 quality_tier,
 SUM(net_revenue_after_returns_ngn) as total_revenue
 FROM fabric_retail
 WHERE quality_tier = 'Standard'
 GROUP BY month_name,quality_tier
 ORDER BY total_revenue DESC;
 
 SELECT branch,
 SUM(net_revenue_after_returns_ngn) as total_revenue
 FROM fabric_retail
 GROUP BY branch
 LIMIT 10;
 
 SELECT branch,
 SUM(net_profit_after_returns_ngn) as total_revenue
 FROM fabric_retail
 GROUP BY branch
 LIMIT 10;
 
 SELECT quarter ,
 SUM(net_revenue_after_returns_ngn) as total_revenue
 FROM fabric_retail
 GROUP BY quarter
 ORDER BY total_revenue DESC
 LIMIT 10;
 
 SELECT branch,
 fabric_category,
 colour,
 SUM(net_revenue_after_returns_ngn) as total_revenue
 FROM fabric_retail
 GROUP BY fabric_category,colour,branch
 ORDER BY total_revenue DESC
 LIMIT 10;
 
 SELECT DISTINCT(customer_id) AS Customers,
 SUM(net_revenue_after_returns_ngn) as total_revenue
 FROM fabric_retail
 GROUP BY Customers
 Order BY total_revenue DESC
 LIMIT 10;
 
 SELECT DISTINCT(customer_id) AS Customers,customer_segment,
 SUM(net_revenue_after_returns_ngn) as total_revenue
 FROM fabric_retail
 GROUP BY Customers,customer_segment
 Order BY total_revenue DESC
 LIMIT 20;
 
 SELECT salesperson_id,branch,AVG(quantity_meters) as avg_order_value
 FROM fabric_retail
 GROUP BY salesperson_id,branch
 ORDER BY avg_order_value DESC
 LIMIT 10;
 
SELECT salesperson_id,branch,SUM(net_revenue_after_returns_ngn) as total_revenue
 FROM fabric_retail
 GROUP BY salesperson_id,branch
 ORDER BY total_revenue  DESC
 LIMIT 10;
 
SELECT * 
FROM fabric_retail
WHERE quantity_meters > 10
LIMIT 10;

SELECT * 
FROM fabric_retail
WHERE sales_channel IN ('WhatsApp' ,'Instagram')
limit 10;

SELECT * 
FROM fabric_retail
WHERE year = '2025' AND month_name BETWEEN 'January' AND 'June'
LIMIT 20;

SELECT *
FROM fabric_retail
WHERE fabric_category = 'Lace'
LIMIT 10;

SELECT *
FROM fabric_retail	
WHERE branch = 'Aba' AND order_status = 'Completed'
HAVING payment_method LIKE '%Bank Transfer%'
LIMIT 10;

SELECT branch,
SUM(net_revenue_after_returns_ngn) as total_revenue,
SUM(net_profit_after_returns_ngn) as total_profit,
AVG(quantity_meters) as average_order_sold 
FROM fabric_retail
GROUP BY branch 
ORDER BY total_profit DESC;

SELECT *
FROM fabric_retail
LIMIT 10 ;

SELECT fabric_category,
AVG(profit_margin) as Average_profit_margin
FROM fabric_retail
GROUP BY fabric_category
ORDER BY Average_profit_margin DESC;

SELECT customer_segment,
COUNT(order_id) as order_count
FROM fabric_retail
GROUP BY customer_segment
ORDER BY order_count DESC;

SELECT salesperson_id,
SUM(net_profit_after_returns_ngn) as total_profit
FROM fabric_retail
GROUP BY salesperson_id
ORDER BY total_profit DESC;

SELECT customer_segment, SUM(net_revenue_after_returns_ngn) as total_revenue
FROM fabric_retail
GROUP BY customer_segment
HAVING SUM(net_revenue_after_returns_ngn) > 20000000
ORDER BY total_revenue DESC;
;

SELECT branch,
(SUM(net_profit_after_returns_ngn)/SUM(net_revenue_after_returns_ngn))*100 AS profit_margins
FROM fabric_retail
GROUP BY branch
HAVING profit_margins > 20
ORDER BY profit_margins DESC;

SELECT * 
FROM fabric_retail;

SHOW COLUMNS
FROM fabric_retail;

SELECT fabric_category
FROM fabric_retail;

WITH category_profit AS ( 
SELECT 
fabric_category,
SUM(net_profit_after_returns_ngn) as total_profit
FROM fabric_retail
GROUP BY fabric_category)
SELECT fabric_category,
total_profit,
RANK() OVER ( ORDER BY total_profit DESC) AS profit_rank
FROM category_profit;



SELECT fabric_category, SUM(net_profit_after_returns_ngn) AS total_profit,
RANK() OVER (PARTITION BY fabric_category
ORDER BY total_profit DESC) AS profit_rank
GROUP BY fabric_category;

WITH discount AS (
SELECT *,
AVG(discount_amount_ngn) OVER (PARTITION BY fabric_category) AS average_discount
FROM fabric_retail)
SELECT *
FROM discount
HAVING discount_amount_ngn > average_discount
;

SELECT month_name,year,SUM(net_revenue_after_returns_ngn) as total_revenue
FROM fabric_retail
GROUP BY month_name,year
ORDER BY total_revenue DESC;