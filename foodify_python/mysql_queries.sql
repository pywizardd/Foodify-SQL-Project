-- Foodify — Python + SQL Analytics
-- MySQL versions of the queries used in foodify_analysis.py
-- Table names assume you've imported customers.csv, restaurants.csv, riders.csv,
-- orders.csv, deliveries.csv as tables with matching names and columns.

-- Change 'foodify' below to whatever you named your database when you imported the CSVs.
USE foodify;


-- 1. Monthly revenue trend
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       ROUND(SUM(total_amount), 2) AS revenue,
       COUNT(*) AS total_orders
FROM orders
WHERE order_status = 'Completed'
GROUP BY month
ORDER BY month;


-- 2. Top 10 restaurants by revenue
SELECT r.restaurant_name, r.city,
       ROUND(SUM(o.total_amount), 2) AS revenue,
       COUNT(*) AS orders
FROM orders o
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
WHERE o.order_status = 'Completed'
GROUP BY r.restaurant_name, r.city
ORDER BY revenue DESC
LIMIT 10;


-- 3. Delivery status breakdown
SELECT delivery_status, COUNT(*) AS total
FROM deliveries
GROUP BY delivery_status;


-- 4. Revenue by city
SELECT r.city, ROUND(SUM(o.total_amount), 2) AS revenue, COUNT(*) AS orders
FROM orders o
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
WHERE o.order_status = 'Completed'
GROUP BY r.city
ORDER BY revenue DESC;


-- 5. Top 10 riders by completed deliveries
SELECT ri.rider_name, COUNT(*) AS completed_deliveries
FROM deliveries d
JOIN riders ri ON d.rider_id = ri.rider_id
WHERE d.delivery_status = 'Delivered'
GROUP BY ri.rider_name
ORDER BY completed_deliveries DESC
LIMIT 10;


-- 6. Repeat customers (5+ completed orders)
SELECT customer_id, COUNT(*) AS order_count
FROM orders
WHERE order_status = 'Completed'
GROUP BY customer_id
HAVING order_count >= 5
ORDER BY order_count DESC;
