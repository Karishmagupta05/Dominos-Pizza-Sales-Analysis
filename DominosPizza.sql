

CREATE DATABASE DominosDB;

use DominosDB;

-- View
Select * from pizzasales;


--  Total Revenue:
SELECT ROUND(SUM(total_price),2) AS Total_Revenue FROM pizzasales;

--  Average Order Value(AOV)
SELECT (SUM(total_price) / COUNT(DISTINCT order_id)) AS Avg_order_Value FROM pizzasales;

--  Total Pizzas Sold
SELECT SUM(quantity) AS Total_pizza_sold FROM pizza_sales;

-- Pizzas per Order
SELECT 
    ROUND(SUM(quantity) / COUNT(DISTINCT order_id), 2) AS pizzas_per_order
FROM pizzasales;

--  Total Orders
SELECT COUNT(DISTINCT order_id) AS Total_Orders FROM pizza_sales;

-- Check for NULL values
SELECT *
FROM pizzasales
WHERE order_date IS NULL
   OR order_id IS NULL
   OR pizza_name IS NULL;

-- Duplicate Orders Check   
SELECT order_id, COUNT(*)
FROM pizzasales
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Top 5 Best Sellers by Total Pizzas Sold
SELECT 
    pizza_name,
    SUM(quantity) AS total_pizza_sold
FROM pizzasales
GROUP BY pizza_name
ORDER BY total_pizza_sold DESC
LIMIT 5;

-- Bottom 5 Best Sellers by Total Pizzas Sold
SELECT 
    pizza_name,
    SUM(quantity) AS total_pizza_sold
FROM pizzasales
GROUP BY pizza_name
ORDER BY total_pizza_sold ASC
LIMIT 5;

-- Total Pizzas Sold by Pizza Category
SELECT pizza_category, SUM(quantity) as Total_Quantity_Sold
FROM pizzasales
GROUP BY pizza_category
ORDER BY Total_Quantity_Sold DESC;

-- Revenue by Pizza Category
SELECT 
    pizza_category,
    ROUND(SUM(total_price), 2) AS revenue
FROM pizzasales
GROUP BY pizza_category
ORDER BY revenue DESC;

-- Revenue by Pizza Size
SELECT 
    pizza_size,
    ROUND(SUM(total_price), 2) AS revenue
FROM pizzasales
GROUP BY pizza_size
ORDER BY revenue DESC;







