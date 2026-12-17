# Customer Retention & Repeat-Purchase Intelligence

## Project Overview

This project analyses historical retail transaction data to understand customer purchasing behaviour, repeat purchases, customer retention, and revenue contribution.

The objective is to identify valuable customer segments, understand customer loyalty patterns, and generate actionable business insights using Python, SQL, and Power BI.

## Business Objectives

- Measure repeat-purchase behaviour and customer retention.
- Identify one-time and repeat customers.
- Analyse customer purchasing frequency and spending.
- Perform cohort-based retention analysis.
- Segment customers using RFM (Recency, Frequency, Monetary) analysis.
- Identify high-value customers and revenue concentration.
- Build an interactive three-page Power BI dashboard.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and analysis |
| Pandas, NumPy | Data manipulation |
| Matplotlib, Seaborn | Data visualisation |
| Jupyter Notebook | Python analysis |
| PostgreSQL | SQL analysis |
| Power BI | Interactive dashboards |

## Dataset

**Dataset:** UCI Online Retail II

The dataset contains historical online retail transactions from December 2009 to December 2011.

The analysis combines both available sheets and focuses on transactions with valid customer IDs, positive quantities, and positive prices.

The original dataset is not included in this repository. Download it from the [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/502/online+retail+ii).

## Project Workflow

1. Data loading and exploration.
2. Data cleaning and validation.
3. Customer-level purchasing analysis.
4. Monthly revenue and customer trend analysis.
5. Cohort retention analysis.
6. RFM scoring and customer segmentation.
7. PostgreSQL analysis using 20 SQL queries.
8. Power BI dashboard development.

## Key Findings

### Customer Behaviour

- Total customers analysed: **5,878**
- Total orders: **36,969**
- Repeat customers: **4,255 (72.39%)**
- One-time customers: **1,623 (27.61%)**
- Average order value: **£469.98**

### Revenue Analysis

- Total positive transaction revenue: **£17.37 million**
- The top 10 customers contributed approximately **16.04%** of total revenue.

### RFM Segmentation

- Champions represented **21.96%** of customers and contributed **68.13%** of revenue.
- Loyal Customers represented **16.72%** of customers and contributed **16.90%** of revenue.
- Together, these two segments contributed approximately **85.03%** of revenue.

### Cohort Analysis

Cohort analysis was used to examine how customer retention changed over successive months after the first purchase.

Retention rates vary across acquisition cohorts, highlighting differences in repeat-purchase behaviour.

## Power BI Dashboard

The Power BI report contains three pages:

1. **Customer Overview** – Key performance indicators, monthly revenue trends, and repeat versus one-time customer distribution.
2. **Retention & Cohort Analysis** – Cohort-based customer retention heatmap.
3. **Customer Segmentation** – Customer counts, revenue contribution, and RFM segment analysis.

Dashboard screenshots are available in the `screenshots/` folder.

## Repository Structure

```text
Customer_Retention_Analysis/
│
├── dataset/
├── notebooks/
│   └── 01_data_exploration.ipynb
├── python_scripts/
├── powerbi/
│   └── Customer_Retention_Intelligence.pbix
├── reports/
│   └── data_cleaning_log.md
├── screenshots/
├── sql_queries/
│   └── 20 SQL query files
├── cohort_retention_powerbi.csv
├── rfm_customer_segments.csv
├── .gitignore
└── README.md
```

The large cleaned transaction export is excluded from GitHub. The original workbook must be downloaded separately from UCI.

## Important Data Limitations

- The dataset covers historical transactions from 2009–2011.
- Cancelled invoices and returns/negative quantities are excluded from the positive-sales analysis.
- Transactions without customer IDs are excluded.
- Revenue represents positive transaction-line revenue, not profit or net revenue after returns.
- December 2011 is incomplete because the dataset ends on December 9.
- RFM customer segments are rule-based classifications, not predictive model outputs.

## Conclusion

This project demonstrates an end-to-end retail customer analytics workflow, combining Python-based data analysis, PostgreSQL querying, cohort retention analysis, RFM segmentation, and Power BI reporting to support data-driven customer retention decisions.
