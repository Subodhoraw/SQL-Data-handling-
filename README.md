# Enterprise Retail Analytics using SQL

A hands-on portfolio project simulating how a Data Analyst investigates business questions across retail sales, customers, products, payments, inventory, logistics, marketing and customer support.

## Objectives
- Build advanced MySQL skills using realistic relational data.
- Translate business requirements into SQL analysis.
- Validate data grain, joins, metrics and reconciliation.
- Document findings and recommendations clearly.
- Publish reproducible work with Git and GitHub.

## Technology
- MySQL 8.0+
- MySQL Workbench
- SQL, Git and GitHub
- Power BI (planned reporting layer)

## Database
The synthetic `enterprise_retail` database contains 14 related tables:
`customers`, `stores`, `warehouses`, `suppliers`, `products`, `campaigns`, `orders`, `order_items`, `payments`, `shipments`, `returns`, `support_tickets`, `campaign_attributions`, and `inventory`.

Import `database/enterprise_retail_training.sql` into MySQL Workbench. It creates and selects the database and loads synthetic sample records.

## Project workflow
1. Understand the business question and metric definition.
2. Inspect table grain, keys and relationships.
3. Profile data quality and NULL behaviour.
4. Write SQL transformations and analysis.
5. Validate row counts, joins and financial totals.
6. Interpret results and state limitations.
7. Publish tested queries, outputs and recommendations.

## Learning modules
1. Advanced joins and join cardinality
2. Subqueries and correlated subqueries
3. Common Table Expressions (CTEs)
4. Window functions
5. Advanced aggregation
6. Data quality and reconciliation
7. Business analysis
8. Query performance and optimization

## Repository structure
- `database/`: database setup and data dictionary
- `sql/`: tested SQL scripts organized by topic
- `analysis/`: business analysis write-ups
- `reports/`: executive summaries
- `docs/`: requirements and methodology
- `screenshots/`: selected Workbench outputs

## Important analytical cautions
- `orders` is order-grain; `order_items` is item-grain.
- Joining two one-to-many child tables directly can multiply rows.
- Payment status must be interpreted before treating a payment as collected revenue.
- Cancelled and returned orders need explicit business rules.
- Campaign attribution is not proof of incremental or causal impact.
- This is synthetic training data, not a real company's accounting dataset. State assumptions and limitations in every analysis.

## Progress
- [x] Create project repository and database setup
- [ ] Module 1: Advanced joins
- [ ] Module 2: Subqueries
- [ ] Module 3: CTEs
- [ ] Module 4: Window functions
- [ ] Module 5: Advanced aggregation
- [ ] Module 6: Data quality and reconciliation
- [ ] Module 7: Business analytics
- [ ] Module 8: Query optimization

All conclusions will be based on queries actually executed against the database. No invented findings or performance claims.
