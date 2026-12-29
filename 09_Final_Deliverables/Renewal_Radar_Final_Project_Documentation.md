# RENEWAL RADAR
# FINAL PROJECT DOCUMENTATION

**Project Title:** Renewal Radar — B2B SaaS Customer Success & Renewal Intelligence System

**Project Domain:** Business Analytics | Customer Success | SaaS Analytics | Business Intelligence

**Technologies:** LibreOffice Calc, MySQL, SQL, Python, Pandas, NumPy, Matplotlib, Power BI and Streamlit

**Database:** renewal_radar

**Total Synthetic Records:** 11,600

**CRM Management Modules:** 7 + Central Dashboard

**Project Status:** Core analytical and application components implemented and validated.

---

# 1. EXECUTIVE SUMMARY

Renewal Radar is a B2B SaaS Customer Success and Renewal Intelligence System developed to analyze customer information, subscription performance, product engagement, support activities, customer interactions, renewal outcomes and retention opportunities.

The project combines business analysis, relational database management, data analytics, business intelligence and CRM application development into a unified solution.

A synthetic business dataset containing 11,600 records was generated across seven related database tables.

The datasets were processed and analyzed using LibreOffice Calc, MySQL, SQL and Python. Power BI was used to develop interactive business intelligence dashboards, while Python and Streamlit were used to develop a CRM alternative application.

The final CRM application includes a central dashboard and seven management modules, providing functionality for customer searching, profile viewing, associated-record retrieval, record creation and updating.

The project demonstrates the application of analytical and technical skills to a realistic B2B SaaS Customer Success business scenario.

# 2. BUSINESS UNDERSTANDING

## 2.1 Business Background

Customer Success is an important function in subscription-based businesses because customer engagement, subscription performance, support experience and renewal decisions influence recurring revenue.

B2B SaaS organizations manage information across multiple operational areas, including customer profiles, subscriptions, product usage, support requests, customer communications, renewals and retention activities.

Analyzing these areas together can provide better visibility into customer relationships and business performance.

Renewal Radar was developed as a business analytics solution to bring these operational and analytical areas together.

## 2.2 Problem Statement

A B2B SaaS organization needs a structured approach to understanding customer health, subscription performance, engagement patterns, renewal risks and retention activities.

Without a consolidated analytical view, it becomes difficult to:

- Understand customer distribution and business profiles.
- Monitor subscription statuses and recurring revenue.
- Identify changes in product engagement.
- Review customer support activity.
- Track customer communications and follow-ups.
- Monitor renewal outcomes.
- Organize retention actions.
- Identify areas requiring Customer Success attention.

Renewal Radar addresses these requirements through relational data management, analytical reporting and CRM functionality.

## 2.3 Business Objectives

The main objectives were:

1. Develop a structured database containing customer and subscription-related information.
2. Analyze customer profiles and segmentation.
3. Evaluate subscription distribution and recurring revenue.
4. Examine customer acquisition patterns.
5. Monitor product engagement and usage trends.
6. Analyze support ticket activity and resolution information.
7. Review customer interactions and follow-up activities.
8. Evaluate renewal outcomes and renewal revenue.
9. Organize retention actions and customer-related concerns.
10. Develop dashboards and an application interface to support business visibility and operational record management.

## 2.4 Project Scope

The project covers:

- Business understanding and requirements.
- Data design and preparation.
- Synthetic dataset generation.
- Data validation.
- MySQL database development.
- SQL business analysis.
- Spreadsheet analysis.
- Python data analysis.
- Power BI dashboard development.
- CRM alternative application development.
- Testing and documentation.

# 3. BUSINESS REQUIREMENTS

## 3.1 Functional Requirements

The analytical solution was designed to provide the following capabilities.

| Requirement ID | Requirement |
|---|---|
| BR-01 | Maintain structured customer information. |
| BR-02 | Track subscriptions and subscription statuses. |
| BR-03 | Analyze ARR and subscription performance. |
| BR-04 | Analyze customer segmentation. |
| BR-05 | Evaluate customer acquisition patterns. |
| BR-06 | Monitor product usage and engagement. |
| BR-07 | Track customer support tickets. |
| BR-08 | Maintain customer communication history. |
| BR-09 | Monitor subscription renewal outcomes. |
| BR-10 | Organize customer retention actions. |
| BR-11 | Provide analytical dashboards and business metrics. |
| BR-12 | Provide a CRM interface for accessing and maintaining business records. |

## 3.2 Analytical Requirements

The analytical components were designed to support:

- Customer distribution analysis.
- Subscription status analysis.
- ARR analysis.
- Customer segmentation.
- Acquisition trend and seasonality analysis.
- Product usage trend analysis.
- Support ticket status analysis.
- Customer interaction analysis.
- Renewal outcome analysis.
- Retention action monitoring.

# 4. DATA DESIGN AND DATABASE DEVELOPMENT

## 4.1 Database Overview

The project uses a relational MySQL database named:

`renewal_radar`

The database contains seven interconnected tables.

Each table stores information belonging to a specific business area.

## 4.2 Database Inventory

| Table | Description | Records |
|---|---|---:|
| Customers | Customer profiles and business information | 500 |
| Subscriptions | Subscription plans, billing and ARR | 600 |
| Product Usage | Product activity and engagement | 7,200 |
| Support Tickets | Support requests and resolution information | 1,000 |
| Customer Interactions | Communication history and follow-ups | 1,500 |
| Renewal Records | Renewal dates, decisions and outcomes | 400 |
| Retention Actions | Customer concerns and retention activities | 400 |
| **Total** | | **11,600** |

## 4.3 Key Database Relationships

The database uses Customer_ID and Subscription_ID to associate related business records.

**Customer relationships:**

Customers are associated with:

- Subscriptions.
- Product Usage.
- Support Tickets.
- Customer Interactions.
- Renewal Records.
- Retention Actions.

**Subscription relationships:**

Subscriptions are associated with:

- Product Usage.
- Support Tickets.
- Renewal Records.
- Retention Actions.

These relationships allow customer and subscription information to be retrieved alongside related business records.

# 5. SYNTHETIC DATA GENERATION

## 5.1 Objective

Synthetic datasets were generated to represent a realistic B2B SaaS business environment without relying on actual customer information.

The datasets contain structured customer, subscription, usage, support, interaction, renewal and retention information.

## 5.2 Generated Datasets

| Dataset | Records | Purpose |
|---|---:|---|
| Customers | 500 | Customer profiles and segmentation |
| Subscriptions | 600 | Subscription and billing analysis |
| Product Usage | 7,200 | Customer engagement analysis |
| Support Tickets | 1,000 | Support performance analysis |
| Customer Interactions | 1,500 | Customer communication analysis |
| Renewal Records | 400 | Renewal performance analysis |
| Retention Actions | 400 | Retention activity analysis |
| **Total** | **11,600** | |

## 5.3 Data Characteristics

The generated datasets contain different types of information:

- Unique identifiers.
- Customer and subscription information.
- Categorical attributes.
- Numerical measures.
- Dates and reporting periods.
- Business statuses.
- Renewal outcomes.
- Customer engagement indicators.
- Retention action details.

The datasets were prepared for database loading and subsequent analysis.

# 6. DATA QUALITY VALIDATION

## 6.1 Objective

To verify the structural integrity and quality of the generated datasets before analytical processing.

## 6.2 Validation Activities

The Python-based validation process covered:

- Record count verification.
- Column validation.
- Data type verification.
- Missing-value checks.
- Duplicate identifier checks.
- Identifier consistency.
- Relationship validation.
- Date-field validation.
- Numerical data validation.
- Categorical-value validation.

## 6.3 Validation Results

| Validation Metric | Result |
|---|---:|
| Total Validation Checks | 89 |
| Successful Checks | 89 |
| Failed Checks | 0 |
| Success Rate | 100% |

**Outcome:** All 89 validation checks passed.

The validation process used Python, Pandas and NumPy.

# 7. SQL AND DATABASE ANALYSIS

## 7.1 Objective

SQL was used to retrieve, transform, aggregate and analyze information stored in the MySQL database.

## 7.2 SQL Techniques

The analysis incorporated:

- SELECT statements.
- WHERE conditions.
- GROUP BY.
- ORDER BY.
- Aggregate functions.
- COUNT and SUM.
- Conditional aggregations.
- JOIN operations.
- Customer and subscription relationship analysis.
- Business metric calculations.

## 7.3 Business Analysis Areas

SQL was used to examine:

1. Customer distribution and status.
2. Subscription counts and statuses.
3. Billing frequency and subscription plans.
4. ARR and revenue-related information.
5. Product usage trends.
6. Support ticket distribution.
7. Customer interactions.
8. Renewal outcomes.
9. Retention action information.

## 7.4 Database Verification

The seven database tables were checked against the expected record counts.

All seven tables matched the original dataset inventory of 11,600 records.

**Outcome:** SQL analysis and database verification completed successfully.

# 8. SPREADSHEET ANALYSIS — LIBREOFFICE CALC

## 8.1 Objective

Spreadsheet analysis was performed to organize the generated datasets, perform business calculations and create analytical summaries.

## 8.2 Workbook

**Workbook Name:** Renewal Radar Excel Analysis

The workbook contains source data and analysis sheets.

### Source and Supporting Sheets

- Customers.
- Subscriptions.
- Product Usage.
- Support Tickets.
- Customer Interactions.
- Renewal Records.
- Retention Actions.
- Data Quality Checks.

### Analysis Sheet

- Customer Subscription Analysis.

## 8.3 Analytical Areas

### Customer Overview

Analyzes customer counts and customer distribution.

### Subscription Overview

Examines subscription counts, statuses and billing frequencies.

### Revenue Analysis

Calculates ARR-related metrics and subscription revenue summaries.

### Customer Segmentation

Examines customer distribution across relevant business categories.

### Acquisition Analysis

Evaluates acquisition patterns using date-based analysis, including year, month, quarter and day-of-week dimensions.

## 8.4 Spreadsheet Techniques

The analysis involved spreadsheet functions and techniques such as:

- Conditional calculations.
- Aggregations.
- Lookup functions.
- Date calculations.
- Data filtering.
- Sorting.
- Data validation.
- Conditional formatting.
- Charts and visual summaries.

**Outcome:** Spreadsheet-based customer, subscription, revenue, segmentation and acquisition analysis was developed and validated.

# 9. PYTHON DATA ANALYSIS

## 9.1 Objective

Python was used to process the generated datasets, perform analytical calculations and develop visual representations of business information.

## 9.2 Technology Stack

- Python.
- Pandas.
- NumPy.
- Matplotlib.
- Jupyter Notebook.

## 9.3 Analysis Workflow

The Python analysis included:

1. Dataset loading.
2. Dataset inspection.
3. Data type inspection.
4. Data preparation.
5. Data aggregation.
6. Customer analysis.
7. Subscription analysis.
8. Revenue analysis.
9. Product usage analysis.
10. Support ticket analysis.
11. Customer interaction analysis.
12. Renewal analysis.
13. Retention analysis.
14. Visualization development.

## 9.4 Analytical Coverage

The Python workflow supported the analysis of the seven generated datasets and their business attributes.

The analysis helped examine customer and subscription information, engagement patterns, support activity, renewal outcomes and retention activities.

The separate data validation process achieved 89 successful checks out of 89.

**Outcome:** Python data analysis and visualization work completed and validated.

# 10. POWER BI BUSINESS INTELLIGENCE

## 10.1 Objective

Power BI was used to present analytical findings through interactive business intelligence reports.

Four report pages were developed.

## 10.2 Dashboard Pages

### Page 1 — Customer Overview

Focuses on:

- Total customers.
- Customer status distribution.
- Customer type.
- Customer segmentation.
- Customer acquisition information.

### Page 2 — Subscription Overview

Focuses on:

- Total subscriptions.
- Active subscriptions.
- Cancelled and expired subscriptions.
- Subscription plans.
- Billing frequencies.
- Subscription distribution.

### Page 3 — Revenue Analysis

Focuses on:

- Total ARR.
- Active ARR.
- Average ARR.
- Highest ARR.
- Lowest ARR.
- Revenue-related comparisons.

### Page 4 — Customer Segmentation and Acquisition Analysis

Focuses on:

- Customer type.
- Industry.
- Business size.
- Region.
- Acquisition year.
- Acquisition month.
- Acquisition quarter.
- Acquisition day of the week.
- Acquisition growth and seasonality.

## 10.3 Business Intelligence Capabilities

The dashboards provide a visual representation of customer, subscription, revenue and acquisition information.

They support business exploration through report visuals and applicable filters and slicers.

**Outcome:** Four Power BI report pages developed and their analytical outputs validated.

# 11. CRM ALTERNATIVE IMPLEMENTATION

## 11.1 Overview

The CRM component was initially planned around Salesforce.

During implementation, technical difficulties were encountered with the Salesforce data import process and subscription record handling.

An alternative application was therefore developed using Python, Streamlit and MySQL.

The existing MySQL database was reused, avoiding unnecessary duplication of dataset preparation and analysis.

The final CRM implementation consists of a central dashboard and seven management modules.

## 11.2 Technology Stack

| Technology | Purpose |
|---|---|
| Python | Application logic |
| Streamlit | Browser-based interface |
| MySQL | Database |
| MySQL Connector | Database connectivity |
| Pandas | Data handling and presentation |

## 11.3 CRM Dashboard

The central dashboard displays:

- Total Customers.
- Total Subscriptions.
- Active Subscriptions.
- Total ARR.
- Active ARR.
- Renewal Records.
- Product Usage Records.
- Support Tickets.
- Retention Actions.
- Customer status distribution.
- Subscription status distribution.
- Renewal outcome distribution.
- Renewal record preview.
- Database inventory.

### Validated Dashboard Metrics

| KPI | Value |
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

## 11.4 Customer Management

Provides:

- Customer searching by ID and name.
- Complete customer profile viewing.
- Associated subscription information.
- Customer creation.
- Customer updating.

## 11.5 Subscription Management

Provides:

- Subscription searching.
- Complete subscription profiles.
- Associated customer information.
- Subscription creation.
- Subscription updating.
- Total ARR and Active ARR metrics.

## 11.6 Product Usage Management

Provides:

- Usage record searching.
- Product usage profiles.
- Associated customer information.
- Associated subscription information.
- Usage record creation.
- Usage record updating.
- Usage trend distribution.

## 11.7 Support Ticket Management

Provides:

- Ticket searching.
- Complete support ticket profiles.
- Associated customer information.
- Associated subscription information.
- Ticket creation.
- Ticket updating.
- Ticket status distribution.

## 11.8 Customer Interaction Management

Provides:

- Interaction searching.
- Interaction profiles.
- Associated customer information.
- Customer interaction history.
- Interaction creation.
- Interaction updating.
- Follow-up scheduling.
- Interaction channel distribution.

## 11.9 Renewal Management

Provides:

- Renewal record searching.
- Renewal profiles.
- Associated customer information.
- Associated subscription information.
- Renewal record creation.
- Renewal record updating.
- Renewal outcome and ARR tracking.
- Renewal outcome distribution.

## 11.10 Retention Action Management

Provides:

- Retention action searching.
- Complete action profiles.
- Associated customer information.
- Associated subscription information.
- Retention action creation.
- Retention action updating.
- Priority and ownership management.
- Due date and completion tracking.
- Retention action status distribution.

## 11.11 CRM Functional Testing

The following capabilities were tested across the management modules:

- Displaying existing records.
- Searching using relevant identifiers and names.
- Viewing complete profiles.
- Retrieving associated business information.
- Creating new records.
- Updating existing records.
- Displaying charts and business summaries.

The CRUD operations implemented in the application include Create, Read and Update. Deletion was not included as a standard application feature.

The seven management modules were manually tested through the Streamlit interface.

**Outcome:** The CRM alternative was implemented and its principal functionalities were tested successfully.

# 12. KEY BUSINESS FINDINGS

The following figures summarize important results obtained from the Renewal Radar datasets and analytical work.

## 12.1 Customer Distribution

| Customer Status | Records |
|---|---:|
| Active | 236 |
| Inactive | 264 |
| **Total** | **500** |

Customer type distribution:

| Customer Type | Records |
|---|---:|
| Customer | 230 |
| Prospect | 270 |
| **Total** | **500** |

## 12.2 Subscription Distribution

| Subscription Plan | Records |
|---|---:|
| Basic | 204 |
| Enterprise | 221 |
| Professional | 175 |
| **Total** | **600** |

Billing frequency distribution:

| Billing Frequency | Records |
|---|---:|
| Annual | 201 |
| Monthly | 209 |
| Quarterly | 190 |
| **Total** | **600** |

Active subscriptions: **221**.

## 12.3 Revenue Metrics

| Metric | Value |
|---|---:|
| Total ARR | ₹61,456,169.00 |
| Active ARR | ₹19,963,255.00 |
| Total Renewal ARR | ₹42,940,606.00 |

These metrics represent their respective measures and reporting populations.

## 12.4 Product Usage Trends

| Usage Trend | Records |
|---|---:|
| Declining | 2,724 |
| Stable | 2,256 |
| Increasing | 2,220 |
| **Total** | **7,200** |

Customers with usage records: **344**.

## 12.5 Support Ticket Analysis

| Ticket Status | Records |
|---|---:|
| Open | 229 |
| In Progress | 244 |
| Closed | 258 |
| Resolved | 269 |
| **Total** | **1,000** |

Closed and resolved tickets combined: **527**.

Average recorded resolution time displayed in the CRM: **255.0**.

## 12.6 Customer Interaction Analysis

| Metric | Value |
|---|---:|
| Total Interactions | 1,500 |
| Customers with Interactions | 485 |
| Scheduled Follow-ups | 394 |

## 12.7 Renewal Analysis

| Renewal Outcome | Records |
|---|---:|
| Renewed | 186 |
| Not Renewed | 60 |
| Pending | 154 |
| **Total** | **400** |

Total Renewal ARR: **₹42,940,606.00**.

## 12.8 Retention Actions

The dataset contains **400 retention action records** covering customer concerns, recommended actions, priorities, responsibilities, departments, due dates, statuses and outcomes.

# 13. PROJECT TESTING AND VALIDATION SUMMARY

Testing and validation were performed across the project components.

| Component | Validation Outcome |
|---|---|
| Synthetic Data Generation | Passed |
| Data Quality Validation | 89/89 Checks Passed |
| MySQL Database | Seven tables and 11,600 records verified |
| SQL Analysis | Completed and validated |
| Spreadsheet Analysis | Completed and validated |
| Python Analysis | Completed and validated |
| Power BI Dashboards | Four report pages developed and validated |
| CRM Dashboard | Tested |
| Customer Management | Tested |
| Subscription Management | Tested |
| Product Usage Management | Tested |
| Support Ticket Management | Tested |
| Customer Interaction Management | Tested |
| Renewal Management | Tested |
| Retention Action Management | Tested |
| GitHub CRM Source Code | Uploaded |
| CRM Screenshot Gallery | 27 screenshots uploaded |

## 13.1 Final Database Verification

| Table | Verified Records |
|---|---:|
| Customers | 500 |
| Subscriptions | 600 |
| Product Usage | 7,200 |
| Support Tickets | 1,000 |
| Customer Interactions | 1,500 |
| Renewal Records | 400 |
| Retention Actions | 400 |
| **Total** | **11,600** |

All seven database tables matched the original generated dataset counts.

# 14. FINAL PROJECT DELIVERABLES

The Renewal Radar project includes the following deliverables.

| Deliverable | Technology | Description |
|---|---|---|
| Business Understanding | Business Analysis | Project objectives, problem statement and scope |
| Data Design and Preparation | Database Design | Structured datasets and relational data model |
| Synthetic Dataset Generation | Python | Seven generated business datasets |
| Data Validation | Python, Pandas and NumPy | 89 successful validation checks |
| Database Development | MySQL | Seven relational database tables |
| SQL Analysis | MySQL | Business queries and analytical calculations |
| Spreadsheet Analysis | LibreOffice Calc | Customer, subscription, revenue and acquisition analysis |
| Python Analysis | Python | Data processing, calculations and visualizations |
| Business Intelligence | Power BI | Four analytical report pages |
| CRM Implementation | Python and Streamlit | Central dashboard and seven management modules |
| UAT Documentation | Markdown | Project-wide testing and validation report |
| CRM Documentation | Markdown | CRM implementation documentation |
| Application Screenshots | PNG | 27 screenshots demonstrating the CRM |

# 15. BUSINESS VALUE AND PROJECT OUTCOME

Renewal Radar demonstrates how data from different Customer Success activities can be organized and analyzed to support business visibility and operational decision-making.

The project provides several analytical and operational benefits.

### Customer Visibility

Provides a structured view of customer profiles, customer types, business categories and customer statuses.

### Subscription Intelligence

Helps examine subscription plans, billing frequency, subscription statuses and recurring revenue.

### Revenue Visibility

Provides access to ARR-related measures and subscription revenue information.

### Customer Engagement

Allows product usage patterns and customer activity to be examined.

### Support Monitoring

Makes customer support activity, priority, resolution and feedback information accessible.

### Communication Management

Provides a structured view of customer interactions, communication channels and follow-up schedules.

### Renewal Intelligence

Provides visibility into renewal records, renewal decisions, outcomes and renewal revenue.

### Retention Management

Organizes customer concerns, recommended actions, ownership and completion information.

### Integrated Analytical View

Combines spreadsheet analysis, SQL, Python, Power BI and CRM functionality within a single business project.

# 16. PROJECT TECHNOLOGY DECISION

Salesforce was initially considered for the CRM component.

During implementation, difficulties were encountered with the Salesforce import process and subscription record handling.

The final CRM solution was developed using Python, Streamlit and MySQL.

This approach reused the existing relational database and enabled the completion of the required customer management functionalities.

The final implementation therefore uses:

**Python + Streamlit + MySQL**

The Salesforce implementation was not retained as the final operational CRM solution.

# 17. PROJECT REPOSITORY

**GitHub Repository:**

https://github.com/sofiya-s-joy/Renewal-Radar

The repository contains the project's analytical components, CRM source code, documentation and visual evidence.

### Key Documentation

- CRM Alternative Implementation Documentation.
- Project UAT and Testing Report.
- Final Project Documentation.

### CRM Visual Evidence

The CRM implementation includes a gallery of 27 screenshots demonstrating:

- The central dashboard.
- Customer management.
- Subscription management.
- Product usage management.
- Support ticket management.
- Customer interaction management.
- Renewal management.
- Retention action management.

The screenshots provide visual evidence of the application interface and its implemented features.

# 18. CONCLUSION

Renewal Radar demonstrates an integrated approach to Business Analysis, Data Analytics, Database Management, Business Intelligence and CRM application development within a B2B SaaS Customer Success environment.

The project began with business understanding and structured data preparation, followed by synthetic dataset generation, quality validation and relational database development.

The datasets were analyzed through SQL, LibreOffice Calc and Python. Power BI was used to develop four business intelligence report pages.

A Streamlit-based CRM alternative was also developed, providing a central dashboard and seven management modules for customer, subscription, usage, support, interaction, renewal and retention information.

The final MySQL database contains 11,600 synthetic records across seven related tables, with all original table counts verified.

The project combines analytical thinking, business requirements, data interpretation, relational database concepts, visualization and practical application development.

It demonstrates how multiple business data sources can be transformed into structured information and operational tools that support Customer Success and Renewal Intelligence.

---

**Project:** Renewal Radar — B2B SaaS Customer Success & Renewal Intelligence System

**Project Domain:** Business Analysis and Business Analytics

**Database Records:** 11,600

**Data Validation:** 89/89 Checks Passed

**Power BI Report Pages:** 4

**CRM Management Modules:** 7 + Central Dashboard

**Final Technology Stack:** LibreOffice Calc, MySQL, SQL, Python, Pandas, NumPy, Matplotlib, Power BI and Streamlit

**Project Outcome:** Integrated business analytics and CRM solution implemented and validated.

---

*End of Renewal Radar Final Project Documentation.*