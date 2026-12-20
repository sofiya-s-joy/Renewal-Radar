# Renewal Radar – Data Validation Report

## 1. Report Overview

### 1.1 Project Name
Renewal Radar – B2B SaaS Customer Success & Renewal Intelligence System

### 1.2 Organization
VertexCloud Solutions (Fictional Organization)

### 1.3 Report Purpose
This report documents the validation activities performed on the seven synthetic datasets developed for the Renewal Radar project.

The purpose of validation was to verify that the generated datasets meet the defined data requirements, maintain relational integrity, follow expected business rules, and contain consistent and usable information for subsequent SQL analysis, Python analysis, and Power BI reporting.

### 1.4 Validation Approach
Validation was performed using Python and the Pandas library through a dedicated validation script.

The validation process covered:
- Dataset record counts and primary key uniqueness.
- Foreign key integrity and customer-subscription relationships.
- Date and timeline consistency.
- Mandatory field completeness.
- Numerical value validity.
- Approved category values.
- Business-rule consistency.
- Cross-dataset relationship and date alignment.

### 1.5 Data Source
All seven datasets used in this validation process were synthetically generated for portfolio demonstration purposes.

No real customer records or confidential business information were used.

## 2. Datasets Covered

The validation process covered seven interconnected datasets representing the customer lifecycle, subscription activity, product engagement, support operations, customer interactions, renewal outcomes, and retention activities.

| No. | Dataset | Expected Records | Primary Key |
|---|---|---:|---|
| 1 | Customers | 500 | Customer_ID |
| 2 | Subscriptions | 600 | Subscription_ID |
| 3 | Product_Usage | 7,200 | Usage_Record_ID |
| 4 | Support_Tickets | 1,000 | Support_Ticket_ID |
| 5 | Customer_Interactions | 1,500 | Interaction_ID |
| 6 | Renewal_Records | 400 | Renewal_ID |
| 7 | Retention_Actions | 400 | Retention_Action_ID |
| | **Total** | **11,600** | |

### 2.1 Dataset Validation Scope

Each dataset was checked against its expected record count and primary key definition.

Additional validation was performed across related datasets to confirm that customer and subscription references were consistent.

All seven datasets were successfully loaded into Python using Pandas for validation. 

## 3. Record Count and Primary Key Validation

### 3.1 Record Count Validation

Each dataset was checked to confirm that its actual record count matched the expected dataset size defined during synthetic data generation.

**Validation Result: PASS**

All seven datasets contained the expected number of records.

### 3.2 Primary Key Uniqueness

Primary key columns were checked for duplicate values to ensure that each record could be uniquely identified.

The following primary keys were validated:

- Customers: Customer_ID
- Subscriptions: Subscription_ID
- Product_Usage: Usage_Record_ID
- Support_Tickets: Support_Ticket_ID
- Customer_Interactions: Interaction_ID
- Renewal_Records: Renewal_ID
- Retention_Actions: Retention_Action_ID

**Validation Result: PASS**

All seven primary key columns contained unique values, with no duplicate primary key records detected.

### 3.3 Overall Result

- Expected total records: 11,600
- Actual total records: 11,600
- Dataset record count checks passed: 7/7
- Primary key uniqueness checks passed: 7/7

The record count and primary key validation confirmed that all datasets met their defined structural requirements.

## 4. Foreign Key and Relationship Validation

### 4.1 Foreign Key Integrity

Foreign key values were checked against their corresponding parent datasets to ensure that all referenced customer and subscription records existed.

The following relationships were validated:

- Subscriptions → Customers
- Product_Usage → Customers
- Support_Tickets → Customers
- Customer_Interactions → Customers
- Renewal_Records → Customers
- Retention_Actions → Customers
- Product_Usage → Subscriptions
- Support_Tickets → Subscriptions
- Renewal_Records → Subscriptions
- Retention_Actions → Subscriptions

**Validation Result: PASS**

All foreign key references matched existing records in their respective parent datasets.

### 4.2 Customer-Subscription Relationship Integrity

For datasets containing both Customer_ID and Subscription_ID, additional checks were performed to confirm that each subscription belonged to the customer associated with the record.

This validation covered:

- Product_Usage
- Support_Tickets
- Renewal_Records
- Retention_Actions

**Validation Result: PASS**

All customer-subscription combinations were consistent. No mismatched relationships were detected.

### 4.3 Overall Result

- Customer foreign key checks passed: 6/6
- Subscription foreign key checks passed: 4/4
- Customer-subscription relationship checks passed: 4/4

The validation confirmed that the datasets maintained referential integrity and consistent customer-subscription relationships.

## 5. Date and Timeline Validation

### 5.1 Validation Objective

Date fields across the seven datasets were checked to identify invalid dates, inconsistent timelines, and records that violated the defined chronological rules.

### 5.2 Validation Checks Performed

The following checks were completed:

1. Customer creation dates were verified to ensure they were valid and not in the future.
2. Subscription start dates were checked to ensure they occurred before subscription end dates.
3. Product usage reporting periods were verified to begin on the first day of each month.
4. Product usage activity dates were checked against their corresponding reporting periods.
5. Support ticket creation and resolution dates were checked for chronological consistency.
6. Customer interaction dates and follow-up dates were checked for logical consistency.
7. Renewal due dates and decision dates were checked for logical consistency.
8. Retention action due dates and completion dates were checked for logical consistency.

### 5.3 Validation Result

**PASS — 8/8 checks passed.**

No date or timeline inconsistencies were detected by the validation checks.

The date validation confirmed that the datasets followed the defined chronological and business-date requirements.


## 6. Missing Value and Numerical Validation

### 6.1 Mandatory Field Completeness

Mandatory fields across all seven datasets were checked for missing values.

The validation covered:
- Customers
- Subscriptions
- Product_Usage
- Support_Tickets
- Customer_Interactions
- Renewal_Records
- Retention_Actions

**Validation Result: PASS — 7/7 checks passed.**

No missing values were detected in the defined mandatory fields.

Optional fields were allowed to contain missing values where permitted by the data dictionary.

### 6.2 Numerical Value Validation

Numerical fields were checked to ensure that values did not fall below zero.

The following fields were validated:

| Dataset | Numerical Field |
|---|---|
| Subscriptions | ARR |
| Renewal_Records | Renewal_ARR |
| Product_Usage | Login_Frequency |
| Product_Usage | Active_Users |
| Product_Usage | Feature_Usage |
| Support_Tickets | Resolution_Time |

**Validation Result: PASS — 6/6 checks passed.**

No negative values were detected in the validated numerical fields.

### 6.3 Overall Result

- Mandatory field completeness checks: 7/7 passed.
- Numerical validity checks: 6/6 passed.

The validation confirmed that mandatory fields were populated and the checked numerical measures contained valid non-negative values.

## 7. Category and Business-Rule Validation

### 7.1 Approved Category Validation

Categorical fields were checked against their predefined allowed values to ensure consistency across the datasets.

The validation covered:

- Customer_Type, Customer_Status, and Business_Size.
- Subscription_Plan, Billing_Frequency, and Subscription_Status.
- Usage_Trend.
- Ticket_Priority and Ticket_Status.
- Interaction_Channel and Interaction_Outcome.
- Renewal_Outcome.
- Action_Priority, Action_Status, and Department.

**Validation Result: PASS — 15/15 category checks passed.**

No invalid category values were detected.

### 7.2 Product Usage Uniqueness

Product usage records were checked for duplicate combinations of Subscription_ID and Reporting_Period.

This ensured that each subscription had no more than one usage record for the same reporting month.

**Validation Result: PASS**

No duplicate subscription-month combinations were detected.

### 7.3 Overall Result

- Approved category checks: 15/15 passed.
- Product usage subscription-month uniqueness: Passed.

All tested categorical values followed the approved definitions, and monthly usage records maintained the required uniqueness.

## 8. Cross-Dataset and Advanced Business-Rule Validation

### 8.1 Subscription Usage Coverage

Each subscription was checked to confirm that exactly 12 monthly Product_Usage records existed.

**Validation Result: PASS — 600/600 subscriptions validated.**

### 8.2 Renewal Decision Consistency

Renewal records were checked to ensure that:
- Pending renewals did not contain decision dates.
- Renewed and Not Renewed records contained decision dates.

**Validation Result: PASS — 2/2 checks passed.**

### 8.3 Non-Renewal Reason Validation

Renewal outcomes were checked against the availability of non-renewal reasons.

- Not Renewed records contained a non-renewal reason.
- Renewed and Pending records did not contain non-renewal reasons.

**Validation Result: PASS — 2/2 checks passed.**

### 8.4 Support Ticket Resolution Consistency

Support ticket statuses were checked against their resolution dates and resolution times.

- Resolved and Closed tickets contained resolution dates and resolution times.
- Open and In Progress tickets did not contain resolution dates or resolution times.

**Validation Result: PASS — 4/4 checks passed.**

### 8.5 Retention Action Consistency

Retention action statuses were checked against their completion dates and outcomes.

- Completed actions contained completion dates and outcomes.
- Planned and In Progress actions did not contain completion dates or outcomes.

**Validation Result: PASS — 4/4 checks passed.**

### 8.6 Product Usage Activity Consistency

Product usage metrics were checked against the availability of last activity dates.

- Records with zero usage metrics did not contain last activity dates.
- Records with usage contained last activity dates.

**Validation Result: PASS — 2/2 checks passed.**

### 8.7 Retention Action Date Consistency

Retention action completion dates were checked to ensure that:
- Completed actions were not recorded as completed before their due dates.
- Completion dates were not in the future.

**Validation Result: PASS — 2/2 checks passed.**

### 8.8 Renewal Date Consistency

Renewal decision dates were checked to ensure that:
- Decisions did not occur before renewal due dates.
- Decision dates were not in the future.

**Validation Result: PASS — 2/2 checks passed.**

### 8.9 Customer-Subscription Relationship Consistency

Product usage records were checked to confirm that each Customer_ID matched the customer associated with its Subscription_ID.

**Validation Result: PASS**

No mismatched customer-subscription relationships were detected.

### 8.10 Renewal and Subscription Date Alignment

Renewal due dates were compared with the corresponding subscription end dates.

**Validation Result: PASS**

All 400 renewal records matched their associated subscription end dates.

### 8.11 Support and Retention Relationship Consistency

Support Tickets and Retention Actions were checked to confirm that their optional subscription references belonged to the associated customers.

**Validation Result: PASS — 2/2 checks passed.**

### 8.12 Overall Result

All cross-dataset and advanced business-rule validation checks passed.

No inconsistencies were detected in the tested conditions.

## 9. Overall Validation Summary

### 9.1 Validation Results

The complete Python validation script was executed successfully against all seven synthetic datasets.

The following results were recorded:

| Validation Category | Checks Passed |
|---|---:|
| Record count and primary key validation | 14/14 |
| Foreign key and relationship validation | 14/14 |
| Date and timeline validation | 8/8 |
| Mandatory field completeness | 7/7 |
| Numerical value validation | 6/6 |
| Category and product usage uniqueness | 16/16 |
| Advanced business-rule and cross-dataset validation | 24/24 |
| **Total** | **89/89** |

### 9.2 Dataset Validation Outcome

- Total datasets validated: 7
- Total records validated: 11,600
- Validation checks passed: 89
- Validation checks failed: 0
- Overall validation status: PASS

### 9.3 Conclusion

All seven synthetic datasets successfully passed the implemented validation checks.

The validation confirmed that the datasets met their defined record count requirements, maintained primary and foreign key integrity, followed the tested date and business rules, and contained consistent categorical and numerical values.

The validated datasets are suitable for proceeding to the subsequent SQL analysis, Python-based analysis, and Power BI development stages of the Renewal Radar project.

All findings relate to the synthetic datasets and the specific validation rules implemented in the Python validation script.