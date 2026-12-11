# 📦 Supply Chain Performance & Profitability Analytics

An end-to-end Data Analytics project focused on analyzing supply chain operations, sales performance, product profitability, and delivery efficiency using **Python, PostgreSQL, and Power BI**.

## 📌 Project Overview

This project analyzes supply chain transaction data to identify business trends, evaluate profitability, understand delivery performance, and uncover operational improvement opportunities.

The analysis covers sales and profit performance, regional trends, shipping mode efficiency, product-level profitability, and delivery delays.

## 🎯 Business Objectives

- Analyze overall revenue, profit, and order performance.
- Identify high-performing and low-performing product categories.
- Evaluate delivery delays across regions and shipping modes.
- Understand regional sales and profitability patterns.
- Build interactive dashboards to support data-driven decision-making.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and preprocessing |
| Pandas | Data manipulation and analysis |
| PostgreSQL | SQL queries and business analysis |
| Power BI | Interactive dashboards and visualization |
| DAX | KPI calculations and measures |
| Git & GitHub | Project version control |

## 📂 Project Structure

```text
Supply-Chain-Performance-Analytics/
│
├── data/
│   └── README.md
│
├── notebooks/
│   └── data_cleaning.ipynb
│
├── sql/
│   ├── 03_business_analysis.sql
│   └── 04_advanced_sql.sql
│
├── powerbi/
│   └── Supply_Chain_Performance_Analytics.pbix
│
├── screenshots/
│   ├── executive_overview.png
│   ├── logistics_intelligence.png
│   └── product_profitability.png
│
└── README.md
```

*Adjust the filenames above if your actual repository uses different names.*

## 📊 Dashboard Previews

### 1. Executive Overview

Provides a high-level view of supply chain performance, including revenue, profit, orders, profit margin, and delivery trends.

![Executive Overview](screenshots/executive_overview.png)

### 2. Logistics Intelligence

Analyzes delivery performance, delayed orders, shipping modes, and regional delivery patterns.

![Logistics Intelligence](screenshots/logistics_intelligence.png)

### 3. Product Profitability Analysis

Highlights category-level profitability, top and bottom products by profit, and the relationship between product revenue and profit.

![Product Profitability](screenshots/product_profitability.png)

## 📈 Key Business Findings

The analysis identified the following patterns:

- Total revenue was approximately **36.78 million**.
- Recorded profit was approximately **3.97 million**.
- The dataset contained **65,752 unique orders**.
- Overall recorded profit margin was approximately **10.79%**.
- Fishing was the highest-revenue product category in the analysis.
- Western Europe and Central America were among the leading regions by revenue.
- First Class shipping showed a particularly high delivery delay rate in the analyzed data.
- Some products recorded negative profit, highlighting areas that may require further investigation.

*Note: The dataset does not specify a currency, so monetary figures are presented without a currency symbol. Delivery rates should be interpreted using the documented denominator and filter definitions.*

## 🔍 Data Cleaning & Preparation

Python and Pandas were used to:

- Inspect dataset structure and data types.
- Handle missing and unnecessary columns.
- Check duplicate records.
- Validate sales and quantity values.
- Process order and shipping dates.
- Calculate delivery delay.
- Create delivery performance classifications.
- Prepare a cleaned dataset for SQL analysis and Power BI.

The processed dataset contains approximately 180,519 records and 22 selected columns.

## 🗄️ SQL Analysis

PostgreSQL was used to perform business-focused analysis, including:

- Revenue and profit analysis.
- Regional performance analysis.
- Shipping mode comparison.
- Delivery delay analysis.
- Product and category profitability.
- Monthly sales and profit trends.
- Customer segment and market analysis.
- Advanced SQL using joins, aggregations, subqueries, and window functions.

## 💡 Business Recommendations

Based on the observed patterns:

1. **Delivery Performance:** Investigate shipping modes and regions with higher delivery delay rates.
2. **Product Profitability:** Review products with negative or low recorded profit to understand their cost and sales patterns.
3. **Regional Strategy:** Examine high-revenue regions and compare their profitability before making expansion decisions.
4. **Operational Monitoring:** Track delivery performance and profitability through recurring dashboards.
5. **Data Quality:** Improve completeness and consistency of customer and order information.

These are analytical recommendations, not confirmed causes of delays or losses.

## ⚠️ Data Limitations

- The dataset represents supply chain transactions and fulfillment records, not complete warehouse inventory or supplier procurement data.
- Currency information is not specified.
- Some postal code fields contain substantial missing values.
- Changes in transaction and product coverage over time limit direct interpretation of late-period revenue trends.
- Delivery performance metrics depend on the order-level definitions and filters used.

## 📚 Dataset Source

**DataCo SMART SUPPLY CHAIN FOR BIG DATA ANALYSIS**

- Source: [Mendeley Data](https://data.mendeley.com/datasets/8gx2fvg2k6/5)
- Alternative: [Kaggle Dataset](https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis)
- Authors: Constante, Fabian; Silva, Fernando; Pereira, António (2019)
- License: CC BY 4.0

## 🚀 Project Outcome

Developed an end-to-end analytics workflow combining Python-based data preparation, PostgreSQL business analysis, and interactive Power BI dashboards to transform raw supply chain data into actionable business insights.

---

**Author:** Pannala Gayathri

**Skills Demonstrated:** Python | Pandas | SQL | PostgreSQL | Power BI | DAX | Data Cleaning | Exploratory Data Analysis | Data Visualization | Business Analysis
