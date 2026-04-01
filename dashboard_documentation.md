# Dashboard Documentation — Bank Loan Analysis (Power BI)

File: `dashboard/Bank_Loan_Data_Analysis.pbix`  
Tool: Power BI (June 2023 version)  
Data source: MS SQL Server 19.0 → `bank_loan_data` table

---

## Dashboard 1: Summary

Provides a high-level snapshot of lending performance with MTD and MoM tracking.

### KPIs

| KPI | Description |
|---|---|
| Total Loan Applications | Count of all loan applications; tracked MTD and PMTD |
| Total Funded Amount | Sum of `loan_amount` disbursed; tracked MTD and PMTD |
| Total Amount Received | Sum of `total_payment` collected; tracked MTD and PMTD |
| Average Interest Rate | Mean `int_rate` across all loans; tracked MTD and PMTD |
| Average DTI | Mean `dti` across all loans; tracked MTD and PMTD |

### Good Loan vs Bad Loan KPIs

**Good Loans** — `loan_status IN ('Fully Paid', 'Current')`
- Good Loan Application Percentage
- Good Loan Applications count
- Good Loan Funded Amount
- Good Loan Total Amount Received

**Bad Loans** — `loan_status = 'Charged Off'`
- Bad Loan Application Percentage
- Bad Loan Applications count
- Bad Loan Funded Amount
- Bad Loan Total Amount Received

### Loan Status Grid View

Matrix table grouped by `loan_status` showing: Total Applications, Funded Amount, Amount Received, MTD Funded Amount, MTD Amount Received, Avg Interest Rate, Avg DTI.

---

## Dashboard 2: Overview

Trend and segmentation charts for portfolio analysis.

| Visual | Chart Type | Dimension | Metrics |
|---|---|---|---|
| Monthly Trends | Line Chart | `issue_date` (month) | Applications, Funded Amount, Amount Received |
| Regional Analysis | Filled Map | `address_state` | Applications, Funded Amount, Amount Received |
| Loan Term | Donut Chart | `term` | Applications, Funded Amount, Amount Received |
| Employment Length | Bar Chart | `emp_length` | Applications, Funded Amount, Amount Received |
| Loan Purpose | Bar Chart | `purpose` | Applications, Funded Amount, Amount Received |
| Home Ownership | Tree Map | `home_ownership` | Applications, Funded Amount, Amount Received |

All visuals support cross-filtering via slicers (Grade, State, Purpose, etc.).

---

## Dashboard 3: Details

A consolidated grid view providing row-level loan data — borrower profiles, loan terms, and repayment status — for operational drill-down by analysts.

---

## Power BI Techniques Used

- Connecting to MS SQL Server as data source
- Power Query for data cleaning and transformation
- Date Tables and Time Intelligence functions (MTD, MoM)
- DAX measures: `CALCULATE`, `SUM`, `SUMX`, `DIVIDE`, date functions
- KPI Cards (New Card Visual), slicers, cross-filtering
- Custom navigation between dashboard pages
