-- CREATE TABLE Query
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock_qty INT,
    supplier_city VARCHAR(50)
);

-- Insert into values in Products table
INSERT INTO Products
(product_id, product_name, category, price, stock_qty, supplier_city)
VALUES
(1, 'Notebook', 'Stationery', 120, 50, 'Chennai'),
(2, 'Ball Pen', 'Stationery', 25, 200, 'Chennai'),
(3, 'Desk Lamp', 'Electronics', 950, 15, 'Bengaluru'),
(4, 'USB Cable', 'Electronics', 250, NULL, 'Hyderabad'),
(5, 'Water Bottle', 'Kitchen', 400, 30, NULL),
(6, 'Coffee Mug', 'Kitchen', 250, 80, 'Coimbatore');

-- Show me the table
SELECT * FROM Products;

-- Question 1: Read All Columns (SELECT *)
SELECT * FROM Products;

-- Question 2: Unique Categories (DISTINCT)
-- Problem: List all unique product categories without duplicates.
SELECT DISTINCT category 
FROM Products;

-- Question 3: Products with Low Stock (WHERE)
SELECT * FROM products
WHERE stock_qty < 50;

-- Question 3: Filter by Exact Match (WHERE)
-- Problem: Find all products in the Kitchen category.
SELECT * FROM products
WHERE category = 'Kitchen';


-- Question 4: Combine Conditions (AND)
-- Problem: Find Stationery products whose price is 100 or less.
SELECT * FROM products
WHERE category = 'Stationery' AND price <= 100;

-- Question 5: Sort Descending (ORDER BY DESC)
-- Problem: Show all products sorted by price from highest to lowest.
SELECT product_name, price FROM products
ORDER BY price DESC;

-- Question 6: Sort Ascending (ORDER BY ASC)
-- Problem: Show all products sorted by price from lowest to highest.
SELECT product_name, price FROM products
ORDER BY price ASC;

-- Question 6: Either Condition True (OR)
-- Problem: List products that are either in Electronics or cost less than 150.
SELECT * FROM products
WHERE category = 'Electronics' OR price < 150;

-- Question 7: Negate a Condition (NOT)
-- Problem: Find all products that are not in the Stationery category.
SELECT * FROM  products
WHERE NOT category = 'Stationery';

-- Question 8: Top N Rows (LIMIT)
-- Problem: Retrieve the 2 most expensive products.
SELECT product_name, price
FROM products
ORDER BY price DESC
LIMIT 2;

-- Question 9: Missing Values (IS NULL)
-- Problem: Find all products where stock_qty is missing (NULL).
SELECT product_name, stock_qty
FROM products
WHERE stock_qty IS NULL;

--Question 10: Column Aliases (AS)
-- Problem: Display product_name as item_name and price as unit_price_inr
SELECT product_name AS item_name, price AS unit_price_inr
FROM products;

-- Question 11: Inventory Restock Check (WHERE + IS NULL / comparison)
-- Scenario: Warehouse staff need to review items with unknown stock (NULL) or 20 or fewer units left. Write a query to get those products.
SELECT product_name, stock_qty
FROM products
WHERE stock_qty IS NULL OR stock_qty < 20;

SELECT * FROM products;

-- Question 12: Ranked Catalog View (WHERE + ORDER BY + LIMIT + Alias)
-- Scenario: A merchandising team wants the top 3 highest-priced products from Chennai or Coimbatore, with price labeled selling_price. Write query to get those products
SELECT product_name, supplier_city, price AS selling_price
FROM products
WHERE supplier_city = 'Chennai' OR supplier_city = 'Coimbatore'
ORDER BY price DESC
LIMIT 3;

-- Question 13: Interview Question — Why WHERE x = NULL Fails
-- Scenario: In a SQL interview, you are asked why SELECT * FROM products WHERE supplier_city = NULL; returns zero rows even though two rows have NULL in supplier_city.
SELECT product_name, supplier_city
FROM products
WHERE supplier_city IS NULL;

-- Question 14: Interview Question — SELECT DISTINCT Across Multiple Columns
-- Scenario: An interviewer asks what SELECT DISTINCT category, supplier_city FROM products; returns
SELECT DISTINCT category, supplier_city
FROM products;

-- Question 15: Interview Question — Execution Order (WHERE vs. ORDER BY)
-- Scenario: In an interview, you are asked why a column alias defined in SELECT might not work inside WHERE, even though it works in ORDER BY in many SQL engines.
SELECT product_name,
       price AS item_price
FROM products
WHERE price >= 250
ORDER BY item_price DESC;
