
SELECT * FROM customers

SELECT * FROM orders

--                 INNER JOIN
--------------------------------------------------
-- Returns only matching rows from both tables

/* Get all customers along with their orders but 
only for customers who have placed an order  */ 

SELECT 
	c.id, 
	c.first_name, 
	o.order_id,
	o.sales
FROM customers AS c 
INNER JOIN 
orders AS o
ON 
c.id=o.customer_id


--                 LEFT JOIN
-----------------------------------------------
/* Returns All rows from left table +
rows with matching from right table */

/* Get all customers along with their 
orders including those without orders */

SELECT 
	c.id, 
	c.first_name, 
	o.order_id,
	o.sales
FROM customers AS c 
LEFT JOIN 
orders AS o
ON 
c.id=o.customer_id


--                RIGHT JOIN
-----------------------------------------------
/* Returns All rows from RIGHT table +
rows with matching from LEFT table */

/* Get all customers along with their 
orders including those without matching customers */

SELECT 
	c.id, 
	c.first_name, 
	o.order_id,
	o.sales
FROM customers AS c 
RIGHT JOIN 
orders AS o
ON 
c.id=o.customer_id


--                FULL JOIN
-----------------------------------------------
/* Returns All rows from BOTH table */

SELECT
	c.id, 
	c.first_name, 
	o.order_id,
	o.sales
FROM customers AS c
FULL JOIN
orders AS o
ON
c.id=o.customer_id