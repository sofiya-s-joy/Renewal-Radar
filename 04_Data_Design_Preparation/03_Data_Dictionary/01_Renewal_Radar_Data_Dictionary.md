\# Renewal Radar Data Dictionary



\## 1. Document Overview



\*\*Project Name:\*\* Renewal Radar – B2B SaaS Customer Success \& Renewal Intelligence System  

\*\*Organisation:\*\* VertexCloud Solutions (Fictional Case Study)  

\*\*Document Name:\*\* Renewal Radar Data Dictionary  

\*\*Project Phase:\*\* Phase 4 – Data Design and Preparation  

\*\*Prepared By:\*\* Business Analyst  

\*\*Document Status:\*\* Draft



\### 1.1 Document Purpose



This document defines the fields, attributes, data types, descriptions, and constraints associated with the seven core database entities in the Renewal Radar project.



It provides a standard reference for understanding how each data field will be structured, stored, and used within the proposed relational database.



\### 1.2 Scope



The data dictionary covers the following seven entities:



1\. Customers

2\. Subscriptions

3\. Product\_Usage

4\. Support\_Tickets

5\. Customer\_Interactions

6\. Renewal\_Records

7\. Retention\_Actions



For each entity, the document will specify:



\- Field name

\- Proposed SQL data type

\- Field description

\- Primary key or foreign key designation

\- Nullability

\- Relevant validation rules and constraints



\### 1.3 Intended Usage



The data dictionary will guide:



\- MySQL database and table creation.

\- Synthetic dataset generation.

\- Data validation and quality checks.

\- SQL queries and analytical calculations.

\- Power BI data modelling and reporting.

\- Consistent interpretation of business information across the project.



\### 1.4 Data Design Considerations



The proposed database will use MySQL-compatible data types and relational constraints.



All datasets will be synthetically generated for portfolio demonstration purposes.



Field definitions and data types will be reviewed against the logical data model before physical database implementation.



\# Renewal Radar Data Dictionary



\## 1. Document Overview



\*\*Project Name:\*\* Renewal Radar – B2B SaaS Customer Success \& Renewal Intelligence System  

\*\*Organisation:\*\* VertexCloud Solutions (Fictional Case Study)  

\*\*Document Name:\*\* Renewal Radar Data Dictionary  

\*\*Project Phase:\*\* Phase 4 – Data Design and Preparation  

\*\*Prepared By:\*\* Business Analyst  

\*\*Document Status:\*\* Draft



\### 1.1 Document Purpose



This document defines the fields, attributes, data types, descriptions, and constraints associated with the seven core database entities in the Renewal Radar project.



It provides a standard reference for understanding how each data field will be structured, stored, and used within the proposed relational database.



\### 1.2 Scope



The data dictionary covers the following seven entities:



1\. Customers

2\. Subscriptions

3\. Product\_Usage

4\. Support\_Tickets

5\. Customer\_Interactions

6\. Renewal\_Records

7\. Retention\_Actions



For each entity, the document will specify:



\- Field name

\- Proposed SQL data type

\- Field description

\- Primary key or foreign key designation

\- Nullability

\- Relevant validation rules and constraints



\### 1.3 Intended Usage



The data dictionary will guide:



\- MySQL database and table creation.

\- Synthetic dataset generation.

\- Data validation and quality checks.

\- SQL queries and analytical calculations.

\- Power BI data modelling and reporting.

\- Consistent interpretation of business information across the project.



\### 1.4 Data Design Considerations



The proposed database will use MySQL-compatible data types and relational constraints.



All datasets will be synthetically generated for portfolio demonstration purposes.



Field definitions and data types will be reviewed against the logical data model before physical database implementation.



\## 2. Customers Table



\*\*Table Name:\*\* Customers



\*\*Purpose:\*\* Stores the profile and business information of each customer organisation.



\*\*Primary Key:\*\* Customer\_ID



\### 2.1 Field Definitions



| Field Name | Data Type | Key | Nullable | Description |



| Customer\_ID | VARCHAR(10) | PK | No | Unique identifier assigned to each customer. |

| Customer\_Name | VARCHAR(150) | — | No | Name of the customer organisation. |

| Industry | VARCHAR(80) | — | No | Industry in which the customer operates. |

| Business\_Size | VARCHAR(30) | — | No | Business size classification, such as Small, Medium, or Large. |

| Region | VARCHAR(60) | — | No | Geographic region associated with the customer. |

| Customer\_Type | VARCHAR(30) | — | No | Customer classification, such as Customer or Prospect. |

| Customer\_Status | VARCHAR(30) | — | No | Current relationship status of the customer. |

| Customer\_Creation\_Date | DATE | — | No | Date on which the customer record was created. |



\### 2.2 Primary Key and Constraints



\- Customer\_ID must uniquely identify each customer.

\- Customer\_ID must not contain NULL values.

\- Customer\_Name must not be empty.

\- Industry, Business\_Size, Region, Customer\_Type, and Customer\_Status must use documented values.

\- Customer\_Creation\_Date must contain a valid date.

\- Customer records must not be duplicated.



\### 2.3 Data Quality Considerations



\- Customer identifiers must follow a consistent format.

\- Customer names must be consistently recorded.

\- Industry and business size classifications must use standardised categories.

\- Customer status must reflect a valid business relationship state.

\- Customer creation dates must not contain invalid or future dates relative to the dataset's defined reference date.



\### 2.4 Example Identifier Format



Customer\_ID values will follow this synthetic identifier pattern:



`CUST0001`, `CUST0002`, `CUST0003`



These identifiers are fictional and will be generated during dataset preparation.



\# Renewal Radar Data Dictionary



\## 1. Document Overview



\*\*Project Name:\*\* Renewal Radar – B2B SaaS Customer Success \& Renewal Intelligence System  

\*\*Organisation:\*\* VertexCloud Solutions (Fictional Case Study)  

\*\*Document Name:\*\* Renewal Radar Data Dictionary  

\*\*Project Phase:\*\* Phase 4 – Data Design and Preparation  

\*\*Prepared By:\*\* Business Analyst  

\*\*Document Status:\*\* Draft



\### 1.1 Document Purpose



This document defines the fields, attributes, data types, descriptions, and constraints associated with the seven core database entities in the Renewal Radar project.



It provides a standard reference for understanding how each data field will be structured, stored, and used within the proposed relational database.



\### 1.2 Scope



The data dictionary covers Customers, Subscriptions, Product\_Usage, Support\_Tickets, Customer\_Interactions, Renewal\_Records, and Retention\_Actions.



\### 1.3 Intended Usage



The data dictionary will guide database creation, synthetic dataset generation, data validation, SQL analysis, Power BI modelling, and consistent interpretation of business information.



\### 1.4 Data Design Considerations



The proposed database will use MySQL-compatible data types and relational constraints. All datasets will be synthetically generated for portfolio demonstration purposes.



\## 2. Customers Table



\*\*Table Name:\*\* Customers



\*\*Purpose:\*\* Stores the profile and business information of each customer organisation.



\*\*Primary Key:\*\* Customer\_ID



| Field Name | Data Type | Key | Nullable | Description |

| Customer\_ID | VARCHAR(10) | PK | No | Unique customer identifier. |

| Customer\_Name | VARCHAR(150) | — | No | Customer organisation name. |

| Industry | VARCHAR(80) | — | No | Customer industry. |

| Business\_Size | VARCHAR(30) | — | No | Business size classification. |

| Region | VARCHAR(60) | — | No | Customer geographic region. |

| Customer\_Type | VARCHAR(30) | — | No | Customer classification. |

| Customer\_Status | VARCHAR(30) | — | No | Current customer relationship status. |

| Customer\_Creation\_Date | DATE | — | No | Date customer record was created. |



\### 2.1 Primary Key and Constraints



\- Customer\_ID must be unique and non-null.

\- Customer\_Name must not be empty.

\- Industry, Business\_Size, Region, Customer\_Type, and Customer\_Status must use documented values.

\- Customer\_Creation\_Date must contain a valid date.

\- Customer records must not be duplicated.



\### 2.2 Example Identifier Format



`CUST0001`, `CUST0002`, `CUST0003`



\## 3. Subscriptions Table



\*\*Table Name:\*\* Subscriptions



\*\*Purpose:\*\* Stores customer subscription agreements, including subscription plans, contract periods, status, and annual recurring revenue.



\*\*Primary Key:\*\* Subscription\_ID



\*\*Foreign Key:\*\* Customer\_ID references Customers(Customer\_ID).



\### 3.1 Field Definitions



| Field Name | Data Type | Key | Nullable | Description |



| Subscription\_ID | VARCHAR(12) | PK | No | Unique identifier assigned to each subscription. |

| Customer\_ID | VARCHAR(10) | FK | No | Identifies the customer associated with the subscription. |

| Subscription\_Plan | VARCHAR(50) | — | No | Subscription plan selected by the customer. |

| Subscription\_Start\_Date | DATE | — | No | Date the subscription begins. |

| Subscription\_End\_Date | DATE | — | No | Date the subscription contract ends. |

| Subscription\_Status | VARCHAR(30) | — | No | Current subscription status. |

| ARR | DECIMAL(12,2) | — | No | Annual recurring revenue associated with the subscription. |

| Billing\_Frequency | VARCHAR(20) | — | No | Frequency of subscription billing. |



\### 3.2 Primary Key and Foreign Key Constraints



\- Subscription\_ID must uniquely identify each subscription.

\- Customer\_ID must reference an existing customer.

\- Every subscription must belong to exactly one customer.

\- Multiple subscriptions may belong to the same customer.

\- Subscription start dates must precede subscription end dates.

\- ARR must be greater than or equal to zero.

\- Subscription status and billing frequency must use predefined values.



\### 3.3 Data Quality Considerations



\- Subscription identifiers must follow a consistent format.

\- Customer references must match the Customers table.

\- Contract dates must be logically valid.

\- Revenue values must use a consistent currency representation.

\- Historical subscriptions must remain available for renewal analysis.



\### 3.4 Example Identifier Format



\*\*Subscription\_ID:\*\* `SUB000000001`



\*\*Customer\_ID:\*\* `CUST0001`



All identifiers and example records are synthetic.



\## 4. Product\_Usage Table



\*\*Table Name:\*\* Product\_Usage



\*\*Purpose:\*\* Stores periodic records of customer engagement with the VertexCloud Solutions platform to support product adoption and usage trend analysis.



\*\*Primary Key:\*\* Usage\_Record\_ID



\*\*Foreign Keys:\*\*

\- Customer\_ID references Customers(Customer\_ID).

\- Subscription\_ID references Subscriptions(Subscription\_ID).



\### 4.1 Field Definitions



| Field Name | Data Type | Key | Nullable | Description |

| Usage\_Record\_ID | VARCHAR(12) | PK | No | Unique identifier for each product usage record. |

| Customer\_ID | VARCHAR(10) | FK | No | Identifies the customer associated with the usage record. |

| Subscription\_ID | VARCHAR(12) | FK | No | Identifies the subscription associated with the usage record. |

| Reporting\_Period | DATE | — | No | Date representing the reporting period, using its first day as the monthly period identifier. |

| Login\_Frequency | INT | — | No | Number of customer platform logins during the reporting period. |

| Active\_Users | INT | — | No | Number of active users associated with the subscription during the reporting period. |

| Feature\_Usage | INT | — | No | Number of recorded feature usage activities during the reporting period. |

| Feature\_Adoption\_Indicators | VARCHAR(255) | — | Yes | Summary of feature adoption indicators or categories. |

| Usage\_Trend | VARCHAR(20) | — | No | Direction of usage compared with the previous reporting period. |

| Last\_Activity\_Date | DATE | — | Yes | Date of the most recent recorded customer activity. |



\### 4.2 Primary Key and Foreign Key Constraints



\- Usage\_Record\_ID must uniquely identify each usage record.

\- Customer\_ID must reference an existing customer.

\- Subscription\_ID must reference an existing subscription.

\- The referenced subscription must belong to the specified customer.

\- Each record must represent one subscription and one reporting period.

\- Duplicate records for the same subscription and reporting period must not be permitted.



\### 4.3 Data Quality Considerations



\- Login\_Frequency, Active\_Users, and Feature\_Usage must contain non-negative integer values.

\- Active\_Users must not exceed the number of users licensed under the subscription.

\- Reporting\_Period must follow a consistent monthly reporting convention.

\- Last\_Activity\_Date must not precede the subscription start date.

\- Usage\_Trend must use predefined values such as Increasing, Stable, and Declining.

\- Missing feature adoption information may be permitted where it is not available.



\### 4.4 Example Identifier Format



\*\*Usage\_Record\_ID:\*\* `USE000000001`



\*\*Customer\_ID:\*\* `CUST0001`



\*\*Subscription\_ID:\*\* `SUB000000001`



All identifiers and example records are synthetic.



\## 5. Support\_Tickets Table



\*\*Table Name:\*\* Support\_Tickets



\*\*Purpose:\*\* Stores customer support requests, including ticket details, priority, resolution status, and customer feedback. This data supports customer experience analysis and identification of potential renewal risks.



\*\*Primary Key:\*\* Support\_Ticket\_ID



\*\*Foreign Keys:\*\*

\- Customer\_ID references Customers(Customer\_ID).

\- Subscription\_ID references Subscriptions(Subscription\_ID). This field is optional.



\### 5.1 Field Definitions



| Field Name | Data Type | Key | Nullable | Description |

| Support\_Ticket\_ID | VARCHAR(12) | PK | No | Unique identifier for each support ticket. |

| Customer\_ID | VARCHAR(10) | FK | No | Identifies the customer who raised the support ticket. |

| Subscription\_ID | VARCHAR(12) | FK | Yes | Identifies the related subscription, where applicable. |

| Ticket\_Creation\_Date | DATE | — | No | Date on which the support ticket was created. |

| Ticket\_Category | VARCHAR(50) | — | No | Classification of the reported issue. |

| Ticket\_Priority | VARCHAR(20) | — | No | Indicates the urgency of the support request. |

| Ticket\_Status | VARCHAR(30) | — | No | Current status of the support ticket. |

| Resolution\_Date | DATE | — | Yes | Date on which the ticket was resolved. |

| Resolution\_Time | INT | — | Yes | Time taken to resolve the ticket, measured in hours. |

| Customer\_Feedback | VARCHAR(500) | — | Yes | Feedback provided by the customer regarding the support experience. |



\### 5.2 Primary Key and Foreign Key Constraints



\- Support\_Ticket\_ID must uniquely identify each support ticket.

\- Customer\_ID must reference an existing customer.

\- Subscription\_ID must reference an existing subscription when provided.

\- When Subscription\_ID is provided, the subscription must belong to the specified customer.

\- A customer may have multiple support tickets.

\- A subscription may be associated with multiple support tickets.



\### 5.3 Data Quality Considerations



\- Ticket\_Creation\_Date must contain a valid date.

\- Resolution\_Date must not precede Ticket\_Creation\_Date.

\- Resolution\_Time must contain a non-negative integer value when available.

\- Ticket\_Priority must use predefined values such as Low, Medium, High, and Critical.

\- Ticket\_Status must use predefined values such as Open, In Progress, Resolved, and Closed.

\- Unresolved tickets may have NULL values for Resolution\_Date and Resolution\_Time.

\- Customer feedback may remain NULL when the customer has not provided feedback.



\### 5.4 Example Identifier Format



\*\*Support\_Ticket\_ID:\*\* `TKT000000001`



\*\*Customer\_ID:\*\* `CUST0001`



\*\*Subscription\_ID:\*\* `SUB000000001`



All identifiers and example records are synthetic.



\## 6. Customer\_Interactions Table



\*\*Table Name:\*\* Customer\_Interactions



\*\*Purpose:\*\* Stores communication and engagement records between customers and the VertexCloud Solutions team. This data helps analyse customer engagement, follow-up activity, and communication patterns.



\*\*Primary Key:\*\* Interaction\_ID



\*\*Foreign Key:\*\*

\- Customer\_ID references Customers(Customer\_ID).



\### 6.1 Field Definitions



| Field Name | Data Type | Key | Nullable | Description |

| Interaction\_ID | VARCHAR(12) | PK | No | Unique identifier for each customer interaction. |

| Customer\_ID | VARCHAR(10) | FK | No | Identifies the customer involved in the interaction. |

| Interaction\_Date | DATE | — | No | Date on which the interaction occurred. |

| Interaction\_Channel | VARCHAR(30) | — | No | Communication channel used for the interaction. |

| Interaction\_Type | VARCHAR(50) | — | No | Classification of the interaction. |

| Interaction\_Summary | VARCHAR(500) | — | Yes | Brief description of the discussion or interaction. |

| Responsible\_Employee | VARCHAR(100) | — | No | Employee responsible for managing the interaction. |

| Interaction\_Outcome | VARCHAR(50) | — | No | Result or outcome of the interaction. |

| Next\_Follow\_Up\_Date | DATE | — | Yes | Scheduled date for the next customer follow-up, where applicable. |



\### 6.2 Primary Key and Foreign Key Constraints



\- Interaction\_ID must uniquely identify each interaction.

\- Customer\_ID must reference an existing customer.

\- Each interaction must be associated with exactly one customer.

\- A customer may have multiple interaction records.

\- Next\_Follow\_Up\_Date may remain NULL when no further follow-up is required.



\### 6.3 Data Quality Considerations



\- Interaction\_Date must contain a valid date.

\- Next\_Follow\_Up\_Date must not precede Interaction\_Date.

\- Interaction\_Channel must use predefined values such as Email, Phone, Video Call, and Meeting.

\- Interaction\_Type must use consistent categories such as Renewal Discussion, Customer Check-in, Product Feedback, and Issue Follow-up.

\- Interaction\_Outcome must use predefined values such as Positive, Neutral, Negative, and Follow-up Required.

\- Interaction\_Summary may remain NULL when no additional description is available.

\- Responsible\_Employee must not contain empty values.



\### 6.4 Example Identifier Format



\*\*Interaction\_ID:\*\* `INT000000001`



\*\*Customer\_ID:\*\* `CUST0001`



All identifiers and example records are synthetic.



\## 7. Renewal\_Records Table



\*\*Table Name:\*\* Renewal\_Records



\*\*Purpose:\*\* Stores subscription renewal information, including renewal due dates, decisions, outcomes, and associated Annual Recurring Revenue (ARR). This table supports renewal performance analysis and revenue risk assessment.



\*\*Primary Key:\*\* Renewal\_ID



\*\*Foreign Keys:\*\*

\- Customer\_ID references Customers(Customer\_ID).

\- Subscription\_ID references Subscriptions(Subscription\_ID).



\### 7.1 Field Definitions



| Field Name | Data Type | Key | Nullable | Description |



| Renewal\_ID | VARCHAR(12) | PK | No | Unique identifier for each renewal record. |

| Customer\_ID | VARCHAR(10) | FK | No | Identifies the customer associated with the renewal. |

| Subscription\_ID | VARCHAR(12) | FK | No | Identifies the subscription being considered for renewal. |

| Renewal\_Due\_Date | DATE | — | No | Date on which the subscription renewal is due. |

| Renewal\_Decision\_Date | DATE | — | Yes | Date on which the renewal decision was recorded. |

| Renewal\_Outcome | VARCHAR(30) | — | No | Recorded renewal outcome or current decision status. |

| Renewal\_ARR | DECIMAL(12,2) | — | No | Annual Recurring Revenue associated with the renewal. |

| Non\_Renewal\_Reason | VARCHAR(255) | — | Yes | Reason recorded when a customer does not renew. |



\### 7.2 Primary Key and Foreign Key Constraints



\- Renewal\_ID must uniquely identify each renewal record.

\- Customer\_ID must reference an existing customer.

\- Subscription\_ID must reference an existing subscription.

\- The referenced subscription must belong to the specified customer.

\- A customer may have multiple renewal records.

\- A subscription may have multiple renewal records over its lifecycle.

\- Each renewal record must represent a specific renewal event.



\### 7.3 Data Quality Considerations



\- Renewal\_Due\_Date must contain a valid date.

\- Renewal\_Decision\_Date must not precede the relevant renewal decision process or be recorded before the renewal cycle begins.

\- Renewal\_ARR must contain a non-negative monetary value.

\- Renewal\_Outcome must use predefined values such as Pending, Renewed, and Not Renewed.

\- Non\_Renewal\_Reason should be populated when Renewal\_Outcome is Not Renewed.

\- Non\_Renewal\_Reason may remain NULL for pending or successfully renewed subscriptions.

\- Renewal\_ARR should be consistent with the applicable subscription's ARR at the time of the renewal event.



\### 7.4 Example Identifier Format



\*\*Renewal\_ID:\*\* `REN000000001`



\*\*Customer\_ID:\*\* `CUST0001`



\*\*Subscription\_ID:\*\* `SUB000000001`



All identifiers and example records are synthetic.



\## 8. Retention\_Actions Table



\*\*Table Name:\*\* Retention\_Actions



\*\*Purpose:\*\* Stores recommended and assigned retention activities for customers identified as requiring attention. This table supports intervention prioritisation, ownership tracking, and retention performance analysis.



\*\*Primary Key:\*\* Retention\_Action\_ID



\*\*Foreign Keys:\*\*

\- Customer\_ID references Customers(Customer\_ID).

\- Subscription\_ID references Subscriptions(Subscription\_ID). This field is optional.



\### 8.1 Field Definitions



| Field Name | Data Type | Key | Nullable | Description |

| Retention\_Action\_ID | VARCHAR(12) | PK | No | Unique identifier for each retention action. |

| Customer\_ID | VARCHAR(10) | FK | No | Identifies the customer receiving the retention intervention. |

| Subscription\_ID | VARCHAR(12) | FK | Yes | Identifies the related subscription, where applicable. |

| Identified\_Customer\_Concern | VARCHAR(255) | — | No | Describes the customer concern or risk that triggered the intervention. |

| Recommended\_Action | VARCHAR(255) | — | No | Describes the proposed retention activity. |

| Action\_Priority | VARCHAR(20) | — | No | Indicates the urgency of the retention action. |

| Assigned\_Owner | VARCHAR(100) | — | No | Employee responsible for completing the action. |

| Department | VARCHAR(50) | — | No | Department responsible for the retention activity. |

| Action\_Due\_Date | DATE | — | No | Target date for completing the retention action. |

| Action\_Status | VARCHAR(30) | — | No | Current status of the retention action. |

| Completion\_Date | DATE | — | Yes | Date on which the retention action was completed. |

| Action\_Outcome | VARCHAR(255) | — | Yes | Records the result of the retention activity. |



\### 8.2 Primary Key and Foreign Key Constraints



\- Retention\_Action\_ID must uniquely identify each retention action.

\- Customer\_ID must reference an existing customer.

\- Subscription\_ID must reference an existing subscription when provided.

\- When Subscription\_ID is provided, the subscription must belong to the specified customer.

\- A customer may have multiple retention actions.

\- A subscription may be associated with multiple retention actions.

\- Each retention action must have an assigned owner and due date.



\### 8.3 Data Quality Considerations



\- Action\_Priority must use predefined values such as Low, Medium, High, and Critical.

\- Action\_Status must use predefined values such as Planned, In Progress, Completed, and Cancelled.

\- Action\_Due\_Date must contain a valid date.

\- Completion\_Date must not precede the action assignment date, where that date is available.

\- Completion\_Date should be populated when Action\_Status is Completed.

\- Action\_Outcome should be recorded when an action is completed and its result is available.

\- Assigned\_Owner and Department must use consistent naming conventions.

\- Identified\_Customer\_Concern and Recommended\_Action must not contain empty values.



\### 8.4 Example Identifier Format



\*\*Retention\_Action\_ID:\*\* `ACT000000001`



\*\*Customer\_ID:\*\* `CUST0001`



\*\*Subscription\_ID:\*\* `SUB000000001`



All identifiers and example records are synthetic.



\## 9. Relationships and Referential Integrity



\### 9.1 Table Relationship Summary



The database contains seven interconnected tables.



| Parent Table | Child Table | Relationship | Foreign Key |



| Customers | Subscriptions | One-to-Many (1:M) | Customer\_ID |

| Customers | Product\_Usage | One-to-Many (1:M) | Customer\_ID |

| Subscriptions | Product\_Usage | One-to-Many (1:M) | Subscription\_ID |

| Customers | Support\_Tickets | One-to-Many (1:M) | Customer\_ID |

| Subscriptions | Support\_Tickets | One-to-Many (1:M) | Subscription\_ID |

| Customers | Customer\_Interactions | One-to-Many (1:M) | Customer\_ID |

| Customers | Renewal\_Records | One-to-Many (1:M) | Customer\_ID |

| Subscriptions | Renewal\_Records | One-to-Many (1:M) | Subscription\_ID |

| Customers | Retention\_Actions | One-to-Many (1:M) | Customer\_ID |

| Subscriptions | Retention\_Actions | One-to-Many (1:M) | Subscription\_ID |



\### 9.2 Referential Integrity Rules



\- Every foreign key must reference an existing record in its parent table.

\- Customer\_ID must remain consistent across related customer and subscription records.

\- Wherever a child table contains both Customer\_ID and Subscription\_ID, the subscription must belong to the specified customer.

\- Product\_Usage and Renewal\_Records require a Subscription\_ID.

\- Support\_Tickets and Retention\_Actions may have a NULL Subscription\_ID when an activity is not associated with a specific subscription.

\- Deleting a parent record must not leave unrelated or orphaned child records.



\### 9.3 Additional Database Constraints



The following additional constraints must be considered during physical database implementation:



1\. A unique composite constraint on (Subscription\_ID, Customer\_ID) in the Subscriptions table will support composite foreign key validation.

2\. Product\_Usage must have a unique constraint on (Subscription\_ID, Reporting\_Period) to prevent duplicate monthly usage records for the same subscription.

3\. Child tables containing both Customer\_ID and Subscription\_ID must use a composite foreign key referencing the corresponding subscription and customer combination.

4\. All primary key fields must be unique and non-null.

5\. Required fields must not contain NULL values.

6\. Optional fields must allow NULL values where specified in the field definitions.



\### 9.4 Conclusion



The data dictionary establishes the structure, field definitions, data types, key constraints, and data quality requirements for all seven tables in the Renewal Radar database.



It serves as the reference for synthetic dataset generation, MySQL database implementation, data validation, SQL analysis, and subsequent Power BI reporting.

