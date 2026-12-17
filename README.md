# Retail-Banking-Transaction-Analysis
Retail Banking Transaction Analysis using MySQL.
# 1. Project introduction
The Retail Banking Transaction Analysis project focuses on analysing banking data to understand customer behaviour, account activity, transaction patterns, loan repayment performance, and card usage.

The objective was to use SQL to convert raw banking data into meaningful information that could help bank management understand customer relationships, monitor financial activity, identify repayment issues, and evaluate banking product engagement.

I worked on this project from a Data Analyst perspective, starting with understanding the business requirements and database structure, creating relational tables, importing data, and writing SQL queries to answer business questions.
# 2. Datasets used
The project uses seven related CSV datasets containing information about customers, accounts, branches, loans, payments, cards, and transactions.

The dataset overview below is taken from the project documentation.
Dataset	   Records	   Columns	Information
Customers	 500,13	     Customer details, demographics, income, credit score, segment and KYC status
Accounts	 700,10	     Account types, balances, interest rates and account status
Branches	 40,7	       Branch names, locations, regions and employee counts
Loans	     300,13	         Loan types, principal amounts, interest rates and outstanding balances
Loan Payments	2,000	11 Scheduled payments, paid amounts, penalties and payment delays
Cards	     600	10	         Card types, credit limits, outstanding balances and reward points
Transactions	5,000	10 Transaction dates, amounts, types, channels and statuses

Important: These are the row counts specified in the project documentation. The project instructions refer to provided CSV files; the documentation does not identify a separate public dataset provider or Kaggle source.
# 3. What analysis did I perform?
Your SQL script covers five major business analysis areas, along with exploratory analysis, cross-product analysis and data-quality checks.
## A. Customer profile and segmentation
Objective: Understand the bank's customer base and identify differences between customer groups.

Analysis performed:
- Customer distribution across different segments.
- Average annual income by customer segment.
- Average credit score by customer segment.
- Customer distribution by gender, city and state.
- Active and inactive customer analysis.
- KYC status analysis.
- Identification of customers with above-average and below-average credit scores.
- Customer relationship duration and tenure grouping.
Business value: Helps the bank understand its customer base, identify valuable customer segments and improve customer-targeted banking services.
## B. Account usage and branch activity
Objective: Understand how customers use their bank accounts and compare account performance across branches.

Analysis performed:
- Number of accounts by account type.
- Average and total account balance by account type.
- Active versus closed account analysis.
- Branch-wise account distribution.
- Branch-wise total and average account balances.
- Identification of customers holding multiple accounts.
- Transaction activity across different account types.
- Average interest rates by account type.
Business value: Helps management compare branch performance, understand account preferences and identify highly active customer accounts.
##  C. Transaction pattern analysis
Objective: Understand how money moves through the banking system and how customers use different transaction channels.

Analysis performed:
- Transaction count by transaction type.
- Transaction count by channel.
- Total and average transaction amounts.
- Completed, pending and failed transaction status distribution.
- Percentage of completed transactions.
- Transaction type versus channel analysis.
- Monthly, daily and yearly transaction trends.
- Transactions by account type and customer segment.
- Identification of the top 20 highest-activity accounts.
- Identification of the 20 largest individual transactions.
- Comparison of account balances with the latest recorded transaction balances.
Business value: Helps the bank understand customer transaction behaviour, popular transaction channels and financial activity trends.
## D. Loan performance and repayment behaviour
Objective: Evaluate loan performance and understand whether customers are repaying loans on time.

Analysis performed:
- Loan distribution by loan type.
- Average and total principal amount by loan type.
- Outstanding loan balance by loan type.
- Loan status and loan purpose analysis.
- Identification of delayed loan payments.
- Average payment delay by loan type.
- Late payment count by loan type.
- Total penalties and average penalties.
- Scheduled payment versus actual paid amount comparison.
- Branch-wise loan performance.
- Branch-wise repayment behaviour.
- Identification of loans with the highest outstanding balances.
- Identification of defaulted loans.
- Loan repayment completion percentage.
Business value: Helps the bank identify repayment delays, monitor outstanding loans, understand penalties and evaluate potential credit risks.
## E. Card usage and product engagement
Objective: Understand customer usage of card products and their relationship with other banking products.

Analysis performed:
- Card distribution by card type.
- Active versus inactive card analysis.
- Average and total credit limits.
- Outstanding card balance analysis.
- Card network distribution.
- Average and total reward points.
- Card usage across account types.
- Identification of customers holding multiple cards.
- Identification of customers using accounts, cards and loans together.
- Customer product engagement categories.
- Card expiry analysis using the latest transaction date as the project's reference date.
Business value: Helps the bank understand card usage, customer engagement and opportunities to improve cross-selling of banking products.
# 4. Additional analysis performed
Apart from the five main objectives, your SQL project also includes:

Cross-product analysis
- Customer-level summary of accounts, cards and loans.
- Customer transaction activity alongside banking product holdings.
- Customer-level relationship between loan and card balances.
- Product engagement comparison across customer segments.
Data-quality validation
- Duplicate ID checks.
- Missing customer information checks.
- Invalid customer, account and branch relationships.
- Invalid loan, payment and transaction relationships.
- Negative account balances.
- Negative transaction amounts.
- Negative loan outstanding balances.
- Card outstanding balances exceeding credit limits.
These checks help identify potential data inconsistencies before relying on the analysis.
# 5. SQL concepts and functions used
Your project demonstrates practical use of the following SQL concepts:
SQL concept	How it was used
CREATE DATABASE / CREATE TABLE	Database creation and table design
PRIMARY KEY / FOREIGN KEY	Establishing relational integrity
SELECT / WHERE	Retrieving and filtering records
GROUP BY / ORDER BY	Summarising and ranking data
COUNT / SUM / AVG	Aggregation and calculations
INNER JOIN / LEFT JOIN	Combining related banking tables
HAVING	Filtering aggregated results
Subqueries	Comparing values with overall averages
CASE WHEN	Categorisation and conditional analysis
UNION	Combining product information
DATE_FORMAT / YEAR	Time-based transaction analysis
DATEDIFF / DATE_ADD	Customer tenure and card expiry analysis
LIMIT	Identifying top records
DISTINCT	Removing duplicate values from query results
# 6. Key business questions answered
Examples of the questions your project investigates:
1. Which customer segments have higher average income?
2. Which branches manage the highest account balances?
3. Which transaction channels are used most frequently?
4. What percentage of transactions are completed?
5. Which loan types have higher repayment delays?
6. Which branches have higher outstanding loan balances?
7. Which customers hold multiple banking products?
8. Which cards are approaching their expiry date?
9. Which customers have above-average credit scores?
10. Are there inconsistencies in the banking database?
