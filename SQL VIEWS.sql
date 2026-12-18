USE hardware_store;

-- 1. Total revenue by customer: customer name and total revenue
SELECT
    c.name AS customer_name,
    SUM(o.amount) AS total_revenue
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_revenue DESC;

-- 2. Customers with at least 3 orders: customer name and order count
SELECT
    c.name AS customer_name,
    COUNT(o.order_id) AS order_count
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) >= 3
ORDER BY order_count DESC, c.name;

-- 3. Average order value per customer: customer name and average amount
SELECT
    c.name AS customer_name,
    AVG(o.amount) AS average_order_value
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY average_order_value DESC;

-- 4. Total revenue by product: product name and total revenue
SELECT
    p.product_name,
    SUM(o.amount) AS total_revenue
FROM products AS p
JOIN orders AS o
    ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;

-- 5. Total quantity sold by product: product name and total quantity sold
SELECT
    p.product_name,
    SUM(o.quantity) AS total_quantity_sold
FROM products AS p
JOIN orders AS o
    ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC;

-- 6. Number of orders per day: order date and order count
SELECT
    order_date,
    COUNT(*) AS order_count
FROM orders
GROUP BY order_date
ORDER BY order_date;

-- 7. Total sales per day: order date and daily sales amount
SELECT
    order_date,
    SUM(amount) AS daily_sales_amount
FROM orders
GROUP BY order_date
ORDER BY order_date;

-- 8. Total payments by payment method: payment method and total collected
SELECT
    payment_method,
    SUM(payment_amount) AS total_collected
FROM payments
GROUP BY payment_method
ORDER BY total_collected DESC;

-- 9. Total payments per day: payment date and total payment amount
SELECT
    payment_date,
    SUM(payment_amount) AS total_payment_amount
FROM payments
GROUP BY payment_date
ORDER BY payment_date;

-- 10. Shipment summary by carrier: carrier, shipment count,
--     first shipping date, and last shipping date
SELECT
    carrier,
    COUNT(*) AS shipment_count,
    MIN(shipping_date) AS first_shipping_date,
    MAX(shipping_date) AS last_shipping_date
FROM shipments
GROUP BY carrier
ORDER BY shipment_count DESC;
