# 🏦 Bank Loan Analysis — Data Analyst Portfolio Project

An end-to-end data analytics project covering **SQL analysis** and **Power BI dashboarding** on a bank loan dataset of ~38,500 records.

The project follows a real-world BI workflow: raw data → SQL validation → Power BI dashboard — with SQL queries used to independently verify every KPI shown in the dashboard.

---

## 📊 Dashboards

### Dashboard 1 — Summary
Tracks lending KPIs with Month-to-Date (MTD) and Month-over-Month (MoM) comparisons:
- Total Loan Applications, Funded Amount, Amount Received
- Average Interest Rate and Debt-to-Income Ratio (DTI)
- **Good Loan vs Bad Loan** classification with percentage breakdown
- Loan Status grid view

### Dashboard 2 — Overview
Trend and segmentation analysis:
- Monthly lending trends (Line Chart)
- State-wise regional analysis (Filled Map)
- Loan term distribution (Donut Chart)
- Employment length impact (Bar Chart)
- Loan purpose breakdown (Bar Chart)
- Home ownership analysis (Tree Map)

### Dashboard 3 — Details
Row-level drill-down grid for borrower profiles, loan terms, and repayment status.

---

## 🗂️ Project Structure

```
bank-loan-analysis/
│
├── dashboard/
│   └── Bank_Loan_Data_Analysis.pbix     ← Power BI report file
│
├── sql/
│   └── bank_loan_queries.sql            ← All SQL queries (Summary + Overview)
│
├── data/
│   └── financial_loan.csv               ← Raw dataset (~38,576 rows, 24 columns)
│
├── docs/
│   ├── data_dictionary.md               ← Column definitions and data types
│   └── dashboard_documentation.md       ← Dashboard design and KPI specs
│
└── README.md
```

---

## 🛠️ Tech Stack

| Tool | Version | Purpose |
|---|---|---|
| MS SQL Server | 19.0 | Data storage and query validation |
| SQL Server Management Studio | 19.0.20209.0 | Query execution |
| Power BI Desktop | June 2023 | Dashboard development |
| MS Excel | 2021 | Supporting analysis |

---

## 🚀 How to Use

### SQL Queries
1. Import `data/financial_loan.csv` into MS SQL Server as table `bank_loan_data`
2. Open `sql/bank_loan_queries.sql` in SSMS
3. Run queries section by section — each query maps to a KPI or chart in the dashboard

### Power BI Dashboard
1. Open `dashboard/Bank_Loan_Data_Analysis.pbix` in Power BI Desktop (June 2023+)
2. Update the data source connection to point to your SQL Server instance
3. Refresh data — all visuals will populate

---

## 📁 Dataset

**File:** `data/financial_loan.csv`  
**Rows:** ~38,576 | **Columns:** 24

Key fields: `loan_status`, `loan_amount`, `total_payment`, `int_rate`, `dti`, `grade`, `purpose`, `address_state`, `issue_date`

See [`docs/data_dictionary.md`](docs/data_dictionary.md) for full column definitions.

---

## 📌 Key Insights (from Dashboard)

- Loan applications and funded amounts are tracked with MTD/MoM trends to identify seasonal patterns
- **Good Loans** (`Fully Paid` + `Current`) vs **Bad Loans** (`Charged Off`) segmentation helps assess portfolio health
- Regional, purpose, and employment-length breakdowns reveal risk concentration areas
- DTI and interest rate averages serve as early warning indicators for credit risk

---

## 📄 Documentation

- [`docs/data_dictionary.md`](docs/data_dictionary.md) — field definitions and loan status logic
- [`docs/dashboard_documentation.md`](docs/dashboard_documentation.md) — dashboard design, DAX techniques, and visual specs
