# 📊 Customer Churn Analysis | PostgreSQL & Power BI

## 📌 Project Overview

Customer churn is a major challenge for telecom businesses because losing customers can negatively impact revenue and long-term business growth.

This project analyzes telecom customer data using **PostgreSQL** for data extraction, data cleaning, exploratory data analysis (EDA), and business queries, and **Power BI** for data visualization.

The objective is to identify patterns associated with customer churn, understand customer behavior, analyze different customer segments, and generate insights that can help businesses improve customer retention.

## 🎯 Business Objectives

- Analyze overall customer churn and retention.
- Understand how subscription tenure influences churn.
- Examine churn patterns across different contract types.
- Analyze customer behavior based on payment methods.
- Understand the relationship between monthly charges and churn.
- Explore churn patterns among senior and non-senior customers.
- Categorize customers into risk segments using SQL-based business rules.
- Identify churned customers with high estimated historical billing values.

## 🛠️ Tools & Technologies

- **PostgreSQL** – Data extraction, data cleaning, SQL analysis, aggregation, conditional logic and indexing.
- **Power BI** – Data visualization and business insights.
- **SQL** – Exploratory analysis, KPI calculations, segmentation and customer analysis.

## 📂 Dataset

The project uses the Telco Customer Churn dataset.

The dataset contains customer information related to:

- Customer demographics
- Subscription tenure
- Contract type
- Internet and phone services
- Payment methods
- Monthly charges
- Total charges
- Customer churn status

## 🔍 Project Workflow

### 1. Data Exploration & Cleaning

- Checked for missing values in `TotalCharges`.
- Examined the distribution of churn.
- Reviewed customer billing information.
- Prepared customer data for analysis.

### 2. SQL Exploratory Data Analysis

Performed analysis using PostgreSQL to investigate:

- Churn distribution
- Overall churn rate
- Average monthly charges
- Churn across contract types
- Average tenure of churned and retained customers
- Monthly charges by churn status
- Senior citizen churn behavior
- Payment method and churn relationships

### 3. Customer Segmentation

Created a rule-based customer risk classification using customer tenure and monthly charges.

| Condition | Risk Category |
|---|---|
| Tenure < 12 months and MonthlyCharges > 70 | High Risk |
| Tenure < 24 months | Medium Risk |
| Remaining customers | Low Risk |

These categories are based on manually defined business rules and are not machine-learning predictions.

### 4. Revenue Analysis

Analyzed churned customers based on their monthly charges and tenure by calculating:

`MonthlyCharges × Tenure`

This calculation provides an estimated historical billing value for comparison among churned customers.

### 5. Power BI Visualization

Used Power BI to present customer churn analysis and business insights through visual reporting.

## 📊 Business Questions Addressed

- What is the overall customer churn rate?
- How many customers have churned?
- Which contract types show higher churn?
- How does tenure relate to churn?
- Are higher monthly charges associated with churn?
- Which payment methods have higher churn counts?
- How does senior citizen status relate to churn?
- Which churned customers have the highest estimated historical billing values?
- Which customers fall into the defined risk categories?

## 💡 Business Recommendations

Based on the analysis, businesses can consider the following strategies:

- Improve onboarding and engagement for new customers.
- Encourage customers to choose longer-term contracts where appropriate.
- Review pricing and service offerings for customers with high monthly charges.
- Investigate customer experience issues associated with payment methods.
- Prioritize customer-retention campaigns for customers meeting high-risk criteria.
- Develop targeted retention strategies based on customer behavior and service usage.

## 📁 Repository Structure

```text
Customer_Churn_Analysis/
│
├── Customer_churn_analysis.pbix
├── Customer_churn_prediction_Final.sql
├── WA_Fn-UseC_-Telco-Customer-Churn.csv
└── README.md
```

## 🚀 How to Use This Project

1. Download or clone the repository.
2. Import the CSV dataset into PostgreSQL.
3. Create the required database table.
4. Execute the SQL queries from `Customer_churn_prediction_Final.sql`.
5. Open the Power BI dashboard file `Customer_churn_analysis.pbix` using Power BI Desktop.

## 👨‍💻 Project Skills Demonstrated

- SQL Data Analysis
- PostgreSQL
- Data Cleaning
- Exploratory Data Analysis
- Aggregate Functions
- CASE Statements
- Conditional Aggregation
- GROUP BY and ORDER BY
- SQL Indexing
- Customer Segmentation
- KPI Analysis
- Power BI Data Visualization
- Business Analysis
- Data-Driven Decision Making

---

**Project:** Customer Churn Analysis  
**Tools:** PostgreSQL, SQL, Power BI  
**Domain:** Telecom / Customer Analytics
