# EdBytes Milestone 4 — Five Basic SQL Questions

**Task:** DA-03 — Five basic SQL questions  
**Database:** SQLite  
**Source:** Supplied `practice.sql` starter file  
**Data:** Synthetic practice records only

## 1. Database setup

I ran the supplied schema and INSERT statements to create three tables:

- `products(id, name, price)`
- `orders(id, region, total_amount)`
- `customers(id, name, total_spent)`

The supplied script inserted 3 products, 3 orders, and 2 customers.

## 2. Required queries and outputs

### Query 1 — Products priced above 500

```sql
SELECT id, name, price
FROM products
WHERE price > 500
ORDER BY price DESC;
```

| id | name | price |
|---:|---|---:|
| 3 | Sample bag | 1200 |
| 1 | Sample book | 600 |

### Query 2 — Count of West orders

```sql
SELECT COUNT(*) AS west_order_count
FROM orders
WHERE region = 'West';
```

| west_order_count |
|---:|
| 2 |

### Query 3 — Total order revenue

This is a separate query from the West-order count.

```sql
SELECT SUM(total_amount) AS total_order_revenue
FROM orders;
```

| total_order_revenue |
|---:|
| 2000 |

### Query 4 — Customers ordered by spending

```sql
SELECT id, name, total_spent
FROM customers
ORDER BY total_spent DESC;
```

| id | name | total_spent |
|---:|---|---:|
| 2 | Sample B | 1800 |
| 1 | Sample A | 900 |

### Query 5 — Average product price

```sql
SELECT ROUND(AVG(price), 2) AS average_product_price
FROM products;
```

| average_product_price |
|---:|
| 633.33 |

## 3. Testing

**Ordinary test:** Ran the West-region count against the supplied data. It returned **2**, matching the two West orders in the fixture.

**Boundary test:** Temporarily inserted a test product priced at exactly **500** and reran the `price > 500` query. The test product did not appear, confirming that the condition is strictly greater than 500. I used a SQLite savepoint and rollback so the temporary row was removed and the original practice data stayed unchanged.

## 4. What I changed and what I learned

I added the five required SELECT queries below the supplied schema and synthetic INSERT statements. I also added a normal-case check and a boundary-case check without permanently changing the starter data.

I learned how to use `WHERE` to filter rows, `COUNT()` to count matching records, `SUM()` and `AVG()` for calculations, and `ORDER BY` to sort customers by spending.

## 5. Completion checklist

- [x] Ran the supplied schema and synthetic inserts.
- [x] Found products priced above 500.
- [x] Counted West orders.
- [x] Summed order revenue in a separate query.
- [x] Listed customers by spending.
- [x] Calculated average product price in a separate query.
- [x] Tested an ordinary case and a boundary case.

**Files:** The companion `.sql` file contains the complete runnable script, all five queries, and the testing statements.
