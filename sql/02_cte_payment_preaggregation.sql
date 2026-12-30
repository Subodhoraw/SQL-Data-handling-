USE enterprise_retail;

-- Module 02: CTEs and payment pre-aggregation
-- Goal: summarize payment rows to one row per order before joining to orders.
-- This prevents payment-level one-to-many joins from duplicating order-level values.

WITH payment_summary AS (
    SELECT
        order_id,
        COUNT(*) AS payment_records,
        SUM(amount) AS total_payment_amount
    FROM payments
    GROUP BY order_id
)
SELECT
    o.order_id,
    o.order_total,
    p.total_payment_amount,
    p.payment_records
FROM orders AS o
LEFT JOIN payment_summary AS p
    ON o.order_id = p.order_id;

-- Interpretation:
-- 1. payment_summary has at most one row per order_id.
-- 2. LEFT JOIN retains orders without matching payment records.
-- 3. For unmatched orders, payment_summary columns are NULL.
-- 4. COALESCE(p.total_payment_amount, 0) can display zero instead,
--    but only use that representation when it matches the business meaning.
-- 5. This query sums all payment.amount values, regardless of payment_status.
--    Do not label it captured revenue without applying validated business rules.
