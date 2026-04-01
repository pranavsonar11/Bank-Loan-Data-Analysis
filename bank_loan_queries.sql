-- ============================================================
-- BANK LOAN REPORT — SQL QUERIES
-- Database: MS SQL Server 19.0
-- Table   : bank_loan_data
-- ============================================================


-- ============================================================
-- A. DASHBOARD 1: SUMMARY
-- ============================================================

-- ── KPI 1: Total Loan Applications ──────────────────────────
SELECT COUNT(id) AS Total_Applications
FROM bank_loan_data;

-- MTD (Month-to-Date) — December
SELECT COUNT(id) AS MTD_Total_Applications
FROM bank_loan_data
WHERE MONTH(issue_date) = 12;

-- PMTD (Previous Month-to-Date) — November
SELECT COUNT(id) AS PMTD_Total_Applications
FROM bank_loan_data
WHERE MONTH(issue_date) = 11;


-- ── KPI 2: Total Funded Amount ───────────────────────────────
SELECT SUM(loan_amount) AS Total_Funded_Amount
FROM bank_loan_data;

SELECT SUM(loan_amount) AS MTD_Total_Funded_Amount
FROM bank_loan_data
WHERE MONTH(issue_date) = 12;

SELECT SUM(loan_amount) AS PMTD_Total_Funded_Amount
FROM bank_loan_data
WHERE MONTH(issue_date) = 11;


-- ── KPI 3: Total Amount Received ─────────────────────────────
SELECT SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data;

SELECT SUM(total_payment) AS MTD_Total_Amount_Received
FROM bank_loan_data
WHERE MONTH(issue_date) = 12;

SELECT SUM(total_payment) AS PMTD_Total_Amount_Received
FROM bank_loan_data
WHERE MONTH(issue_date) = 11;


-- ── KPI 4: Average Interest Rate ─────────────────────────────
SELECT AVG(int_rate) * 100 AS Avg_Interest_Rate
FROM bank_loan_data;

SELECT AVG(int_rate) * 100 AS MTD_Avg_Interest_Rate
FROM bank_loan_data
WHERE MONTH(issue_date) = 12;

SELECT AVG(int_rate) * 100 AS PMTD_Avg_Interest_Rate
FROM bank_loan_data
WHERE MONTH(issue_date) = 11;


-- ── KPI 5: Average Debt-to-Income Ratio (DTI) ────────────────
SELECT AVG(dti) * 100 AS Avg_DTI
FROM bank_loan_data;

SELECT AVG(dti) * 100 AS MTD_Avg_DTI
FROM bank_loan_data
WHERE MONTH(issue_date) = 12;

SELECT AVG(dti) * 100 AS PMTD_Avg_DTI
FROM bank_loan_data
WHERE MONTH(issue_date) = 11;


-- ============================================================
-- GOOD LOAN KPIs  (loan_status = 'Fully Paid' OR 'Current')
-- ============================================================

SELECT
    (COUNT(CASE WHEN loan_status IN ('Fully Paid', 'Current') THEN id END) * 100.0)
    / COUNT(id) AS Good_Loan_Percentage
FROM bank_loan_data;

SELECT COUNT(id) AS Good_Loan_Applications
FROM bank_loan_data
WHERE loan_status IN ('Fully Paid', 'Current');

SELECT SUM(loan_amount) AS Good_Loan_Funded_Amount
FROM bank_loan_data
WHERE loan_status IN ('Fully Paid', 'Current');

SELECT SUM(total_payment) AS Good_Loan_Amount_Received
FROM bank_loan_data
WHERE loan_status IN ('Fully Paid', 'Current');


-- ============================================================
-- BAD LOAN KPIs  (loan_status = 'Charged Off')
-- ============================================================

SELECT
    (COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END) * 100.0)
    / COUNT(id) AS Bad_Loan_Percentage
FROM bank_loan_data;

SELECT COUNT(id) AS Bad_Loan_Applications
FROM bank_loan_data
WHERE loan_status = 'Charged Off';

SELECT SUM(loan_amount) AS Bad_Loan_Funded_Amount
FROM bank_loan_data
WHERE loan_status = 'Charged Off';

SELECT SUM(total_payment) AS Bad_Loan_Amount_Received
FROM bank_loan_data
WHERE loan_status = 'Charged Off';


-- ── Loan Status Grid View ────────────────────────────────────
SELECT
    loan_status,
    COUNT(id)               AS Total_Loan_Applications,
    SUM(total_payment)      AS Total_Amount_Received,
    SUM(loan_amount)        AS Total_Funded_Amount,
    AVG(int_rate * 100)     AS Avg_Interest_Rate,
    AVG(dti * 100)          AS Avg_DTI
FROM bank_loan_data
GROUP BY loan_status;

-- MTD breakdown by loan status
SELECT
    loan_status,
    SUM(total_payment) AS MTD_Total_Amount_Received,
    SUM(loan_amount)   AS MTD_Total_Funded_Amount
FROM bank_loan_data
WHERE MONTH(issue_date) = 12
GROUP BY loan_status;


-- ============================================================
-- B. DASHBOARD 2: OVERVIEW — CHART QUERIES
-- ============================================================

-- ── Monthly Trends (Line Chart) ──────────────────────────────
SELECT
    MONTH(issue_date)                        AS Month_Number,
    DATENAME(MONTH, issue_date)              AS Month_Name,
    COUNT(id)                                AS Total_Loan_Applications,
    SUM(loan_amount)                         AS Total_Funded_Amount,
    SUM(total_payment)                       AS Total_Amount_Received
FROM bank_loan_data
GROUP BY MONTH(issue_date), DATENAME(MONTH, issue_date)
ORDER BY MONTH(issue_date);


-- ── Regional Analysis by State (Filled Map) ──────────────────
SELECT
    address_state                            AS State,
    COUNT(id)                                AS Total_Loan_Applications,
    SUM(loan_amount)                         AS Total_Funded_Amount,
    SUM(total_payment)                       AS Total_Amount_Received
FROM bank_loan_data
GROUP BY address_state
ORDER BY address_state;


-- ── Loan Term Analysis (Donut Chart) ─────────────────────────
SELECT
    term                                     AS Loan_Term,
    COUNT(id)                                AS Total_Loan_Applications,
    SUM(loan_amount)                         AS Total_Funded_Amount,
    SUM(total_payment)                       AS Total_Amount_Received
FROM bank_loan_data
GROUP BY term
ORDER BY term;


-- ── Employee Length Analysis (Bar Chart) ─────────────────────
SELECT
    emp_length                               AS Employee_Length,
    COUNT(id)                                AS Total_Loan_Applications,
    SUM(loan_amount)                         AS Total_Funded_Amount,
    SUM(total_payment)                       AS Total_Amount_Received
FROM bank_loan_data
GROUP BY emp_length
ORDER BY emp_length;


-- ── Loan Purpose Breakdown (Bar Chart) ───────────────────────
SELECT
    purpose                                  AS Loan_Purpose,
    COUNT(id)                                AS Total_Loan_Applications,
    SUM(loan_amount)                         AS Total_Funded_Amount,
    SUM(total_payment)                       AS Total_Amount_Received
FROM bank_loan_data
GROUP BY purpose
ORDER BY purpose;


-- ── Home Ownership Analysis (Tree Map) ───────────────────────
SELECT
    home_ownership                           AS Home_Ownership,
    COUNT(id)                                AS Total_Loan_Applications,
    SUM(loan_amount)                         AS Total_Funded_Amount,
    SUM(total_payment)                       AS Total_Amount_Received
FROM bank_loan_data
GROUP BY home_ownership
ORDER BY home_ownership;


-- ============================================================
-- FILTER EXAMPLE — Grade A loans by Purpose
-- ============================================================
SELECT
    purpose                                  AS Loan_Purpose,
    COUNT(id)                                AS Total_Loan_Applications,
    SUM(loan_amount)                         AS Total_Funded_Amount,
    SUM(total_payment)                       AS Total_Amount_Received
FROM bank_loan_data
WHERE grade = 'A'
GROUP BY purpose
ORDER BY purpose;
