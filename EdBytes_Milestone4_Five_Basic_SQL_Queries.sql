-- EdBytes Milestone 4: Five Basic SQL Questions
-- Database: SQLite | Data: synthetic practice records from supplied practice.sql
-- Run this entire file in a fresh SQLite database.

-- 1) Supplied schema and synthetic inserts
CREATE TABLE products(id INTEGER PRIMARY KEY,name TEXT,price REAL);
CREATE TABLE orders(id INTEGER PRIMARY KEY,region TEXT,total_amount REAL);
CREATE TABLE customers(id INTEGER PRIMARY KEY,name TEXT,total_spent REAL);

INSERT INTO products VALUES
  (1,'Sample book',600),
  (2,'Sample pen',100),
  (3,'Sample bag',1200);

INSERT INTO orders VALUES
  (1,'West',1000),
  (2,'East',700),
  (3,'West',300);

INSERT INTO customers VALUES
  (1,'Sample A',900),
  (2,'Sample B',1800);

-- REQUIRED QUERY 1: Find products priced above 500.
SELECT id, name, price
FROM products
WHERE price > 500
ORDER BY price DESC;

-- REQUIRED QUERY 2: Count orders from the West region.
SELECT COUNT(*) AS west_order_count
FROM orders
WHERE region = 'West';

-- REQUIRED QUERY 3: Sum order revenue (kept separate from the West count).
SELECT SUM(total_amount) AS total_order_revenue
FROM orders;

-- REQUIRED QUERY 4: List customers from highest to lowest spending.
SELECT id, name, total_spent
FROM customers
ORDER BY total_spent DESC;

-- REQUIRED QUERY 5: Calculate the average product price.
SELECT ROUND(AVG(price), 2) AS average_product_price
FROM products;

-- TESTING
-- Ordinary case: the supplied data returns 2 West orders.
SELECT COUNT(*) AS ordinary_case_west_orders
FROM orders
WHERE region = 'West';

-- Boundary case: price must be strictly greater than 500.
-- Add a temporary product priced exactly 500; it must NOT appear in Query 1.
SAVEPOINT boundary_test;
INSERT INTO products(id, name, price)
VALUES (99, 'Boundary test product', 500);

SELECT id, name, price
FROM products
WHERE price > 500
ORDER BY price DESC;
-- Expected: same two rows (Sample bag and Sample book); price 500 is excluded.

ROLLBACK TO boundary_test;
RELEASE boundary_test;
-- Temporary boundary test row has been removed.
