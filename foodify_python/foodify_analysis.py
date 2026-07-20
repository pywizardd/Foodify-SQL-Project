"""
Foodify Python + SQL Analytics (Real Data)
--------------------------------------------
Loads the actual Foodify CSV exports (customers, restaurants, riders, orders, deliveries)
into a local SQLite database, runs business-driven SQL queries via Python, and generates
visual reports with matplotlib.

The SQL logic here is written to also run unmodified (or with trivial syntax tweaks) on
MySQL — see mysql_queries.sql for the MySQL-flavored versions of these same queries.

Run: python foodify_analysis.py
Outputs: prints summary tables to console, saves charts to /charts
"""

import sqlite3
import os

import pandas as pd
import matplotlib.pyplot as plt

DB_PATH = "foodify.db"
CHART_DIR = "charts"


def build_database():
    """Load the real CSV exports into a local SQLite database."""
    if os.path.exists(DB_PATH):
        os.remove(DB_PATH)

    conn = sqlite3.connect(DB_PATH)

    customers = pd.read_csv("customers.csv")
    restaurants = pd.read_csv("restaurants.csv")
    riders = pd.read_csv("riders.csv")
    orders = pd.read_csv("orders.csv")
    deliveries = pd.read_csv("deliveries.csv")

    customers.to_sql("customers", conn, index=False)
    restaurants.to_sql("restaurants", conn, index=False)
    riders.to_sql("riders", conn, index=False)
    orders.to_sql("orders", conn, index=False)
    deliveries.to_sql("deliveries", conn, index=False)

    conn.commit()
    return conn


def run_query(conn, query):
    return pd.read_sql_query(query, conn)


def main():
    conn = build_database()
    os.makedirs(CHART_DIR, exist_ok=True)

    # --- Query 1: Monthly revenue trend (completed orders only) ---
    q1 = """
        SELECT strftime('%Y-%m', order_date) AS month,
               ROUND(SUM(total_amount), 2) AS revenue,
               COUNT(*) AS total_orders
        FROM orders
        WHERE order_status = 'Completed'
        GROUP BY month
        ORDER BY month;
    """
    monthly = run_query(conn, q1)
    print("\n== Monthly Revenue Trend ==")
    print(monthly.to_string(index=False))

    plt.figure(figsize=(10, 5))
    plt.plot(monthly["month"], monthly["revenue"], marker="o", color="#2F5496")
    plt.title("Monthly Revenue Trend — Foodify")
    plt.xlabel("Month")
    plt.ylabel("Revenue (₹)")
    plt.xticks(rotation=45)
    plt.tight_layout()
    plt.savefig(f"{CHART_DIR}/monthly_revenue_trend.png", dpi=150)
    plt.close()

    # --- Query 2: Top 10 restaurants by revenue ---
    q2 = """
        SELECT r.restaurant_name, r.city,
               ROUND(SUM(o.total_amount), 2) AS revenue,
               COUNT(*) AS orders
        FROM orders o
        JOIN restaurants r ON o.restaurant_id = r.restaurant_id
        WHERE o.order_status = 'Completed'
        GROUP BY r.restaurant_name, r.city
        ORDER BY revenue DESC
        LIMIT 10;
    """
    top_restaurants = run_query(conn, q2)
    print("\n== Top 10 Restaurants by Revenue ==")
    print(top_restaurants.to_string(index=False))

    plt.figure(figsize=(9, 6))
    plt.barh(top_restaurants["restaurant_name"], top_restaurants["revenue"], color="#4472C4")
    plt.title("Top 10 Restaurants by Revenue")
    plt.xlabel("Revenue (₹)")
    plt.gca().invert_yaxis()
    plt.tight_layout()
    plt.savefig(f"{CHART_DIR}/top_restaurants.png", dpi=150)
    plt.close()

    # --- Query 3: Delivery performance breakdown ---
    q3 = """
        SELECT delivery_status, COUNT(*) AS total
        FROM deliveries
        GROUP BY delivery_status;
    """
    delivery_df = run_query(conn, q3)
    print("\n== Delivery Status Breakdown ==")
    print(delivery_df.to_string(index=False))

    plt.figure(figsize=(5.5, 5.5))
    plt.pie(delivery_df["total"], labels=delivery_df["delivery_status"], autopct="%1.1f%%",
            colors=["#4472C4", "#ED7D31", "#A5A5A5"])
    plt.title("Delivery Status Breakdown")
    plt.tight_layout()
    plt.savefig(f"{CHART_DIR}/delivery_status_breakdown.png", dpi=150)
    plt.close()

    # --- Query 4: City-level revenue (business by restaurant city) ---
    q4 = """
        SELECT r.city, ROUND(SUM(o.total_amount), 2) AS revenue, COUNT(*) AS orders
        FROM orders o
        JOIN restaurants r ON o.restaurant_id = r.restaurant_id
        WHERE o.order_status = 'Completed'
        GROUP BY r.city
        ORDER BY revenue DESC;
    """
    city_df = run_query(conn, q4)
    print("\n== Revenue by City ==")
    print(city_df.to_string(index=False))

    plt.figure(figsize=(8, 5))
    plt.bar(city_df["city"], city_df["revenue"], color="#4472C4")
    plt.title("Revenue by City")
    plt.ylabel("Revenue (₹)")
    plt.xticks(rotation=30)
    plt.tight_layout()
    plt.savefig(f"{CHART_DIR}/revenue_by_city.png", dpi=150)
    plt.close()

    # --- Query 5: Top riders by completed deliveries ---
    q5 = """
        SELECT ri.rider_name, COUNT(*) AS completed_deliveries
        FROM deliveries d
        JOIN riders ri ON d.rider_id = ri.rider_id
        WHERE d.delivery_status = 'Delivered'
        GROUP BY ri.rider_name
        ORDER BY completed_deliveries DESC
        LIMIT 10;
    """
    top_riders = run_query(conn, q5)
    print("\n== Top 10 Riders by Completed Deliveries ==")
    print(top_riders.to_string(index=False))

    # --- Query 6: Repeat customers (5+ completed orders) ---
    q6 = """
        SELECT customer_id, COUNT(*) AS order_count
        FROM orders
        WHERE order_status = 'Completed'
        GROUP BY customer_id
        HAVING order_count >= 5
        ORDER BY order_count DESC;
    """
    repeat_df = run_query(conn, q6)
    print(f"\n== Repeat Customers (5+ completed orders): {len(repeat_df)} customers ==")
    print(repeat_df.to_string(index=False))

    conn.close()
    print(f"\nCharts saved to ./{CHART_DIR}/")


if __name__ == "__main__":
    main()
