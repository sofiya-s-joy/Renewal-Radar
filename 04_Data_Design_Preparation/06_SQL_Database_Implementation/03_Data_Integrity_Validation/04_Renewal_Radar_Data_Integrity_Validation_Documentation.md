# Renewal Radar — Data Integrity Validation Documentation

## 1. Project Overview

**Project Name:** Renewal Radar — B2B SaaS Customer Success & Renewal Intelligence System

**Database Name:** `Renewal_Radar`

**Validation Script:** `03_Renewal_Radar_Data_Integrity_Validation.sql`

**Purpose:**

This document records the data integrity validation activities performed on the Renewal Radar database.

The validation process was designed to assess the completeness, consistency, accuracy, uniqueness, and relational integrity of the seven database tables before proceeding with further analytical development.

The validation covers:

- Table record count verification
- Primary key completeness and uniqueness
- Foreign key relationship integrity
- Date completeness and chronological consistency
- Business-rule consistency
- Categorical data quality
- Numeric data quality
- Duplicate business-record identification

**Total Records Validated:** 11,600 across seven tables.

## 2. Database Record Count Validation

The record count validation confirmed that all seven database tables contained the expected number of records.

| Database Table | Expected Records | Actual Records | Status |
|---|---:|---:|---|
| Customers | 500 | 500 | PASS |
| Subscriptions | 600 | 600 | PASS |
| Product_Usage | 7,200 | 7,200 | PASS |
| Support_Tickets | 1,000 | 1,000 | PASS |
| Customer_Interactions | 1,500 | 1,500 | PASS |
| Renewal_Records | 400 | 400 | PASS |
| Retention_Actions | 400 | 400 | PASS |
| **Total** | **11,600** | **11,600** | **PASS** |

**Validation Result: PASS**

All seven tables contained the expected number of records. No record count discrepancies were identified.

The database successfully contained 11,600 records across seven relational tables.

## 3. Primary Key and Foreign Key Validation

### 3.1 Primary Key Validation

Primary key validation was performed across all seven database tables to verify that primary key values were complete and unique.

| Database Table | Total Records | Unique IDs | Missing IDs | Status |
|---|---:|---:|---:|---|
| Customers | 500 | 500 | 0 | PASS |
| Subscriptions | 600 | 600 | 0 | PASS |
| Product_Usage | 7,200 | 7,200 | 0 | PASS |
| Support_Tickets | 1,000 | 1,000 | 0 | PASS |
| Customer_Interactions | 1,500 | 1,500 | 0 | PASS |
| Renewal_Records | 400 | 400 | 0 | PASS |
| Retention_Actions | 400 | 400 | 0 | PASS |

**Result:** All seven tables contained unique, non-null primary key values.

### 3.2 Foreign Key Relationship Validation

Foreign key validation was performed to identify references to non-existent parent records.

| Relationship | Records Checked | Invalid References |
|---|---:|---:|
| Subscriptions → Customers | 600 | 0 |
| Product_Usage → Customers | 7,200 | 0 |
| Product_Usage → Subscriptions | 7,200 | 0 |
| Support_Tickets → Customers | 1,000 | 0 |
| Support_Tickets → Subscriptions | 1,000 | 0 |
| Customer_Interactions → Customers | 1,500 | 0 |
| Retention_Actions → Customers | 400 | 0 |
| Retention_Actions → Subscriptions | 400 | 0 |
| Renewal_Records → Customers | 400 | 0 |
| Renewal_Records → Subscriptions | 400 | 0 |

**Additional observation:**

- Support_Tickets contained 407 NULL Subscription_ID values.
- Retention_Actions contained 170 NULL Subscription_ID values.

These fields are optional. No invalid non-null subscription references were identified.

**Validation Result: PASS**

All tested foreign key references pointed to existing parent records. No invalid relationships were identified.

## 4. Date Validation

Date validation was performed across all seven database tables to identify missing mandatory dates, review optional date fields, and detect invalid chronological sequences.

| Database Table | Records | Mandatory Date Missing | Invalid Date Sequences |
|---|---:|---:|---:|
| Customers | 500 | 0 | N/A |
| Subscriptions | 600 | 0 | 0 |
| Product_Usage | 7,200 | 0 | 0 |
| Support_Tickets | 1,000 | 0 | 0 |
| Customer_Interactions | 1,500 | 0 | 0 |
| Renewal_Records | 400 | 0 | 0 |
| Retention_Actions | 400 | 0 | 0 |

### 4.1 Optional Date Field Observations

| Database Table | Optional Date Field | Missing Values |
|---|---|---:|
| Product_Usage | Last_Activity_Date | 4,070 |
| Support_Tickets | Resolution_Date | 473 |
| Customer_Interactions | Next_Follow_Up_Date | 1,106 |
| Renewal_Records | Renewal_Decision_Date | 154 |
| Retention_Actions | Completion_Date | 245 |

These missing values were consistent with the optional nature of the respective fields and their associated business processes.

### 4.2 Date Consistency Findings

- Subscription end dates were not earlier than subscription start dates.
- Product activity dates were not earlier than their reporting periods.
- Support ticket resolution dates were not earlier than ticket creation dates.
- Customer follow-up dates were not earlier than interaction dates.
- Renewal decision dates did not precede renewal due dates in the generated dataset.
- Retention action completion dates were not earlier than action due dates.

**Validation Result: PASS**

No invalid date sequences or missing mandatory date values were identified.

## 5. Business-Rule Consistency Validation

Business-rule validation was performed to verify consistency between status fields and their corresponding date fields.

### 5.1 Support Ticket Status and Resolution Date

| Ticket Status | Total Records | Missing Resolution Dates |
|---|---:|---:|
| Closed | 258 | 0 |
| In Progress | 244 | 244 |
| Open | 229 | 229 |
| Resolved | 269 | 0 |

**Finding:** Closed and Resolved tickets had resolution dates, while Open and In Progress tickets did not.

### 5.2 Retention Action Status and Completion Date

| Action Status | Total Records | Missing Completion Dates |
|---|---:|---:|
| Cancelled | 30 | 30 |
| Completed | 155 | 0 |
| In Progress | 102 | 102 |
| Planned | 113 | 113 |

**Finding:** Completed actions had completion dates. Cancelled, In Progress, and Planned actions did not.

### 5.3 Renewal Outcome and Decision Date

| Renewal Outcome | Total Records | Missing Decision Dates |
|---|---:|---:|
| Not Renewed | 60 | 0 |
| Pending | 154 | 154 |
| Renewed | 186 | 0 |

**Finding:** Finalized renewal outcomes had decision dates, while Pending renewals did not.

### 5.4 Customer Interaction Outcome and Follow-up Date

| Interaction Outcome | Total Records | Missing Follow-up Dates |
|---|---:|---:|
| Follow-up Required | 394 | 0 |
| Negative | 374 | 374 |
| Neutral | 365 | 365 |
| Positive | 367 | 367 |

**Finding:** All interactions marked Follow-up Required had a next follow-up date. Other interaction outcomes did not have one.

### 5.5 Subscription Status and End Date

| Subscription Status | Total Records | End Date Passed | End Date Not Passed |
|---|---:|---:|---:|
| Active | 221 | 0 | 221 |
| Cancelled | 37 | 22 | 15 |
| Expired | 342 | 342 | 0 |

**Finding:** All Active subscriptions had end dates that had not passed, and all Expired subscriptions had passed their end dates. Cancelled subscriptions included both past and future end dates, which were retained as valid observations rather than classified as errors.

**Validation Result: PASS**

The tested status and date relationships were consistent with the defined synthetic dataset business rules.
## 6. Categorical Data Validation

Categorical data validation was performed to identify missing values, blank entries, and leading or trailing whitespace in important categorical fields.

### 6.1 Missing and Blank Value Checks

The following categorical fields were checked across all seven database tables:

| Database Table | Fields Validated | Missing / Blank Values |
|---|---|---:|
| Customers | Customer_Status, Customer_Type, Business_Size | 0 |
| Subscriptions | Subscription_Status, Subscription_Plan, Billing_Frequency | 0 |
| Product_Usage | Usage_Trend | 0 |
| Support_Tickets | Ticket_Status, Ticket_Priority | 0 |
| Customer_Interactions | Interaction_Type, Interaction_Outcome | 0 |
| Retention_Actions | Action_Priority, Action_Status | 0 |
| Renewal_Records | Renewal_Outcome | 0 |

### 6.2 Whitespace Validation

All the categorical fields listed above were checked for leading and trailing whitespace.

**Result:** No unwanted leading or trailing whitespace was identified.

### 6.3 Product Usage Feature Adoption Observation

The `Feature_Adoption_Indicators` field contains comma-separated feature indicator combinations.

- Total records: 7,200
- Blank string values: 4,070
- Populated values: 3,130
- SQL NULL values: 0

The field is optional. Therefore, blank entries were recorded as an observation rather than automatically classified as data errors.

The five feature indicators identified were:

- Analytics
- Automation
- Collaboration
- Integrations
- Reporting

Individual indicator counts may overlap because a single record can contain multiple feature indicators.

**Validation Result: PASS**

No missing or blank values were identified in the required categorical fields, and no unwanted whitespace was detected.

## 7. Numeric Data Validation

Numeric data validation was performed to identify negative values and missing mandatory numeric values.

### 7.1 Product Usage

The following numeric fields were checked:

| Numeric Field | Negative Values |
|---|---:|
| Login_Frequency | 0 |
| Active_Users | 0 |
| Feature_Usage | 0 |

**Finding:** No negative values were identified.

### 7.2 Support Tickets

| Validation Metric | Result |
|---|---:|
| Negative Resolution_Time values | 0 |
| Missing Resolution_Time values | 473 |

**Finding:** No negative resolution times were identified. Missing values were consistent with tickets that had not yet been resolved.

### 7.3 Subscriptions

| Validation Metric | Result |
|---|---:|
| Negative ARR values | 0 |
| Missing ARR values | 0 |
| Minimum ARR | 12,006.00 |
| Maximum ARR | 298,170.00 |

### 7.4 Renewal Records

| Validation Metric | Result |
|---|---:|
| Negative Renewal_ARR values | 0 |
| Missing Renewal_ARR values | 0 |
| Minimum Renewal ARR | 12,121.00 |
| Maximum Renewal ARR | 298,170.00 |

### 7.5 Cross-Table ARR Consistency

Renewal ARR values were compared against the ARR values of their corresponding subscriptions using Subscription_ID.

| Validation Metric | Result |
|---|---:|
| Renewal Records Compared | 400 |
| ARR Mismatches | 0 |

**Finding:** All 400 renewal records had ARR values matching their linked subscription records.

**Validation Result: PASS**

No negative numeric values or missing mandatory ARR values were identified. The cross-table ARR comparison also showed no mismatches.

## 8. Duplicate Business-Record Validation

Duplicate business-record checks were performed using combinations of relevant business attributes rather than relying only on primary key values.

The following tables were examined:

| Database Table | Duplicate Check | Result |
|---|---|---|
| Renewal_Records | Customer_ID, Subscription_ID, Renewal_Due_Date | No duplicates |
| Subscriptions | Customer_ID, Subscription_Plan, Subscription_Start_Date | No duplicates |
| Support_Tickets | Customer_ID, Ticket_Creation_Date, Ticket_Category | One repeated combination investigated |
| Customer_Interactions | Customer_ID, Interaction_Date, Interaction_Type | No duplicates |
| Retention_Actions | Customer_ID, Subscription_ID, Identified_Customer_Concern, Recommended_Action, Action_Due_Date | No duplicates |
| Product_Usage | Subscription_ID, Reporting_Period | No duplicates |

### 8.1 Support Ticket Investigation

One repeated combination was identified:

- Customer ID: `CUST0448`
- Ticket Creation Date: `2024-10-04`
- Ticket Category: `Technical Issue`
- Number of records: 2

Further investigation identified two distinct tickets:

| Attribute | Ticket 1 | Ticket 2 |
|---|---|---|
| Ticket ID | TICK00530 | TICK00903 |
| Subscription ID | SUB0276 | SUB0030 |
| Priority | Critical | Low |
| Status | In Progress | Open |

**Finding:** Although the customer, creation date, and ticket category were identical, the two records represented separate tickets with different identifiers, subscription references, priorities, and statuses.

They were therefore classified as legitimate distinct business records, not actual duplicates.

No records were deleted or modified.

**Validation Result: PASS**

No confirmed duplicate business records were identified.

## 9. Primary Key Uniqueness Validation

A final primary key uniqueness check was performed across all seven database tables.

Each primary key was grouped and checked for repeated values.

| Database Table | Duplicate Primary Keys | Status |
|---|---:|---|
| Customers | 0 | PASS |
| Subscriptions | 0 | PASS |
| Product_Usage | 0 | PASS |
| Support_Tickets | 0 | PASS |
| Customer_Interactions | 0 | PASS |
| Renewal_Records | 0 | PASS |
| Retention_Actions | 0 | PASS |

**Validation Result: PASS**

No duplicate primary key values were identified.

## 10. Overall Data Integrity Validation Summary

The Renewal Radar database underwent nine categories of SQL validation checks.

| Validation Category | Final Result |
|---|---|
| Table Record Counts | PASS |
| Primary Key Completeness and Uniqueness | PASS |
| Foreign Key Relationships | PASS |
| Date Validation | PASS |
| Business-Rule Consistency | PASS |
| Categorical Data Validation | PASS |
| Numeric Data Validation | PASS |
| Duplicate Business-Record Validation | PASS |
| Primary Key Uniqueness | PASS |

### Final Findings

- All seven database tables contained the expected 11,600 records.
- All primary keys were complete and unique.
- No invalid foreign key references were identified.
- No invalid date sequences were identified.
- Required categorical fields contained no missing or blank values.
- No negative numeric values were identified in the tested fields.
- All 400 renewal ARR values matched their linked subscription ARR values.
- One repeated Support Ticket business combination was investigated and confirmed to represent two legitimate records.
- No confirmed duplicate business records were identified.

### Conclusion

The Renewal Radar database successfully completed the defined SQL data integrity validation checks.

The validation results support proceeding to the next stage of the project: analytical development and business intelligence reporting.

**Database:** `Renewal_Radar`

**Total Records Validated:** 11,600

**Database Tables:** 7

**Overall Validation Status:** PASS