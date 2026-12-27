/*
MODULE 1 — ADVANCED JOINS AND JOIN CARDINALITY
Database: enterprise_retail | Engine: MySQL 8.0+

Working rules:
1. Read the business question first.
2. State the grain of each source table.
3. Predict join cardinality before executing.
4. Inspect row counts before calculating money.
5. Validate results against a base-table total.

SECTION A — DATABASE RECONNAISSANCE
Run these first and record the results in your analysis notes.
*/

USE enterprise_retail;

SHOW TABLES;

SELECT COUNT(*) AS order_rows FROM orders;
SELECT COUNT(*) AS item_rows FROM order_items;
SELECT COUNT(*) AS payment_rows FROM payments;
SELECT COUNT(*) AS shipment_rows FROM shipments;

-- A1. Inspect the grain of the order table.
SELECT *
FROM orders
ORDER BY order_id
LIMIT 10;

-- A2. Inspect the grain of order_items.
SELECT *
FROM order_items
ORDER BY order_id, order_item_id
LIMIT 15;

-- A3. How many item rows does each order have?
SELECT
    order_id,
    COUNT(*) AS item_line_count
FROM order_items
GROUP BY order_id
ORDER BY item_line_count DESC, order_id
LIMIT 20;

/*
SECTION B — JOIN CARDINALITY INVESTIGATION

Business question:
For delivered orders, compare:
- number of order rows
- number of joined order-item rows
- total order-level value before and after joining

Do not assume the totals should match after a one-to-many join.
Write and run your own query below this comment.

TODO B1: INNER JOIN orders to order_items.
TODO B2: Compare COUNT(*) with COUNT(DISTINCT orders.order_id).
TODO B3: Compare SUM(orders.order_total) before and after the join.
TODO B4: Explain why any difference occurs.
*/

/*
SECTION C — MULTIPLE ONE-TO-MANY JOINS

Investigate the row multiplication risk when joining orders to both
order_items and payments.

TODO C1: Count item rows per order.
TODO C2: Count payment rows per order.
TODO C3: Join all three tables and inspect one order with multiple items
         and multiple payments.
TODO C4: Demonstrate how direct joining can inflate both item and payment
         aggregates.
TODO C5: Pre-aggregate each child table to order grain, then join.

Do not publish a financial total until it has been reconciled.
*/

/*
SECTION D — ANTI-JOIN AND SEMI-JOIN PATTERNS

TODO D1: Find customers who have never placed an order using LEFT JOIN ... IS NULL.
TODO D2: Solve the same question using NOT EXISTS.
TODO D3: Compare the outputs and explain NULL behaviour.
TODO D4: Find orders with no shipment record.
*/

/*
SECTION E — MODULE 1 DELIVERABLE

Create analysis/module_01_advanced_joins.md containing:
- Business questions
- Table grains and relationships
- Queries and actual outputs
- Join cardinality explanation
- Validation checks
- Findings and limitations

Only mark this module complete after queries have been executed and validated.
*/
