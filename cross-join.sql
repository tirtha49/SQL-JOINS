
USE MyDatabase

SELECT * FROM customers

SELECT * FROM orders

--       CROSS JOIN
----------------------------
SELECT * FROM customers CROSS JOIN orders
ORDER BY id, customer_id