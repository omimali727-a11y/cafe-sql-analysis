# ☕ Cafe Sales Analysis with SQL

A hands-on SQL project analyzing the sales data of a coffee shop: products, customers and 200 orders (June to December 2026).

Built step by step while learning SQL, using **SQLite** and **DB Browser for SQLite**.

## 🗂️ Database

| Table | Description | Key columns |
|---|---|---|
| `products` | Menu items (16) | `product_id` (PK), name, category, price |
| `customers` | Customers (20) | `customer_id` (PK), name, city, join_date |
| `orders` | Orders (200) | `order_id` (PK), `customer_id` (FK), `product_id` (FK), quantity, order_date, payment |

```
customers (1) ──< orders >── (1) products
```

## 📁 Project structure

```
data/cafe.db                        the SQLite database
sql/01_select_where.sql             SELECT, WHERE
sql/02_and_or_order_by.sql          AND, OR, ORDER BY
sql/03_in_between_like_limit.sql    IN, BETWEEN, LIKE, LIMIT, DISTINCT
sql/04_aggregate_functions.sql      COUNT, SUM, AVG, MIN, MAX
sql/05_group_by_having.sql          GROUP BY, HAVING
sql/06_join.sql                     INNER JOIN, multi-table joins, revenue
sql/07_left_join.sql                LEFT JOIN, NULL, INSERT
sql/08_view.sql                     CREATE VIEW
```

## 💡 Key insights

- **Total revenue:** 4,236 SAR from 200 orders.
- **Top product:** Spanish Latte brings in 918 SAR, about 22% of all revenue.
- **Payment methods:** Mada 47.5% of orders, Apple Pay 33%, Cash only 19.5%.
- **Top customers:** Reem and Sultan placed the most orders (15 each), but Reem spent the most (363 SAR), so "most orders" and "highest spend" are different customers.
- **Biggest single order ≠ best product:** Cheesecake had the largest single order (72 SAR) but is not in the top 3 by total revenue.
- **Unsold item:** Pistachio Latte (newly added) has no orders yet.

## ▶️ How to run

1. Open `data/cafe.db` in [DB Browser for SQLite](https://sqlitebrowser.org/).
2. Go to **Execute SQL**, open any file from `sql/`.
3. Place the cursor on a query and press **Shift+F5** to run it alone.

---
*Comments inside the SQL files are in Arabic, written as learning notes.*
