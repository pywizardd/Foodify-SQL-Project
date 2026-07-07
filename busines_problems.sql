-- Q1: Top 5 customers by total amount spent
SELECT 
    customers.customer_id, 
    customer_name,
    SUM(total_amount) AS total_spent
FROM customers
JOIN orders 
    ON customers.customer_id = orders.customer_id
GROUP BY orders.customer_id, customer_name
ORDER BY total_spent DESC
LIMIT 5;

-- Q2: Customers who haven't ordered in the last 6 months (churn candidates)
SELECT 
    customers.customer_id, 
    customer_name
FROM customers
LEFT JOIN orders 
    ON customers.customer_id = orders.customer_id 
    AND order_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
WHERE order_id IS NULL;

-- Q3: Each customer's most frequently ordered food category
SELECT 
    customer_id, 
    order_item, 
    order_count
FROM (
    SELECT 
        customer_id, 
        order_item, 
        COUNT(*) AS order_count,
        RANK() OVER (
            PARTITION BY customer_id
            ORDER BY COUNT(*) DESC
        ) AS rnk
    FROM orders
    GROUP BY customer_id, order_item
) AS ranked
WHERE rnk = 1;

-- Q4: Rank customers based on total orders placed
SELECT 
    customers.customer_id, 
    customer_name, 
    COUNT(order_id) AS total_orders,
    RANK() OVER (ORDER BY COUNT(order_id) DESC) AS rnk
FROM customers
JOIN orders 
    ON customers.customer_id = orders.customer_id
GROUP BY 
    customers.customer_id, 
    customer_name
ORDER BY rnk;

-- Q5: Top 5 restaurants by total revenue
SELECT 
    restaurants.restaurant_id, 
    restaurant_name, 
    SUM(total_amount) AS total_revenue
FROM restaurants
JOIN orders 
    ON restaurants.restaurant_id = orders.restaurant_id
GROUP BY 
    restaurants.restaurant_id, 
    restaurant_name
ORDER BY total_revenue DESC
LIMIT 5;

-- Q6: Restaurants with average order value above platform average
SELECT 
    restaurants.restaurant_id, 
    restaurant_name, 
    AVG(total_amount) AS avg_order_value
FROM restaurants
JOIN orders 
    ON restaurants.restaurant_id = orders.restaurant_id
GROUP BY 
    restaurants.restaurant_id, 
    restaurant_name
HAVING AVG(total_amount) > (
    SELECT AVG(total_amount) 
    FROM orders
)
ORDER BY avg_order_value DESC;

-- Q7: Rank restaurants within each city by revenue
SELECT 
    restaurants.restaurant_id, 
    restaurant_name, 
    city,
    SUM(total_amount) AS total_revenue,
    DENSE_RANK() OVER (
        PARTITION BY city 
        ORDER BY SUM(total_amount) DESC
    ) AS city_rank
FROM restaurants
JOIN orders 
    ON restaurants.restaurant_id = orders.restaurant_id
GROUP BY 
    restaurants.restaurant_id, 
    restaurant_name, 
    city
ORDER BY city, city_rank;

-- Q8: Most popular ordering time slot
SELECT 
    CASE 
        WHEN order_time BETWEEN '06:00:00' AND '12:00:00' THEN 'Morning'
        WHEN order_time BETWEEN '12:00:00' AND '17:00:00' THEN 'Afternoon'
        WHEN order_time BETWEEN '17:00:00' AND '21:00:00' THEN 'Evening'
        ELSE 'Night'
    END AS time_slot,
    COUNT(*) AS total_orders
FROM orders
GROUP BY time_slot
ORDER BY total_orders DESC;

-- Q9: Total revenue and orders by city
SELECT 
    city, 
    SUM(total_amount) AS total_revenue, 
    COUNT(order_id) AS order_count
FROM restaurants
JOIN orders 
    ON restaurants.restaurant_id = orders.restaurant_id
GROUP BY city
ORDER BY total_revenue DESC;

-- Q10: Month over month revenue change
SELECT 
    month,
    total_revenue,
    LAG(total_revenue) OVER (ORDER BY month) AS prev_month_revenue,
    total_revenue - LAG(total_revenue) OVER (ORDER BY month) AS revenue_change
FROM (
    SELECT 
        DATE_FORMAT(order_date, '%Y-%m') AS month,
        SUM(total_amount) AS total_revenue
    FROM orders
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
) AS monthly_revenue
ORDER BY month;

-- Q11: Categorize orders by value (Summary)
SELECT 
    CASE 
        WHEN total_amount > 1000 THEN 'High Value'
        WHEN total_amount BETWEEN 500 AND 1000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_category,
    COUNT(*) AS order_count
FROM orders
GROUP BY order_category
ORDER BY order_count DESC;

-- Q11b: Categorize each order individually
SELECT 
    order_id,
    total_amount,
    CASE 
        WHEN total_amount > 1000 THEN 'High Value'
        WHEN total_amount BETWEEN 500 AND 1000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_category
FROM orders;

-- Q12: Orders placed but never delivered
SELECT 
    orders.order_id, 
    order_status, 
    delivery_status
FROM orders
LEFT JOIN deliveries 
    ON orders.order_id = deliveries.order_id
WHERE delivery_status IS NULL;

-- Q13: Average delivery time per rider ranked fastest to slowest
SELECT 
    riders.rider_id, 
    rider_name, 
    SEC_TO_TIME(AVG(TIME_TO_SEC(delivery_time))) AS avg_delivery_time,
    RANK() OVER (ORDER BY AVG(TIME_TO_SEC(delivery_time)) ASC) AS rnk
FROM riders
JOIN deliveries 
    ON riders.rider_id = deliveries.rider_id
GROUP BY 
    riders.rider_id, 
    rider_name
ORDER BY rnk;

-- Q14: Riders flagged for slow delivery time
SELECT 
    riders.rider_id, 
    rider_name, 
    SEC_TO_TIME(AVG(TIME_TO_SEC(delivery_time))) AS avg_delivery_time,
    CASE 
        WHEN AVG(TIME_TO_SEC(delivery_time)) > 720 THEN 'Flag for Review'
        ELSE 'Good'
    END AS status
FROM riders
JOIN deliveries 
    ON riders.rider_id = deliveries.rider_id
GROUP BY 
    riders.rider_id, 
    rider_name
ORDER BY AVG(TIME_TO_SEC(delivery_time)) ASC;

-- Q15: Year wise total revenue and orders
SELECT 
    DATE_FORMAT(order_date, '%Y') AS year,
    SUM(total_amount) AS total_revenue,
    COUNT(*) AS total_orders
FROM orders
GROUP BY year
ORDER BY year;