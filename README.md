# E-Commerce Customer Analytics Using SQL and Python

## Project Overview

This project analyzes e-commerce customer purchasing behaviour, sales performance, customer segmentation and retention using SQL and Python.

The analysis helps identify valuable customers, understand purchasing patterns, evaluate revenue performance and provide business recommendations to improve customer retention.

Python is directly connected to the MySQL database using SQLAlchemy and PyMySQL for integrated data analysis.

## Project Workflow

CSV Dataset → MySQL Database → SQL Analysis → Python Database Connection → Data Cleaning → EDA → Visualization → Business Insights

## Project Objectives

- Analyze customer purchasing behaviour.
- Calculate customer lifetime revenue.
- Identify repeat and inactive customers.
- Evaluate category-wise sales performance.
- Analyze monthly and yearly revenue trends.
- Segment customers based on purchasing behaviour.
- Understand customer retention patterns.

## Tools and Technologies

- MySQL
- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Jupyter Notebook
- Visual Studio Code
- SQLAlchemy
- PyMySQL

## Dataset Overview

The project uses a realistic synthetic Indian e-commerce dataset designed to represent customer transactions and purchasing patterns.

The dataset covers the period from January 2023 to December 2025. All monetary values are represented in Indian Rupees (INR).

| Dataset | Records |
|---|---:|
| Customers.csv | 1,000 |
| Products.csv | 150 |
| Orders.csv | 13,708 |

The orders dataset contains 13,708 order items representing 10,000 unique orders.

## SQL Analysis

- Database and table creation
- Data exploration
- Data cleaning and validation
- Retrieve customer and order information
- Calculate customer lifetime revenue
- Identify repeat and inactive customers
- Analyze category-wise sales
- Generate monthly revenue summaries

## Python Analysis

- Data quality analysis
- Missing value handling
- Data validation
- Dataset merging
- Feature engineering
- Customer purchasing behaviour analysis
- RFM-based customer segmentation
- Monthly and yearly sales trend analysis
- Cohort retention analysis
- Data visualization

## Key Metrics

| Metric | Result |
|---|---:|
| Total Customers | 1,000 |
| Total Products | 150 |
| Total Orders | 10,000 |
| Delivered Orders | 8,884 |
| Cancelled Orders | 629 |
| Returned Orders | 487 |
| Total Revenue | ₹2,09,12,979.70 |
| Average Order Value | ₹2,354.00 |
| Purchasing Customers | 910 |
| Repeat Customers | 795 |
| One-time Customers | 115 |
| Repeat Customer Rate | 87.36% |
| Active Customers | 493 |
| Inactive Customers | 417 |
| High Value Customers | 295 |
| Highest Revenue Category | Electronics |
| Highest Revenue Month | October 2025 |
| Lowest Revenue Month | January 2023 |

## Yearly Revenue Performance

| Year | Revenue (INR) |
|---|---:|
| 2023 | 41,92,841.30 |
| 2024 | 73,55,318.30 |
| 2025 | 93,64,820.10 |

## Customer Segmentation

Customers with at least one delivered order were segmented using a simplified RFM approach based on recency, frequency and monetary value.

| Customer Segment | Customers |
|---|---:|
| High Value Customers | 295 |
| Loyal Customers | 46 |
| High Spending Customers | 17 |
| Regular Customers | 135 |
| Inactive Customers | 417 |
| Total | 910 |

## Data Visualizations

- Top 10 customers by spending
- Repeat vs one-time customers
- Customer segmentation
- Monthly revenue trend
- Yearly revenue comparison
- Customer retention heatmap

## Key Findings

- Revenue increased consistently from 2023 to 2025.
- Electronics was the highest revenue-generating product category.
- October 2025 recorded the highest monthly revenue.
- A high proportion of purchasing customers made repeat purchases.
- 417 previously purchasing customers remained inactive for more than 90 days.
- High-value customers contributed a significant portion of overall revenue.
- Cohort analysis revealed opportunities to improve customer retention after the first purchase.

## Business Recommendations

- Introduce loyalty programs to encourage repeat purchases.
- Target inactive customers through personalized offers and promotional campaigns.
- Focus inventory and marketing efforts on high-performing product categories.
- Provide exclusive rewards to high-value and loyal customers.
- Encourage one-time customers to make a second purchase.
- Plan promotional campaigns according to seasonal sales trends.
- Monitor customer retention regularly using cohort analysis.

## Analysis Assumptions

- Revenue is calculated using delivered orders only, after applying discounts.
- Cancelled and returned orders are excluded from revenue calculations.
- Unique orders are counted using order_id.
- Customers with no delivered purchase in the last 90 days, but with a previous delivered purchase, are classified as inactive.
- December 31, 2025 is used as the reference date for customer activity analysis.
- Customer lifetime revenue represents observed revenue within the available dataset period.


## Database Integration

Python is directly connected to the MySQL database using SQLAlchemy and PyMySQL.

Data is retrieved using pd.read_sql() instead of loading CSV files directly.

The MySQL password is entered at runtime using getpass() to avoid hardcoding credentials.


## Project Structure

```
E-Commerce_Customer_Analytics/
│
├── Dataset/
│   ├── Customers.csv
│   ├── Products.csv
│   └── Orders.csv
│
├── SQL/
│   └── ECommerce_Analysis.sql
│
├── Python/
│   └── ECommerce_Analysis.ipynb
│
└── README.md
```

## Conclusion

This project demonstrates the integration of SQL and Python for e-commerce customer analytics. The analysis provides insights into customer behaviour, revenue performance, customer segmentation and retention patterns, supporting data-driven business decisions.

## Data Source

This project uses synthetic data generated for educational and portfolio purposes. It does not contain actual company or customer records.