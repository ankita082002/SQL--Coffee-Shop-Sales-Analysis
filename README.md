# SQL--Coffee-Shop-Sales-Analysis
# ☕ SQL Project – Coffee Sales Analysis

## 📌 Project Title

Coffee Shop Sales Data Analysis

## 📝 Summary

A SQL-based analytics project exploring sales, revenue trends, and customer behavior in a coffee shop dataset.

## 🔎 Overview

This project analyzes **coffee shop transaction data** using SQL to uncover sales trends, customer preferences, and peak business hours.
It demonstrates how SQL queries can provide **business intelligence** for decision-making in the retail/food & beverage sector.

## ❓ Problem Statement

Coffee shops deal with **hundreds of daily transactions** but struggle to understand:

* Which products drive the most revenue?
* What are the busiest times of day for sales?
* How do weekdays vs. weekends affect performance?
* What customer purchasing patterns exist?

The goal of this project is to answer these questions with **SQL queries and insights**.

## 📂 Dataset

* **Source**: Coffee shop transactional dataset (public dataset / generated sales data)
* **Main Table Structure**:

  * `transaction_id` – Unique ID for each order
  * `transaction_date`, `transaction_time` – When purchase occurred
  * `product_category`, `product_name` – Items purchased
  * `quantity` – Number of units sold
  * `unit_price`, `total_price` – Pricing details
  * `payment_method` – Cash/Card/Digital

## 🛠 Tools and Technologies

* **SQL (MySQL)** – Core analysis
* **CTEs, Window Functions, Joins** – Advanced query techniques

## ⚙️ Methods

* Data cleaning (removing nulls, invalid transactions)
* Aggregate functions (SUM, AVG, COUNT) for sales analysis
* CTEs & Window functions for:

  * Ranking top-selling products
  * Time-of-day sales distribution
  * Weekly/monthly trends
* Case statements for business categorization

## 📈 Key Insights

* 🥇 **Top-selling items**: Espresso-based drinks and muffins
* ⏰ **Peak sales hours**: Morning (8–11 AM) and late afternoon (4–6 PM)
* 📅 **Weekday vs. weekend**: Higher average ticket size on weekends
* 💳 **Payment preference**: Digital payments increasing month-on-month

## 📊 Output

Includes:

* **Daily/Monthly Sales Trends**
* **Top Products & Categories**
* **Sales by Time of Day**
* **Payment Method Analysis**

## ▶️ How to Run this Project?

1. Clone/download this repository
2. Import dataset into your SQL environment (MySQL/Postgres/SQLite)
3. Run queries from the `queries.sql` file
4. Review results in SQL or export to Excel/Power BI for visualization

## ✅ Results & Conclusion

This project shows how SQL can transform raw transaction data into **actionable business insights** for coffee shops.
Managers can use this analysis to:

* Adjust staffing based on peak hours
* Focus promotions on high-margin items
* Track evolving payment method trends

## 🚀 Future Work

* Add **customer segmentation** (loyal vs. new customers)
* Integrate with a **dashboard tool (Power BI/Tableau)**
* Perform **predictive sales forecasting**

## ✉️ Author & Contact
* Author: Ankita Basu
* LinkedIn: www.linkedin.com/in/ankita-basu-a7b0b628b
* Email: ankita16basu@gmail.com

