# Telecom_Customer_Churn_Analysis
Data analytics project on customer churning behavior at a telecom company. This project answers why the customers are churning and how the company can reduce the churning rate by applying various insights given through this project.
# Telecom Customer Churn Analysis

An end-to-end data analytics project that finds **why telecom customers leave** and **how the company can reduce churn**, using Python, PostgreSQL, Power BI and Gamma.

---

## Overview

Customer churn is expensive: winning a new customer costs far more than keeping an existing one. This project analyses a telecom customer dataset to answer three business questions:

1. How many customers are leaving, and how much revenue does that cost?
2. What are the main reasons (drivers) behind churn?
3. Which customers are at risk right now, and what can the company do to keep them?

**Outcome:** a cleaned dataset, 10 SQL analyses, an interactive Power BI dashboard, a written report and a presentation with retention recommendations.

---

## Dataset

- **Records:** 7,043 customers
- **Target column:** `Churn` (Yes / No)
- **Overall churn rate:** about 26.5%

| Group | Columns |
|---|---|
| Customer profile | `customerID`, `gender`, `SeniorCitizen`, `Partner`, `Dependents` |
| Account | `tenure` (months with the company), `Contract`, `PaperlessBilling`, `PaymentMethod` |
| Core services | `PhoneService`, `InternetService` (DSL / Fiber optic / No) |
| Add-on services | `MultipleLines`, `OnlineSecurity`, `OnlineBackup`, `DeviceProtection`, `TechSupport`, `StreamingTV`, `StreamingMovies` |
| Billing | `MonthlyCharges`, `TotalCharges` |

---

## Tools & Technologies

| Tool | Purpose |
|---|---|
| **Python** (pandas, SQLAlchemy, psycopg2) in Jupyter Notebook | Data loading, EDA, cleaning, feature engineering, loading data to PostgreSQL |
| **PostgreSQL** (pgAdmin) | Storing the data and running analysis queries |
| **Power BI Desktop** (DAX) | Interactive dashboard and KPIs |
| **Gamma** | Presentation (PPT) |
| **GitHub** | Version control and project portfolio |

---

## Project Steps

### 1. Load the data (Python)
- Read the dataset into a pandas DataFrame and inspect its shape, data types and missing values.

### 2. Exploratory Data Analysis (EDA)
- Checked distributions, churn balance, and relationships between churn and contract, tenure, services and billing.

### 3. Data cleaning and feature engineering
- Converted `TotalCharges` to a numeric type and handled blank values.
- Standardised "No internet service" / "No phone service" values.
- Created new columns:
  - `Total_Addon_Services`: number of add-on services each customer has (0 to 7)
  - `Family_Status`: Single / Partner only / Dependents only / Partner + Dependents
  - `Tenure Band`: 0-12, 13-24, 25-48, 49-72 months

```python
addon_cols = ["MultipleLines", "OnlineSecurity", "OnlineBackup",
              "DeviceProtection", "TechSupport", "StreamingTV", "StreamingMovies"]
df["Total_Addon_Services"] = (df[addon_cols] == "Yes").sum(axis=1)
```

### 4. Load into PostgreSQL
- Created the database `telecom_customer_churn_db` and loaded the cleaned data into the table `telco_churn` using SQLAlchemy.

### 5. SQL analysis (10 queries)
| # | Analysis | Business question |
|---|---|---|
| 1 | Overall churn rate and revenue lost | How big is the problem? |
| 2 | Churn by contract type | Do long contracts keep customers? |
| 3 | Churn by tenure band | When do customers leave? |
| 4 | Churn by internet service | Is Fiber optic a problem area? |
| 5 | Churn by payment method and paperless billing | Do payment habits matter? |
| 6 | Churn by each add-on service | Which add-ons keep customers? |
| 7 | Churn by number of add-ons | Do bundles reduce churn? |
| 8 | Churn by senior citizen, partner, dependents | Which customer profiles leave most? |
| 9 | Highest-risk segments | Where is the most revenue lost? |
| 10 | Risk-scored list of active customers | Who should the company contact first? |

### 6. Power BI dashboard
- Connected Power BI to PostgreSQL.
- Built DAX measures: Total Customers, Churned Customers, Retained Customers, Churn Rate, Retention Rate, Monthly Revenue Lost, and more.
- Created calculated columns: Tenure Band, Risk Score, Risk Category.

### 7. Report and presentation
- Wrote a short report summarising findings and recommendations.
- Built a presentation in Gamma for non-technical stakeholders.

---

## Dashboard

The Power BI dashboard (Key insights):

1. **Overview:** KPI cards (Total Customers, Churned, Retained, Churn Rate, Retention Rate)
2. **Churn Drivers:** churn by contract, tenure, internet service, payment method and add-ons
3. **Customer Segments:** churn by family status
4. **Recommendations:** what-if analysis of savings from reducing churn

Slicers: Contract, Internet Service, Senior Citizen, Tenure Band.

---

## Results

**Headline numbers**
- 7,043 customers analysed, with an overall churn rate of about 26.5%
- Monthly revenue lost to churn: 139130.85 Rupees

**Key insights** 
- **Contract type** is the strongest driver: month-to-month customers churn far more than one- and two-year customers. 
- **New customers** are the most likely to leave, especially in the first 12 months. 
- **Fiber optic** customers churn more than DSL customers. 
- Customers **without TechSupport or OnlineSecurity** churn more than those with them.
- Customers with **more add-on services** churn less.
- **Electronic check** users show higher churn than automatic payment users.
- **Single customers** (no partner, no dependents) churn more than families.

**Most likely profile of a churning customer:** a new customer on a month-to-month contract, with Fiber optic internet, no tech support or online security, paying by electronic check.

**Recommendations**
1. Offer discounts or perks to move month-to-month customers onto 1-2 year contracts.
2. Run onboarding and check-in calls during the first 12 months.
3. Bundle free TechSupport and OnlineSecurity trials for new Fiber customers.
4. Encourage automatic payments with a small incentive.
5. Use the risk-score list to contact the highest-value at-risk customers first.

---

## How to Run

### Prerequisites
- Python 3.9+ and Jupyter Notebook
- PostgreSQL and pgAdmin
- Power BI Desktop (Windows)

### Steps
1. **Clone the repository**
   ```bash
   git clone https://github.com/<your-username>/telecom-customer-churn-analysis.git
   cd telecom-customer-churn-analysis
   ```
2. **Install the Python libraries**
   ```bash
   pip install pandas sqlalchemy psycopg2-binary jupyter
   ```
3. **Create the database** in pgAdmin or psql:
   ```sql
   CREATE DATABASE telecom_customer_churn_db;
   ```
4. **Run the notebook** `notebooks/telecom_churn_analysis.ipynb` to clean the data and load it into the `telco_churn` table. Update the database user and password in the connection cell first.
5. **Run the SQL queries** from `sql/churn_analysis_queries.sql` in pgAdmin.
6. **Open the dashboard** `powerbi/telecom_churn_dashboard.pbix` in Power BI Desktop. If asked, update the data source to `localhost:5432`, database `telecom_customer_churn_db`.

---

## Project Structure

```
telecom-customer-churn-analysis/
├── data/                 # raw and cleaned dataset
├── notebooks/            # Jupyter notebook (EDA and cleaning)
├── sql/                  # 10 PostgreSQL analysis queries
├── powerbi/              # Power BI dashboard (.pbix)
├── report/               # project report (PDF)
├── presentation/         # Gamma presentation (PPT/PDF)
├── images/               # dashboard screenshots
└── README.md
```

---

## Skills Demonstrated

Data cleaning and feature engineering with pandas, exploratory data analysis, SQL (aggregations, CASE WHEN, window and lateral queries), DAX measures, dashboard design, business storytelling and recommendations.

---

## Author

**Yash D Naik**
[LinkedIn](https://www.linkedin.com/in/yash-naik-946047453/) | [GitHub](https://github.com/YashNaik8531/Telecom_Customer_Churn_Analysis/edit/main/README.md)
