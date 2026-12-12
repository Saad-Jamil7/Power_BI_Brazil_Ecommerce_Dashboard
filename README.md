# 📊 Brazil E-Commerce Analytics Dashboard (SQL + Power BI)

An **end-to-end data analytics & business intelligence project** built using the **Olist Brazilian E-commerce dataset**.
This project demonstrates how raw relational data can be transformed using **SQL** and visualized through **Power BI** to generate meaningful business insights.

---

## 🚀 Project Overview

The goal of this project is to analyze **sales, customers, payments, and delivery performance** of an e-commerce platform and present the insights in an **interactive Power BI dashboard**.

The project follows a complete analytics pipeline:

**Raw Data → SQL Analysis → Cleaned Dataset → Power BI Dashboard → Business Insights**

---

## 🛠 Tools & Technologies

* **SQL (MySQL)** – Data cleaning, joins, aggregations, window functions
* **Power BI** – Interactive dashboards & visual storytelling
* **Olist Dataset** – Real-world Brazilian e-commerce data

---

## 🗂 Dataset Description

The Olist dataset contains information about:

* Orders
* Customers
* Sellers
* Products
* Payments
* Reviews
* Delivery timelines

Multiple tables were joined using **primary & foreign keys** to create an analysis-ready dataset.

---

## Statistical Analysis 
 (96,470 delivered orders)
6.8% of orders arrived after the estimated date.
Late orders averaged a 2.27 review score vs 4.29 for on-time orders, and got 1–2 stars 6.7x as often (62.4% vs 9.3%, p < 0.001).
Late rates ranged from 4.0% (PR) to 17.4% (MA) among states with 500+ orders, though state alone is only weakly associated with lateness (Cramér's V = 0.13).
Card orders paid in installments had a median value of R$134 vs R$71 for single payments.
Card orders were slightly larger than boleto orders (median R$109 vs R$94), a small effect.

## 🔄 Data Preparation (SQL)

Key SQL operations performed:

* Filtering only **delivered orders**
* Handling NULL values using `COALESCE`
* Date calculations using `DATEDIFF`
* Aggregations with `SUM`, `AVG`, `COUNT`
* Percentage calculations using **window functions**
* Grouping by **state, product category, payment method, and time**

A final consolidated query was created by joining all relevant tables for Power BI consumption.

---

## 📈 Key SQL Analyses

The following metrics were calculated using SQL:

* Total Revenue
* Total Freight Value
* Total Orders
* Top States by Number of Orders
* Revenue by Product Category
* Monthly & Yearly Revenue Trends
* Average Order Value (AOV)
* Average Delivery Days & Delivery Delays
* Late Orders Count
* Review Ratings (Overall & by State)
* Payment Method Distribution & Percentage
* Revenue by Customer State & Seller State

---

## 📊 Power BI Dashboard

An **interactive 4-page Power BI dashboard** was built using the SQL outputs.

### 📄 Dashboard Pages

1️⃣ **Executive Overview**

* Total Revenue
* Total Items Sold
* Highest Monthly Revenue
* Average Order Value
* Expenses
* Monthly Revenue Trend

2️⃣ **Customer & Geography**

* Revenue by Customer State
* Orders by State
* Review Ratings by State

3️⃣ **Payment Analysis**

* Payment Method Distribution
* Payment Percentage by State
* Revenue by Payment Method

4️⃣ **Delivery Performance**

* Average Delivery Days
* Late Orders Analysis
* Delivery Delays by State

---

## 🎨 Dashboard Features

* KPI Cards
* Interactive Slicers (Year, Month, Product Category, State)
* Trend & Comparison Charts
* Clean **Brazil-themed UI**
* User-friendly layout for storytelling

---

## 💡 Business Insights Generated

* Identified top-performing product categories
* Analyzed delivery delays across states
* Compared payment method preferences by region
* Measured customer satisfaction through review scores
* Tracked revenue growth over time

---

## 📁 Project Structure

```
📂 Olist-SQL-PowerBI-Project
 ┣ 📂 SQL
 ┃ ┗ 📄 .sql
 ┣ 📂 PowerBI
 ┃ ┗ 📄 Olist_Dashboard.pbix
 ┣ 📄 README.md
```

---

## 🎯 Learning Outcomes

* Strengthened **SQL querying & data modeling skills**
* Learned how to translate **business questions into metrics**
* Improved **dashboard design & storytelling**
* Gained hands-on experience with **real-world e-commerce data**

---

## 🔮 Future Improvements

* Add predictive analysis (sales forecasting)
* Optimize queries for performance
* Deploy dashboard to Power BI Service
* Add user-level security (RLS)

---

## 👤 Author

**Saad Jamil**
Aspiring Data Analyst | SQL | Power BI | Data Analytics

---

⭐ If you found this project useful, feel free to star the repository and connect with me on LinkedIn!
