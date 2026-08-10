# E-Commerce Sales Analysis ??

An end-to-end data analytics project analyzing e-commerce sales data using **MySQL and Microsoft Excel**. The project focuses on extracting business insights related to sales performance, products, customers, categories, regions, and sales trends.

---

## ?? Project Overview

This project analyzes an e-commerce sales dataset containing **9,800+ transactions**.

The analysis was performed using **SQL in MySQL** to calculate key business metrics and identify trends. The results were then visualized through an interactive **Microsoft Excel dashboard**.

The goal of the project is to transform raw transactional data into meaningful insights that can support business decision-making.

---

## ??? Tools & Technologies

- **MySQL**
- **SQL**
- **Microsoft Excel**
- PivotTables
- PivotCharts
- Data Visualization
- Data Cleaning & Analysis

---

## ?? Dataset

The dataset contains e-commerce transaction-level information including:

- Order ID
- Order Date
- Ship Date
- Ship Mode
- Customer ID
- Customer Name
- Customer Segment
- Country
- City
- State
- Region
- Product ID
- Category
- Sub-Category
- Product Name
- Sales

**Number of records:** 9,800+

---

## ?? Business Questions

The project answers the following questions:

1. What are the overall sales and order metrics?
2. Which product category generates the highest sales?
3. Which region generates the highest sales?
4. What are the top 10 products by sales?
5. What are the top customers by sales?
6. How do sales change month by month?
7. How do sales vary across different customer segments?
8. Which sub-categories generate the most sales?
9. What are the year-over-year sales trends?

---

## ?? Key KPIs

| KPI | Value |
|---|---:|
| Total Sales | $2,261,536.78 |
| Total Orders | 4,922 |
| Total Customers | 793 |
| Average Order Value | $459.48 |

---

## ?? Dashboard

The Excel dashboard includes:

- **Sales by Category**
- **Monthly Sales Trend**
- **Top 10 Products by Sales**
- **Sales by Region**
- **Key Business KPIs**
- **Business Insights**

### Dashboard Preview

![E-Commerce Sales Dashboard](screenshots/dashboard.png)

---

## ?? Key Insights

- **Technology** is the highest-performing product category by sales.
- **West** is the highest-sales region.
- **Accessories** is the highest-selling sub-category.
- The **Consumer** segment contributes the highest sales among customer segments.
- The average order value is approximately **$459.48**.

---

## ?? SQL Analysis

SQL was used to perform:

- Dataset exploration
- KPI calculations
- Aggregations
- Category analysis
- Regional analysis
- Product ranking
- Customer ranking
- Monthly sales analysis
- Sub-category analysis
- Year-over-year analysis

The complete SQL queries are available in:

`sql/ecommerce_sales_analysis.sql`

---

## ?? Repository Structure

```text
ecommerce-sales-analysis/
?
??? README.md
?
??? data/
?   ??? sales_data_original.csv
?
??? sql/
?   ??? ecommerce_sales_analysis.sql
?
??? dashboard/
?   ??? E-Commerce_Sales_Analysis_Dashboard.xlsx
?
??? screenshots/
    ??? dashboard.png
