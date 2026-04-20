SELECT 
    CONCAT(LEFT(c.customer_name, 1), REPEAT('*', LENGTH(c.customer_name) - 1)) AS customer_name,
    CONCAT(LEFT(e.employee_name, 1), REPEAT('*', LENGTH(e.employee_name) - 1)) AS employee_name,
    o.order_date,
    CONCAT(LEFT(p.product_name, 1), REPEAT('*', LENGTH(p.product_name) - 1)) AS product_name,
    oi.quantity,
    oi.unit_price,
    oi.discount,
    (oi.quantity * oi.unit_price) - (oi.quantity * oi.unit_price * oi.discount / 100) AS total
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
JOIN 
    employees e ON o.employee_id = e.employee_id
JOIN 
    order_items oi ON o.order_id = oi.order_id
JOIN 
    products p ON oi.product_id = p.product_id
WHERE 
    o.order_date BETWEEN '2015-01-01' AND '2015-12-31'
ORDER BY 
    o.order_date DESC, 
    c.customer_name ASC
LIMIT 100; 

SELECT 
    CONCAT(LEFT(c.customer_name, 1), REPEAT('*', LENGTH(c.customer_name) - 1)) AS customer_name,
    CONCAT(LEFT(e.employee_name, 1), REPEAT('*', LENGTH(e.employee_name) - 1)) AS employee_name,
    o.order_date,
    CONCAT(LEFT(p.product_name, 1), REPEAT('*', LENGTH(p.product_name) - 1)) AS product_name,
    SUM(oi.quantity) AS total_quantity,
    SUM(oi.unit_price) AS total_price,
    SUM(oi.unit_price * oi.quantity) AS total_cost,
    SUM((oi.quantity * oi.unit_price) - (oi.quantity * oi.unit_price * oi.discount / 100)) AS total_revenue
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
JOIN 
    employees e ON o.employee_id = e.employee_id
JOIN 
    order_items oi ON o.order_id = oi.order_id
JOIN 
    products p ON oi.product_id = p.product_id
WHERE 
    o.order_date BETWEEN '2015-01-01' AND '2015-12-31'
GROUP BY 
    c.customer_name, 
    e.employee_name, 
    o.order_date, 
    p.product_name
ORDER BY 
    o.order_date DESC, 
    c.customer_name ASC
LIMIT 100;

SELECT 
    CONCAT(LEFT(c.customer_name, 1), REPEAT('*', LENGTH(c.customer_name) - 1)) AS customer_name,
    CONCAT(LEFT(e.employee_name, 1), REPEAT('*', LENGTH(e.employee_name) - 1)) AS employee_name,
    o.order_date,
    CONCAT(LEFT(p.product_name, 1), REPEAT('*', LENGTH(p.product_name) - 1)) AS product_name,
    oi.quantity,
    oi.unit_price,
    SUM(oi.unit_price * oi.quantity) AS total_cost,
    SUM((oi.quantity * oi.unit_price) - (oi.quantity * oi.unit_price * oi.discount / 100)) AS total_revenue
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
JOIN 
    employees e ON o.employee_id = e.employee_id
JOIN 
    order_items oi ON o.order_id = oi.order_id
JOIN 
    products p ON oi.product_id = p.product_id
WHERE 
    o.order_date BETWEEN '2015-01-01' AND '2015-12-31'
    AND c.customer_id IN (SELECT customer_id FROM orders WHERE order_date BETWEEN '2015-01-01' AND '2015-12-31')
GROUP BY 
    c.customer_name, 
    e.employee_name, 
    o.order_date, 
    p.product_name, 
    oi.quantity, 
    oi.unit_price
ORDER BY 
    o.order_date DESC, 
    c.customer_name ASC
LIMIT 100;

SELECT 
    CONCAT(LEFT(c.customer_name, 1), REPEAT('*', LENGTH(c.customer_name) - 1)) AS customer_name,
    CONCAT(LEFT(e.employee_name, 1), REPEAT('*', LENGTH(e.employee_name) - 1)) AS employee_name,
    o.order_date,
    CONCAT(LEFT(p.product_name, 1), REPEAT('*', LENGTH(p.product_name) - 1)) AS product_name,
    SUM(oi.quantity * oi.unit_price * (1 - oi.discount / 100)) AS total_revenue
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
JOIN 
    employees e ON o.employee_id = e.employee_id
JOIN 
    order_items oi ON o.order_id = oi.order_id
JOIN 
    products p ON oi.product_id = p.product_id
WHERE 
    o.order_date BETWEEN '2015-01-01' AND '2015-12-31'
    AND c.customer_id IN (SELECT customer_id FROM orders WHERE order_date BETWEEN '2015-01-01' AND '2015-12-31')
GROUP BY 
    c.customer_name, 
    e.employee_name, 
    o.order_date, 
    p.product_name
ORDER BY 
    o.order_date DESC, 
    c.customer_name ASC
LIMIT 100;