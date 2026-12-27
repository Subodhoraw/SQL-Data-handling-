# Module 1 — Business Requirements

## Requirement 1: Understand order-to-item cardinality
The Sales Analytics team needs an order-level view enriched with product detail. Determine how one order relates to multiple order-item rows and quantify the row expansion caused by the join.

## Requirement 2: Protect financial metrics from join multiplication
The Finance team needs order value, item value and payment value. Demonstrate why joining multiple one-to-many child tables can inflate sums. Design a safe aggregation approach at order grain.

## Requirement 3: Identify missing relationships
Operations wants customers with no orders and orders with no shipment record. Solve using both anti-join patterns and compare the logic.

## Acceptance criteria
- State the grain of each table used.
- Show row counts before and after joins.
- Use COUNT(DISTINCT ...) where appropriate, with explanation.
- Reconcile order-level totals to the base orders table.
- Explain NULL behaviour and join type choice.
- Include actual query outputs and limitations.
