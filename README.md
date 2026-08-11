# 🏦 Banking Analytics Dashboard

An end-to-end Business Intelligence project analyzing banking data through two interactive dashboards — **Bank Loan** and **Bank Debit & Credit** — built using **Excel, MySQL, Power BI, and Tableau**.

---

## 📌 Project Overview

This project converts raw banking data into clear, actionable insights that support better business decisions. It focuses on two key areas:

- **Bank Loan Dashboard** – Analyzes loan funding, collections, interest, products, states, branches, and customer segments.
- **Bank Debit & Credit Dashboard** – Analyzes debit and credit transactions, branches, banks, transaction methods, and risk.

**Purpose:** Develop interactive dashboards to monitor banking performance using multiple BI tools and generate meaningful business insights.

**Dataset:** Customer information, age, gender, religion, loan status, transaction type, transaction method, and more.

**Approach:**
1. Identify key KPIs (Total Loan Amount Funded, Total Collection, Total Interest, Total Debit)
2. Build dashboards in Excel, Tableau, and Power BI
3. Use SQL queries to clean and transform raw data

**Expected Outcome:** Transform raw data into meaningful business insights through interactive dashboards, enabling faster, data-driven decision-making for banking operations and planning.

---

## 🔄 Project Workflow

1. Collected banking dataset (loans and debit & credit data)
2. Cleaned missing and invalid data in Excel
3. Imported dataset into SQL
4. Performed KPI calculations using SQL queries
5. Connected data to Power BI and Tableau
6. Built interactive dashboards and visualizations
7. Analyzed trends and generated business insights

**Tools Used:** Excel · MySQL · Power BI · Tableau

---

## 📊 Key Insights

### Bank Loan Dashboard
| KPI | Value |
|---|---|
| Total Loan Amount Funded | 733M |
| Total Number of Loans | 65,535 |
| Total Collection | 815M |
| Total Interest | 155M |

- **State-wise:** Uttar Pradesh has the highest loan amount at 135M, making it a key market.
- **Religion-wise:** Hindu customers hold the largest loan share at 549M.
- **Product-wise:** Home Loans are the top category at 272M, showing strong housing finance demand.
- **Disbursement Trend:** Peaked around 284M in 2018.
- **Grade-wise:** Helps evaluate credit quality and risk profile of customers.
- **Branch-wise:** Highlights which branches contribute most to the loan portfolio.

### Bank Debit & Credit Dashboard
| KPI | Value |
|---|---|
| Total Credit Amount | 127.60M |
| Total Debit Amount | 127.29M |

- **Transaction trends:** Tracked across day/week/month to identify volume patterns.
- **Branch & bank-wise:** Compares transaction activity to identify high-volume branches and banks.
- **Transaction methods:** Highlights customer preferences across payment channels.
- **Risk monitoring:** High-risk transaction flags and suspicious transaction frequency tracking for fraud detection.

---

## 🗂️ Database Schema (ER Diagram)

The dataset is organized into two core tables inside the `banking_analytics` database — `bank_loan` and `debit_credit`.

![ER Diagram](images/er-diagram.png)

---

## 🧮 SQL Queries

Data cleaning, KPI calculation, and transformation were performed in MySQL before connecting to Power BI and Tableau.

**Bank Loan — KPIs & Analysis**
![SQL Query - Bank Loan 1](images/sql-query-bank-loan-1.png)
![SQL Query - Bank Loan 2](images/sql-query-bank-loan-2.png)
![SQL Query - Bank Loan 3](images/sql-query-bank-loan-3.png)

**Debit & Credit — KPIs & Analysis**
![SQL Query - Debit & Credit 1](images/sql-query-debit-credit-1.png)
![SQL Query - Debit & Credit 2](images/sql-query-debit-credit-2.png)
![SQL Query - Debit & Credit 3](images/sql-query-debit-credit-3.png)

---

## 🖼️ Dashboard Previews

**Excel Dashboard**
![Excel Dashboard 1](images/excel-dashboard-1.png)
![Excel Dashboard 2](images/excel-dashboard-2.png)

**Tableau Dashboard**
![Tableau Dashboard 1](images/tableau-dashboard-1.png)
![Tableau Dashboard 2](images/tableau-dashboard-2.png)

**Power BI Dashboard**
![Power BI Dashboard 1](images/powerbi-dashboard-1.png)
![Power BI Dashboard 2](images/powerbi-dashboard-2.png)

---

## 💡 Recommendations

**Loan Dashboard**
- Focus on high-performing loan products such as Home Loans
- Monitor state-wise and branch-wise loan performance
- Regularly analyze loan collection and interest
- Track loan maturity and loan status
- Use customer segmentation to improve lending strategies

**Debit & Credit Dashboard**
- Monitor the balance between credit and debit transactions
- Identify high-performing branches
- Monitor high-risk transactions
- Strengthen fraud detection and transaction monitoring
- Encourage secure digital payment methods
- Track monthly transaction trends

---

## ⚠️ Challenges & Learnings

**Challenges**
- Handling large banking datasets
- Cleaning and preparing raw, inconsistent, or missing data
- Calculating accurate KPIs
- Ensuring consistent results across different BI tools
- Designing interactive dashboards and selecting meaningful visualizations
- Converting raw data into useful business insights

**Learnings**
- Data cleaning is critical to reliable analysis
- Visualization simplifies complex business information
- Dashboards support faster, data-driven decision-making

---

## ✅ Conclusion

Successfully developed an interactive Banking Analytics Dashboard using **Excel, SQL, Power BI, and Tableau**, covering:
- Bank Loan Dashboard
- Bank Debit & Credit Dashboard

The project analyzed key banking KPIs and trends, identified top-performing loan products, states, and disbursement patterns, and examined credit/debit activity across branches and banks — demonstrating how Business Intelligence enables faster, better data-driven decisions in banking.

**Skills applied:** Data cleaning · SQL · Dashboard development · Data visualization · Business analytics

---

## 👤 Creator

**Raxitkumar Pansuriya**
Handled every aspect of the project end-to-end — data cleaning, KPI identification, SQL queries & data transformation, and Excel/Tableau/Power BI dashboard creation.

---

## 🛠️ Tech Stack

`Excel` · `MySQL` · `Power BI` · `Tableau`
