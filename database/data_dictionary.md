# Data Dictionary

All data is synthetic. Amounts are illustrative currency values (INR-style training data).

| Table | Grain | Primary key | Main relationships |
|---|---|---|---|
| customers | One row per customer | customer_id | orders, support_tickets, campaign_attributions |
| stores | One row per store | store_id | orders |
| warehouses | One row per warehouse | warehouse_id | shipments, inventory |
| suppliers | One row per supplier | supplier_id | Standalone supplier reference data in this training version |
| products | One row per product | product_id | order_items, inventory |
| campaigns | One row per campaign | campaign_id | orders, campaign_attributions |
| orders | One row per order | order_id | customers, stores, campaigns |
| order_items | One row per product line within an order | order_item_id | orders, products |
| payments | One row per payment transaction | payment_id | orders |
| shipments | One row per shipment | shipment_id | orders, warehouses |
| returns | One row per return record | return_id | orders |
| support_tickets | One row per support ticket | ticket_id | customers, orders (nullable) |
| campaign_attributions | One row per attribution record | attribution_id | customers, orders, campaigns |
| inventory | One row per product-warehouse snapshot | inventory_id | products, warehouses |

## Critical grain distinctions
- An order can contain multiple order items.
- An order can have multiple payment records, shipment records or return records in a real operational model.
- A customer can place multiple orders and raise multiple support tickets.
- A product can appear in many order items and inventory snapshots.
- Inventory is a snapshot, so date and warehouse matter when interpreting stock.

## Key analytical warning
Never assume that a join preserves the row count. Before aggregating money, identify whether the metric is order-level, item-level, payment-level, refund-level or snapshot-level. Aggregate child tables to the required grain before joining when necessary.
