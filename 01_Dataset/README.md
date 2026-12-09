# Ecommerce sales lines (flat file)

One row per order line, 237,537 rows from 2023-01-01 to 2025-12-31, with
the order, customer, and product already joined in. Use it when a tool wants a
single table: Excel, Google Sheets, Tableau, or a quick pandas analysis.

- Revenue is `line_total`: quantity × unit_price minus discount_amount, before
  tax and shipping.
- `line_cost` is quantity × the product's standard unit cost, and
  `gross_profit` is line_total − line_cost.
- Cancelled, refunded, and partially refunded orders are included. Filter on
  `order_status` to match the definition you report.
- Refunds and payments are separate events in the source tables; download the
  source tables or SQLite database to reconcile cash.

Synthetic educational data generated to model a fictional business. It does not represent a real company. Licensed CC BY 4.0: credit analyticsengineering.com.
