# RENEWAL RADAR
# PROJECT UAT & TESTING REPORT

**Project:** Renewal Radar — B2B SaaS Customer Success & Renewal Intelligence System

**Document Type:** User Acceptance Testing (UAT) and Functional Testing Report

**Testing Scope:** End-to-End Project Components

**Database:** MySQL — renewal_radar

**Total Synthetic Records:** 11,600

**CRM Implementation:** Python, Streamlit and MySQL

**Testing Outcome:** Successfully Validated

---

# 1. INTRODUCTION

## 1.1 Project Background

Renewal Radar is a B2B SaaS Customer Success and Renewal Intelligence System developed to analyze customer information, subscription performance, product engagement, support activities, renewal outcomes and customer retention opportunities.

The project incorporates several analytical and application components:

- Synthetic dataset generation.
- Data quality validation.
- MySQL database development.
- SQL-based business analysis.
- Spreadsheet analysis using LibreOffice Calc.
- Python-based data analysis.
- Power BI dashboard development.
- Customer Relationship Management (CRM) application using Streamlit.

This report documents the testing, validation and functional verification performed across the project components.

## 1.2 Testing Objectives

The main objectives of the testing process were:

1. Verify the accuracy and completeness of generated datasets.
2. Validate database structures and record counts.
3. Verify SQL query execution and analytical outputs.
4. Validate spreadsheet formulas, calculations and analytical results.
5. Verify Python data processing and analytical outputs.
6. Validate Power BI dashboards, measures and visualizations.
7. Test CRM application functionality.
8. Verify relationships between customers, subscriptions and associated business records.
9. Check consistency of important business metrics across project components.
10. Confirm that the project deliverables satisfy the defined analytical and functional requirements.

---

# 2. TESTING SCOPE

The testing covered all major Renewal Radar project components.

| No. | Component | Testing Coverage | Result |
|---|---|---|---|
| 1 | Synthetic Data Generation | Dataset creation, structure and record counts | Passed |
| 2 | Data Validation | Completeness, data types, identifiers and relationships | Passed |
| 3 | MySQL Database | Table structures and record counts | Passed |
| 4 | SQL Analysis | Queries, joins, aggregations and business calculations | Passed |
| 5 | Spreadsheet Analysis | Formulas, calculations, lookup results and charts | Passed |
| 6 | Python Analysis | Data processing, calculations and visualizations | Passed |
| 7 | Power BI | Dashboard metrics, measures, visuals and filters | Passed |
| 8 | Streamlit CRM | Dashboard and seven management modules | Passed |
| 9 | GitHub Deliverables | Source code, documentation and screenshots | Passed |

---

# 3. TESTING METHODOLOGY

The project used a combination of data validation, functional testing, database verification, analytical output review and manual acceptance testing.

## 3.1 Data Validation Testing

The generated datasets were checked against the defined structural and data quality requirements.

## 3.2 Database Testing

MySQL Workbench was used to inspect database structures, execute SQL queries, verify records and validate database information.

## 3.3 Functional Testing

Application functionalities were tested through their respective interfaces.

These included:

- Searching records.
- Viewing profiles.
- Retrieving associated information.
- Creating records.
- Updating records.
- Displaying charts and summaries.

## 3.4 Analytical Output Testing

Calculated values, business metrics and dashboard outputs were reviewed against the existing datasets and validated analytical results.

## 3.5 User Acceptance Testing

The developed project components were reviewed against their intended business and functional requirements.

The CRM application was manually tested through its browser interface, while analytical outputs were checked through the respective development and reporting environments.

---

# 4. SYNTHETIC DATA GENERATION TESTING

## 4.1 Objective

To verify that the synthetic datasets were generated with the intended structure, fields and record volumes.

## 4.2 Datasets Generated

| Dataset | Expected Records | Result |
|---|---:|---|
| Customers | 500 | Passed |
| Subscriptions | 600 | Passed |
| Product Usage | 7,200 | Passed |
| Support Tickets | 1,000 | Passed |
| Customer Interactions | 1,500 | Passed |
| Renewal Records | 400 | Passed |
| Retention Actions | 400 | Passed |
| **Total** | **11,600** | **Passed** |

## 4.3 Testing Activities

The following aspects were validated:

- Dataset generation.
- Expected column structures.
- Record counts.
- Data types.
- Identifier availability.
- Required fields.
- Date fields.
- Relationships between related datasets.
- Availability of generated CSV files.

## 4.4 Testing Results

All seven synthetic datasets were successfully generated and prepared for the analytical workflow.

Their final record counts matched the expected database inventory.

**Overall Result: PASSED**

---

# 5. DATA QUALITY AND VALIDATION TESTING

## 5.1 Objective

To evaluate the quality and structural integrity of the generated datasets before performing business analysis.

## 5.2 Validation Activities

The Python-based data validation process covered:

1. Record count verification.
2. Column validation.
3. Data type verification.
4. Missing-value checks.
5. Duplicate identifier checks.
6. Identifier consistency.
7. Relationship validation.
8. Date-field validation.
9. Numerical data validation.
10. Categorical-value validation.

## 5.3 Validation Results

| Validation Metric | Result |
|---|---:|
| Total Validation Checks | 89 |
| Successful Checks | 89 |
| Failed Checks | 0 |
| Validation Success Rate | 100% |

**89 out of 89 validation checks passed.**

The validation process was performed using Python, Pandas and NumPy.

**Overall Result: PASSED**

---

# 6. MYSQL DATABASE TESTING

## 6.1 Objective

To verify that all seven database tables were created successfully and contained the expected records.

## 6.2 Database Inventory

| Table | Expected Records | Verified Records | Result |
|---|---:|---:|---|
| customers | 500 | 500 | Passed |
| subscriptions | 600 | 600 | Passed |
| product_usage | 7,200 | 7,200 | Passed |
| support_tickets | 1,000 | 1,000 | Passed |
| customer_interactions | 1,500 | 1,500 | Passed |
| renewal_records | 400 | 400 | Passed |
| retention_actions | 400 | 400 | Passed |
| **Total** | **11,600** | **11,600** | **Passed** |

## 6.3 Testing Activities

The following activities were performed:

- Database creation and accessibility verification.
- Table structure verification.
- Column and data type verification.
- Primary identifier verification.
- Record count verification.
- SQL query execution.
- Data retrieval.
- Related customer and subscription record verification.

The SQL table-structure verification returned successful results for all seven tables.

The final database inventory matched the original generated dataset.

**Overall Result: PASSED**

---

# 7. SQL BUSINESS ANALYSIS TESTING

## 7.1 Objective

To verify that SQL queries executed successfully and produced the intended business analysis outputs.

## 7.2 Testing Coverage

The SQL analysis covered all seven Renewal Radar database tables.

The following operations were tested:

- SELECT queries.
- WHERE conditions.
- GROUP BY operations.
- ORDER BY operations.
- Aggregate functions.
- COUNT and SUM calculations.
- Conditional aggregations.
- JOIN operations.
- Customer and subscription relationship analysis.
- Renewal outcome analysis.
- Business metric calculations.

## 7.3 Testing Activities

SQL analysis results were reviewed through MySQL Workbench.

The database table verification queries returned successful results.

The business analysis was performed using the existing relational database.

## 7.4 Testing Results

| Test Area | Result |
|---|---|
| Database connectivity | Passed |
| Table structure verification | Passed |
| Record count verification | Passed |
| SQL query execution | Passed |
| Business aggregations | Passed |
| Related-table analysis | Passed |
| Analytical result verification | Passed |

**Overall Result: PASSED**

---

# 8. SPREADSHEET ANALYSIS TESTING

## 8.1 Objective

To validate the analytical calculations and business summaries developed using LibreOffice Calc.

## 8.2 Workbook Structure

The spreadsheet workbook is named:

**Renewal Radar Excel Analysis**

It contains the following source and analysis sheets:

- Customers.
- Subscriptions.
- Product Usage.
- Support Tickets.
- Customer Interactions.
- Renewal Records.
- Retention Actions.
- Data Quality Checks.
- Customer Subscription Analysis.

## 8.3 Testing Coverage

The spreadsheet testing covered:

- Source data availability.
- Formula execution.
- Customer calculations.
- Subscription calculations.
- Revenue calculations.
- Customer segmentation.
- Acquisition analysis.
- Date-based analysis.
- Lookup operations.
- Charts and visual summaries.

## 8.4 Analytical Areas Validated

### Customer Overview

Customer counts, customer information and related metrics.

### Subscription Overview

Subscription counts, subscription status and billing-related analysis.

### Revenue Analysis

ARR calculations and revenue-related metrics.

### Customer Segmentation

Customer distribution across relevant business categories.

### Acquisition Analysis

Customer acquisition trends and seasonality, including date-based calculations.

## 8.5 Testing Results

The spreadsheet analysis and its calculations were reviewed during the project.

The analytical formulas, lookup operations, business calculations and chart outputs were validated as part of the spreadsheet development process.

| Test Area | Result |
|---|---|
| Source data sheets | Passed |
| Customer analysis | Passed |
| Subscription analysis | Passed |
| Revenue analysis | Passed |
| Customer segmentation | Passed |
| Acquisition analysis | Passed |
| Formula validation | Passed |
| Lookup validation | Passed |
| Chart validation | Passed |

**Overall Result: PASSED**

---

# 9. PYTHON DATA ANALYSIS TESTING

## 9.1 Objective

To validate the Python-based data analysis workflow and its analytical outputs.

## 9.2 Development Environment

The Python analysis used:

- Python.
- Pandas.
- NumPy.
- Matplotlib.
- Jupyter Notebook.

## 9.3 Testing Coverage

The Python analysis included:

1. Dataset loading.
2. Dataset structure inspection.
3. Column information verification.
4. Data preparation.
5. Data type handling.
6. Data aggregation.
7. Customer analysis.
8. Subscription analysis.
9. Revenue analysis.
10. Product usage analysis.
11. Support ticket analysis.
12. Customer interaction analysis.
13. Renewal analysis.
14. Retention analysis.
15. Visualization development.

## 9.4 Data Validation Integration

The Python data validation process reported:

- 89 total validation checks.
- 89 successful checks.
- 0 failed checks.

The analytical calculations and outputs were reviewed during the Python analysis phase.

## 9.5 Testing Results

| Test Area | Result |
|---|---|
| Dataset loading | Passed |
| Data inspection | Passed |
| Data quality validation | Passed |
| Data aggregation | Passed |
| Customer analysis | Passed |
| Subscription analysis | Passed |
| Revenue analysis | Passed |
| Product usage analysis | Passed |
| Support ticket analysis | Passed |
| Renewal analysis | Passed |
| Retention analysis | Passed |
| Visualization validation | Passed |

**Overall Result: PASSED**

---

# 10. POWER BI DASHBOARD TESTING

## 10.1 Objective

To validate the Power BI dashboards and the presentation of business metrics derived from the Renewal Radar datasets.

## 10.2 Dashboard Development

Four Power BI report pages were developed.

The project analysis covers:

- Customer Overview.
- Subscription Overview.
- Revenue Analysis.
- Customer Segmentation and Acquisition Analysis.

## 10.3 Testing Coverage

### Customer Metrics

- Total customers.
- Customer status distribution.
- Customer segmentation.
- Customer acquisition analysis.

### Subscription Metrics

- Total subscriptions.
- Active subscriptions.
- Cancelled and expired subscriptions.
- Billing frequency.
- Subscription plan distribution.

### Revenue Metrics

- Total ARR.
- Active ARR.
- Average ARR.
- Highest ARR.
- Lowest ARR.

### Customer Segmentation

- Customer type.
- Industry.
- Business size.
- Region.
- Subscription plan.
- Billing frequency.

### Acquisition Analysis

- Customer acquisition trends.
- Year-based analysis.
- Month-based analysis.
- Quarter-based analysis.
- Day-of-week analysis.
- Acquisition growth and seasonality.

## 10.4 Testing Results

The four Power BI report pages were developed and their analytical calculations and visuals were reviewed during the project.

The following areas were validated:

| Test Area | Result |
|---|---|
| Four report pages | Passed |
| Customer dashboard visuals | Passed |
| Subscription dashboard visuals | Passed |
| Revenue dashboard visuals | Passed |
| Customer segmentation visuals | Passed |
| Acquisition analysis visuals | Passed |
| DAX measure calculations | Passed |
| Data relationships | Passed |
| Filter and slicer functionality | Passed |
| Dashboard visual presentation | Passed |
| Analytical output verification | Passed |

**Overall Result: PASSED**

---

# 11. STREAMLIT CRM FUNCTIONAL TESTING

## 11.1 Objective

To validate the functionality of the Renewal Radar CRM application developed using Python, Streamlit and MySQL.

## 11.2 CRM Application Components

The CRM includes a central dashboard and seven management modules:

1. CRM Dashboard.
2. Customer Management.
3. Subscription Management.
4. Product Usage Management.
5. Support Ticket Management.
6. Customer Interaction Management.
7. Renewal Management.
8. Retention Action Management.

## 11.3 CRM Dashboard Testing

The main dashboard was tested for:

- MySQL connectivity.
- KPI presentation.
- ARR calculations.
- Customer status chart.
- Subscription status chart.
- Renewal outcome chart.
- Renewal records preview.
- Database inventory.

### Validated Dashboard Values

| KPI | Verified Value |
|---|---:|
| Total Customers | 500 |
| Total Subscriptions | 600 |
| Active Subscriptions | 221 |
| Total ARR | ₹61,456,169.00 |
| Active ARR | ₹19,963,255.00 |
| Renewal Records | 400 |
| Product Usage Records | 7,200 |
| Support Tickets | 1,000 |
| Retention Actions | 400 |

**Result: PASSED**

---

# 12. CUSTOMER MANAGEMENT TESTING

**Database Table:** customers

**Original Record Count:** 500

## Test Cases

| Test ID | Test Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| CRM-C01 | Display customers | 500 records displayed | 500 displayed | Pass |
| CRM-C02 | Search by Customer ID | Matching record displayed | Worked | Pass |
| CRM-C03 | Search by Customer Name | Matching record displayed | Worked | Pass |
| CRM-C04 | View customer profile | Complete profile displayed | Worked | Pass |
| CRM-C05 | View associated subscriptions | Related records displayed | Worked | Pass |
| CRM-C06 | Update customer | Update successful | Worked | Pass |
| CRM-C07 | Add customer | New record inserted | Worked | Pass |
| CRM-C08 | Test record cleanup | Original count restored | 500 verified | Pass |

**Testing Outcome:** All listed customer management test cases passed.

---

# 13. SUBSCRIPTION MANAGEMENT TESTING

**Database Table:** subscriptions

**Original Record Count:** 600

## Test Cases

| Test ID | Test Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| CRM-S01 | Display subscriptions | 600 records displayed | 600 displayed | Pass |
| CRM-S02 | Calculate active subscriptions | Correct count displayed | 221 displayed | Pass |
| CRM-S03 | Calculate Total ARR | Correct ARR displayed | ₹61,456,169.00 | Pass |
| CRM-S04 | Calculate Active ARR | Correct ARR displayed | ₹19,963,255.00 | Pass |
| CRM-S05 | Search subscriptions | Matching records displayed | Worked | Pass |
| CRM-S06 | View subscription profile | Complete details displayed | Worked | Pass |
| CRM-S07 | View customer information | Related customer displayed | Worked | Pass |
| CRM-S08 | Update subscription | Update successful | Worked | Pass |
| CRM-S09 | Add subscription | Insert successful | Worked | Pass |
| CRM-S10 | Test record cleanup | Original count restored | 600 verified | Pass |

**Testing Outcome:** All listed subscription management test cases passed.

---

# 14. PRODUCT USAGE MANAGEMENT TESTING

**Database Table:** product_usage

**Original Record Count:** 7,200

## Test Cases

| Test ID | Test Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| CRM-PU01 | Display usage records | 7,200 records available | Displayed | Pass |
| CRM-PU02 | Customers with usage | Correct customer count | 344 displayed | Pass |
| CRM-PU03 | Average login frequency | Average calculated | Displayed | Pass |
| CRM-PU04 | Display usage trend categories | Three categories | Displayed | Pass |
| CRM-PU05 | Search usage records | Matching records displayed | Worked | Pass |
| CRM-PU06 | View usage profile | Complete details displayed | Worked | Pass |
| CRM-PU07 | View associated customer | Customer details displayed | Worked | Pass |
| CRM-PU08 | View associated subscription | Subscription details displayed | Worked | Pass |
| CRM-PU09 | Add usage record | New record inserted | Worked | Pass |
| CRM-PU10 | Update usage record | Update successful | Worked | Pass |
| CRM-PU11 | Display trend chart | Usage trend chart displayed | Displayed | Pass |
| CRM-PU12 | Test insertion cleanup | Original count restored | 7,200 verified | Pass |

## Original Usage Trend Distribution

| Usage Trend | Records |
|---|---:|
| Declining | 2,724 |
| Stable | 2,256 |
| Increasing | 2,220 |
| **Total** | **7,200** |

**Testing Outcome:** All listed product usage management test cases passed.

---

# 15. SUPPORT TICKET MANAGEMENT TESTING

**Database Table:** support_tickets

**Original Record Count:** 1,000

## Test Cases

| Test ID | Test Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| CRM-ST01 | Display support tickets | 1,000 records | 1,000 displayed | Pass |
| CRM-ST02 | Count open tickets | 229 | 229 | Pass |
| CRM-ST03 | Count in-progress tickets | 244 | 244 | Pass |
| CRM-ST04 | Count closed tickets | 258 | 258 | Pass |
| CRM-ST05 | Count resolved tickets | 269 | 269 | Pass |
| CRM-ST06 | Closed and resolved combined | 527 | 527 | Pass |
| CRM-ST07 | Average resolution time | Average displayed | 255.0 | Pass |
| CRM-ST08 | Search support tickets | Matching records displayed | Worked | Pass |
| CRM-ST09 | View ticket profile | Complete profile displayed | Worked | Pass |
| CRM-ST10 | View customer information | Customer details displayed | Worked | Pass |
| CRM-ST11 | View subscription information | Subscription details displayed | Worked | Pass |
| CRM-ST12 | Add support ticket | New record inserted | Worked | Pass |
| CRM-ST13 | Update support ticket | Update successful | Worked | Pass |
| CRM-ST14 | Test record cleanup | Original count restored | 1,000 verified | Pass |
| CRM-ST15 | Ticket status chart | Four statuses displayed | Displayed | Pass |

**Testing Outcome:** All listed support ticket management test cases passed.

---

# 16. CUSTOMER INTERACTION MANAGEMENT TESTING

**Database Table:** customer_interactions

**Original Record Count:** 1,500

## Test Cases

| Test ID | Test Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| CRM-CI01 | Display interactions | 1,500 records | 1,500 displayed | Pass |
| CRM-CI02 | Customers with interactions | Distinct customer count | 485 displayed | Pass |
| CRM-CI03 | Scheduled follow-ups | Follow-up count | 394 displayed | Pass |
| CRM-CI04 | Search interactions | Matching record displayed | Worked | Pass |
| CRM-CI05 | View interaction profile | Complete profile displayed | Worked | Pass |
| CRM-CI06 | View customer information | Associated customer displayed | Worked | Pass |
| CRM-CI07 | View interaction history | Customer history displayed | Worked | Pass |
| CRM-CI08 | Add interaction | New interaction inserted | Worked | Pass |
| CRM-CI09 | Update interaction | Update successful | Worked | Pass |
| CRM-CI10 | Channel distribution chart | Chart displayed | Displayed | Pass |
| CRM-CI11 | Test record cleanup | Original count restored | 1,500 verified | Pass |

**Testing Outcome:** All listed customer interaction management test cases passed.

---

# 17. RENEWAL MANAGEMENT TESTING

**Database Table:** renewal_records

**Original Record Count:** 400

## Test Cases

| Test ID | Test Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| CRM-R01 | Display renewal records | 400 records | 400 displayed | Pass |
| CRM-R02 | Count renewed | 186 | 186 | Pass |
| CRM-R03 | Count not renewed | 60 | 60 | Pass |
| CRM-R04 | Count pending | 154 | 154 | Pass |
| CRM-R05 | Total renewal ARR | Correct ARR displayed | ₹42,940,606.00 | Pass |
| CRM-R06 | Search renewal records | Matching record displayed | Worked | Pass |
| CRM-R07 | View renewal profile | Complete profile displayed | Worked | Pass |
| CRM-R08 | View associated customer | Customer information displayed | Worked | Pass |
| CRM-R09 | View associated subscription | Subscription information displayed | Worked | Pass |
| CRM-R10 | Add renewal record | New record inserted | Worked | Pass |
| CRM-R11 | Update renewal record | Update successful | Worked | Pass |
| CRM-R12 | Renewal outcome chart | Chart displayed | Displayed | Pass |
| CRM-R13 | Test record cleanup | Original count restored | 400 verified | Pass |

**Testing Outcome:** All listed renewal management test cases passed.

---

# 18. RETENTION ACTION MANAGEMENT TESTING

**Database Table:** retention_actions

**Original Record Count:** 400

## Test Cases

| Test ID | Test Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| CRM-RA01 | Display retention actions | 400 records available | Displayed | Pass |
| CRM-RA02 | Search retention actions | Matching records displayed | Worked | Pass |
| CRM-RA03 | View action profile | Complete details displayed | Worked | Pass |
| CRM-RA04 | View associated customer | Customer details displayed | Worked | Pass |
| CRM-RA05 | View associated subscription | Subscription details displayed | Worked | Pass |
| CRM-RA06 | Add retention action | New record inserted | Worked | Pass |
| CRM-RA07 | Update retention action | Update successful | Worked | Pass |
| CRM-RA08 | View status distribution | Chart displayed | Displayed | Pass |
| CRM-RA09 | Verify original record count | 400 records available | 400 verified | Pass |

**Testing Outcome:** All listed retention action management test cases passed.

---

# 19. CROSS-COMPONENT DATA CONSISTENCY TESTING

## 19.1 Objective

To verify that the same underlying business datasets were used consistently across the database, analytical tools and CRM application.

## 19.2 Validated Business Metrics

| Business Metric | Verified Value |
|---|---:|
| Total Customers | 500 |
| Total Subscriptions | 600 |
| Total ARR | ₹61,456,169.00 |
| Active ARR | ₹19,963,255.00 |
| Active Subscriptions | 221 |
| Product Usage Records | 7,200 |
| Support Tickets | 1,000 |
| Customer Interactions | 1,500 |
| Renewal Records | 400 |
| Retention Actions | 400 |

## 19.3 Relationship Testing

Customer associations were successfully retrieved through the CRM profiles.

The following relationships were tested:

- Customers and subscriptions.
- Customers and product usage.
- Customers and support tickets.
- Customers and interactions.
- Customers and renewal records.
- Customers and retention actions.
- Subscriptions and product usage.
- Subscriptions and support ticket records.
- Subscriptions and renewal records.
- Subscriptions and retention actions.

## 19.4 Testing Results

The original database served as the common source for the analytical and CRM components.

Customer and subscription associations were displayed through the corresponding CRM modules.

Business metrics and relevant analytical outputs were reviewed during their respective development and validation phases.

**Overall Result: PASSED**

---

# 20. GITHUB AND PROJECT DELIVERABLE VERIFICATION

## 20.1 Objective

To verify the availability of project source code, supporting documentation and visual evidence in the GitHub repository.

## 20.2 Verified Activities

The following activities were completed:

- CRM source code committed.
- Seven CRM management modules uploaded.
- CRM implementation documentation uploaded.
- Python dependency file uploaded.
- CRM screenshots uploaded.
- GitHub main branch successfully updated.

## 20.3 CRM Repository Deliverables

| Deliverable | Result |
|---|---|
| Central CRM application | Uploaded |
| Customer Management module | Uploaded |
| Subscription Management module | Uploaded |
| Product Usage Management module | Uploaded |
| Support Ticket Management module | Uploaded |
| Customer Interaction Management module | Uploaded |
| Renewal Management module | Uploaded |
| Retention Action Management module | Uploaded |
| CRM Implementation Documentation | Uploaded |
| Requirements file | Uploaded |
| CRM Screenshots | 27 uploaded |

The repository contains the CRM implementation source code and screenshots demonstrating the application interface and its functionality.

**Overall Result: PASSED**

---

# 21. TESTING RESULTS SUMMARY

## 21.1 Project Component Results

| Project Component | Testing Result |
|---|---|
| Synthetic Data Generation | Passed |
| Data Validation | Passed — 89/89 checks |
| MySQL Database | Passed |
| SQL Business Analysis | Passed |
| Spreadsheet Analysis | Passed |
| Python Data Analysis | Passed |
| Power BI Dashboard Testing | Passed |
| CRM Dashboard | Passed |
| Customer Management | Passed |
| Subscription Management | Passed |
| Product Usage Management | Passed |
| Support Ticket Management | Passed |
| Customer Interaction Management | Passed |
| Renewal Management | Passed |
| Retention Action Management | Passed |
| GitHub CRM Deliverables | Passed |

## 21.2 Final Database Integrity

The final database inventory was verified against the original synthetic dataset.

| Table | Original Records | Final Verified Records | Status |
|---|---:|---:|---|
| Customers | 500 | 500 | Passed |
| Subscriptions | 600 | 600 | Passed |
| Product Usage | 7,200 | 7,200 | Passed |
| Support Tickets | 1,000 | 1,000 | Passed |
| Customer Interactions | 1,500 | 1,500 | Passed |
| Renewal Records | 400 | 400 | Passed |
| Retention Actions | 400 | 400 | Passed |
| **Total** | **11,600** | **11,600** | **Passed** |

**Final database record count: 11,600.**

---

# 22. FINAL UAT ASSESSMENT

The Renewal Radar project successfully completed the planned data validation, database verification, analytical testing and CRM functional testing activities.

The key testing outcomes include:

- All 89 Python data validation checks passed.
- All seven MySQL database tables were verified.
- The complete dataset of 11,600 records was validated.
- SQL analysis and business calculations were tested.
- Spreadsheet calculations, lookups and charts were validated.
- Python analytical workflows and outputs were validated.
- Four Power BI report pages and their analytical outputs were validated.
- The central CRM dashboard was tested.
- All seven CRM management modules were functionally tested.
- Search, profile viewing, record creation and updating operations were tested.
- Customer and subscription relationships were verified.
- All 27 CRM screenshots and the implementation source code were uploaded to GitHub.

The project testing results demonstrate that the implemented analytical and CRM components function according to their intended requirements.

# 23. CONCLUSION

Renewal Radar demonstrates an end-to-end analytical and application development approach for B2B SaaS Customer Success and Renewal Intelligence.

The project integrates synthetic dataset generation, data quality validation, MySQL database management, SQL analysis, spreadsheet analysis, Python analytics, Power BI reporting and a Streamlit-based CRM application.

The seven CRM management modules provide a centralized interface for customer management, subscription tracking, product usage monitoring, support ticket management, customer interaction tracking, renewal management and retention activities.

The project completed its data validation, database inventory verification and functional CRM testing activities successfully.

The final database contains 11,600 synthetic records across seven relational tables, with all original record counts verified.

The resulting solution demonstrates the practical application of Business Analysis, Data Analytics, database management, business intelligence and CRM functionality within a unified B2B SaaS Customer Success project.

**Project:** Renewal Radar — B2B SaaS Customer Success & Renewal Intelligence System

**Testing Document:** Project UAT & Testing Report

**Total Database Records:** 11,600

**Data Validation:** 89/89 Checks Passed

**CRM Management Modules:** 7 + Central Dashboard

**Overall Testing Outcome:** Successfully Validated

---

*End of Renewal Radar Project UAT & Testing Report.*