# Foodify — Python + SQL Analytics Automation

A companion project to the original [Foodify SQL Analytics](#) project — this version automates
the business queries in **Python (pandas)** against real Foodify order/delivery data and generates
visual reports with **matplotlib**, instead of running each query manually.

## Dataset
Real exports from the Foodify database:
- `customers.csv` — 33 customers
- `restaurants.csv` — 71 restaurants across 5 cities
- `riders.csv` — 34 delivery riders
- `orders.csv` — 10,000 orders (Jan 2023 – Jan 2024)
- `deliveries.csv` — ~9,750 delivery records

## What it does
- Loads the CSV exports into a database and runs business-driven SQL queries directly from Python
- Aggregates and reshapes results with `pandas`
- Auto-generates and saves charts:
  - **Monthly revenue trend** (line chart)
  - **Top 10 restaurants by revenue** (bar chart)
  - **Delivery status breakdown** — Delivered / Not Delivered / Order (pie chart)
  - **Revenue by city** (bar chart)
  - **Top 10 riders by completed deliveries**
  - **Repeat customers** (5+ completed orders)

## Tech stack
Python · SQL · pandas · matplotlib

## How to run
```bash
pip install pandas matplotlib
python foodify_analysis.py
```
This version runs on a local SQLite database built from the CSVs (zero setup, runs anywhere).

**Using MySQL instead:** the queries in `mysql_queries.sql` are the MySQL-flavored versions of the
exact same logic (only syntax difference is `DATE_FORMAT` vs `strftime` for the monthly grouping).
Import the CSVs into MySQL and run `mysql_queries.sql` directly, or swap `sqlite3` for
`mysql-connector-python` in `foodify_analysis.py` to run the full pipeline against a live MySQL
database.

## Why this exists
The original Foodify project focused on writing and optimizing raw SQL by hand. This version
demonstrates the other half of a Data Analyst's workflow: **automating recurring SQL analysis in
Python and turning query results into shareable visual reports** — the kind of repeatable reporting
pipeline used for weekly/monthly business reviews.

## Key findings from the data
- Mumbai drives the majority of revenue (~₹14.8L across ~4,600 orders) — more than 2x the next
  closest city (Bengaluru)
- Delivery success rate is ~92% (8,953 of 9,750 delivery records marked "Delivered")
- Revenue is fairly evenly spread across the top 10 restaurants (no single outlier dominating)
- 22 customers placed 5+ completed orders, with a small group of "power customers" (700+ orders each)
  driving disproportionate order volume — worth flagging as a loyalty segment

## Sample output
![Monthly Revenue Trend](charts/monthly_revenue_trend.png)
![Revenue by City](charts/revenue_by_city.png)
