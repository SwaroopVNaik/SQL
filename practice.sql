-- We have to always follow this order in SELECT CLAUSE
-- 1) SELECT , 2) FROM , 3) WHERE , 4) ORDER

-- if use astrik it will display all the columns
-- we can chnage coloumn name by using AS (alias)
-- to add space in colomn name we use quotes (" " or ' ')

-- SELECT *
-- FROM customers
-- WHERE customer_id = 1
-- ORDER BY first_name;

SELECT 
	last_name, 
	first_name, 
	points, 
	(points + 10) * 100 AS "discount factor"
    -- we can change BODMAS rule by adding paranthesis().
FROM customers;

-- With the help of distinct keyword we can display only unique values.

SELECT DISTINCT state 
FROM customers;

-- Question 1 : Return all the products name, unit price and new price 
-- (unit price * 1.1)

SELECT
	name,
    unit_price, 
    (unit_price * 1.1) AS 'new price'
FROM products;

-- WHERE Clause in SQL 
-- We use WHERE to filter data

-- Greater then > Operator 
SELECT * FROM customers
WHERE points > 3000;

-- In SQL we must reperesent Dates in Quote
SELECT * FROM customers 
WHERE birth_date > '1990-01-01';

-- Equals to = Operator
SELECT * FROM customers 
WHERE state = 'VA';

-- Not Equals Operator != or <> 
SELECT * FROM customers
WHERE state <> 'va';

-- Question 2 : Get the orders placed this year 
SELECT * FROM orders
WHERE order_date >= '2019-01-01';

-- AND, OR, NOT Operations 
-- Precedence of Binary Operation AND > OR > NOT
-- We can add Paranthesis() and change the order

-- AND (Both Condition must be True)
SELECT * FROM customers
WHERE birth_date >= '1990-01-01' AND points > 1000;

-- OR (Any One Condition Must be True) 
SELECT * FROM customers 
WHERE birth_date >= '1990-01-01' or 
	 (points > 1000 AND state = 'VA');

-- NOT (it does inverse (opposite of condition))
SELECT * FROM customers 
WHERE NOT (birth_date > '1990-01-01' or points > 1000);

-- Question 3 : From the order_items table , 
-- get the items  for order #6 
-- where the total price is greater then 30

SELECT * 
FROM order_items 
WHERE order_id = 6 AND (unit_price * quantity > 30);

-- IN Operator 

-- Use IN Operator when we have to compare an attribute with list of values

SELECT * FROM customers 
WHERE state IN ('VA', 'FL', 'GA');

-- IN using NOT Operator 
SELECT * FROM customers 
WHERE state NOT IN ('VA', 'FL', 'GA');

-- Question 4 : Return Products with Quatity in stock equal to 49, 38, 72

SELECT * FROM products
WHERE quantity_in_stock IN (49, 38, 72);

-- BETWEEN Operator

-- Whenever we are comparing attributes with range of values, 
-- we can use BETWEEN Operator

SELECT * FROM customers 
WHERE points BETWEEN 1000 and 3000;

-- Question 5 : 
-- Return Customers born BETWEEN 1/1/1990 and 1/1/2000

SELECT * FROM customers
WHERE birth_date BETWEEN '1990-01-01' AND '2000-01-01';

-- LIKE Operator

-- %b any number of character 
-- _y based on number of underscore = characters 

-- b% filtering customers whose last name start with b
SELECT * FROM customers
WHERE last_name LIKE 'b%';

-- %b% filtering customers whose last name has any number of characters 
-- before b and after b 
SELECT * FROM customers
WHERE last_name LIKE '%B%';

-- _ number of character before y 
SELECT * FROM customers
WHERE last_name LIKE '_____y';

-- b_____y number of characters between b and y 
SELECT * FROM customers
WHERE last_name LIKE 'b____y';
 
-- Question 6(A) : Get the customers whose addresses contain TRAIL or AVENUE 
SELECT * FROM customers 
WHERE address LIKE '%trail%' OR 
	  address LIKE '%avenue%';
      
-- Question 6(B) : phone numbers end with 9
SELECT * FROM customers 
WHERE phone LIKE '%9';

-- Question 6(B) : phone numbers end with 9 using NOT Operator
SELECT * FROM customers 
WHERE phone NOT LIKE '%9';

-- The REGEXP Operator

-- REGEXP -> Regular Expression.
-- REGEXP Operator are very powerfull to search strings.

-- using LIKE (OLD METHOD)
SELECT * FROM customers 
WHERE last_name LIKE '%field%';

-- using REGEXP (NEW METHOD)
SELECT * FROM customers 
WHERE last_name REGEXP 'field';

-- ^ To Represent beginning of the String 
SELECT * FROM customers
WHERE last_name REGEXP '^field';

-- $ To Represent END of the String 
SELECT * FROM customers
WHERE last_name REGEXP 'field$';

-- | to check to multiple words present in string (logical OR)
SELECT * FROM customers
WHERE last_name REGEXP 'field$|mac|rose';

-- To check any charcter listed in [abcd] 
SELECT * FROM customers
WHERE last_name REGEXP '[gim]e';

-- To check any charcter listed in Range[a-f]
SELECT * FROM customers
WHERE last_name REGEXP '[a-f]e';

-- Question 7 : Get the customer whose 
-- first name are ELKA or AMBUR 
-- last name end with EY or ON 
-- last name starts with MY or contains SE 
-- last name contain B followed by R or U 

-- first name are ELKA or AMBUR 
SELECT * FROM customers
WHERE first_name REGEXP '^elka|^ambur';

-- last name end with EY or ON 
SELECT * FROM customers
WHERE last_name REGEXP 'ey$|on$';

-- last name starts with MY or contains SE 
SELECT * FROM customers 
WHERE last_name REGEXP '^my|se';

-- last name contain B followed by R or U 

-- Method -> 1
SELECT * FROM customers
WHERE last_name REGEXP 'b[ru]';

-- Method -> 2
SELECT * FROM customers
WHERE last_name REGEXP 'br|bu';

-- This IS NULL Operator

SELECT * FROM customers
WHERE phone IS NULL;

-- This IS NULL Operator Using NOT 

SELECT * FROM customers
WHERE phone IS NOT NULL;

-- Question 10 : Get the orders that are not shipped

SELECT * FROM orders
WHERE shipped_date IS NULL;

-- The ORDER BY Clause 

-- ORDER BY first_name
SELECT * FROM customers
ORDER BY first_name;

-- ORDER BY first_name descending 
SELECT * FROM customers
ORDER BY first_name DESC;

-- ORDER BY multiple column attributes 
SELECT * FROM customers
ORDER BY state, first_name;

-- ORDER BY multiple column attributes by adding descding
SELECT * FROM customers
ORDER BY state DESC , first_name DESC;
