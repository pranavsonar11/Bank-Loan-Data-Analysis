# Data Dictionary — Bank Loan Dataset

Source file: `data/financial_loan.csv`  
Rows: ~38,576 loan records | Columns: 24

---

| Column | Type | Description |
|---|---|---|
| `id` | int | Unique loan application identifier (Primary Key) |
| `member_id` | int | Unique borrower identifier |
| `address_state` | string | US state of the borrower — used for regional risk analysis |
| `application_type` | string | Individual or joint application |
| `emp_length` | string | Employment duration (e.g., `< 1 year`, `10+ years`) — proxy for job stability |
| `emp_title` | string | Borrower's job title — used to verify income source |
| `grade` | string | Risk grade assigned by the bank (A–G); higher grade = lower risk |
| `sub_grade` | string | Finer risk classification within each grade (e.g., A1–A5) |
| `home_ownership` | string | Housing status (`RENT`, `OWN`, `MORTGAGE`) — indicator of financial stability |
| `issue_date` | date | Loan origination date — used for MTD/MoM trend analysis |
| `last_credit_pull_date` | date | Most recent date the borrower's credit was checked |
| `last_payment_date` | date | Date of the most recent loan repayment |
| `next_payment_date` | date | Scheduled next payment date |
| `loan_status` | string | Current status: `Fully Paid`, `Current`, or `Charged Off` |
| `purpose` | string | Borrower-stated reason for the loan (e.g., debt consolidation, home improvement) |
| `term` | string | Loan repayment period (`36 months` or `60 months`) |
| `verification_status` | string | Whether income was verified (`Verified`, `Source Verified`, `Not Verified`) |
| `annual_income` | float | Borrower's self-reported annual income (USD) |
| `dti` | float | Debt-to-Income ratio — monthly debt payments ÷ monthly income |
| `installment` | float | Fixed monthly repayment amount (USD) |
| `int_rate` | float | Annual interest rate on the loan (decimal, e.g., 0.1199 = 11.99%) |
| `loan_amount` | int | Principal amount disbursed (USD) |
| `total_acc` | int | Total number of credit lines in the borrower's credit file |
| `total_payment` | float | Cumulative amount received from the borrower to date (USD) |

---

## Loan Status Definitions

| Status | Classification | Meaning |
|---|---|---|
| `Fully Paid` | ✅ Good Loan | Borrower has repaid the loan in full |
| `Current` | ✅ Good Loan | Loan is active and payments are on schedule |
| `Charged Off` | ❌ Bad Loan | Borrower has defaulted; bank has written off the debt |
