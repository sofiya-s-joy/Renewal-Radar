# RENEWAL RADAR
## Power BI Dashboard & Business Intelligence Analysis Report

**Project:** Renewal Radar — B2B SaaS Customer Success & Renewal Intelligence System  
**Analysis Tool:** Microsoft Power BI Desktop  
**Project Type:** Business Analysis, Business Intelligence & Customer Success Analytics  
**Dataset:** Synthetic B2B SaaS Business Dataset  
**Total Customers:** 500  
**Total Subscriptions:** 600  
**Dashboard Pages:** 5  

---

# 1. PROJECT OVERVIEW

Renewal Radar is a Business Intelligence and Customer Success analytics project designed to provide insights into customer profiles, subscription performance, recurring revenue, customer segmentation and acquisition trends within a fictional B2B SaaS business environment.

The project uses multiple interconnected datasets to analyse customer and subscription information and transform raw business data into meaningful insights through interactive Power BI dashboards.

The primary objective is to demonstrate how business intelligence tools can support data-driven decision-making by presenting important business metrics, identifying patterns and providing a structured view of customer and subscription performance.

Power BI was used to develop a five-page analytical dashboard covering:

1. Customer Overview
2. Subscription Overview
3. Revenue Analysis
4. Customer Segmentation
5. Acquisition Analysis

---

# 2. BUSINESS OBJECTIVES

The primary business objectives of Renewal Radar are:

- Understand the overall customer base and customer status distribution.
- Analyse subscription volumes and subscription statuses.
- Evaluate Annual Recurring Revenue (ARR) and revenue distribution.
- Identify customer segments based on industry, region, business size and subscription characteristics.
- Analyse customer acquisition patterns over time.
- Understand the distribution of customer acquisition across different business categories.
- Present business information through structured and understandable visualisations.
- Support customer success and business planning through data-driven insights.

---

# 3. DATASET OVERVIEW

The Renewal Radar project uses seven synthetic datasets.

| Dataset | Records |
|---|---:|
| Customers | 500 |
| Subscriptions | 600 |
| Product Usage | 7,200 |
| Support Tickets | 1,000 |
| Customer Interactions | 1,500 |
| Renewal Records | 400 |
| Retention Actions | 400 |
| **Total** | **11,600** |

The Power BI dashboard primarily uses the Customers and Subscriptions datasets for its current five-page analysis.

Other datasets provide additional opportunities for future customer success, product usage, support performance, renewal and retention analysis.

## 3.1 Customers Dataset

Contains customer profile and business information.

Important fields include:

- Customer_ID
- Customer_Creation_Date
- Customer_Type
- Customer_Status
- Industry
- Business_Size
- Region

## 3.2 Subscriptions Dataset

Contains subscription and recurring revenue information.

Important fields include:

- Subscription_ID
- Customer_ID
- Subscription_Plan
- Subscription_Status
- Billing_Frequency
- Subscription_ARR
- Subscription_Start_Date

---

# 4. POWER BI DASHBOARD STRUCTURE

The Power BI report contains five analytical pages.

Each page addresses a different business analysis requirement.

---

# 5. PAGE 1 — CUSTOMER OVERVIEW

## Objective

The Customer Overview dashboard provides a summary of the customer base and presents the distribution of customers across different business characteristics.

It helps understand the overall customer population, active and inactive customers, customer types, industries, regions and business sizes.

## 5.1 Key Performance Indicators

### Total Customers
- Measure: Distinct count of Customer_ID.
- Result: 500.

### Active Customers
- Measure: Distinct count of Customer_ID filtered by Customer_Status = Active.
- Result: 236.

### Inactive Customers
- Measure: Distinct count of Customer_ID filtered by Customer_Status = Inactive.
- Result: 264.

## 5.2 Visualisations

### Customer Distribution by Type
Visual: Donut Chart

Fields:
- Legend: Customer_Type
- Values: Distinct Count of Customer_ID

Results:
- Customer: 230
- Prospect: 270

### Customer Distribution by Industry
Visual: Clustered Column Chart

Fields:
- X-axis: Industry
- Y-axis: Distinct Count of Customer_ID

Industry distribution:

| Industry | Customers |
|---|---:|
| Logistics | 60 |
| Retail | 56 |
| Finance | 55 |
| Healthcare | 54 |
| Manufacturing | 50 |
| Education | 49 |
| Professional Services | 48 |
| Telecommunications | 45 |
| Real Estate | 42 |
| Information Technology | 41 |

### Customer Distribution by Region
Visual: Clustered Column Chart

Fields:
- X-axis: Region
- Y-axis: Distinct Count of Customer_ID

Results:

| Region | Customers |
|---|---:|
| Central India | 90 |
| East India | 89 |
| International | 85 |
| West India | 84 |
| South India | 79 |
| North India | 73 |

### Customer Distribution by Business Size
Visual: Clustered Column Chart

Fields:
- X-axis: Business_Size
- Y-axis: Distinct Count of Customer_ID

Results:

| Business Size | Customers |
|---|---:|
| Enterprise | 131 |
| Large | 125 |
| Small | 125 |
| Medium | 119 |

### Customer Acquisition Trend Over Time
Visual: Line Chart

Fields:
- X-axis: Customer_Creation_Date (Year)
- Y-axis: Distinct Count of Customer_ID

Purpose:
To understand the yearly distribution of customer creation records.

## 5.3 Business Observations

- The dataset contains 500 customers and prospects.
- Prospects represent 270 records, while customers represent 230.
- Active customers account for 236 records.
- Inactive customers account for 264 records.
- Enterprise businesses represent the largest business-size category.
- Customer records are distributed across six geographical regions.
- Logistics has the highest customer representation among the listed industries.

---

# 6. PAGE 2 — SUBSCRIPTION OVERVIEW

## Objective

The Subscription Overview dashboard analyses subscription volumes, subscription statuses, billing frequencies and subscription plans.

It provides a summary of the subscription portfolio and allows comparison across different subscription categories.

## 6.1 Key Performance Indicators

### Total Subscriptions
- Measure: Distinct count of Subscription_ID.
- Result: 600.

### Active Subscriptions
- Filter: Subscription_Status = Active.
- Result: 221.

### Cancelled Subscriptions
- Filter: Subscription_Status = Cancelled.
- Result: 37.

### Expired Subscriptions
- Filter: Subscription_Status = Expired.
- Result: 342.

## 6.2 Visualisations

### Subscription Distribution by Plan
Visual: Donut Chart

Fields:
- Legend: Subscription_Plan
- Values: Distinct Count of Subscription_ID

Plan distribution:

| Subscription Plan | Subscriptions |
|---|---:|
| Basic | 204 |
| Enterprise | 221 |
| Professional | 175 |

### Subscriptions by Billing Frequency
Visual: Clustered Column Chart

Fields:
- X-axis: Billing_Frequency
- Y-axis: Distinct Count of Subscription_ID

Billing frequency categories:
- Annual
- Monthly
- Quarterly

### Subscription Status Distribution
Visual: Donut Chart

Fields:
- Legend: Subscription_Status
- Values: Distinct Count of Subscription_ID

Status categories:
- Active
- Cancelled
- Expired

### Subscription Start Trend Over Time
Visual: Line Chart

Fields:
- X-axis: Subscription_Start_Date (Year)
- Y-axis: Distinct Count of Subscription_ID

Purpose:
To analyse the yearly distribution of subscription start records.

### Subscription Status by Plan
Visual: Clustered Column Chart

Fields:
- X-axis: Subscription_Plan
- Y-axis: Distinct Count of Subscription_ID
- Legend: Subscription_Status

Purpose:
To compare subscription statuses across the available subscription plans.

### Subscriptions by Customer Type
Visual: Clustered Column Chart

Fields:
- X-axis: Customer_Type
- Y-axis: Distinct Count of Subscription_ID

Purpose:
To compare subscription volumes associated with customers and prospects.

## 6.3 Business Observations

- The dataset contains 600 subscriptions.
- Enterprise represents the largest subscription plan category.
- Active subscriptions account for 221 records.
- Expired subscriptions account for 342 records.
- Cancelled subscriptions account for 37 records.
- Subscription status and plan comparisons provide a useful view of the subscription portfolio.

---

# 7. PAGE 3 — REVENUE ANALYSIS

## Objective

The Revenue Analysis dashboard evaluates recurring revenue and subscription ARR characteristics.

It presents total ARR, active ARR, average ARR and the highest and lowest subscription ARR values.

The dashboard also compares ARR across subscription plans, billing frequencies, subscription statuses and customer regions.

## 7.1 Key Performance Indicators

### Total Annual Recurring Revenue (ARR)
- Field: Subscription_ARR
- Aggregation: Sum
- Result: Approximately 61M.

### Active ARR
- Field: Subscription_ARR
- Aggregation: Sum
- Filter: Subscription_Status = Active
- Result: Approximately 20M.

### Average Subscription ARR
- Field: Subscription_ARR
- Aggregation: Average
- Result: Approximately 102.43K.

### Highest Subscription ARR
- Field: Subscription_ARR
- Aggregation: Maximum
- Result: Approximately 298K.

### Lowest Subscription ARR
- Field: Subscription_ARR
- Aggregation: Minimum
- Result: Approximately 12K.

## 7.2 Visualisations

### Total ARR by Subscription Plan
Visual: Clustered Column Chart

Fields:
- X-axis: Subscription_Plan
- Y-axis: Sum of Subscription_ARR

Observed approximate values:
- Enterprise: 46M
- Professional: 11M
- Basic: 4M

### Total ARR by Billing Frequency
Visual: Clustered Column Chart

Fields:
- X-axis: Billing_Frequency
- Y-axis: Sum of Subscription_ARR

Observed approximate values:
- Annual: 22M
- Monthly: 21M
- Quarterly: 19M

### ARR Distribution by Subscription Status
Visual: Donut Chart

Fields:
- Legend: Subscription_Status
- Values: Sum of Subscription_ARR

Observed approximate values:
- Expired: 38M
- Active: 20M
- Cancelled: 4M

### Average ARR by Subscription Plan
Visual: Clustered Column Chart

Fields:
- X-axis: Subscription_Plan
- Y-axis: Average of Subscription_ARR

Purpose:
To compare the average subscription ARR across different plans.

### ARR Trend by Subscription Start Year
Visual: Line Chart

Fields:
- X-axis: Subscription_Start_Date (Year)
- Y-axis: Sum of Subscription_ARR

Purpose:
To analyse ARR distribution across subscription start years.

### Total ARR by Customer Region
Visual: Clustered Column Chart

Fields:
- X-axis: Region
- Y-axis: Sum of Subscription_ARR

Observed approximate values:

| Region | ARR |
|---|---:|
| International | 11.9M |
| Central India | 11.8M |
| East India | 11.6M |
| South India | 10.0M |
| West India | 8.6M |
| North India | 7.6M |

## 7.3 Business Observations

- Total subscription ARR is approximately 61M.
- Active ARR is approximately 20M.
- Enterprise subscriptions contribute the largest portion of the observed ARR.
- Annual billing has the highest displayed ARR among the billing frequency categories.
- Expired subscriptions account for a substantial portion of the recorded ARR.
- Regional ARR distribution provides a comparison of revenue contribution across geographical segments.

Important interpretation:
The ARR attributed to expired subscriptions represents recorded subscription ARR in the dataset. It should not automatically be interpreted as current recurring revenue or realised financial loss.

---

# 8. PAGE 4 — CUSTOMER SEGMENTATION

## Objective

The Customer Segmentation dashboard examines customer distribution across different business characteristics and subscription categories.

It helps identify how customers are distributed across customer types, statuses, industries, regions, business sizes and subscription plans.

## 8.1 Visualisations

### Customer Distribution by Type
Visual: Donut Chart

Fields:
- Legend: Customer_Type
- Values: Distinct Count of Customer_ID

### Customer Distribution by Status
Visual: Donut Chart

Fields:
- Legend: Customer_Status
- Values: Distinct Count of Customer_ID

### Customer Distribution by Industry
Visual: Clustered Column Chart

Fields:
- X-axis: Industry
- Y-axis: Distinct Count of Customer_ID

### Customer Distribution by Region
Visual: Clustered Bar Chart

Fields:
- Y-axis: Region
- X-axis: Distinct Count of Customer_ID

### Customer Distribution by Business Size
Visual: Clustered Column Chart

Fields:
- X-axis: Business_Size
- Y-axis: Distinct Count of Customer_ID

### Subscription Distribution by Plan
Visual: Clustered Column Chart

Fields:
- X-axis: Subscription_Plan
- Y-axis: Distinct Count of Subscription_ID

Purpose:
To compare subscription volumes across the available subscription plans.

## 8.2 Business Observations

- Customer segmentation provides a multidimensional view of the customer base.
- The dataset includes both customers and prospects.
- Customer statuses are distributed between active and inactive categories.
- Industry and regional analysis helps identify the composition of the customer portfolio.
- Business-size segmentation allows comparison between enterprise, large, medium and small businesses.
- Subscription plan analysis provides additional insight into the subscription composition of the business.

---

# 9. PAGE 5 — ACQUISITION ANALYSIS

## Objective

The Acquisition Analysis dashboard examines customer acquisition patterns across years, months, quarters and weekdays.

It also analyses acquisition distribution across business sizes and industries.

The dashboard provides a view of customer creation activity and the distribution of acquisition records across different time periods and business categories.

## 9.1 Key Performance Indicators

### Total Customers Acquired
- Measure: Distinct count of Customer_ID.
- Result: 500.

### Customers Acquired in 2026
- Field: Customer_Creation_Date.
- Filter: 1 January 2026 to 31 December 2026.
- Measure: Distinct count of Customer_ID.
- Result: 102.

## 9.2 Visualisations

### Yearly Customer Acquisition Trend
Visual: Clustered Column Chart

Fields:
- X-axis: Customer_Creation_Date (Year)
- Y-axis: Distinct Count of Customer_ID

Results:

| Year | Customers |
|---|---:|
| 2022 | 106 |
| 2023 | 99 |
| 2024 | 94 |
| 2025 | 99 |
| 2026 | 102 |

### Monthly Customer Acquisition Trend
Visual: Line Chart

Fields:
- X-axis: Customer_Creation_Date (Month)
- Y-axis: Distinct Count of Customer_ID

Purpose:
To analyse monthly customer acquisition patterns.

### Quarterly Customer Acquisition
Visual: Clustered Column Chart

Fields:
- X-axis: Customer_Creation_Date (Quarter)
- Y-axis: Distinct Count of Customer_ID

Results:

| Quarter | Customers |
|---|---:|
| Q1 | 112 |
| Q2 | 138 |
| Q3 | 114 |
| Q4 | 136 |

### Customer Acquisition by Day of Week
Visual: Clustered Column Chart

A calculated column was created using DAX.

DAX formula:

```dax
Acquisition Day =
FORMAT(Customers[Customer_Creation_Date], "dddd")
```

A second calculated column was created for weekday sorting.

```dax
Acquisition Day Number =
WEEKDAY(Customers[Customer_Creation_Date], 2)
```

The second column assigns weekday numbers from Monday = 1 through Sunday = 7.

The Acquisition Day column was sorted using Acquisition Day Number to ensure chronological weekday ordering.

Results:

| Day | Customers |
|---|---:|
| Monday | 58 |
| Tuesday | 80 |
| Wednesday | 65 |
| Thursday | 84 |
| Friday | 79 |
| Saturday | 64 |
| Sunday | 70 |

### Customer Acquisition by Business Size
Visual: Clustered Column Chart

Fields:
- X-axis: Business_Size
- Y-axis: Distinct Count of Customer_ID

Results:

| Business Size | Customers |
|---|---:|
| Enterprise | 131 |
| Large | 125 |
| Small | 125 |
| Medium | 119 |

### Customer Acquisition by Industry
Visual: Clustered Bar Chart

Fields:
- Y-axis: Industry
- X-axis: Distinct Count of Customer_ID

Results:

| Industry | Customers |
|---|---:|
| Logistics | 60 |
| Retail | 56 |
| Finance | 55 |
| Healthcare | 54 |
| Manufacturing | 50 |
| Education | 49 |
| Professional Services | 48 |
| Telecommunications | 45 |
| Real Estate | 42 |
| Information Technology | 41 |

## 9.3 Business Observations

- The dataset contains 500 customer records across five acquisition years.
- The highest yearly customer acquisition count occurred in 2022.
- Customer acquisition increased from 94 in 2024 to 102 in 2026.
- Q2 recorded the highest quarterly acquisition count.
- Thursday recorded the highest weekday acquisition count.
- Enterprise businesses represent the largest business-size acquisition category.
- Logistics recorded the highest customer acquisition count among the listed industries.

---

# 10. DATA MODELLING AND RELATIONSHIPS

The Power BI report uses the Customers and Subscriptions datasets for its customer, subscription and revenue analyses.

The Customer_ID field provides the logical connection between the two datasets.

The expected relationship is:

Customers[Customer_ID] → Subscriptions[Customer_ID]

This relationship supports analysis of subscription information using customer attributes such as:

- Customer Type
- Industry
- Region
- Business Size
- Customer Status

The report also uses the Subscription_ID field for subscription-level counting and Subscription_ARR for revenue calculations.

Note: Relationship configuration and cross-filter behaviour should be checked in Model View before final publication.

---

# 11. CALCULATIONS AND AGGREGATIONS

The Power BI dashboard uses the following aggregation methods:

| Business Metric | Aggregation |
|---|---|
| Total Customers | Distinct Count |
| Active Customers | Distinct Count with status filter |
| Inactive Customers | Distinct Count with status filter |
| Total Subscriptions | Distinct Count |
| Active Subscriptions | Distinct Count with status filter |
| Cancelled Subscriptions | Distinct Count with status filter |
| Expired Subscriptions | Distinct Count with status filter |
| Total ARR | Sum |
| Active ARR | Sum with status filter |
| Average Subscription ARR | Average |
| Highest Subscription ARR | Maximum |
| Lowest Subscription ARR | Minimum |
| Customer Acquisition | Distinct Count |
| Subscription Distribution | Distinct Count |

The use of distinct counts helps avoid counting the same customer or subscription more than once when analysing the corresponding entity.

---

# 12. DATA VALIDATION AND QUALITY CHECKS

The project underwent dataset-level validation before the Power BI analysis.

The synthetic dataset validation report recorded 89 successful validation checks out of 89.

The following record totals were confirmed:

| Dataset | Expected Records |
|---|---:|
| Customers | 500 |
| Subscriptions | 600 |
| Product Usage | 7,200 |
| Support Tickets | 1,000 |
| Customer Interactions | 1,500 |
| Renewal Records | 400 |
| Retention Actions | 400 |
| Total | 11,600 |

## 12.1 Customer Validation

Active Customers + Inactive Customers = Total Customers

236 + 264 = 500

Customer + Prospect = Total Customers

230 + 270 = 500

## 12.2 Subscription Validation

Active + Cancelled + Expired = Total Subscriptions

221 + 37 + 342 = 600

Subscription Plan Distribution:

204 + 221 + 175 = 600

## 12.3 Acquisition Validation

Yearly acquisition:

106 + 99 + 94 + 99 + 102 = 500

Quarterly acquisition:

112 + 138 + 114 + 136 = 500

Weekday acquisition:

58 + 80 + 65 + 84 + 79 + 64 + 70 = 500

Business-size acquisition:

131 + 125 + 125 + 119 = 500

Industry acquisition:

60 + 56 + 55 + 54 + 50 + 49 + 48 + 45 + 42 + 41 = 500

These checks confirm that the displayed acquisition categories reconcile with the total customer population.

---

# 13. BUSINESS INSIGHTS AND RECOMMENDATIONS

Based on the dashboard analysis, the following business observations and recommendations can be considered.

## 13.1 Customer Base Management

The business has 500 customer records, with 236 active and 264 inactive customers.

Recommendation:
The business should investigate inactive customer segments and understand the factors contributing to inactivity.

## 13.2 Subscription Management

The subscription dataset contains 600 records, including 342 expired subscriptions.

Recommendation:
The customer success team should investigate expired subscriptions and review renewal follow-up processes.

## 13.3 Revenue Monitoring

Total ARR is approximately 61M, while active ARR is approximately 20M.

Recommendation:
The business should monitor active recurring revenue separately from historical or expired subscription ARR.

## 13.4 Subscription Plan Analysis

Enterprise subscriptions account for the largest subscription plan category and contribute the largest displayed ARR.

Recommendation:
The business should continue monitoring plan-level revenue contribution and subscription performance.

## 13.5 Customer Segmentation

Customers are distributed across multiple industries, regions and business sizes.

Recommendation:
The business can use customer segmentation to develop more targeted customer success strategies and allocate support resources appropriately.

## 13.6 Acquisition Analysis

The dashboard shows acquisition patterns across different years, quarters, months and weekdays.

Recommendation:
The business should monitor acquisition trends over time and investigate the factors contributing to changes in customer acquisition.

---

# 14. LIMITATIONS

The following limitations should be considered when interpreting the dashboard:

1. The project uses synthetic data and does not represent actual company performance.
2. The dashboard primarily analyses customer and subscription information.
3. Revenue values are based on the Subscription_ARR field in the synthetic dataset.
4. Expired subscription ARR should not be interpreted as current active recurring revenue.
5. Customer acquisition patterns are descriptive and do not establish the causes of acquisition changes.
6. The dashboard does not independently establish customer churn causes or predict future renewals.
7. The analysis does not establish causal relationships between customer characteristics and subscription outcomes.
8. Further analysis using product usage, support tickets, customer interactions, renewal records and retention actions would provide additional customer success insights.

---

# 15. FUTURE ENHANCEMENTS

Potential future improvements include:

- Renewal forecasting.
- Customer churn and retention analysis.
- Customer health scoring.
- Product usage analysis.
- Support ticket performance analysis.
- Customer engagement analysis.
- Renewal outcome analysis.
- Retention action effectiveness.
- Automated customer risk identification.
- Advanced DAX measures and interactive drill-through reporting.

These enhancements can extend the project beyond descriptive analytics into more advanced customer success intelligence.

---

# 16. CONCLUSION

Renewal Radar demonstrates the application of business intelligence techniques to a fictional B2B SaaS business environment.

Using Power BI, the project transforms structured customer and subscription datasets into five analytical dashboard pages.

The dashboards provide visibility into customer profiles, subscription performance, recurring revenue, customer segmentation and acquisition patterns.

The project demonstrates practical applications of:

- Data modelling
- Data aggregation
- Business KPI analysis
- Customer segmentation
- Revenue analysis
- Time-based analysis
- Data visualisation
- Business interpretation
- Data-driven recommendations

Renewal Radar serves as a portfolio project demonstrating the application of Business Analysis and Business Intelligence concepts to a customer success and subscription management scenario.

---

# 17. TECHNOLOGY STACK

| Technology | Purpose |
|---|---|
| Python | Synthetic data generation and analysis |
| MySQL | Relational database management |
| LibreOffice Calc | Spreadsheet-based data analysis |
| Salesforce Developer Edition | CRM and workflow implementation |
| Power BI Desktop | Business intelligence and dashboard development |
| GitHub | Project version control and portfolio documentation |

---

# 18. PROJECT DELIVERABLES

The Renewal Radar project includes:

1. Business understanding and requirements documentation.
2. Data design and preparation.
3. Synthetic dataset generation.
4. Python-based data analysis.
5. MySQL database and SQL analysis.
6. Spreadsheet-based analysis.
7. Salesforce CRM implementation.
8. Power BI dashboards and business intelligence analysis.
9. Data validation documentation.
10. Final project documentation.

---

**END OF REPORT**

Project: Renewal Radar  
Dashboard: Power BI — Five-Page Business Intelligence Report  
Project Category: Business Analysis & Business Intelligence