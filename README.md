# 💳 BNPL Credit Risk & Customer Behavior Analytics
### Excel • SQL • Tableau • Fintech Risk Analysis

---

## 📊 Project Overview

This project analyzes Buy Now Pay Later (BNPL) transaction data to understand credit risk, repayment behavior, customer segmentation, and provider-level risk exposure.

The analysis combines Excel, SQL, and Tableau to build a complete fintech risk analytics workflow, covering:

- Customer demographics and credit behavior
- Purchase behavior and category risk
- Income and credit score impact on repayment
- Provider-level portfolio risk comparison
- Default exposure and late payment patterns

The final output includes risk dashboards, SQL analytics, and financial insights that simulate real fintech credit risk analysis used by companies like Klarna, Affirm, and Afterpay.

---

## 🔗 Project Links

- 📊 **Excel Dataset (Google Drive)** — [Click Here](https://docs.google.com/spreadsheets/d/19YOP8XR4Rgl8iwsiDFUYU08CS0zZQ20S/edit?usp=sharing)

- 📈 **Tableau Public Dashboard** — [Click Here](https://public.tableau.com/views/BNPLCreditRiskCustomerBehaviorAnalysis/Story1)

- 💻 **GitHub Repository** — [Click Here](https://github.com/utkarsh17112000/bnpl_dataset-Buy-Now-Pay-Later-BNPL-Dataset-)

---

## 🧾 Dataset Overview

The dataset contains 50,000 synthetic BNPL transactions generated using Python's Faker library to simulate realistic financial behavior patterns while maintaining 100% user privacy.

### Dataset Characteristics

- Total Transactions: 50,000
- Age Range: 18 – 65
- Annual Income Range: $20,000 – $120,000
- Credit Score Range: 300 – 850
- Purchase Amount Range: $20 – $2,999
- Repayment Status Categories: Paid On Time, Late Payment, Defaulted

---

## 📂 Dataset Columns

#### 👤 Customer Demographics
- Customer_Age
- Gender
- Annual_Income
- Credit_Score

#### 🧾 Transaction Information
- Transaction_ID
- Purchase_Category
- BNPL_Provider
- Purchase_Amount

#### ⚠️ Credit Risk Outcome
- Repayment_Status
- Paid On Time
- Late Payment
- Defaulted

---

## 🎯 Project Objectives

- Identify high-risk customer segments
- Evaluate default drivers in BNPL lending
- Analyze purchase behavior impact on repayment
- Compare BNPL provider risk exposure
- Detect hidden financial risk patterns
- Build fintech-style credit risk dashboards

---

## 🛠 Tools & Technologies

### 📊 Excel
- Customer segmentation
- Credit score band analysis
- Default risk calculations
- Purchase category risk evaluation

### 🧠 SQL (MySQL)
- Customer risk segmentation
- Credit score vs repayment analysis
- Income risk modeling
- Provider-level default exposure

### 📈 Tableau
- Executive fintech dashboard
- Customer risk segmentation visuals
- Provider comparison analysis
- BNPL portfolio risk story

---

## 📊 Tableau Dashboard Architecture

### 🔹 Dashboard 1 — BNPL Executive Risk Overview
**Purpose:** Portfolio health overview

**KPIs:**
- Total Transactions
- Total Revenue
- Default Rate
- Late Payment Rate

**Charts:**
- Repayment Status Distribution
- Transaction Volume by BNPL Provider
- Revenue by Purchase Category

### 🔹 Dashboard 2 — Customer Risk Analysis
**Purpose:** Identify high-risk customer segments

**Charts:**
- Default Rate by Credit Score Band
- Late Payment Rate by Income Band
- Risk Distribution by Age
- Repayment Status by Gender

### 🔹 Dashboard 3 — Purchase Behavior Analysis
**Purpose:** Understand spending risk patterns

**Charts:**
- Average Purchase Amount by Category
- High Value Purchase Distribution
- Purchase Amount vs Repayment Status (Box Plot)
- Category Default Loss

### 🔹 Dashboard 4 — BNPL Provider Risk Comparison
**Purpose:** Benchmark provider risk

**Charts:**
- Transaction Volume by Provider
- Late Payment Rate by Provider
- Average Purchase Amount by Provider
- Default Loss by Provider

---

## 📖 Tableau Story — BNPL Risk Intelligence

### Story Point 1 — BNPL Market Overview
- Most BNPL transactions are paid on time
- A small percentage of defaults drives financial risk

### Story Point 2 — Customer Risk Drivers
- Lower credit scores significantly increase default risk
- Lower income groups show higher late payment rates

### Story Point 3 — Spending Behavior Risk
- High-value purchases increase financial exposure
- Certain product categories carry higher default risk

### Story Point 4 — Provider Portfolio Risk
- Repayment behavior is broadly similar across providers
- Some providers attract higher-value transactions

---

## 🧠 Key Business Insights

- Credit score remains the strongest predictor of default risk
- Lower income groups show higher late payment rates
- High purchase values increase repayment stress
- Certain product categories drive disproportionate default losses
- Customer risk emerges from combined demographic and financial factors

---

## 🚀 Why This Project Matters

This project demonstrates:

- Fintech credit risk analytics
- Real-world financial data exploration
- Customer segmentation techniques
- Risk visualization and storytelling
- End-to-end analytics workflow using Excel + SQL + Tableau

---

## 📌 Future Improvements

- Machine learning model to predict Repayment_Status
- Credit risk scoring model using XGBoost
- BNPL customer clustering using K-Means
- Default probability forecasting
