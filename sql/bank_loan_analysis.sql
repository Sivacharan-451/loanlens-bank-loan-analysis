

-- 1. CREATE DATABASE
CREATE DATABASE IF NOT EXISTS bank_loan_analysis;
USE bank_loan_analysis;


-- 2. CREATE TABLE

CREATE TABLE IF NOT EXISTS bank_loan (
    loan_id VARCHAR(20) PRIMARY KEY,
    application_date DATE,
    disbursement_date DATE,
    loan_amount_inr DECIMAL(15, 2),
    funded_amount_inr DECIMAL(15, 2),
    amount_received_inr DECIMAL(15, 2),
    total_expected_payment_inr DECIMAL(15, 2),
    interest_rate_pct DECIMAL(5, 2),
    monthly_installment_inr DECIMAL(15, 2),
    annual_income_inr DECIMAL(15, 2),
    employment_years DECIMAL(5, 2),
    home_ownership VARCHAR(30),
    loan_purpose VARCHAR(50),
    loan_term_months INT,
    loan_status VARCHAR(30),
    debt_to_income_pct DECIMAL(5, 2),
    credit_score INT,
    state VARCHAR(30)
);


-- 3. CHECK DATA
-- =====================================================

-- View first 10 records
SELECT *
FROM bank_loan
LIMIT 10;

-- Total records
SELECT COUNT(*) AS total_records
FROM bank_loan;

-- Check loan status
SELECT
    loan_status,
    COUNT(*) AS total_loans
FROM bank_loan
GROUP BY loan_status;


-- 4. LOAN PORTFOLIO KPI ANALYSIS
-- =====================================================

-- Total loan applications
SELECT COUNT(*) AS total_loan_applications
FROM bank_loan;


-- Total loan amount
SELECT
    SUM(loan_amount_inr) AS total_loan_amount
FROM bank_loan;


-- Total funded amount
SELECT
    SUM(funded_amount_inr) AS total_funded_amount
FROM bank_loan;


-- Total amount received
SELECT
    SUM(amount_received_inr) AS total_amount_received
FROM bank_loan;


-- Average loan amount
SELECT
    ROUND(AVG(loan_amount_inr), 2) AS average_loan_amount
FROM bank_loan;


-- Average interest rate
SELECT
    ROUND(AVG(interest_rate_pct), 2) AS average_interest_rate
FROM bank_loan;


-- Average debt-to-income ratio
SELECT
    ROUND(AVG(debt_to_income_pct), 2) AS average_dti
FROM bank_loan;


-- All important KPIs in one query
SELECT
    COUNT(*) AS total_loan_applications,
    SUM(loan_amount_inr) AS total_loan_amount,
    SUM(funded_amount_inr) AS total_funded_amount,
    SUM(amount_received_inr) AS total_amount_received,
    ROUND(AVG(loan_amount_inr), 2) AS average_loan_amount,
    ROUND(AVG(interest_rate_pct), 2) AS average_interest_rate,
    ROUND(AVG(debt_to_income_pct), 2) AS average_dti
FROM bank_loan;


-- 5. LOAN STATUS ANALYSIS
-- =====================================================

-- Number of loans by status
SELECT
    loan_status,
    COUNT(*) AS total_loans
FROM bank_loan
GROUP BY loan_status
ORDER BY total_loans DESC;


-- Funded amount by loan status
SELECT
    loan_status,
    SUM(funded_amount_inr) AS total_funded_amount
FROM bank_loan
GROUP BY loan_status
ORDER BY total_funded_amount DESC;


-- Amount received by loan status
SELECT
    loan_status,
    SUM(amount_received_inr) AS total_amount_received
FROM bank_loan
GROUP BY loan_status;


-- Average interest rate by loan status
SELECT
    loan_status,
    ROUND(AVG(interest_rate_pct), 2) AS average_interest_rate
FROM bank_loan
GROUP BY loan_status;


-- Average DTI by loan status
SELECT
    loan_status,
    ROUND(AVG(debt_to_income_pct), 2) AS average_dti
FROM bank_loan
GROUP BY loan_status;


-- 6. GOOD LOAN AND BAD LOAN ANALYSIS
-- =====================================================

-- Good loan count
-- Good loans are Fully Paid loans

SELECT
    COUNT(*) AS good_loan_count
FROM bank_loan
WHERE loan_status = 'Fully Paid';


-- Bad loan count
-- Bad loans are Charged Off loans

SELECT
    COUNT(*) AS bad_loan_count
FROM bank_loan
WHERE loan_status = 'Charged Off';


-- Good loan percentage
SELECT
    ROUND(
        SUM(CASE
            WHEN loan_status = 'Fully Paid' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS good_loan_percentage
FROM bank_loan;


-- Bad loan percentage
SELECT
    ROUND(
        SUM(CASE
            WHEN loan_status = 'Charged Off' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage
FROM bank_loan;


-- Good and bad loan summary
SELECT
    COUNT(*) AS total_loan_applications,

    SUM(CASE
        WHEN loan_status = 'Fully Paid' THEN 1
        ELSE 0
    END) AS good_loan_count,

    SUM(CASE
        WHEN loan_status = 'Charged Off' THEN 1
        ELSE 0
    END) AS bad_loan_count,

    ROUND(
        SUM(CASE
            WHEN loan_status = 'Fully Paid' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS good_loan_percentage,

    ROUND(
        SUM(CASE
            WHEN loan_status = 'Charged Off' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage

FROM bank_loan;


-- Good loan funded amount
SELECT
    SUM(funded_amount_inr) AS good_loan_funded_amount
FROM bank_loan
WHERE loan_status = 'Fully Paid';


-- Bad loan funded amount
SELECT
    SUM(funded_amount_inr) AS bad_loan_funded_amount
FROM bank_loan
WHERE loan_status = 'Charged Off';


-- Good loan amount received
SELECT
    SUM(amount_received_inr) AS good_loan_amount_received
FROM bank_loan
WHERE loan_status = 'Fully Paid';


-- Bad loan amount received
SELECT
    SUM(amount_received_inr) AS bad_loan_amount_received
FROM bank_loan
WHERE loan_status = 'Charged Off';


-- 7. LOAN PURPOSE ANALYSIS
-- =====================================================

-- Loan applications by purpose
SELECT
    loan_purpose,
    COUNT(*) AS total_applications
FROM bank_loan
GROUP BY loan_purpose
ORDER BY total_applications DESC;


-- Funded amount by loan purpose
SELECT
    loan_purpose,
    SUM(funded_amount_inr) AS total_funded_amount
FROM bank_loan
GROUP BY loan_purpose
ORDER BY total_funded_amount DESC;


-- Average loan amount by purpose
SELECT
    loan_purpose,
    ROUND(AVG(loan_amount_inr), 2) AS average_loan_amount
FROM bank_loan
GROUP BY loan_purpose
ORDER BY average_loan_amount DESC;


-- Loan status by purpose
SELECT
    loan_purpose,
    loan_status,
    COUNT(*) AS total_loans
FROM bank_loan
GROUP BY loan_purpose, loan_status
ORDER BY loan_purpose, total_loans DESC;


-- Charged off loans by purpose
SELECT
    loan_purpose,
    COUNT(*) AS charged_off_loans
FROM bank_loan
WHERE loan_status = 'Charged Off'
GROUP BY loan_purpose
ORDER BY charged_off_loans DESC;


-- 8. BORROWER ANALYSIS
-- =====================================================

-- Loan applications by home ownership
SELECT
    home_ownership,
    COUNT(*) AS total_loans
FROM bank_loan
GROUP BY home_ownership
ORDER BY total_loans DESC;


-- Average loan amount by home ownership
SELECT
    home_ownership,
    ROUND(AVG(loan_amount_inr), 2) AS average_loan_amount
FROM bank_loan
GROUP BY home_ownership;


-- Average annual income by loan status
SELECT
    loan_status,
    ROUND(AVG(annual_income_inr), 2) AS average_annual_income
FROM bank_loan
GROUP BY loan_status;


-- Average credit score by loan status
SELECT
    loan_status,
    ROUND(AVG(credit_score), 2) AS average_credit_score
FROM bank_loan
GROUP BY loan_status;


-- 9. CREDIT SCORE ANALYSIS
-- =====================================================

SELECT
    CASE
        WHEN credit_score < 600 THEN 'Below 600'
        WHEN credit_score < 700 THEN '600-699'
        WHEN credit_score < 750 THEN '700-749'
        ELSE '750 and above'
    END AS credit_score_group,

    COUNT(*) AS total_loans,

    SUM(CASE
        WHEN loan_status = 'Charged Off' THEN 1
        ELSE 0
    END) AS charged_off_loans

FROM bank_loan
GROUP BY credit_score_group
ORDER BY credit_score_group;


-- 10. DTI ANALYSIS
-- =====================================================

SELECT
    CASE
        WHEN debt_to_income_pct < 10 THEN 'Below 10%'
        WHEN debt_to_income_pct < 20 THEN '10%-19%'
        WHEN debt_to_income_pct < 30 THEN '20%-29%'
        ELSE '30% and above'
    END AS dti_group,

    COUNT(*) AS total_loans,

    SUM(CASE
        WHEN loan_status = 'Charged Off' THEN 1
        ELSE 0
    END) AS charged_off_loans

FROM bank_loan
GROUP BY dti_group
ORDER BY dti_group;


-- 11. LOAN TERM ANALYSIS
-- =====================================================

-- Number of loans by term
SELECT
    loan_term_months,
    COUNT(*) AS total_loans
FROM bank_loan
GROUP BY loan_term_months
ORDER BY loan_term_months;


-- Average interest rate by loan term
SELECT
    loan_term_months,
    ROUND(AVG(interest_rate_pct), 2) AS average_interest_rate
FROM bank_loan
GROUP BY loan_term_months
ORDER BY loan_term_months;


-- 12. STATE-WISE ANALYSIS
-- =====================================================

-- Loan applications by state
SELECT
    state,
    COUNT(*) AS total_loans
FROM bank_loan
GROUP BY state
ORDER BY total_loans DESC;


-- Funded amount by state
SELECT
    state,
    SUM(funded_amount_inr) AS total_funded_amount
FROM bank_loan
GROUP BY state
ORDER BY total_funded_amount DESC;


-- Charged off loans by state
SELECT
    state,
    COUNT(*) AS charged_off_loans
FROM bank_loan
WHERE loan_status = 'Charged Off'
GROUP BY state
ORDER BY charged_off_loans DESC;


-- 13. MONTHLY FUNDING TREND
-- =====================================================

SELECT
    DATE_FORMAT(disbursement_date, '%Y-%m') AS funding_month,
    COUNT(*) AS total_loans,
    SUM(funded_amount_inr) AS total_funded_amount
FROM bank_loan
GROUP BY funding_month
ORDER BY funding_month;


-- 14. TOP 10 LARGEST LOANS
-- =====================================================

SELECT
    loan_id,
    loan_amount_inr,
    funded_amount_inr,
    interest_rate_pct,
    loan_status
FROM bank_loan
ORDER BY loan_amount_inr DESC
LIMIT 10;


-- 15. TOP 10 HIGHEST INTEREST RATE LOANS
-- =====================================================

SELECT
    loan_id,
    loan_amount_inr,
    interest_rate_pct,
    loan_status
FROM bank_loan
ORDER BY interest_rate_pct DESC
LIMIT 10;


-- 16. LOAN REPAYMENT ANALYSIS
-- =====================================================

SELECT
    loan_status,
    SUM(total_expected_payment_inr) AS total_expected_payment,
    SUM(amount_received_inr) AS total_amount_received,

    ROUND(
        SUM(amount_received_inr) * 100.0 /
        NULLIF(SUM(total_expected_payment_inr), 0),
        2
    ) AS payment_received_percentage

FROM bank_loan
GROUP BY loan_status;


-- 17. FINAL LOAN PORTFOLIO SUMMARY
-- =====================================================

SELECT
    COUNT(*) AS total_loan_applications,

    SUM(loan_amount_inr) AS total_loan_amount,

    SUM(funded_amount_inr) AS total_funded_amount,

    SUM(amount_received_inr) AS total_amount_received,

    SUM(CASE
        WHEN loan_status = 'Fully Paid' THEN 1
        ELSE 0
    END) AS good_loan_count,

    SUM(CASE
        WHEN loan_status = 'Charged Off' THEN 1
        ELSE 0
    END) AS bad_loan_count,

    ROUND(
        SUM(CASE
            WHEN loan_status = 'Fully Paid' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS good_loan_percentage,

    ROUND(
        SUM(CASE
            WHEN loan_status = 'Charged Off' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage,

    ROUND(AVG(interest_rate_pct), 2) AS average_interest_rate,

    ROUND(AVG(debt_to_income_pct), 2) AS average_dti

FROM bank_loan;
