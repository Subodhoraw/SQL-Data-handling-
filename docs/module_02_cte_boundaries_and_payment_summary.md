# Module 02 — CTE boundaries and payment pre-aggregation

## Objective

Use a common table expression (CTE) to aggregate payment records to the order grain before joining them to the orders table. This avoids duplicating order-level values when an order has multiple payment records.

## CTE boundaries

- A non-recursive CTE is available to the SQL statement that defines it.
- A CTE can be referenced more than once within that same statement.
- It cannot be referenced by a later, separate SQL statement.
- A later CTE in the same WITH clause can reference an earlier CTE.
- A temporary table is useful when an intermediate result must be reused across multiple statements in the same session. It is dropped when that session ends.
- MySQL may merge a CTE into the outer query or materialize it. A CTE is not automatically faster and is not necessarily materialized.

## Payment pre-aggregation

The `payment_summary` CTE groups `payments` by `order_id` and calculates:

- `payment_records`: number of payment rows per order.
- `total_payment_amount`: sum of the amount values per order.

Because the CTE returns at most one row per `order_id`, joining it to `orders` does not multiply an order due to multiple payment rows.

## Why LEFT JOIN?

The query uses `orders` as the left-side table and `payment_summary` as the right-side table. A LEFT JOIN preserves every order. If an order has no matching payment summary, the payment summary columns are NULL.

## NULL handling

`COALESCE(p.total_payment_amount, 0)` can display zero in place of a NULL result. This is a presentation and business-semantics choice: a missing payment record is not automatically proof that the amount should be treated as zero.

## Analytical caution

The example sums all values in `payments.amount`, regardless of `payment_status`. It is an aggregate of recorded payment amounts, not automatically captured revenue or net revenue. Before reporting a business metric, inspect the status definitions and confirm the business rules for captured, refunded, pending, and failed records.

## Validation still required

Run the SQL file in MySQL Workbench and inspect the output. Confirm the result grain and compare the number of result rows with the number of rows in `orders`. Record any unexpected differences before treating the analysis as validated.
