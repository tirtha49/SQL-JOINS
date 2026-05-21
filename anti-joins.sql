
SELECT * FROM customers

SELECT * FROM orders


--           LEFT ANTI JOIN
-------------------------------------------
/* Returns row from the left that has NO MATCH in right */

/* Customers who haven't place any order */

SELECT 
	c.id,
	c.first_name,
	o.order_id,
	o.order_date
FROM customers AS c
LEFT JOIN
orders AS o
ON
c.id=o.customer_id 
WHERE
o.customer_id is NULL


--           RIGT ANTI JOIN
-------------------------------------------
/* Returns row from the RIGHT that has NO MATCH in LEFT */

/* Get all orders without any customers */

SELECT 
	c.id,
	c.first_name,
	o.order_id,
	o.order_date
FROM customers AS c
RIGHT JOIN
orders AS o
ON
c.id=o.customer_id 
WHERE
c.id is NULL


--           FULL ANTI JOIN
-------------------------------------------
/* Returns only Rows that don't Match in both tables */

/* Get all orders without any customers AND customers without orders */

SELECT *
FROM customers AS c
FULL JOIN
orders AS o
ON
c.id=o.customer_id 
WHERE 
c.id IS NULL 
OR
o.customer_id IS NULL


/* Get all customers along with their orders,
but only for customers who have placed an order */

SELECT 
	c.id,
	c.first_name,
	o.order_id,
	o.order_date
FROM
customers AS c
INNER JOIN
orders AS o
ON
c.id=o.customer_id

/* Without using INNER JOIN */

SELECT 
	c.id,
	c.first_name,
	o.order_id,
	o.order_date
FROM
customers AS c
LEFT JOIN
orders AS o
ON
c.id=o.customer_id
WHERE
o.customer_id IS NOT NULL