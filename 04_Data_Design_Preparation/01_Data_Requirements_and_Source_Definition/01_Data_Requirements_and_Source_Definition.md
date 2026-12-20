# Data Requirements and Source Definition

## 1. Document Overview

**Project Name:** Renewal Radar – B2B SaaS Customer Success & Renewal Intelligence System  
**Organisation:** VertexCloud Solutions (Fictional Case Study)  
**Document Name:** Data Requirements and Source Definition  
**Project Phase:** Phase 4 – Data Design and Preparation  
**Prepared By:** Business Analyst  
**Document Status:** Draft

### 1.1 Document Purpose

This document defines the data requirements and proposed data sources for the Renewal Radar project.

It identifies the business information required to support customer subscription renewal management, customer health assessment, renewal risk analysis, retention action tracking, and management reporting.

The document also establishes the proposed data entities, source assumptions, and data requirements that will guide the database design, data dictionary, synthetic dataset generation, and subsequent analytical activities.

### 1.2 Project Context

Renewal Radar is designed as a business analysis and decision-support solution for VertexCloud Solutions, a fictional B2B SaaS organisation with an annual subscription-based business model.

The project aims to bring together customer, subscription, product usage, support, interaction, renewal, and retention action information to improve visibility into customer health and upcoming renewal decisions.

All project datasets will be synthetically generated for portfolio demonstration purposes. They will not represent actual customer records or confidential organisational information.

### 1.3 Intended Users

The proposed data model is intended to support the following business stakeholders:

- Customer Success Managers
- Sales and Account Managers
- Customer Support Managers
- Product Managers
- Senior Management

Each stakeholder group requires relevant customer and renewal information to perform its responsibilities and support informed business decisions.

## 2. Business Data Requirements

The Renewal Radar solution requires structured and consistent business data to support customer relationship management, subscription monitoring, product adoption analysis, customer experience assessment, renewal risk identification, and retention decision-making.

The following data requirements have been identified based on the project objectives and documented business requirements.

### 2.1 Customer Information Requirements

The solution must maintain customer profile information to support customer identification, segmentation, and relationship analysis.

Required information includes:

- Unique Customer ID
- Customer Name
- Industry
- Business Size or Customer Segment
- Geographic Region
- Customer Type
- Customer Status
- Customer Creation Date

### 2.2 Subscription Information Requirements

Subscription information is required to monitor active contracts, renewal timelines, subscription plans, and annual recurring revenue.

Required information includes:

- Unique Subscription ID
- Customer ID
- Subscription Plan
- Subscription Start Date
- Subscription End Date
- Subscription Status
- Annual Recurring Revenue (ARR)
- Billing Frequency
- Renewal Date
- Contract Duration

### 2.3 Product Usage Requirements

Product usage information is required to understand customer adoption, engagement, and changes in product activity.

Required information includes:

- Unique Usage Record ID
- Customer ID
- Reporting Period
- Login Frequency
- Number of Active Users
- Feature Usage
- Feature Adoption Indicators
- Usage Trend
- Last Activity Date

### 2.4 Customer Support Requirements

Support information is required to evaluate customer experience and identify unresolved technical or service-related concerns.

Required information includes:

- Unique Support Ticket ID
- Customer ID
- Ticket Creation Date
- Ticket Category
- Ticket Priority
- Ticket Status
- Resolution Date
- Resolution Time
- Customer Feedback

### 2.5 Customer Interaction Requirements

Customer interaction information is required to understand communication history and engagement between customers and internal teams.

Required information includes:

- Unique Interaction ID
- Customer ID
- Interaction Date
- Interaction Channel
- Interaction Type
- Interaction Summary
- Responsible Employee
- Interaction Outcome
- Next Follow-up Date, where applicable

### 2.6 Renewal Information Requirements

Renewal information is required to monitor subscription renewal decisions, historical outcomes, renewal performance, and associated revenue.

Required information includes:

- Unique Renewal ID
- Customer ID
- Subscription ID
- Renewal Due Date
- Renewal Decision Date
- Renewal Outcome
- Renewal ARR
- Non-Renewal Reason, where applicable

### 2.7 Retention Action Requirements

Retention action information is required to document interventions intended to address customer concerns and support renewal decisions.

Required information includes:

- Unique Retention Action ID
- Customer ID
- Related Subscription ID
- Identified Customer Concern
- Recommended Action
- Action Priority
- Assigned Owner
- Department
- Action Due Date
- Action Status
- Completion Date, where applicable
- Action Outcome

## 3. Proposed Data Sources

The Renewal Radar solution will use information from multiple business data sources to create a consolidated view of customer subscription and renewal performance.

Since VertexCloud Solutions is a fictional organisation, the sources described below represent proposed business systems rather than verified operational integrations.

### 3.1 Data Source Identification

| Data Source | Information Provided | Primary Data Entity |
|---|---|---|
| Customer Relationship Management (CRM) | Customer profiles, customer segments, account ownership, and relationship information. | Customers |
| Subscription Management System | Subscription plans, contract periods, subscription status, and ARR. | Subscriptions |
| Product Analytics Platform | Login activity, active users, feature usage, and product adoption trends. | Product Usage |
| Customer Support or Ticketing System | Support tickets, issue categories, priorities, resolution details, and customer feedback. | Support Tickets |
| Customer Communication Records | Customer meetings, calls, emails, interaction summaries, and engagement history. | Customer Interactions |
| Subscription Renewal Records | Renewal schedules, customer decisions, renewal outcomes, and non-renewal reasons. | Renewal Records |
| CRM Retention Management Records | Retention activities, assigned owners, action priorities, due dates, and completion status. | Retention Actions |

### 3.2 Proposed Data Collection Approach

For this portfolio project, data will be generated synthetically to represent realistic business scenarios across the identified data sources.

The generated datasets will be maintained as structured CSV files before being imported into the SQL database.

The proposed data preparation workflow is:

1. Define the required fields and data types for each business entity.
2. Establish unique identifiers and relationships between datasets.
3. Generate synthetic customer and related business records.
4. Validate record completeness, consistency, and referential integrity.
5. Import validated datasets into the SQL database.
6. Use the prepared data for Python analysis, Salesforce CRM demonstration, and Power BI reporting.

### 3.3 Source System Assumptions

The following assumptions apply:

- Customer and subscription information is assumed to originate from CRM and subscription management records.
- Product usage information is assumed to originate from a product analytics platform.
- Support information is assumed to originate from a customer support ticketing system.
- Customer interaction information is assumed to originate from recorded customer communication activities.
- Renewal outcomes are assumed to be maintained through subscription renewal records.
- Retention actions are assumed to be tracked through CRM records.
- The proposed source systems are conceptual and are not connected through live integrations in this portfolio project.

### 3.4 Data Source Limitations

The project will not access actual customer databases, production CRM environments, confidential business records, or live subscription management systems.

All datasets will be fictional and generated specifically for the Renewal Radar portfolio project.

Consequently, the data will demonstrate the proposed analytical and process capabilities but will not establish the actual performance of any real organisation or source system.

## 4. Identification of Core Data Entities

Based on the business data requirements, seven core data entities have been identified for the Renewal Radar solution.

Each entity represents a distinct category of business information and will be designed as a separate database table.

### 4.1 Customers

The Customers entity stores the primary information associated with each business customer.

It will support customer identification, segmentation, geographical analysis, and customer relationship reporting.

**Primary Identifier:** Customer ID

### 4.2 Subscriptions

The Subscriptions entity stores information about customer subscription agreements, including subscription plans, contract periods, status, and annual recurring revenue.

It will support subscription monitoring, renewal scheduling, and revenue analysis.

**Primary Identifier:** Subscription ID

**Related Entity:** Customers

### 4.3 Product Usage

The Product Usage entity stores periodic information about customer engagement with the VertexCloud Solutions platform.

It will support product adoption analysis, usage trend monitoring, and identification of declining customer engagement.

**Primary Identifier:** Usage Record ID

**Related Entities:** Customers and Subscriptions

### 4.4 Support Tickets

The Support Tickets entity stores customer support requests, issue details, ticket priorities, resolution information, and customer feedback.

It will support customer experience analysis and identification of recurring or unresolved service concerns.

**Primary Identifier:** Support Ticket ID

**Related Entities:** Customers and Subscriptions, where applicable.

### 4.5 Customer Interactions

The Customer Interactions entity stores records of communication and engagement between customers and internal business teams.

It will support interaction history analysis, follow-up monitoring, and customer relationship assessment.

**Primary Identifier:** Interaction ID

**Related Entity:** Customers

### 4.6 Renewal Records

The Renewal Records entity stores information about subscription renewal events, including renewal dates, decisions, outcomes, and associated revenue.

It will support renewal performance analysis, churn analysis, and identification of upcoming renewal opportunities.

**Primary Identifier:** Renewal ID

**Related Entities:** Customers and Subscriptions

### 4.7 Retention Actions

The Retention Actions entity stores information about planned and completed activities intended to address customer concerns and support subscription renewals.

It will support intervention tracking, action prioritisation, ownership monitoring, and retention performance reporting.

**Primary Identifier:** Retention Action ID

**Related Entities:** Customers and Subscriptions

### 4.8 Summary of Core Data Entities

| No. | Entity | Primary Identifier | Business Purpose |

| 1 | Customers | Customer ID | Customer profile and segmentation |
| 2 | Subscriptions | Subscription ID | Subscription and revenue monitoring |
| 3 | Product Usage | Usage Record ID | Product adoption and engagement |
| 4 | Support Tickets | Support Ticket ID | Customer support and issue monitoring |
| 5 | Customer Interactions | Interaction ID | Communication and engagement tracking |
| 6 | Renewal Records | Renewal ID | Renewal decisions and outcomes |
| 7 | Retention Actions | Retention Action ID | Retention intervention tracking |

These seven entities will form the initial logical data model. Their attributes, relationships, cardinalities, and database constraints will be defined in the subsequent database design activities.

## 5. Data Requirements and Design Considerations

The Renewal Radar data model must support accurate customer identification, consistent business reporting, historical analysis, and reliable relationships between business entities.

The following design considerations will guide database development.

### 5.1 Unique Identification

- Every database entity must have a unique primary identifier.
- Primary identifiers must not contain duplicate or null values.
- Each related record must reference a valid parent record through an appropriate foreign key.
- Customer and subscription records must remain identifiable across related datasets.

### 5.2 Data Relationships

- Each customer may have one or more subscription records over time.
- Each subscription may have multiple renewal records across successive renewal periods.
- Each customer may have multiple product usage records for different reporting periods.
- Each customer may have multiple support tickets.
- Each customer may have multiple interaction records.
- Each customer or subscription may be associated with multiple retention actions.
- Related records must maintain valid references to their corresponding customer or subscription.

### 5.3 Historical Data Requirements

The database must preserve sufficient historical information to support trend-based analysis.

The proposed dataset should include:

- Historical subscription and renewal information.
- Periodic product usage records.
- Historical support ticket activity.
- Customer interaction history.
- Previous renewal decisions and outcomes.
- Retention actions and their recorded outcomes.

Historical records will allow the project to analyse changes in customer engagement, renewal patterns, and customer experience over time.

### 5.4 Data Consistency

- Customer identifiers must remain consistent across related datasets.
- Subscription identifiers must correctly reference existing subscriptions.
- Date fields must follow a consistent date format.
- Status fields must use predefined and documented values.
- Revenue fields must use consistent currency representation.
- Related records must maintain logical date sequences.

### 5.5 Data Completeness

- Mandatory identifiers must not be missing.
- Essential customer and subscription attributes must be populated.
- Renewal records must contain sufficient information to identify the relevant subscription and renewal period.
- Optional fields may remain empty when they are not applicable.
- Missing information must not be replaced with misleading or fabricated business values.

### 5.6 Data Scalability

The initial dataset is expected to represent approximately 500 fictional business customers.

The database design should support multiple subscriptions, historical activity records, support tickets, customer interactions, renewal events, and retention actions without requiring changes to the core entity structure.

### 5.7 Analytical Requirements

The database must support the following analytical activities:

- Customer segmentation by industry, business size, and region.
- Active subscription and ARR analysis.
- Upcoming renewal monitoring.
- Historical renewal and churn analysis.
- Product usage and adoption trend analysis.
- Customer support and experience analysis.
- Identification of customer renewal risk factors.
- Calculation of ARR associated with at-risk customers.
- Retention action prioritisation and tracking.

All analytical indicators and risk classifications will be documented separately from the underlying source records. Calculated indicators must not be misrepresented as directly observed business facts.

### 5.8 Synthetic Data Requirements

All datasets created for this project must be synthetically generated.

The generated information must:

- Represent plausible B2B SaaS business scenarios.
- Maintain consistent customer and subscription identifiers.
- Contain logically valid dates and business relationships.
- Include sufficient variation for meaningful analysis.
- Support both successful and unsuccessful renewal scenarios.
- Be clearly identified as synthetic portfolio data.

The synthetic dataset will be used to demonstrate database design, SQL analysis, Python-based analysis, CRM functionality, and Power BI reporting.

## 6. Assumptions, Constraints and Dependencies

The Renewal Radar data design and preparation activities are based on the following assumptions, constraints, and dependencies.

### 6.1 Project Assumptions

- VertexCloud Solutions is a fictional B2B SaaS organisation.
- The organisation operates an annual subscription-based business model.
- The initial synthetic dataset will represent approximately 500 business customers.
- Customer and subscription information is assumed to be maintained through conceptual CRM and subscription management systems.
- Product usage, support, and customer interaction records are assumed to originate from their respective business systems.
- Customers may have multiple subscriptions over time.
- Subscription renewals may result in successful renewal or non-renewal outcomes.
- Customer engagement, support experience, and commercial concerns may influence renewal decisions.
- Retention actions will be recorded to demonstrate intervention tracking and decision support.

### 6.2 Project Constraints

- No real customer or confidential organisational data will be used.
- No live integrations with production CRM, billing, subscription, or product analytics systems will be implemented.
- The project will use synthetically generated CSV datasets for database preparation.
- The database will be designed for analytical and portfolio demonstration purposes rather than production deployment.
- The initial implementation will focus on the seven identified core entities.
- Analytical findings will be limited to the characteristics and assumptions of the generated dataset.
- No actual revenue recovery, churn prevention, or customer retention improvement will be claimed.

### 6.3 Technical Dependencies

The data preparation and implementation activities will depend on the following tools and technologies:

| Tool or Technology | Intended Purpose |
|---|---|
| LibreOffice Calc | Reviewing and inspecting structured CSV datasets |
| Python | Synthetic data generation, data preparation, and analytical validation |
| MySQL | Relational database implementation and SQL analysis |
| MySQL Workbench | Database creation, query execution, and relationship inspection |
| Salesforce Developer Edition | CRM configuration and demonstration |
| Power BI Desktop | Interactive dashboard development and business reporting |
| GitHub | Version control and project documentation |

### 6.4 Data Design Dependencies

The following activities must be completed before the corresponding implementation stages:

- Data requirements must be documented before finalising the logical data model.
- Entity relationships and cardinalities must be established before creating the Entity Relationship Diagram (ERD).
- The ERD must guide the preparation of the data dictionary and database schema.
- Data quality rules must be defined before synthetic dataset validation.
- Primary keys and foreign keys must be established before generating related datasets.
- Validated datasets must be available before implementing the final database and analytical reports.

### 6.5 Limitations of the Assumptions

The proposed data sources, business scenarios, and relationships are based on the fictional project context.

They have not been verified against actual organisational databases or confirmed through real stakeholder interviews.

Any conclusions derived from the synthetic datasets must therefore be interpreted as portfolio demonstration findings rather than evidence of actual business performance.

## 7. Conclusion

This document establishes the data requirements, proposed data sources, core business entities, and design considerations for the Renewal Radar project.

Seven core entities have been identified: Customers, Subscriptions, Product Usage, Support Tickets, Customer Interactions, Renewal Records, and Retention Actions.

The proposed data structure is intended to provide a consolidated foundation for customer intelligence, product adoption analysis, customer experience monitoring, renewal risk assessment, ARR analysis, and retention decision support.

The project will use synthetically generated datasets representing approximately 500 fictional business customers. Data quality, consistency, historical coverage, and relationships between entities will be considered throughout the preparation and implementation activities.

The requirements established in this document will guide the next stage of Phase 4: database design and Entity Relationship Diagram (ERD) development.

The proposed database structure will be refined during that activity to establish the final relationships, cardinalities, primary keys, and foreign keys required for implementation.