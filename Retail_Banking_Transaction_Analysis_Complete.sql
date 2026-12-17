-- ============================================================
-- RETAIL BANKING TRANSACTION ANALYSIS
-- MySQL Business Analytics Project
-- Complete SQL Project: Sprint 1 to Sprint 4
-- Dataset: Retail Banking Transaction Analysis
-- ============================================================

-- ============================================================
-- PROJECT STRUCTURE
-- ============================================================
-- Sprint 1 : Business Understanding & ER Diagram Analysis
-- Sprint 2 : Database Setup & Data Import
-- Sprint 3 : Basic Analysis / Data Exploration (Q11-Q20)
-- Sprint 4 : Objective-Based Analysis
--           4.1 Customer Profile & Segmentation
--           4.2 Account Usage & Branch Activity
--           4.3 Transaction Patterns
--           4.4 Loan Performance & Repayment Behaviour
--           4.5 Card Usage & Product Engagement
-- Final     : Data Quality Checks, Cross-Product Analysis,
--             Findings/Insight-supporting queries
--
-- IMPORTANT:
-- For time-based analysis, the project requires the latest
-- transaction_date in the dataset to be treated as "today".
-- ============================================================


-- ============================================================
-- SPRINT 1
-- BUSINESS UNDERSTANDING & DATA UNDERSTANDING
-- ============================================================

-- 1.1 COMPANY BACKGROUND
-- A retail bank provides accounts, cards and loans through
-- multiple branches. Management wants to understand customers,
-- account activity, transaction patterns, loan performance and
-- banking product usage.

-- 1.2 DATA ANALYST ROLE
-- The Data Analyst uses the available banking data to:
-- 1) understand the data model,
-- 2) build the relational database,
-- 3) analyse data using MySQL,
-- 4) answer business questions,
-- 5) communicate meaningful business insights.

-- 1.3 ER DIAGRAM RELATIONSHIPS
-- customers.customer_id  -> accounts.customer_id
-- branches.branch_id     -> accounts.branch_id
-- accounts.account_id    -> transactions.account_id
-- customers.customer_id  -> loans.customer_id
-- branches.branch_id     -> loans.branch_id
-- loans.loan_id          -> loan_payments.loan_id
-- accounts.account_id    -> cards.account_id

-- 1.4 LOGICAL SOLUTIONS
--
-- Q1. Customer profile/segment:
--     customers: customer_id, first_name, last_name, gender,
--     city, state, customer_since, kyc_status, segment,
--     annual_income, credit_score, is_active.
--
-- Q2. Customers with multiple accounts:
--     customers + accounts using customer_id.
--     Examine account_id and count accounts per customer.
--
-- Q3. Accounts across branches:
--     branches + accounts using branch_id.
--     Compare account count, account type, balances,
--     interest rates and status.
--
-- Q4. Customer account transaction usage:
--     customers + accounts + transactions.
--     Connect customer_id and account_id.
--
-- Q5. Transaction types/channels:
--     transactions table; examine transaction_type, channel,
--     amount, status and transaction_date.
--
-- Q6. Customers and loan types:
--     customers + loans using customer_id.
--     Examine loan_type, purpose, amount, status and balance.
--
-- Q7. Loan repayment behaviour:
--     customers + loans + loan_payments.
--     Examine payment dates, scheduled/paid amounts,
--     days_late, penalty and payment status.
--
-- Q8. Loan performance by branch:
--     branches + loans + loan_payments.
--     Compare loan amounts, outstanding balances, statuses,
--     late payments and penalties.
--
-- Q9. Customers, accounts and cards:
--     customers + accounts + cards.
--     Connect customer_id and account_id.
--
-- Q10. Multiple banking products:
--      customers + accounts + cards + loans.
--      Add transactions and loan_payments when activity/
--      repayment behaviour is required.
--
-- No SQL is required for Sprint 1.4 in the project brief.
-- The above is retained as SQL comments for documentation.


-- ============================================================
-- SPRINT 2
-- DATABASE SETUP
-- ============================================================

DROP DATABASE IF EXISTS retail_banking_db;
CREATE DATABASE retail_banking_db;
USE retail_banking_db;


-- ------------------------------------------------------------
-- 2.1 CREATE TABLES
-- ------------------------------------------------------------

-- Parent table: customers
CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth VARCHAR(10) NOT NULL,
    gender VARCHAR(20),
    city VARCHAR(50),
    state VARCHAR(50),
    customer_since DATE NOT NULL,
    kyc_status VARCHAR(30),
    segment VARCHAR(30),
    annual_income DECIMAL(15,2),
    credit_score INT,
    is_active VARCHAR(10) DEFAULT 'Yes'
);


-- Parent table: branches
CREATE TABLE branches (
    branch_id VARCHAR(20) PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    state VARCHAR(50),
    region VARCHAR(50),
    opening_date VARCHAR(10),
    employee_count INT
);


-- Child table: accounts
CREATE TABLE accounts (
    account_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    branch_id VARCHAR(20) NOT NULL,
    account_type VARCHAR(50) NOT NULL,
    open_date VARCHAR(10) NOT NULL,
    close_date VARCHAR(10),
    current_balance DECIMAL(15,2),
    interest_rate DECIMAL(5,2),
    overdraft_limit DECIMAL(15,2),
    status VARCHAR(20) DEFAULT 'Active',
    CONSTRAINT fk_accounts_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_accounts_branch
        FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);


-- Child table: loans
CREATE TABLE loans (
    loan_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    branch_id VARCHAR(20) NOT NULL,
    loan_type VARCHAR(50) NOT NULL,
    principal_amount DECIMAL(15,2),
    interest_rate DECIMAL(5,2),
    tenure_months INT,
    disbursement_date VARCHAR(10),
    maturity_date VARCHAR(10),
    emi_amount DECIMAL(12,2),
    outstanding_balance DECIMAL(15,2),
    loan_status VARCHAR(30),
    purpose VARCHAR(100),
    CONSTRAINT fk_loans_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_loans_branch
        FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);


-- Child table: loan_payments
CREATE TABLE loan_payments (
    payment_id VARCHAR(20) PRIMARY KEY,
    loan_id VARCHAR(20) NOT NULL,
    payment_date VARCHAR(10),
    scheduled_amount DECIMAL(12,2),
    paid_amount DECIMAL(12,2),
    principal_paid DECIMAL(12,2),
    interest_paid DECIMAL(12,2),
    penalty DECIMAL(12,2),
    days_late INT DEFAULT 0,
    payment_method VARCHAR(50),
    status VARCHAR(30),
    CONSTRAINT fk_payments_loan
        FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);


-- Child table: cards
CREATE TABLE cards (
    card_id VARCHAR(20) PRIMARY KEY,
    account_id VARCHAR(20) NOT NULL,
    card_type VARCHAR(30),
    issue_date VARCHAR(10),
    expiry_date VARCHAR(10),
    credit_limit DECIMAL(15,2),
    outstanding_balance DECIMAL(15,2),
    reward_points INT,
    is_active VARCHAR(10),
    network VARCHAR(30),
    CONSTRAINT fk_cards_account
        FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);


-- Child table: transactions
CREATE TABLE transactions (
    transaction_id VARCHAR(30) PRIMARY KEY,
    account_id VARCHAR(20) NOT NULL,
    transaction_date VARCHAR(10),
    transaction_time VARCHAR(10),
    transaction_type VARCHAR(50),
    amount DECIMAL(15,2),
    channel VARCHAR(30),
    description VARCHAR(100),
    balance_after DECIMAL(15,2),
    status VARCHAR(30),
    CONSTRAINT fk_transactions_account
        FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);


-- ------------------------------------------------------------
-- 2.2 DATA IMPORT
-- ------------------------------------------------------------
-- Use MySQL Workbench Table Data Import Wizard.

-- ------------------------------------------------------------
-- 2.3 VERIFY IMPORT
-- ------------------------------------------------------------

SELECT * FROM customers;
SELECT * FROM accounts;
SELECT * FROM branches;
SELECT * FROM loans;
SELECT * FROM loan_payments;
SELECT * FROM cards;
SELECT * FROM transactions;

-- Expected row counts of all the tables:
-- customers       = 500
-- accounts        = 700
-- branches        = 40
-- loans           = 300
-- loan_payments   = 2000
-- cards           = 600
-- transactions    = 5000


-- ============================================================
-- SPRINT 3
-- BASIC ANALYSIS / DATA EXPLORATION
-- QUESTIONS 11-20
-- ============================================================

-- Q11. What is the total number of customers?
SELECT COUNT(*) AS total_customers
FROM customers;


-- Q12. What is the total number of accounts?
SELECT COUNT(*) AS total_accounts
FROM accounts;


-- Q13. What are the different account types available?
SELECT DISTINCT account_type
FROM accounts;

-- Q13-A. Account type distribution
SELECT account_type,
       COUNT(*) AS account_count
FROM accounts
GROUP BY account_type
ORDER BY account_count DESC;


-- Q14. How many customers are currently active?
SELECT COUNT(*) AS active_customers
FROM customers
WHERE is_active = 'Yes';


-- Q14-A. Active/inactive customer distribution
SELECT is_active,
       COUNT(*) AS customer_count
FROM customers
GROUP BY is_active
ORDER BY customer_count DESC;


-- Q15. What are the different transaction types available?
SELECT DISTINCT transaction_type
FROM transactions
ORDER BY transaction_type;


-- Q15-A. Transaction type distribution
SELECT transaction_type,
       COUNT(*) AS transaction_count
FROM transactions
GROUP BY transaction_type
ORDER BY transaction_count DESC;


-- Q16. What is the total amount of completed transactions?
SELECT ROUND(SUM(amount), 2) AS total_completed_transaction_amount
FROM transactions
WHERE status = 'Completed';


-- Q16-A. Completed transaction count and amount
SELECT COUNT(*) AS completed_transactions,
       ROUND(SUM(amount), 2) AS completed_transaction_amount
FROM transactions
WHERE status = 'Completed';


-- Q17. What are the different loan types available?
SELECT DISTINCT loan_type
FROM loans
ORDER BY loan_type;


-- Q17-A. Loan type distribution
SELECT loan_type,
       COUNT(*) AS loan_count
FROM loans
GROUP BY loan_type
ORDER BY loan_count DESC;


-- Q18. What is the total number of loans?
SELECT COUNT(*) AS total_loans
FROM loans;


-- Q19. What are the different card types available?
SELECT DISTINCT card_type
FROM cards
ORDER BY card_type;


-- Q19-A. Card type distribution
SELECT card_type,
       COUNT(*) AS card_count
FROM cards
GROUP BY card_type
ORDER BY card_count DESC;


-- Q20. What is the total outstanding loan balance?
SELECT ROUND(SUM(outstanding_balance), 2) AS total_outstanding_loan_balance
FROM loans;


-- ============================================================
-- SPRINT 4.1
-- UNDERSTAND CUSTOMER PROFILE AND SEGMENTATION
-- ============================================================

-- Q4.1.1 Number of customers in each segment
SELECT segment,
       COUNT(*) AS customer_count
FROM customers
GROUP BY segment
ORDER BY customer_count DESC;


-- Q4.1.2 Average income by customer segment
SELECT segment,
       ROUND(AVG(annual_income), 2) AS average_annual_income
FROM customers
GROUP BY segment
ORDER BY average_annual_income DESC;


-- Q4.1.3 Average credit score by customer segment
SELECT segment,
       ROUND(AVG(credit_score), 2) AS average_credit_score
FROM customers
GROUP BY segment
ORDER BY average_credit_score DESC;


-- Q4.1.4 Minimum, maximum and average income by segment
SELECT segment,
       ROUND(MIN(annual_income), 2) AS min_income,
       ROUND(AVG(annual_income), 2) AS avg_income,
       ROUND(MAX(annual_income), 2) AS max_income
FROM customers
GROUP BY segment
ORDER BY avg_income DESC;


-- Q4.1.5 Active customers by segment
SELECT segment,
       COUNT(*) AS active_customer_count
FROM customers
WHERE is_active = 'Yes'
GROUP BY segment
ORDER BY active_customer_count DESC;


-- Q4.1.6 Customer count by KYC status
SELECT kyc_status,
       COUNT(*) AS customer_count
FROM customers
GROUP BY kyc_status
ORDER BY customer_count DESC;


-- Q4.1.7 Segment and KYC status comparison
SELECT segment,
       kyc_status,
       COUNT(*) AS customer_count
FROM customers
GROUP BY segment, kyc_status
ORDER BY segment, customer_count DESC;


-- Q4.1.8 Customer count by city
SELECT city,
       COUNT(*) AS customer_count
FROM customers
GROUP BY city
ORDER BY customer_count DESC;


-- Q4.1.9 Customer count by state
SELECT state,
       COUNT(*) AS customer_count
FROM customers
GROUP BY state
ORDER BY customer_count DESC;


-- Q4.1.10 Average income and credit score by state
SELECT state,
       COUNT(*) AS customer_count,
       ROUND(AVG(annual_income), 2) AS average_income,
       ROUND(AVG(credit_score), 2) AS average_credit_score
FROM customers
GROUP BY state
ORDER BY customer_count DESC;


-- Q4.1.11 Gender distribution
SELECT gender,
       COUNT(*) AS customer_count
FROM customers
GROUP BY gender
ORDER BY customer_count DESC;


-- Q4.1.12 Segment by gender
SELECT segment,
       gender,
       COUNT(*) AS customer_count
FROM customers
GROUP BY segment, gender
ORDER BY segment, customer_count DESC;


-- Q4.1.13 Customers with high credit scores
SELECT customer_id,
       first_name,
       last_name,
       segment,
       credit_score,
       annual_income
FROM customers
WHERE credit_score >= (select avg(credit_score)  from customers)
ORDER BY credit_score DESC;


-- Q4.1.14 Customers with lower credit scores
SELECT customer_id,
       first_name,
       last_name,
       segment,
       credit_score,
       annual_income
FROM customers
WHERE credit_score < (select avg(credit_score)  from customers)
ORDER BY credit_score ASC;


-- Q4.1.15 Latest transaction date used as project "today"
SELECT MAX(transaction_date) AS project_today
FROM transactions;


-- Q4.1.16 Customer tenure in years
SELECT customer_id,
       first_name,
       last_name,
       customer_since,
       ROUND(
           DATEDIFF(
               (SELECT MAX(transaction_date) FROM transactions),
               customer_since
           ) / 365.25,
           2
       ) AS tenure_years
FROM customers
ORDER BY tenure_years DESC;


-- Q4.1.17 Average customer tenure by segment
SELECT segment,
       ROUND(
           AVG(
               DATEDIFF(
                   (SELECT MAX(transaction_date) FROM transactions),
                   customer_since
               ) / 365.25
           ),
           2
       ) AS average_tenure_years
FROM customers
GROUP BY segment
ORDER BY average_tenure_years DESC;


-- Q4.1.18 Customers grouped into tenure bands
SELECT
    CASE
        WHEN DATEDIFF((SELECT MAX(transaction_date) FROM transactions), customer_since) / 365.25 < 3
            THEN 'Less than 3 years'
        WHEN DATEDIFF((SELECT MAX(transaction_date) FROM transactions), customer_since) / 365.25 < 6
            THEN '3 to 6 years'
        WHEN DATEDIFF((SELECT MAX(transaction_date) FROM transactions), customer_since) / 365.25 < 10
            THEN '6 to 10 years'
        ELSE '10+ years'
    END AS tenure_band,
    COUNT(*) AS customer_count
FROM customers
GROUP BY tenure_band
ORDER BY customer_count DESC;


-- ============================================================
-- SPRINT 4.2
-- UNDERSTAND ACCOUNT USAGE AND BRANCH ACTIVITY
-- ============================================================

-- Q4.2.1 Number of accounts by account type
SELECT account_type,
       COUNT(*) AS account_count
FROM accounts
GROUP BY account_type
ORDER BY account_count DESC;


-- Q4.2.2 Average account balance by account type
SELECT account_type,
       ROUND(AVG(current_balance), 2) AS average_balance
FROM accounts
GROUP BY account_type
ORDER BY average_balance DESC;


-- Q4.2.3 Total balance by account type
SELECT account_type,
       ROUND(SUM(current_balance), 2) AS total_balance
FROM accounts
GROUP BY account_type
ORDER BY total_balance DESC;


-- Q4.2.4 Active/closed account distribution
SELECT status,
       COUNT(*) AS account_count
FROM accounts
GROUP BY status
ORDER BY account_count DESC;


-- Q4.2.5 Branch-wise account count
SELECT b.branch_id,
       b.branch_name,
       b.city,
       b.state,
       COUNT(a.account_id) AS account_count
FROM branches b
LEFT JOIN accounts a
    ON b.branch_id = a.branch_id
GROUP BY b.branch_id, b.branch_name, b.city, b.state
ORDER BY account_count DESC;


-- Q4.2.6 Average interest rate by account type
SELECT account_type,
       ROUND(AVG(interest_rate), 2) AS average_interest_rate
FROM accounts
GROUP BY account_type
ORDER BY average_interest_rate DESC;


-- Q4.2.7 Branch-wise total account balance
SELECT b.branch_id,
       b.branch_name,
       b.city,
       b.state,
       ROUND(SUM(a.current_balance), 2) AS total_account_balance
FROM branches b
JOIN accounts a
    ON b.branch_id = a.branch_id
GROUP BY b.branch_id, b.branch_name, b.city, b.state
ORDER BY total_account_balance DESC;


-- Q4.2.8 Branch-wise average account balance
SELECT b.branch_id,
       b.branch_name,
       ROUND(AVG(a.current_balance), 2) AS average_account_balance
FROM branches b
JOIN accounts a
    ON b.branch_id = a.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY average_account_balance DESC;


-- Q4.2.9 Customers with more than one account
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       COUNT(a.account_id) AS account_count
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(a.account_id) > 1
ORDER BY account_count DESC;


-- Q4.2.10 Number of customers with multiple accounts
SELECT COUNT(*) AS customers_with_multiple_accounts
FROM (
    SELECT customer_id
    FROM accounts
    GROUP BY customer_id
    HAVING COUNT(*) > 1
) x;


-- Q4.2.11 Account count per customer
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       COUNT(a.account_id) AS account_count
FROM customers c
LEFT JOIN accounts a
    ON c.customer_id = a.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY account_count DESC;


-- Q4.2.12 Account activity: transaction count per account
SELECT a.account_id,
       a.customer_id,
       a.account_type,
       COUNT(t.transaction_id) AS transaction_count
FROM accounts a
LEFT JOIN transactions t
    ON a.account_id = t.account_id
GROUP BY a.account_id, a.customer_id, a.account_type
ORDER BY transaction_count DESC;


-- Q4.2.13 Account activity by account type
SELECT a.account_type,
       COUNT(t.transaction_id) AS transaction_count,
       ROUND(SUM(t.amount), 2) AS total_transaction_amount
FROM accounts a
JOIN transactions t
    ON a.account_id = t.account_id
GROUP BY a.account_type
ORDER BY transaction_count DESC;


-- Q4.2.14 Account status and average balance
SELECT status,
       COUNT(*) AS account_count,
       ROUND(AVG(current_balance), 2) AS average_balance,
       ROUND(SUM(current_balance), 2) AS total_balance
FROM accounts
GROUP BY status
ORDER BY account_count DESC;


-- Q4.2.15 Branch-wise account type distribution
SELECT b.branch_name,
       a.account_type,
       COUNT(*) AS account_count
FROM branches b
JOIN accounts a
    ON b.branch_id = a.branch_id
GROUP BY b.branch_name, a.account_type
ORDER BY b.branch_name, account_count DESC;


-- ============================================================
-- SPRINT 4.3
-- ANALYZE TRANSACTION PATTERNS
-- ============================================================

-- Q4.3.1 Transaction count by transaction type
SELECT transaction_type,
       COUNT(*) AS transaction_count
FROM transactions
GROUP BY transaction_type
ORDER BY transaction_count DESC;


-- Q4.3.2 Transaction count by channel
SELECT channel,
       COUNT(*) AS transaction_count
FROM transactions
GROUP BY channel
ORDER BY transaction_count DESC;


-- Q4.3.3 Total transaction amount by transaction type
SELECT transaction_type,
       ROUND(SUM(amount), 2) AS total_amount
FROM transactions
GROUP BY transaction_type
ORDER BY total_amount DESC;


-- Q4.3.4 Average transaction amount by transaction type
SELECT transaction_type,
       ROUND(AVG(amount), 2) AS average_amount
FROM transactions
GROUP BY transaction_type
ORDER BY average_amount DESC;


-- Q4.3.5 Total transaction amount by channel
SELECT channel,
       ROUND(SUM(amount), 2) AS total_amount
FROM transactions
GROUP BY channel
ORDER BY total_amount DESC;


-- Q4.3.6 Average transaction amount by channel
SELECT channel,
       ROUND(AVG(amount), 2) AS average_transaction_amount
FROM transactions
GROUP BY channel
ORDER BY average_transaction_amount DESC;


-- Q4.3.7 Transaction status distribution
SELECT status,
       COUNT(*) AS transaction_count
FROM transactions
GROUP BY status
ORDER BY transaction_count DESC;


-- Q4.3.8 Completed transaction percentage
SELECT ROUND(
           100.0 * SUM(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END)
           / COUNT(*),
           2
       ) AS completed_transaction_percentage
FROM transactions;


-- Q4.3.9 Transaction type by channel
SELECT transaction_type,
       channel,
       COUNT(*) AS transaction_count,
       ROUND(SUM(amount), 2) AS total_amount
FROM transactions
GROUP BY transaction_type, channel
ORDER BY transaction_type, transaction_count DESC;


-- Q4.3.10 Common transaction descriptions
SELECT description,
       COUNT(*) AS transaction_count
FROM transactions
GROUP BY description
ORDER BY transaction_count DESC;


-- Q4.3.11 Monthly transaction activity
SELECT DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
       COUNT(*) AS transaction_count,
       ROUND(SUM(amount), 2) AS total_amount
FROM transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY transaction_month;


-- Q4.3.12 Daily transaction activity
SELECT transaction_date,
       COUNT(*) AS transaction_count,
       ROUND(SUM(amount), 2) AS total_amount
FROM transactions
GROUP BY transaction_date
ORDER BY transaction_date;


-- Q4.3.13 Transaction activity by year
SELECT YEAR(transaction_date) AS transaction_year,
       COUNT(*) AS transaction_count,
       ROUND(SUM(amount), 2) AS total_amount
FROM transactions
GROUP BY YEAR(transaction_date)
ORDER BY transaction_year;


-- Q4.3.14 Transactions by account type
SELECT a.account_type,
       COUNT(t.transaction_id) AS transaction_count,
       ROUND(SUM(t.amount), 2) AS total_transaction_amount
FROM accounts a
JOIN transactions t
    ON a.account_id = t.account_id
GROUP BY a.account_type
ORDER BY transaction_count DESC;


-- Q4.3.15 Transactions by customer segment
SELECT c.segment,
       COUNT(t.transaction_id) AS transaction_count,
       ROUND(SUM(t.amount), 2) AS total_transaction_amount,
       ROUND(AVG(t.amount), 2) AS average_transaction_amount
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.account_id
GROUP BY c.segment
ORDER BY transaction_count DESC;


-- Q4.3.16 Highest-activity accounts
SELECT a.account_id,
       a.customer_id,
       COUNT(t.transaction_id) AS transaction_count,
       ROUND(SUM(t.amount), 2) AS total_transaction_amount
FROM accounts a
JOIN transactions t
    ON a.account_id = t.account_id
GROUP BY a.account_id, a.customer_id
ORDER BY transaction_count DESC
LIMIT 20;


-- Q4.3.17 Largest individual transactions
SELECT transaction_id,
       account_id,
       transaction_date,
       transaction_type,
       channel,
       amount,
       status
FROM transactions
ORDER BY amount DESC
LIMIT 20;


-- Q4.3.18 Completed transactions by channel
SELECT channel,
       COUNT(*) AS completed_count,
       ROUND(SUM(amount), 2) AS completed_amount
FROM transactions
WHERE status = 'Completed'
GROUP BY channel
ORDER BY completed_amount DESC;


-- Q4.3.19 Transaction amount statistics
SELECT COUNT(*) AS transaction_count,
       ROUND(MIN(amount), 2) AS minimum_amount,
       ROUND(AVG(amount), 2) AS average_amount,
       ROUND(MAX(amount), 2) AS maximum_amount,
       ROUND(SUM(amount), 2) AS total_amount
FROM transactions;


-- Q4.3.20 Transaction activity by customer
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       COUNT(t.transaction_id) AS transaction_count,
       ROUND(SUM(t.amount), 2) AS total_transaction_amount
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.account_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY transaction_count DESC;


-- Q4.3.21 Compare account balance with latest recorded transaction balance
SELECT a.account_id,
       a.current_balance,
       t.transaction_date,
       t.balance_after AS transaction_balance_after
FROM accounts a
JOIN (
    SELECT account_id,
           MAX(transaction_date) AS latest_transaction_date
    FROM transactions
    GROUP BY account_id
) x
    ON a.account_id = x.account_id
JOIN transactions t
    ON t.account_id = x.account_id
   AND t.transaction_date = x.latest_transaction_date
ORDER BY a.account_id;


-- ============================================================
-- SPRINT 4.4
-- EVALUATE LOAN PERFORMANCE AND REPAYMENT BEHAVIOUR
-- ============================================================

-- Q4.4.1 Loan count by loan type
SELECT loan_type,
       COUNT(*) AS loan_count
FROM loans
GROUP BY loan_type
ORDER BY loan_count DESC;


-- Q4.4.2 Average principal amount by loan type
SELECT loan_type,
       ROUND(AVG(principal_amount), 2) AS average_principal_amount
FROM loans
GROUP BY loan_type
ORDER BY average_principal_amount DESC;


-- Q4.4.3 Total principal amount by loan type
SELECT loan_type,
       ROUND(SUM(principal_amount), 2) AS total_principal_amount
FROM loans
GROUP BY loan_type
ORDER BY total_principal_amount DESC;


-- Q4.4.4 Outstanding balance by loan type
SELECT loan_type,
       ROUND(SUM(outstanding_balance), 2) AS total_outstanding_balance
FROM loans
GROUP BY loan_type
ORDER BY total_outstanding_balance DESC;


-- Q4.4.5 Loan status distribution
SELECT loan_status,
       COUNT(*) AS loan_count
FROM loans
GROUP BY loan_status
ORDER BY loan_count DESC;


-- Q4.4.6 Loan type by loan status
SELECT loan_type,
       loan_status,
       COUNT(*) AS loan_count,
       ROUND(SUM(outstanding_balance), 2) AS outstanding_balance
FROM loans
GROUP BY loan_type, loan_status
ORDER BY loan_type, loan_count DESC;


-- Q4.4.7 Loan purpose distribution
SELECT purpose,
       COUNT(*) AS loan_count,
       ROUND(SUM(principal_amount), 2) AS total_principal_amount
FROM loans
GROUP BY purpose
ORDER BY loan_count DESC;


-- Q4.4.8 Loans with repayment delays
SELECT loan_id,
       payment_id,
       payment_date,
       scheduled_amount,
       paid_amount,
       days_late,
       penalty,
       status
FROM loan_payments
WHERE days_late > 0
ORDER BY days_late DESC;


-- Q4.4.9 Average payment delay by loan type
SELECT l.loan_type,
       COUNT(lp.payment_id) AS payment_count,
       ROUND(AVG(lp.days_late), 2) AS average_days_late
FROM loans l
JOIN loan_payments lp
    ON l.loan_id = lp.loan_id
GROUP BY l.loan_type
ORDER BY average_days_late DESC;


-- Q4.4.10 Late payment count by loan type
SELECT l.loan_type,
       COUNT(*) AS late_payment_count
FROM loans l
JOIN loan_payments lp
    ON l.loan_id = lp.loan_id
WHERE lp.days_late > 0
GROUP BY l.loan_type
ORDER BY late_payment_count DESC;


-- Q4.4.11 Payment method distribution
SELECT payment_method,
       COUNT(*) AS payment_count
FROM loan_payments
GROUP BY payment_method
ORDER BY payment_count DESC;


-- Q4.4.12 Payment status distribution
SELECT status,
       COUNT(*) AS payment_count
FROM loan_payments
GROUP BY status
ORDER BY payment_count DESC;


-- Q4.4.13 Total penalties by loan type
SELECT l.loan_type,
       ROUND(SUM(lp.penalty), 2) AS total_penalty
FROM loans l
JOIN loan_payments lp
    ON l.loan_id = lp.loan_id
GROUP BY l.loan_type
ORDER BY total_penalty DESC;


-- Q4.4.14 Average penalty per loan type
SELECT l.loan_type,
       ROUND(AVG(lp.penalty), 2) AS average_penalty
FROM loans l
JOIN loan_payments lp
    ON l.loan_id = lp.loan_id
GROUP BY l.loan_type
ORDER BY average_penalty DESC;


-- Q4.4.15 Scheduled vs paid amount
SELECT ROUND(SUM(scheduled_amount), 2) AS total_scheduled,
       ROUND(SUM(paid_amount), 2) AS total_paid,
       ROUND(SUM(scheduled_amount - paid_amount), 2) AS payment_gap
FROM loan_payments;


-- Q4.4.16 Scheduled vs paid amount by payment status
SELECT status,
       ROUND(SUM(scheduled_amount), 2) AS scheduled_amount,
       ROUND(SUM(paid_amount), 2) AS paid_amount,
       ROUND(SUM(scheduled_amount - paid_amount), 2) AS payment_gap
FROM loan_payments
GROUP BY status
ORDER BY payment_gap DESC;


-- Q4.4.17 Payment behaviour by loan type
SELECT l.loan_type,
       COUNT(lp.payment_id) AS payment_count,
       ROUND(AVG(lp.scheduled_amount), 2) AS avg_scheduled_amount,
       ROUND(AVG(lp.paid_amount), 2) AS avg_paid_amount,
       ROUND(AVG(lp.days_late), 2) AS avg_days_late,
       ROUND(SUM(lp.penalty), 2) AS total_penalty
FROM loans l
JOIN loan_payments lp
    ON l.loan_id = lp.loan_id
GROUP BY l.loan_type
ORDER BY avg_days_late DESC;


-- Q4.4.18 Branch-wise loan performance
SELECT b.branch_id,
       b.branch_name,
       COUNT(l.loan_id) AS loan_count,
       ROUND(SUM(l.principal_amount), 2) AS total_principal,
       ROUND(SUM(l.outstanding_balance), 2) AS total_outstanding
FROM branches b
JOIN loans l
    ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY total_outstanding DESC;


-- Q4.4.19 Branch-wise repayment behaviour
SELECT b.branch_id,
       b.branch_name,
       COUNT(lp.payment_id) AS payment_count,
       ROUND(AVG(lp.days_late), 2) AS avg_days_late,
       SUM(CASE WHEN lp.days_late > 0 THEN 1 ELSE 0 END) AS late_payment_count,
       ROUND(SUM(lp.penalty), 2) AS total_penalty
FROM branches b
JOIN loans l
    ON b.branch_id = l.branch_id
JOIN loan_payments lp
    ON l.loan_id = lp.loan_id
GROUP BY b.branch_id, b.branch_name
ORDER BY avg_days_late DESC;


-- Q4.4.20 Loans with highest outstanding balance
SELECT loan_id,
       customer_id,
       branch_id,
       loan_type,
       principal_amount,
       outstanding_balance,
       loan_status
FROM loans
ORDER BY outstanding_balance DESC
LIMIT 20;


-- Q4.4.21 Defaulted loans
SELECT loan_id,
       customer_id,
       branch_id,
       loan_type,
       principal_amount,
       outstanding_balance,
       loan_status,
       purpose
FROM loans
WHERE loan_status = 'Defaulted'
ORDER BY outstanding_balance DESC;


-- Q4.4.22 Loan repayment completion ratio
SELECT
    ROUND(
        100.0 * SUM(
            CASE
                WHEN status = 'Paid' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS paid_payment_percentage
FROM loan_payments;


-- Q4.4.23 Loans with any late payment
SELECT l.loan_id,
       l.customer_id,
       l.loan_type,
       COUNT(lp.payment_id) AS payment_count,
       SUM(CASE WHEN lp.days_late > 0 THEN 1 ELSE 0 END) AS late_payment_count,
       MAX(lp.days_late) AS maximum_days_late
FROM loans l
JOIN loan_payments lp
    ON l.loan_id = lp.loan_id
GROUP BY l.loan_id, l.customer_id, l.loan_type
HAVING late_payment_count > 0
ORDER BY maximum_days_late DESC;


-- ============================================================
-- SPRINT 4.5
-- UNDERSTAND CARD USAGE AND PRODUCT ENGAGEMENT
-- ============================================================

-- Q4.5.1 Number of cards by card type
SELECT card_type,
       COUNT(*) AS card_count
FROM cards
GROUP BY card_type
ORDER BY card_count DESC;


-- Q4.5.2 Active/inactive cards
SELECT is_active,
       COUNT(*) AS card_count
FROM cards
GROUP BY is_active
ORDER BY card_count DESC;


-- Q4.5.3 Average credit limit by card type
SELECT card_type,
       ROUND(AVG(credit_limit), 2) AS average_credit_limit
FROM cards
GROUP BY card_type
ORDER BY average_credit_limit DESC;


-- Q4.5.4 Total credit limit by card type
SELECT card_type,
       ROUND(SUM(credit_limit), 2) AS total_credit_limit
FROM cards
GROUP BY card_type
ORDER BY total_credit_limit DESC;


-- Q4.5.5 Total outstanding card balance by card type
SELECT card_type,
       ROUND(SUM(outstanding_balance), 2) AS total_outstanding_balance
FROM cards
GROUP BY card_type
ORDER BY total_outstanding_balance DESC;


-- Q4.5.6 Average outstanding balance by card type
SELECT card_type,
       ROUND(AVG(outstanding_balance), 2) AS average_outstanding_balance
FROM cards
GROUP BY card_type
ORDER BY average_outstanding_balance DESC;


-- Q4.5.7 Card network distribution
SELECT network,
       COUNT(*) AS card_count
FROM cards
GROUP BY network
ORDER BY card_count DESC;


-- Q4.5.8 Average reward points by card type
SELECT card_type,
       ROUND(AVG(reward_points), 2) AS average_reward_points
FROM cards
GROUP BY card_type
ORDER BY average_reward_points DESC;


-- Q4.5.9 Total reward points by card type
SELECT card_type,
       SUM(reward_points) AS total_reward_points
FROM cards
GROUP BY card_type
ORDER BY total_reward_points DESC;


-- Q4.5.10 Card usage by account type
SELECT a.account_type,
       COUNT(c.card_id) AS card_count,
       ROUND(AVG(c.outstanding_balance), 2) AS avg_outstanding_balance
FROM accounts a
JOIN cards c
    ON a.account_id = c.account_id
GROUP BY a.account_type
ORDER BY card_count DESC;


-- Q4.5.11 Cards by network and card type
SELECT network,
       card_type,
       COUNT(*) AS card_count
FROM cards
GROUP BY network, card_type
ORDER BY network, card_count DESC;


-- Q4.5.12 Cards linked to customers
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       COUNT(ca.card_id) AS card_count
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN cards ca
    ON a.account_id = ca.account_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY card_count DESC;


-- Q4.5.13 Customers with more than one card
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       COUNT(ca.card_id) AS card_count
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN cards ca
    ON a.account_id = ca.account_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(ca.card_id) > 1
ORDER BY card_count DESC;


-- Q4.5.14 Customers with accounts and loans
SELECT COUNT(DISTINCT a.customer_id) AS customers_with_accounts_and_loans
FROM accounts a
JOIN loans l
    ON a.customer_id = l.customer_id;


-- Q4.5.15 Customers with accounts, cards and loans
SELECT COUNT(*) AS customers_with_all_three_products
FROM (
    SELECT a.customer_id
    FROM accounts a
    JOIN cards ca
        ON a.account_id = ca.account_id
    JOIN loans l
        ON a.customer_id = l.customer_id
    GROUP BY a.customer_id
) x;


-- Q4.5.16 Customers using at least two major products
SELECT COUNT(*) AS customers_using_multiple_products
FROM (
    SELECT customer_id,
           COUNT(DISTINCT product_type) AS product_count
    FROM (
        SELECT customer_id, 'Account' AS product_type
        FROM accounts

        UNION

        SELECT a.customer_id, 'Card' AS product_type
        FROM accounts a
        JOIN cards ca
            ON a.account_id = ca.account_id

        UNION

        SELECT customer_id, 'Loan' AS product_type
        FROM loans
    ) p
    GROUP BY customer_id
    HAVING COUNT(DISTINCT product_type) >= 2
) x;


-- Q4.5.17 Product count per customer
SELECT customer_id,
       COUNT(DISTINCT product_type) AS product_count
FROM (
    SELECT customer_id, 'Account' AS product_type
    FROM accounts

    UNION

    SELECT a.customer_id, 'Card' AS product_type
    FROM accounts a
    JOIN cards ca
        ON a.account_id = ca.account_id

    UNION

    SELECT customer_id, 'Loan' AS product_type
    FROM loans
) p
GROUP BY customer_id
ORDER BY product_count DESC, customer_id;


-- Q4.5.18 Product engagement categories
SELECT
    product_count,
    COUNT(*) AS customer_count
FROM (
    SELECT customer_id,
           COUNT(DISTINCT product_type) AS product_count
    FROM (
        SELECT customer_id, 'Account' AS product_type
        FROM accounts

        UNION

        SELECT a.customer_id, 'Card' AS product_type
        FROM accounts a
        JOIN cards ca
            ON a.account_id = ca.account_id

        UNION

        SELECT customer_id, 'Loan' AS product_type
        FROM loans
    ) p
    GROUP BY customer_id
) x
GROUP BY product_count
ORDER BY product_count;


-- Q4.5.19 Card expiry analysis using project "today"
SELECT card_id,
       account_id,
       card_type,
       expiry_date,
       is_active,
       CASE
           WHEN expiry_date < (SELECT MAX(transaction_date) FROM transactions)
               THEN 'Expired'
           WHEN expiry_date <= DATE_ADD(
                    (SELECT MAX(transaction_date) FROM transactions),
                    INTERVAL 90 DAY
                )
               THEN 'Expires within 90 days'
           ELSE 'Valid for more than 90 days'
       END AS expiry_category
FROM cards
ORDER BY expiry_date;


-- Q4.5.20 Cards expiring within 90 days of project "today"
SELECT card_id,
       account_id,
       card_type,
       expiry_date,
       is_active
FROM cards
WHERE expiry_date >= (SELECT MAX(transaction_date) FROM transactions)
  AND expiry_date <= DATE_ADD(
        (SELECT MAX(transaction_date) FROM transactions),
        INTERVAL 90 DAY
      )
ORDER BY expiry_date;


-- ============================================================
-- CROSS-PRODUCT ANALYSIS
-- ============================================================

-- Q5.1 Customer banking product summary
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.segment,
    COUNT(DISTINCT a.account_id) AS account_count,
    COUNT(DISTINCT ca.card_id) AS card_count,
    COUNT(DISTINCT l.loan_id) AS loan_count
FROM customers c
LEFT JOIN accounts a
    ON c.customer_id = a.customer_id
LEFT JOIN cards ca
    ON a.account_id = ca.account_id
LEFT JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.segment
ORDER BY account_count DESC, card_count DESC, loan_count DESC;


-- Q5.2 Customer transaction activity with product holdings
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.segment,
    COUNT(DISTINCT a.account_id) AS account_count,
    COUNT(DISTINCT ca.card_id) AS card_count,
    COUNT(DISTINCT l.loan_id) AS loan_count,
    COUNT(DISTINCT t.transaction_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_transaction_amount
FROM customers c
LEFT JOIN accounts a
    ON c.customer_id = a.customer_id
LEFT JOIN cards ca
    ON a.account_id = ca.account_id
LEFT JOIN loans l
    ON c.customer_id = l.customer_id
LEFT JOIN transactions t
    ON a.account_id = t.account_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.segment
ORDER BY total_transaction_amount DESC;


-- Q5.3 Customer-level loan and card relationship
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT l.loan_id) AS loan_count,
    ROUND(SUM(DISTINCT l.outstanding_balance), 2) AS outstanding_loan_balance,
    COUNT(DISTINCT ca.card_id) AS card_count,
    ROUND(SUM(DISTINCT ca.outstanding_balance), 2) AS card_outstanding_balance
FROM customers c
LEFT JOIN loans l
    ON c.customer_id = l.customer_id
LEFT JOIN accounts a
    ON c.customer_id = a.customer_id
LEFT JOIN cards ca
    ON a.account_id = ca.account_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY outstanding_loan_balance DESC;


-- Q5.4 Customer segment vs product engagement
SELECT
    c.segment,
    COUNT(DISTINCT c.customer_id) AS customers,
    COUNT(DISTINCT a.account_id) AS accounts,
    COUNT(DISTINCT ca.card_id) AS cards,
    COUNT(DISTINCT l.loan_id) AS loans
FROM customers c
LEFT JOIN accounts a
    ON c.customer_id = a.customer_id
LEFT JOIN cards ca
    ON a.account_id = ca.account_id
LEFT JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY c.segment
ORDER BY customers DESC;


-- ============================================================
-- DATA QUALITY / VALIDATION QUERIES
-- ============================================================

-- DQ1. Duplicate customer IDs
SELECT customer_id,
       COUNT(*) AS duplicate_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;


-- DQ2. Duplicate account IDs
SELECT account_id,
       COUNT(*) AS duplicate_count
FROM accounts
GROUP BY account_id
HAVING COUNT(*) > 1;


-- DQ3. Duplicate transaction IDs
SELECT transaction_id,
       COUNT(*) AS duplicate_count
FROM transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;


-- DQ4. Accounts whose customer does not exist
SELECT a.*
FROM accounts a
LEFT JOIN customers c
    ON a.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- DQ5. Accounts whose branch does not exist
SELECT a.*
FROM accounts a
LEFT JOIN branches b
    ON a.branch_id = b.branch_id
WHERE b.branch_id IS NULL;


-- DQ6. Loans whose customer does not exist
SELECT l.*
FROM loans l
LEFT JOIN customers c
    ON l.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- DQ7. Loans whose branch does not exist
SELECT l.*
FROM loans l
LEFT JOIN branches b
    ON l.branch_id = b.branch_id
WHERE b.branch_id IS NULL;


-- DQ8. Loan payments whose loan does not exist
SELECT lp.*
FROM loan_payments lp
LEFT JOIN loans l
    ON lp.loan_id = l.loan_id
WHERE l.loan_id IS NULL;


-- DQ9. Cards whose account does not exist
SELECT ca.*
FROM cards ca
LEFT JOIN accounts a
    ON ca.account_id = a.account_id
WHERE a.account_id IS NULL;


-- DQ10. Transactions whose account does not exist
SELECT t.*
FROM transactions t
LEFT JOIN accounts a
    ON t.account_id = a.account_id
WHERE a.account_id IS NULL;


-- DQ11. Null checks for important customer fields
SELECT
    SUM(customer_id IS NULL) AS null_customer_id,
    SUM(first_name IS NULL) AS null_first_name,
    SUM(last_name IS NULL) AS null_last_name,
    SUM(customer_since IS NULL) AS null_customer_since
FROM customers;


-- DQ12. Negative account balances
SELECT *
FROM accounts
WHERE current_balance < 0;


-- DQ13. Negative transaction amounts
SELECT *
FROM transactions
WHERE amount < 0;


-- DQ14. Negative loan outstanding balances
SELECT *
FROM loans
WHERE outstanding_balance < 0;


-- DQ15. Cards with outstanding balance greater than credit limit
SELECT card_id,
       account_id,
       credit_limit,
       outstanding_balance
FROM cards
WHERE card_type = 'credit' and outstanding_balance > credit_limit;

select * from cards;
-- ============================================================
-- USEFUL FINAL SUMMARY QUERIES
-- ============================================================

-- Overall banking dataset summary
SELECT
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT COUNT(*) FROM accounts) AS total_accounts,
    (SELECT COUNT(*) FROM branches) AS total_branches,
    (SELECT COUNT(*) FROM loans) AS total_loans,
    (SELECT COUNT(*) FROM loan_payments) AS total_loan_payments,
    (SELECT COUNT(*) FROM cards) AS total_cards,
    (SELECT COUNT(*) FROM transactions) AS total_transactions;


-- Financial summary
SELECT
    ROUND((SELECT SUM(current_balance) FROM accounts), 2) AS total_account_balance,
    ROUND((SELECT SUM(outstanding_balance) FROM loans), 2) AS total_loan_outstanding,
    ROUND((SELECT SUM(outstanding_balance) FROM cards), 2) AS total_card_outstanding,
    ROUND((SELECT SUM(amount)
           FROM transactions
           WHERE status = 'Completed'), 2) AS completed_transaction_value;


-- Customer activity summary
SELECT
    COUNT(*) AS total_customers,
    SUM(is_active = 'Yes') AS active_customers,
    SUM(is_active <> 'Yes') AS inactive_customers,
    ROUND(AVG(annual_income), 2) AS average_annual_income,
    ROUND(AVG(credit_score), 2) AS average_credit_score
FROM customers;


-- Account summary
SELECT
    COUNT(*) AS total_accounts,
    SUM(status = 'Active') AS active_accounts,
    SUM(status <> 'Active') AS non_active_accounts,
    ROUND(AVG(current_balance), 2) AS average_account_balance,
    ROUND(SUM(current_balance), 2) AS total_account_balance
FROM accounts;


-- Transaction summary
SELECT
    COUNT(*) AS total_transactions,
    SUM(status = 'Completed') AS completed_transactions,
    ROUND(SUM(CASE WHEN status = 'Completed' THEN amount ELSE 0 END), 2)
        AS completed_transaction_amount,
    ROUND(AVG(amount), 2) AS average_transaction_amount
FROM transactions;


-- Loan summary
SELECT
    COUNT(*) AS total_loans,
    ROUND(SUM(principal_amount), 2) AS total_principal,
    ROUND(SUM(outstanding_balance), 2) AS total_outstanding_balance,
    ROUND(AVG(outstanding_balance), 2) AS average_outstanding_balance
FROM loans;


-- Card summary
SELECT
    COUNT(*) AS total_cards,
    SUM(is_active = 'Yes') AS active_cards,
    SUM(is_active <> 'Yes') AS inactive_cards,
    ROUND(SUM(credit_limit), 2) AS total_credit_limit,
    ROUND(SUM(outstanding_balance), 2) AS total_card_outstanding
FROM cards;


-- ============================================================
-- END OF PROJECT SQL FILE
-- ============================================================
