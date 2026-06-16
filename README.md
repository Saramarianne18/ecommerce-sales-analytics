# E-Commerce Sales Analytics Project

## Project Overview

This project presents an end-to-end analysis of an e-commerce transactions dataset with the goal of transforming raw sales data into meaningful business insights.

The project covers the complete data analytics workflow, including data cleaning, feature engineering, exploratory data analysis (EDA), data visualization, and SQL validation. The analysis focuses on understanding sales performance, customer purchasing behavior, product demand, revenue trends, and geographic sales distribution.

Python was used for data preparation, analysis, and visualization, while PostgreSQL was used to validate findings through SQL queries.

---

## Objectives

The project aimed to:

- Clean and prepare transactional data for analysis.
- Identify and resolve data quality issues.
- Analyze sales and revenue performance.
- Understand customer purchasing behavior.
- Identify top-performing products.
- Evaluate revenue contribution by country.
- Validate analytical findings using PostgreSQL.
- Generate actionable business insights and recommendations.

---

## Dataset Information

**Dataset:** UCI Online Retail Dataset

**Period Covered:** December 2010 – December 2011

### Dataset Summary

| Metric | Value |
|----------|----------|
| Original Records | 541,909 |
| Cleaned Records | 524,878 |
| Countries Served | 38 |
| Products Sold | 3,922 |
| Known Customers | 4,338 |
| Total Revenue | £10.64 Million |

The dataset contains transactional information including invoice numbers, product descriptions, quantities purchased, transaction dates, customer identifiers, pricing information, and customer location data.

---

## Data Cleaning and Preparation

A structured cleaning process was performed to improve data quality and ensure reliable analysis.

### Cleaning Activities

- Standardized column names for consistency.
- Converted transaction dates into datetime format.
- Removed duplicate records.
- Removed cancelled transactions.
- Removed records with non-positive quantities.
- Removed records with invalid unit prices.
- Reviewed and handled missing values.
- Standardized text fields.

### Feature Engineering

Additional fields were created to support analysis:

- `line_total` (Quantity × Unit Price)
- `invoice_month`
- `invoice_date_only`
- `is_cancelled`
- `missing_customer_id`

A total of 17,031 records were removed during the cleaning process, resulting in a high-quality dataset suitable for analysis.

---

# Exploratory Data Analysis (EDA)

## KPI Dashboard

| Metric | Value |
|----------|----------|
| Total Revenue | £10.64M |
| Total Orders | 19,960 |
| Known Customers | 4,338 |
| Countries Served | 38 |

### Insight

The business generated over £10 million in revenue while serving customers across 38 countries, demonstrating a strong customer base and international reach.

---

## Monthly Revenue Trend

![Monthly Revenue Trend](visuals/Monthly_revenue_trend.png)

### Insight

Revenue remained relatively stable during most of the year before increasing significantly in the final quarter. November 2011 recorded the highest revenue, indicating strong seasonal demand during the holiday shopping period.

---

## Revenue by Country

![Revenue by Country](visuals/Top_10_Countries.png)

### Insight

The United Kingdom generated the majority of total revenue, contributing over 84% of sales. Other key markets included the Netherlands, Ireland, Germany, and France.

---

## Top Products by Quantity Sold

![Top Products by Quantity Sold](visuals/Top%2010%20products.png)

### Insight

A small group of products generated exceptionally high sales volumes, making them critical products for inventory planning and promotional campaigns.

---

## Customer Revenue Analysis

### Top 5 Customers by Revenue

| Customer ID | Revenue (£) |
|------------|------------:|
| 14646 | 279,489.02 |
| 18102 | 256,438.49 |
| 17450 | 187,322.17 |
| 14911 | 132,458.73 |
| 12415 | 123,725.45 |

### Insight

Revenue is highly concentrated among a small group of customers. The highest-value customer generated over £279,000 in revenue, while the top five customers each contributed more than £120,000 in sales. This highlights the importance of customer retention, loyalty programs, and personalized engagement strategies for high-value customers.

---

## Key Business Insights

### 1. Revenue is heavily concentrated in the UK market

The United Kingdom generates the largest share of total revenue and remains the company's primary market.

### 2. Sales peak during the holiday season

Revenue increases significantly between September and November, suggesting strong seasonal purchasing behavior.

### 3. A few products drive a large share of sales

Top-selling products contribute substantially to total units sold and should be prioritized for inventory management.

### 4. High-value customers contribute significantly to revenue

A relatively small group of customers accounts for a large portion of sales, creating opportunities for targeted loyalty initiatives.

### 5. The business already has international reach

With customers across 38 countries, the business has a strong foundation for further global expansion.

---

## Recommendations

- Expand marketing efforts in high-performing international markets.
- Prioritize inventory planning for top-selling products.
- Develop loyalty and retention programs for high-value customers.
- Leverage seasonal demand trends when planning promotions.
- Reduce reliance on a single market by strengthening international growth strategies.

---

## SQL Validation

The cleaned dataset was imported into PostgreSQL to independently validate the Python analysis.

### Validation Areas

- Total Record Count
- Total Revenue
- Customer Count
- Country Analysis
- Monthly Revenue Trends
- Product Performance
- Customer Revenue Analysis

All SQL outputs matched the Python analysis, confirming the accuracy and reliability of the findings.

---

## Tools and Technologies

### Python

- Pandas
- NumPy
- Matplotlib
- Seaborn

### Database

- PostgreSQL
- pgAdmin

### Development Environment

- Jupyter Notebook

---

## Project Structure

```text
Ecommerce_Sales_Analytics/
│
├── OnlineRetail_Cleaned.csv
├── analysis.ipynb
├── Online_Retail_SQL.sql
├── Ecommerce_Report.pdf
├── README.md
│
└── Visualizations/
    ├── monthly_revenue_trend.png
    ├── revenue_by_country.png
    ├── top_products.png
    ├── top_customers.png
```

---

## Business Value

This project demonstrates practical skills in data cleaning, feature engineering, exploratory analysis, data visualization, SQL validation, and business intelligence reporting. The findings can support decisions related to inventory planning, customer retention, seasonal marketing, and international expansion.

---

## Conclusion

This analysis transformed raw e-commerce transaction data into actionable business insights through data cleaning, visualization, exploratory analysis, and SQL validation. The findings revealed strong revenue concentration in the UK market, significant seasonal sales patterns, high-value customer segments, and opportunities for international growth. These insights provide a foundation for informed business decision-making and future growth strategies.
