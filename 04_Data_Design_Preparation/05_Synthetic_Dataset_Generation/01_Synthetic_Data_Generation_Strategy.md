# Synthetic Data Generation Strategy

## 1. Document Overview

### 1.1 Purpose

This document defines the strategy for generating synthetic datasets for the Renewal Radar project. It establishes the approach for creating realistic, structured, and interconnected records that support customer success analysis, subscription renewal monitoring, product adoption analysis, and retention decision-making.

### 1.2 Project Context

Renewal Radar is a B2B SaaS Customer Success and Renewal Intelligence System developed for the fictional company VertexCloud Solutions.

The project aims to consolidate customer and subscription information with product usage, support tickets, customer interactions, renewal records, and retention actions.

The generated datasets will support SQL analysis, customer health assessment, renewal risk identification, ARR exposure analysis, and Power BI reporting.

### 1.3 Synthetic Data Approach

All records will be artificially generated and will not represent actual customers, employees, transactions, or business operations.

The datasets will be designed to resemble realistic B2B SaaS business scenarios while maintaining consistent relationships and satisfying the defined business rules.

### 1.4 Scope

Synthetic data will be generated for the following seven tables:

1. Customers
2. Subscriptions
3. Product_Usage
4. Support_Tickets
5. Customer_Interactions
6. Renewal_Records
7. Retention_Actions

### 1.5 Intended Use

The generated datasets will be used for:

- MySQL database implementation.
- SQL-based data analysis.
- Customer health and product adoption assessment.
- Renewal risk identification.
- ARR exposure calculations.
- Retention action prioritisation.
- Power BI dashboard development.

### 1.6 Expected Outcome

The expected outcome is a collection of realistic, relationally consistent synthetic datasets that can be integrated into the Renewal Radar database and used throughout the project's analytical and reporting activities.

## 2. Synthetic Data Generation Objectives

The synthetic datasets will be generated to achieve the following objectives.

### 2.1 Realistic Business Representation

- Represent a fictional B2B SaaS customer base.
- Include different industries, business sizes, regions, and customer segments.
- Represent different subscription plans, billing frequencies, and subscription statuses.
- Simulate realistic customer engagement and renewal scenarios.

### 2.2 Relational Consistency

- Maintain valid relationships between Customers and Subscriptions.
- Associate Product_Usage records with valid customers and subscriptions.
- Link Support_Tickets and Customer_Interactions to the appropriate customers.
- Associate Renewal_Records with valid customer and subscription combinations.
- Link Retention_Actions to the relevant customers and subscriptions where applicable.

### 2.3 Analytical Diversity

Generate records representing different business scenarios, including:

- Customers with high, moderate, and low product engagement.
- Increasing, stable, and declining usage trends.
- Customers with varying support ticket volumes and priorities.
- Positive, neutral, and negative customer interactions.
- Renewed, pending, and unsuccessful renewal outcomes.
- Retention actions with different priorities, statuses, and outcomes.

### 2.4 Renewal Risk Analysis

- Include customer records with different levels of renewal risk indicators.
- Represent patterns such as declining product usage, unresolved support tickets, and negative customer interactions.
- Include upcoming renewals and historical renewal outcomes.
- Support the identification of customers requiring further attention.

### 2.5 Revenue Analysis

- Generate realistic subscription ARR values.
- Associate renewal records with relevant ARR values.
- Support calculations of active ARR, renewal ARR, and ARR associated with at-risk customers.
- Maintain consistency between subscription and renewal financial information.

### 2.6 Retention Decision Support

- Generate retention actions linked to identifiable customer concerns.
- Include different action priorities and assigned owners.
- Represent planned, ongoing, completed, and cancelled interventions.
- Support analysis of intervention progress and recorded outcomes.

### 2.7 Conclusion

The synthetic data generation process will prioritise realistic business scenarios, relational integrity, analytical usefulness, and consistency with the project's business requirements and data dictionary.

## 3. Planned Dataset Size

### 3.1 Target Record Volumes

The following record volumes are proposed for the initial synthetic dataset generation.

| Table Name | Target Records | Purpose |

| Customers | 500 | Represents the fictional B2B SaaS customer base. |
| Subscriptions | 600 | Represents customer subscriptions, including multiple subscriptions for some customers. |
| Product_Usage | 7,200 | Represents 12 monthly usage records for each of the 600 subscriptions. |
| Support_Tickets | 1,000 | Represents customer support requests across different categories and priorities. |
| Customer_Interactions | 1,500 | Represents customer communication and engagement activities. |
| Renewal_Records | 400 | Represents historical and upcoming subscription renewal events. |
| Retention_Actions | 400 | Represents retention interventions associated with customer concerns. |

### 3.2 Dataset Distribution

The generated records will include sufficient variation across:

- Customer industries, business sizes, and geographical regions.
- Subscription plans, statuses, and billing frequencies.
- Product usage levels and adoption trends.
- Support ticket categories, priorities, and statuses.
- Customer interaction channels and outcomes.
- Renewal dates, decisions, and outcomes.
- Retention action priorities, owners, and completion statuses.

### 3.3 Historical and Upcoming Records

The datasets will contain a suitable combination of historical and upcoming business scenarios.

This will support:
- Historical renewal performance analysis.
- Upcoming renewal monitoring.
- Monthly product usage trend analysis.
- Customer engagement assessment.
- Retention intervention tracking.
- ARR exposure analysis.

### 3.4 Volume Considerations

The proposed record counts are initial generation targets and may be adjusted during dataset creation to maintain valid relationships and realistic business scenarios.

Any changes to the target volumes will be documented before final database loading.

### 3.5 Conclusion

The proposed dataset sizes are intended to provide sufficient analytical depth while remaining manageable for synthetic data generation, MySQL implementation, SQL analysis, and Power BI reporting.

## 4. Synthetic Data Generation Principles

The following principles will guide the creation of all synthetic datasets.

### 4.1 Realistic Data Distribution

- Generate varied customer profiles across industries, business sizes, and regions.
- Distribute subscription plans and ARR values realistically.
- Include different levels of product engagement and customer activity.
- Represent a balanced range of business scenarios without forcing every category to have equal records.

### 4.2 Unique Identifier Generation

- Generate unique identifiers for every primary key.
- Follow the identifier formats defined in the data dictionary.
- Maintain consistent Customer_ID and Subscription_ID references across related datasets.
- Prevent duplicate identifiers during data generation.

### 4.3 Referential Integrity

- Generate parent records before their dependent child records.
- Ensure every mandatory foreign key references an existing record.
- Ensure each subscription belongs to the correct customer.
- Maintain valid customer and subscription combinations in related tables.
- Allow NULL values only for optional foreign keys and fields.

### 4.4 Business Rule Compliance

- Follow the field definitions and constraints in the data dictionary.
- Maintain logical date sequences.
- Ensure ARR and other numerical values follow their defined validation rules.
- Use predefined categories for status, priority, frequency, and outcome fields.
- Maintain consistency between related business events.

### 4.5 Scenario-Based Data Generation

Include a variety of customer scenarios, such as:

- Healthy customers with consistent product engagement.
- Customers showing declining product usage.
- Customers experiencing repeated support issues.
- Customers with negative interaction outcomes.
- Customers approaching renewal dates.
- Customers who successfully renew.
- Customers who do not renew.
- Customers receiving retention interventions.

### 4.6 Analytical Usefulness

- Generate sufficient historical records for trend analysis.
- Include upcoming renewal scenarios for forward-looking monitoring.
- Ensure customer usage, support, and interaction records can be analysed together.
- Generate meaningful variation in renewal outcomes and ARR exposure.
- Ensure retention action records support prioritisation and progress analysis.

### 4.7 Reproducibility

- Use a controlled random seed where random data generation is applied.
- Maintain consistent generation logic across all datasets.
- Document generation scripts and important assumptions.
- Preserve generated datasets so that subsequent analysis can be reproduced.

### 4.8 Conclusion

These principles will help ensure that the synthetic datasets remain realistic, reproducible, relationally consistent, and suitable for the analytical objectives of Renewal Radar.

## 5. Data Generation Methodology

### 5.1 Generation Approach

Python will be used to generate the synthetic datasets using structured data generation logic.

The generation process will follow the database structure and field definitions established in the Renewal Radar data dictionary.

### 5.2 Generation Sequence

Datasets will be generated in the following order:

1. **Customers:** Generate the initial customer records and unique Customer_ID values.
2. **Subscriptions:** Generate subscription records using existing Customer_ID values.
3. **Product_Usage:** Generate monthly usage records using valid customer and subscription references.
4. **Support_Tickets:** Generate support records associated with existing customers and, where applicable, subscriptions.
5. **Customer_Interactions:** Generate customer communication and engagement records.
6. **Renewal_Records:** Generate renewal events using valid customer and subscription combinations.
7. **Retention_Actions:** Generate retention interventions associated with existing customers and, where applicable, subscriptions.

### 5.3 Data Generation Techniques

The following techniques will be used:

- Predefined lists for categorical fields.
- Randomised selection for suitable business attributes.
- Controlled numerical ranges for usage metrics and ARR values.
- Date generation within defined historical and future periods.
- Rule-based generation for related business scenarios.
- Unique identifier generation for primary keys.
- Existing parent identifiers for foreign key relationships.

### 5.4 File Format

Each dataset will be exported as a separate CSV file.

The CSV files will:
- Use consistent column names matching the data dictionary.
- Maintain the required field order.
- Use consistent date and numerical formats.
- Preserve NULL values appropriately.
- Be compatible with MySQL database loading.

### 5.5 Generation Validation

After generation, each dataset will be checked for:
- Expected record counts.
- Correct column names and data types.
- Unique primary keys.
- Valid foreign key references.
- Logical business relationships.
- Compliance with documented data quality rules.

### 5.6 Conclusion

The generation methodology will provide a structured and repeatable process for creating the seven interconnected synthetic datasets required by Renewal Radar.

## 6. Data Generation Tools and Technologies

The following tools and technologies will be used to generate, prepare, and validate the synthetic datasets.

### 6.1 Python

**Purpose:** Synthetic data generation and initial data preparation.

Python will be used to:
- Generate synthetic customer and subscription records.
- Create related product usage, support, interaction, renewal, and retention records.
- Apply business rules and controlled data variations.
- Generate unique identifiers.
- Perform initial data quality checks.
- Export datasets into CSV files.

### 6.2 Python Libraries

The following Python libraries are planned:

| Library | Purpose |
|---|---|
| pandas | Dataset creation, manipulation, and validation. |
| NumPy | Numerical operations and controlled random data generation. |
| random | Selection of predefined synthetic business attributes. |
| datetime | Date generation and date validation. |
| csv | CSV file handling and export. |

### 6.3 MySQL

**Purpose:** Relational database implementation.

MySQL will be used to:
- Create the seven database tables.
- Define primary key and foreign key constraints.
- Import the generated CSV datasets.
- Validate relational integrity.
- Support SQL-based business analysis.

### 6.4 MySQL Workbench

**Purpose:** Database management and implementation.

MySQL Workbench will be used to:
- Create and manage the Renewal Radar database.
- Execute SQL statements.
- Inspect table structures and records.
- Perform database validation.

### 6.5 Power BI

**Purpose:** Business intelligence and reporting.

Power BI will be used to:
- Connect to the validated MySQL database.
- Create analytical measures and calculations.
- Develop customer health and renewal risk dashboards.
- Visualise renewal performance and ARR exposure.
- Present retention insights and business recommendations.

### 6.6 Conclusion

These tools will support the complete synthetic data preparation and analytical workflow, from initial dataset generation through relational database implementation and business intelligence reporting.


## 7. Data Generation Assumptions and Constraints

### 7.1 Business Assumptions

- VertexCloud Solutions is a fictional B2B SaaS organisation.
- The customer base will contain approximately 500 synthetic business customers.
- Customers may hold multiple subscriptions.
- Each subscription will belong to exactly one customer.
- Product usage will be recorded monthly for each generated subscription.
- Support tickets and customer interactions may occur multiple times for the same customer.
- A subscription may have multiple renewal records over its lifecycle.
- Retention actions may be associated with a customer or a specific subscription.

### 7.2 Data Assumptions

- All customer names, employee names, identifiers, and business records will be synthetic.
- ARR values will be represented in Indian Rupees (INR).
- Subscription and renewal records will follow consistent date and financial rules.
- Historical records will represent completed business events where applicable.
- Upcoming renewal records will represent pending business events.
- Missing information will be represented using NULL values only where permitted.

### 7.3 Technical Constraints

- All datasets must follow the data dictionary.
- Generated identifiers must follow the documented formats.
- CSV column names must match the MySQL table definitions.
- Foreign key relationships must remain valid.
- Data types must be compatible with the database schema.
- Dataset sizes may be adjusted when required to maintain valid business relationships.

### 7.4 Analytical Constraints

- Synthetic records must support the five planned Power BI dashboard pages.
- Renewal risk indicators must be distinguishable from confirmed renewal outcomes.
- ARR associated with at-risk customers must not be presented as guaranteed lost revenue.
- Historical associations must not automatically be interpreted as causal relationships.
- Generated retention actions must not be presented as proof of successful customer retention.

### 7.5 Ethical and Privacy Considerations

- No real customer or employee personal information will be used.
- All datasets will be clearly identified as synthetic.
- Generated records will be used exclusively for project demonstration, learning, and portfolio purposes.

### 7.6 Conclusion

These assumptions and constraints will guide synthetic data generation and help maintain realistic business scenarios, technical consistency, and responsible interpretation of analytical findings.

## 8. Conclusion

This document establishes the strategy, objectives, planned dataset sizes, generation principles, methodology, tools, assumptions, and constraints for creating the Renewal Radar synthetic datasets.

The seven datasets will be generated using Python and structured according to the approved data dictionary and Entity Relationship Diagram.

The generated records will be validated for completeness, uniqueness, consistency, and referential integrity before being loaded into MySQL.

The completed datasets will provide the foundation for SQL-based analysis, customer health assessment, renewal risk identification, ARR exposure analysis, and the five-page Power BI dashboard.

All generated records will remain synthetic and will be clearly identified as portfolio demonstration data.