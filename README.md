# 🍕 Foodify — Food Delivery SQL Analytics Project

## 📌 Overview
Foodify is an end-to-end SQL project that simulates a food delivery platform. 
The goal was to design a relational database from scratch, import real-world 
structured data, and solve 15 business problems using MySQL — covering everything 
from customer churn to rider performance analysis.

---

## 🛠️ Tools Used
- MySQL 8.0
- MySQL Workbench
- VS Code

---
## 🗂️ Project Highlights
- ✅ Created and managed a MySQL database (`foodify`)
- ✅ Designed 5 normalized tables for customers, restaurants, orders, riders, and deliveries
- ✅ Imported structured CSV data into each table
- ✅ Cleaned and handled null/missing data
- ✅ Solved 15 real-world business problems using SQL (e.g., customer churn, top restaurants, city rankings)
- ✅ ER Diagram generated using MySQL Workbench
- 🔄 Power BI dashboard — coming soon
## 🗄️ Database Structure
The database consists of 5 normalized tables:

| Table | Description |
|---|---|
| `customers` | Customer details and registration dates |
| `restaurants` | Restaurant info, city, and opening hours |
| `orders` | Orders placed by customers |
| `riders` | Rider details and signup dates |
| `deliveries` | Delivery status and time per order |

📊 ER Diagram:

![ER Diagram](erd.png)

---

## 🚀 How to Run This Project
1. Clone this repository
2. Open MySQL Workbench
3. Run `schema.sql` to create the database and tables
4. Import CSVs in this order:
   - customers → restaurants → riders → orders → deliveries
5. Run queries from `business_problems.sql`

---

## 💡 Business Problems Solved (15 Queries)

| # | Problem | Concepts Used |
|---|---|---|
| 1 | Top 5 customers by total amount spent | Aggregation, JOIN, GROUP BY |
| 2 | Customers who haven't ordered in last 6 months | DATE Functions, LEFT JOIN, IS NULL |
| 3 | Each customer's most frequently ordered item | Subquery, RANK, Window Function |
| 4 | Rank customers by total orders placed | Window Function, RANK |
| 5 | Top 5 restaurants by total revenue | Aggregation, JOIN, ORDER BY |
| 6 | Restaurants above platform average order value | Subquery, AVG, HAVING |
| 7 | Rank restaurants within each city by revenue | Window Function, DENSE_RANK, PARTITION BY |
| 8 | Most popular ordering time slot | CASE WHEN, TIME Functions, COUNT |
| 9 | Total revenue and orders by city | Aggregation, JOIN, GROUP BY |
| 10 | Month over month revenue change | Window Function, LAG, DATE Functions |
| 11 | Categorize orders by value | CASE WHEN |
| 12 | Orders placed but never delivered | LEFT JOIN, IS NULL |
| 13 | Average delivery time per rider ranked | Aggregation, RANK, TIME Functions |
| 14 | Riders flagged for slow delivery | CASE WHEN, HAVING, TIME Functions |
| 15 | Year wise revenue and order trend | DATE Functions, Aggregation |

## 📂 Project Structure

```
Foodify-SQL-Project/
│
├── schema.sql               # Database and table creation
├── business_problems.sql    # All 15 business queries
├── erd.png                  # Entity Relationship Diagram
├── customers.csv            # Customer data
├── restaurants.csv          # Restaurant data
├── orders.csv               # Orders data
├── riders.csv               # Rider data
└── deliveries.csv           # Delivery data
```

## 📊 Key Insights
- **Mumbai** is the top city by revenue (₹15.2L) and order volume (4,723 orders)
- **Morning** is the most popular ordering time slot (3,259 orders)
- **Sneha Desai** is the highest spending customer (₹2.69L)
- **Bademiya** is the top restaurant by revenue (₹1.57L)
- **Anil Singh** is the fastest rider (avg delivery: 11:44 min)

---
## 🧠 Skills Demonstrated

- Database Design
- Relational Modeling
- Data Cleaning
- SQL Joins
- Aggregate Functions
- Window Functions
- CTEs
- Subqueries
- CASE Expressions
- Date & Time Functions

## 👨‍💻 About Me
I'm a final-year B.Tech CSE student exploring data analytics. 
This project helped me practice real-world database design, 
data cleaning, and writing complex SQL queries to solve 
business problems.

📫 Connect with me on [LinkedIn](https://www.linkedin.com/in/amitpandey-py)
