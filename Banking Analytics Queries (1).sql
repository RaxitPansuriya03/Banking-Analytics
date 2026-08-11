USE banking_analytics;
SELECT COUNT(*) AS Bank_Loan_Rows
FROM bank_loan;

SELECT COUNT(*) AS Debit_Credit_Rows
FROM debit_credit;

#Bank loan Kpis

#Total Loan Amount Funded
SELECT CONCAT(ROUND(SUM(Funded_Amount) / 1000000, 2)," M") Total_Loan_Amount_Funded FROM bank_loan;

#Total Loans
SELECT COUNT(*) AS Total_Loans FROM bank_loan;

#Total Collection
SELECT concat(ROUND(SUM(Total_Pymnt)/1000000,2)," M") AS Total_Collection FROM bank_loan;

#Total Interest
SELECT concat(round(SUM(Total_Rrec_int)/1000000,2)," M") AS Total_Interest FROM bank_loan;

#Branch-Wise Performance — Interest, Fees & Total Revenue
SELECT Branch_Name, ROUND(SUM(Total_Rrec_int), 2) AS Total_Interest, ROUND(SUM(Total_Fees), 2) AS Total_Fees,
ROUND(SUM(Total_Rrec_int + Total_Fees), 2) AS Total_Revenue FROM bank_loan GROUP BY Branch_Name ORDER BY Total_Revenue DESC;

#State-Wise Loan
select State_Name, round(sum(Loan_Amount),2)total_loan from bank_loan group by state_name order by total_loan desc;

#Religion-Wise Loan
select religion, round(sum(Loan_Amount),2)total_loan from bank_loan group by religion order by total_loan desc;

#Product Group-Wise Loan
select Product_Code, round(sum(Loan_Amount),2)total_loan from bank_loan group by Product_Code order by total_loan desc;

#Disbursement Trend
select Disbursement_Year, round(sum(Funded_Amount),2)total_loan_funded from bank_loan group by Disbursement_Year order by Disbursement_Year;

#Grade-Wise Loan
select grade, round(sum(Loan_Amount),2)total_loan from bank_loan group by grade order by grade;

#Count of Default Loan
select count(account_id)Default_Loan_Count from bank_loan where Is_Default_Loan = "Y";

#Count of Delinquent Clients
select count(distinct Client_id)Delinquent_Clients_Count from bank_loan where Is_Delinquent_Loan = "Y";

#Delinquent Loans Rate
SELECT ROUND(COUNT(CASE WHEN Is_Delinquent_Loan = 'Y' THEN 1 END) * 100.0 / COUNT(*),2)Delinquent_Loan_Rate_Percent FROM bank_loan;

#Default Loan Rate
SELECT ROUND(COUNT(CASE WHEN Is_Default_Loan = 'Y' THEN 1 END) * 100.0 / COUNT(*),2)Default_Loan_Rate_Percent FROM bank_loan;
#OR
SELECT ROUND(sum(IF(Is_Default_Loan = 'Y', 1, 0))* 100.0 / COUNT(*),2)Default_Loan_Rate_Percent FROM bank_loan;

#Loan Status-Wise Loan
select Loan_Status, round(sum(Loan_Amount),2)total_loan from bank_loan group by Loan_Status order by total_loan desc;

#Age Group-Wise Loan
select Age, round(sum(Loan_Amount),2)total_loan from bank_loan group by Age order by Age;

#No Verified Loan
select Verification_Status, count(account_id)total_accounts from bank_loan where Verification_Status = "Not Verified";

#Loan Maturity
SELECT Term as Loan_Maturity, ROUND(SUM(Loan_Amount), 2)Total_Loan_Amount FROM bank_loan GROUP BY Term;
 

#Debit and Credit Kpi's

#Total Credit Amount
SELECT CONCAT(ROUND(SUM(Amount) / 1000000, 2), ' M')Total_Credit_Amount FROM debit_credit WHERE Transaction_Type = 'Credit';

#Total Debit Amount
SELECT CONCAT(ROUND(SUM(Amount) / 1000000, 2), ' M')Total_Debit_Amount FROM debit_credit WHERE Transaction_Type = 'Debit';

#Credit to Debit Ratio
select round((Total_Credit_Amount/Total_Debit_Amount),4)Credit_Debit_Ratio
from
(SELECT ROUND(SUM(Amount), 2)Total_Credit_Amount FROM debit_credit WHERE Transaction_Type = 'Credit') as T1
join
(SELECT ROUND(SUM(Amount), 2)Total_Debit_Amount FROM debit_credit WHERE Transaction_Type = 'Debit') as T2;

#Net Transaction Amount
select (Total_Credit_Amount-Total_Debit_Amount)Net_Transaction_Amount
from
(SELECT ROUND(SUM(Amount), 2)Total_Credit_Amount FROM debit_credit WHERE Transaction_Type = 'Credit') as T1
join
(SELECT ROUND(SUM(Amount), 2)Total_Debit_Amount FROM debit_credit WHERE Transaction_Type = 'Debit') as T2;

#Account Activity Ratio
select *,(total_transactions/total_balance)Account_Activity_Ratio
from
(select Account_Number,count(Account_Number)total_transactions,sum(balance)total_balance from debit_credit group by Account_Number) as T1 
order by Account_Activity_Ratio desc;

#Transactions per Day/Week/Month
SELECT DATE_FORMAT(STR_TO_DATE(Transaction_Date, '%d-%m-%Y'),'%Y-%m')Transaction_Month, COUNT(*)Total_Transactions FROM debit_credit
GROUP BY Transaction_Month ORDER BY Transaction_Month;

#Total Transaction Amount by Branch
select Branch, concat(round(sum(Amount)/1000000,2)," M")Total_Transaction_Amount from debit_credit group by Branch order by Total_Transaction_Amount desc;

#Transaction Volume by Bank
select Bank_Name, concat(round(sum(Amount)/1000000,2)," M")Transaction_Volume from debit_credit group by Bank_Name order by Transaction_Volume desc;

#Transaction Method Distribution
select Transaction_Method,concat(round((Total_Transactions_Method/total_transactions)*100,2),"%")Transaction_Method_Distribution
from
(select Transaction_Method, count(*)Total_Transactions_Method from debit_credit group by Transaction_Method) as T1
join
(select count(*)total_transactions from debit_credit) as T2;

#Branch Transaction Growth
select *, concat(round(((total_amount - previous_amount)/previous_amount)*100,2),"%")Transaction_Growth
from
(select *,lag(total_amount,1) over (partition by branch order by Transaction_Month)previous_amount
from
(select branch, DATE_FORMAT(STR_TO_DATE(Transaction_Date, '%d-%m-%Y'),'%Y-%m')Transaction_Month, sum(amount)total_amount from debit_credit
group by branch, Transaction_Month) as T1) as T2 order by Transaction_Growth desc;

#High-Risk Transaction Flag
select customer_name,amount, (case when amount >= 4000 then "High Risk" 
							when amount >=2000 then "Medium Risk"
                            else "Low Risk" end)High_Risk_Transaction from debit_credit order by amount desc;

#Suspicious Transaction Frequency,Count of flagged high-risk transactions over a period.
SELECT DATE_FORMAT(STR_TO_DATE(Transaction_Date, '%d-%m-%Y'),'%Y-%m')Transaction_Month, COUNT(*)Suspicious_Transaction_Frequency
FROM debit_credit WHERE Amount >= 4000 GROUP BY Transaction_Month ORDER BY Transaction_Month;
