# Data Quality Assessment and Preparation Plan

## 1. Document Overview

### 1.1 Purpose

This document defines the data quality assessment and preparation approach for the Renewal Radar project. It establishes the checks, standards, and preparation procedures required to ensure that the synthetic datasets are accurate, consistent, complete, and suitable for database implementation and business analysis.

### 1.2 Project Context

Renewal Radar is a B2B SaaS Customer Success and Renewal Intelligence System developed for the fictional company VertexCloud Solutions.

The project combines customer, subscription, product usage, support ticket, customer interaction, renewal, and retention action data to analyse customer health, identify renewal risks, assess ARR exposure, and support retention decisions.

### 1.3 Scope

The data quality assessment will cover all seven database tables:

1. Customers
2. Subscriptions
3. Product_Usage
4. Support_Tickets
5. Customer_Interactions
6. Renewal_Records
7. Retention_Actions

The assessment will focus on:

- Data completeness and missing values.
- Data accuracy and validity.
- Data consistency across related tables.
- Duplicate record identification.
- Primary key and foreign key integrity.
- Date and numerical value validation.
- Standardisation of categorical fields.
- Business rule compliance.

### 1.4 Intended Use

This document will guide:

- Synthetic dataset generation.
- Initial data quality checks.
- Data cleaning and standardisation.
- MySQL database implementation.
- SQL-based data validation.
- Preparation of reliable datasets for Power BI reporting.

### 1.5 Data Source Consideration

All records used in this project will be synthetically generated for portfolio and demonstration purposes.

The datasets will not represent actual customers, transactions, employees, or business operations of a real organisation.

## 2. Data Quality Dimensions

The Renewal Radar project will assess data quality using the following dimensions.

### 2.1 Completeness

Ensures that all required fields contain values and that missing information is handled appropriately.

Checks:
- Required fields must not contain NULL or empty values.
- Optional fields may contain NULL values where permitted.
- Missing values must not be replaced with arbitrary information.
- Important analytical fields must have sufficient data for meaningful analysis.

### 2.2 Accuracy and Validity

Ensures that recorded values follow the defined data types, formats, and business rules.

Checks:
- Dates must contain valid calendar dates.
- Numerical fields must contain appropriate numeric values.
- ARR must not contain negative values.
- Identifiers must follow the defined naming conventions.
- Categorical values must belong to approved categories.

### 2.3 Consistency

Ensures that related information remains logically consistent across the database.

Checks:
- Customer_ID values must match existing customer records.
- Subscription_ID values must match existing subscription records.
- A subscription must belong to the customer referenced in the same record.
- Related dates and statuses must follow logical business sequences.
- Category names must use consistent spelling and formatting.

### 2.4 Uniqueness

Ensures that records do not contain unintended duplicates.

Checks:
- Primary key values must be unique.
- Customer records must not be duplicated.
- Subscription identifiers must be unique.
- Product usage records must not contain duplicate subscription and reporting-period combinations.
- Renewal and interaction records must have distinct identifiers.

### 2.5 Referential Integrity

Ensures that relationships between database tables remain valid.

Checks:
- Foreign key values must reference existing parent records.
- Child records must not contain orphaned references.
- Customer and subscription combinations must be valid.
- Optional foreign keys must follow the defined NULL rules.

### 2.6 Timeliness

Ensures that dates and reporting periods are suitable for the intended analysis.

Checks:
- Reporting periods must follow a consistent monthly convention.
- Renewal due dates must be suitable for renewal monitoring.
- Product usage records must represent the intended reporting period.
- Follow-up and retention action due dates must be logically valid.
- Historical and future dates must be clearly distinguished where relevant.

### 2.7 Conclusion

These data quality dimensions will provide a consistent framework for identifying data issues before the datasets are used for SQL analysis, renewal risk assessment, and Power BI reporting.

## 3. Table-Level Data Quality Checks

Each database table will undergo specific validation checks based on its fields, relationships, and business purpose.

### 3.1 Customers Table

- Verify that Customer_ID values are unique and non-null.
- Check that Customer_Name is not empty.
- Validate Customer_Creation_Date values.
- Ensure Industry, Business_Size, Region, Customer_Type, and Customer_Status use consistent categories.
- Identify duplicate customer records.

### 3.2 Subscriptions Table

- Verify that Subscription_ID values are unique and non-null.
- Confirm that Customer_ID references an existing customer.
- Ensure Subscription_Start_Date precedes Subscription_End_Date.
- Verify that ARR contains non-negative values.
- Validate Subscription_Status and Billing_Frequency categories.
- Check that each subscription is associated with exactly one customer.

### 3.3 Product_Usage Table

- Verify that Usage_Record_ID values are unique.
- Confirm that Customer_ID and Subscription_ID reference valid records.
- Check that the subscription belongs to the specified customer.
- Ensure Login_Frequency, Active_Users, and Feature_Usage contain non-negative values.
- Check for duplicate Subscription_ID and Reporting_Period combinations.
- Validate Usage_Trend categories.
- Ensure Last_Activity_Date does not precede the subscription start date.

### 3.4 Support_Tickets Table

- Verify that Support_Ticket_ID values are unique.
- Confirm that Customer_ID references an existing customer.
- Validate Subscription_ID when provided.
- Check that Resolution_Date does not precede Ticket_Creation_Date.
- Ensure Resolution_Time is non-negative when available.
- Validate Ticket_Priority and Ticket_Status categories.
- Allow unresolved tickets to have NULL resolution details.

### 3.5 Customer_Interactions Table

- Verify that Interaction_ID values are unique.
- Confirm that Customer_ID references an existing customer.
- Validate Interaction_Date.
- Ensure Next_Follow_Up_Date does not precede Interaction_Date.
- Standardise Interaction_Channel, Interaction_Type, and Interaction_Outcome.
- Check that Responsible_Employee is not empty.

### 3.6 Renewal_Records Table

- Verify that Renewal_ID values are unique.
- Confirm that Customer_ID and Subscription_ID reference valid records.
- Check that the subscription belongs to the specified customer.
- Validate Renewal_Due_Date and Renewal_Decision_Date.
- Ensure Renewal_ARR is non-negative.
- Validate Renewal_Outcome categories.
- Check that Non_Renewal_Reason is populated for records with a Not Renewed outcome.

### 3.7 Retention_Actions Table

- Verify that Retention_Action_ID values are unique.
- Confirm that Customer_ID references an existing customer.
- Validate Subscription_ID when provided.
- Ensure Action_Priority and Action_Status use predefined categories.
- Check that Action_Due_Date contains valid dates.
- Ensure Completion_Date contains a valid date and is populated when Action_Status is Completed.
- Check that completed actions have appropriate completion information.
- Validate Assigned_Owner and Department values.

### 3.8 Conclusion

These table-level checks will be applied during synthetic dataset generation and subsequent database validation. Any identified issues will be documented and corrected before the data is used for business analysis.

## 4. Data Cleaning and Preparation Strategy

The following procedures will be applied to prepare the synthetic datasets for database implementation and analysis.

### 4.1 Missing Value Handling

- Identify missing values in all seven datasets.
- Distinguish between required and optional fields.
- Correct missing values in required fields before database loading.
- Retain NULL values in optional fields when information is genuinely unavailable.
- Avoid replacing missing values with arbitrary or misleading information.

### 4.2 Duplicate Record Handling

- Check primary key columns for duplicate identifiers.
- Identify duplicate customer and subscription records.
- Check Product_Usage for repeated subscription and reporting-period combinations.
- Remove unintended duplicate records while preserving valid historical records.
- Maintain unique identifiers for every record.

### 4.3 Data Standardisation

- Apply consistent naming conventions to identifiers.
- Standardise categorical values across datasets.
- Use consistent date formats.
- Ensure numerical fields follow their defined data types.
- Standardise monetary values using a consistent currency convention (INR).

### 4.4 Data Validation and Correction

- Validate records against the data dictionary.
- Check primary key and foreign key relationships.
- Apply the documented business rules.
- Correct invalid dates, negative numerical values, and inconsistent categories.
- Recheck affected records after corrections.

### 4.5 Data Integration Preparation

- Ensure that related datasets use consistent Customer_ID and Subscription_ID values.
- Verify that customer and subscription relationships are valid.
- Prepare datasets with the required columns and compatible data types for MySQL loading.
- Preserve the relationships defined in the Entity Relationship Diagram.

### 4.6 Analytical Readiness

- Ensure that renewal dates and outcomes support renewal analysis.
- Verify that ARR values are suitable for revenue exposure calculations.
- Ensure product usage records support customer adoption analysis.
- Prepare support and interaction records for customer experience analysis.
- Ensure retention action records support intervention tracking.
- Preserve sufficient historical information for trend analysis.

### 4.7 Conclusion

The cleaning and preparation strategy will help produce structured, consistent, and reliable datasets. All corrections must preserve the original business meaning of the synthetic records and maintain the integrity of the defined database relationships.

## 5. Data Quality Assessment Workflow

The following workflow will be followed to assess and prepare the seven synthetic datasets.

### 5.1 Initial Dataset Inspection

- Review the structure and columns of each dataset.
- Confirm that all expected fields are present.
- Check record counts and data types.
- Identify missing, duplicate, or incorrectly formatted values.

### 5.2 Data Quality Assessment

- Perform completeness checks.
- Validate data types and field values.
- Identify duplicate records.
- Check date and numerical value validity.
- Verify primary key and foreign key relationships.
- Review compliance with documented business rules.

### 5.3 Data Cleaning

- Correct invalid or inconsistent values.
- Standardise categorical fields and date formats.
- Resolve unintended duplicates.
- Handle missing values according to field requirements.
- Preserve legitimate NULL values in optional fields.

### 5.4 Post-Cleaning Validation

- Repeat the initial quality checks.
- Confirm that identified issues have been resolved.
- Verify relationships across all seven datasets.
- Confirm that cleaned records satisfy the data dictionary requirements.

### 5.5 Database Loading Preparation

- Prepare the validated datasets in CSV format.
- Ensure column names match the database schema.
- Confirm compatibility between CSV fields and MySQL data types.
- Prepare datasets for controlled loading into the Renewal Radar database.

### 5.6 Documentation

- Record identified data quality issues.
- Document corrections and preparation decisions.
- Maintain dataset record counts before and after cleaning.
- Record validation results for each table.

### 5.7 Conclusion

This workflow establishes a repeatable process for assessing, cleaning, validating, and preparing the Renewal Radar datasets before database implementation and analytical use.


## 6. Data Quality Acceptance Criteria

The datasets will be considered ready for database implementation when they satisfy the following acceptance criteria.

### 6.1 Completeness

- All required fields contain valid values.
- Optional fields contain NULL values only where permitted.
- No required primary key or foreign key field is missing.

### 6.2 Uniqueness

- All primary key values are unique.
- No unintended duplicate records remain.
- Product_Usage contains no duplicate subscription and reporting-period combinations.

### 6.3 Validity

- All fields follow their documented data types.
- Dates and numerical values pass validation.
- Categorical fields use predefined values.
- Business rules are satisfied.

### 6.4 Consistency

- Customer and subscription relationships are valid.
- Related records contain consistent identifiers.
- Subscription and customer combinations are correctly matched.
- No unintended contradictions exist between related records.

### 6.5 Referential Integrity

- All mandatory foreign keys reference existing parent records.
- Optional foreign keys are either valid references or NULL.
- No orphaned records remain.

### 6.6 Analytical Readiness

- ARR values are suitable for financial calculations.
- Renewal dates and outcomes support renewal analysis.
- Product usage records support adoption analysis.
- Support and interaction records support customer experience analysis.
- Retention actions support intervention tracking.

### 6.7 Final Acceptance

A dataset will be approved for database loading only after the required checks have been completed and identified issues have been resolved or appropriately documented.

All seven datasets must satisfy the applicable acceptance criteria before proceeding to SQL analysis and Power BI reporting.

## 7. Conclusion

This document establishes the data quality standards, validation checks, cleaning procedures, and acceptance criteria for the Renewal Radar project.

The defined approach will help ensure that all seven synthetic datasets are complete, consistent, valid, and suitable for relational database implementation.

The assessment and preparation activities will support reliable SQL analysis, customer renewal risk assessment, ARR exposure analysis, and Power BI dashboard development.

The completed datasets will serve as the foundation for the subsequent database implementation and analytical phases of Renewal Radar.