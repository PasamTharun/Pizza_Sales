SELECT * FROM Pizza_sales 

---KPI's
-- total revenue
SELECT SUM(total_price) as Total_Rev from pizza_sales

-- avg amount spent per order
SELECT SUM(total_price)/COUNT(distinct Order_id) as Avg_Amount_Per_Order from pizza_sales 

-- total Pizzas sold
SELECT SUM(quantity) AS TOTAL_Pizzas_Sold from pizza_sales

-- total Pizzas sold by category
SELECT pizza_category,SUM(quantity) AS TOTAL_Pizzas_Sold FROM pizza_sales
GROUP BY pizza_category

-- TOTAL revenue by pizza category
SELECT pizza_category,SUM(total_price) AS Total_Revenue 
FROM pizza_sales
GROUP BY pizza_category

-- Total NO of orders placed
select Count(distinct order_id) AS total_orders FROM pizza_sales

-- AVG pizzas Per order
SELECT CAST(
			CAST(SUM(quantity) AS DECIMAL(10,2))/CAST(COUNT(distinct order_id) AS DECIMAL(10,2))  
			AS DECIMAL(10,2)) 
			AS Avg_Pizzas_Per_Order 
FROM pizza_sales

--- Chart Requirements
--daily sales trend
SELECT DATENAME(DW,order_date) AS ORDER_DAY,COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY DATENAME(DW,order_date)

--  top 5 best selling pizzas 
SELECT TOP 5 pizza_name,SUM(quantity) AS Total_Quantity_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Quantity_Sold DESC


-- Bottom 5 worst selling pizzas 
SELECT TOP 5 pizza_name,SUM(quantity) AS Total_Quantity_Sold
FROM pizza_sales
GROUP BY Pizza_name
ORDER BY Total_Quantity_Sold ASC

-- HOURLY SALES TREND
SELECT DATEPART(HOUR,order_time) AS ORDER_HOURS,COUNT(DISTINCT order_id) AS Total_Orders 
FROM Pizza_sales
GROUP BY DATEPART(HOUR,order_time) 
ORDER BY ORDER_HOURS

--MONTHLY SALES TREND
SELECT 
	DATEPART(MM,order_date) AS ORDER_MONTH,COUNT(DISTINCT order_id) AS Total_Orders,
	CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_Revenue
FROM pizza_sales
GROUP BY DATEPART(MM,order_date)

-- percentage of sales by pizza category
-- Category Revenue÷Total Revenue×100
SELECT 
	pizza_category,CAST(Sum(total_price) AS DECIMAL(10,2)) AS Total_revenue,
	CAST(Sum(total_price)*100.0/(SELECT SUM(total_price) From pizza_sales WHERE DATEPART(MM,order_date)=5) AS DECIMAL(10,2))
	AS Percentage_of_Sales
FROM pizza_sales
--FOR MONTH WISE PERCENTAGE OF SALES BY PIZZA CATEGORY
WHERE DATEPART(MM,order_date)=5
GROUP BY pizza_category

-- PIZZA SIZE WISE SALES percentage
SELECT Pizza_size,CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_Revenue,
CAST(SUM(total_price)*100.0/(SELECT SUM(total_price) FROM pizza_sales WHERE DATEPART(Q,order_date)=1) AS DECIMAL(10,2)) 
AS Percentage_of_Sales 
FROM pizza_sales
WHERE DATEPART(Q,order_date)=1
GROUP BY pizza_size
ORDER BY Percentage_of_Sales DESC





