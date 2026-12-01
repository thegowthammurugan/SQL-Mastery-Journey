CREATE OR REPLACE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    payment_mode VARCHAR(20),
    amount DECIMAL(10,2),
    discount_pct INT,
    delivery_city VARCHAR(50)
);

SELECT * FROM orders;

INSERT INTO orders
(order_id, customer_name, payment_mode, amount, discount_pct, delivery_city)
VALUES
(301, 'Deepa', 'UPI', 1200, 10, 'Coimbatore'),
(302, 'Santhosh', 'Card', 450, NULL, 'Chennai'),
(303, 'Ramya', 'Cash', 2500, 15, 'Madurai'),
(304, 'Vignesh', 'UPI', 800, 0, 'Coimbatore'),
(305, 'Nandhini', 'Card', 1200, NULL, 'Tiruchirappalli'),
(306, 'Harish', 'Cash', 350, 5, NULL);

-- Question 1: Select Specific Columns (SELECT)
-- Problem: Fetch customer_name and amount for all rows in the orders table.
SELECT customer_name, amount
FROM orders;

-- Question 2: Unique Payment Modes (DISTINCT)
-- Problem: List all distinct payment modes used across orders.
SELECT DISTINCT payment_mode
FROM orders;

-- Question 3: Filter Above a Threshold (WHERE)
-- Problem: Find all orders where amount is greater than 1000.
SELECT customer_name, amount
FROM orders
WHERE amount > 1000;

-- Question 4: Sort by Order Amount (ORDER BY ASC)
-- Problem: Show all orders sorted by amount from lowest to highest.
SELECT order_id, customer_name, amount
FROM orders
ORDER BY amount ASC;

-- Question 5: Filter by City and Sort (WHERE + ORDER BY DESC)
-- Problem: List orders delivered to Coimbatore, sorted by amount from highest to lowest.
SELECT order_id, customer_name, amount, delivery_city
FROM orders
WHERE delivery_city = 'Coimbatore'
ORDER BY amount DESC;

-- Question 6: Two Conditions Together (AND)
-- Problem: Find UPI orders with an amount of 1000 or more.
SELECT order_id, customer_name, payment_mode, amount
FROM orders
WHERE payment_mode = 'UPI' AND amount >= 1000;

SELECT customer_name, payment_mode, amount
FROM orders
WHERE payment_mode ='UPI';

-- Question 7: Either Payment Mode (OR)
-- Problem: Retrieve orders paid by UPI or Cash.
SELECT order_id, customer_name, payment_mode
FROM orders
WHERE payment_mode = 'UPI' OR payment_mode = 'Cash';

-- Question 8: Exclude Cash Orders (NOT)
-- Problem: Find all orders where payment_mode is not Cash.
SELECT order_id, customer_name, payment_mode
FROM orders
WHERE NOT payment_mode = 'Cash';

-- Question 9: Top 3 Highest Orders (ORDER BY + LIMIT)
-- Problem: Get the 3 highest-value orders.
SELECT order_id, customer_name, payment_mode, amount
FROM orders
ORDER BY amount DESC
LIMIT 3;

-- Question 10: Missing Discount & Column Aliases (IS NULL + AS)
-- Problem: Find orders where discount_pct is NULL, and show customer_name as buyer and amount as order_total.
SELECT customer_name AS buyer, amount AS order_total, discount_pct
FROM orders
WHERE discount_pct IS NULL;


-- Question 11: Missing Delivery City Check (WHERE ... IS NULL)
-- Scenario: Customer support needs a list of orders where delivery_city is missing (NULL) so they can confirm the address before dispatch.
SELECT *
FROM orders
WHERE delivery_city IS NULL;


-- Question 12: Discounted High-Value Check (WHERE + AND + ORDER BY + Alias)
-- Scenario: Finance wants Card or UPI orders with amount >= 800 and a known non-null discount_pct, sorted by amount descending, with amount aliased as gross_amount.
SELECT order_id, customer_name, payment_mode, amount AS gross_amount, delivery_city
FROM orders
WHERE (payment_mode = 'Card' OR payment_mode = 'UPI')
AND amount >= 800
AND discount_pct IS NOT NULL
ORDER BY amount DESC;



-- Question 13: Interview Question — NULL vs. 0 in discount_pct
-- Scenario: In an interview, you are asked why WHERE discount_pct > 0 does not return order 304 (discount_pct = 0) or orders 302 and 305 (discount_pct = NULL).
SELECT order_id, customer_name, amount, discount_pct
FROM orders
WHERE discount_pct > 0;


-- Question 14: Interview Question — Ties When Using ORDER BY and LIMIT
-- Scenario: An interviewer points out that orders 301 and 305 both have amount = 1200, and asks how LIMIT 2 behaves when ORDER BY amount DESC has a tie.
SELECT order_id, customer_name, amount
FROM orders
ORDER BY amount DESC, order_id ASC
LIMIT 2;


-- Question 15: Interview Question — Logical Query Processing Order
-- Scenario: An interviewer asks you to trace the logical order in which SQL processes SELECT, FROM, WHERE, and ORDER BY in a basic query.
SELECT customer_name AS buyer, amount
FROM orders
WHERE amount >= 800
ORDER BY amount DESC;
