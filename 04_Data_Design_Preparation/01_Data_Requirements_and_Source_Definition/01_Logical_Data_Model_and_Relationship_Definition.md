# Logical Data Model and Relationship Definition

## 1. Document Overview

**Project Name:** Renewal Radar – B2B SaaS Customer Success & Renewal Intelligence System  
**Organisation:** VertexCloud Solutions (Fictional Case Study)  
**Document Name:** Logical Data Model and Relationship Definition  
**Project Phase:** Phase 4 – Data Design and Preparation  
**Prepared By:** Business Analyst  
**Document Status:** Draft

### 1.1 Document Purpose

This document defines the logical database structure proposed for the Renewal Radar project.

It identifies the core data entities, their attributes, primary keys, foreign keys, and relationships.

The document also establishes the relationship cardinalities and structural rules required to maintain data consistency and support reliable business analysis.

### 1.2 Scope

The logical data model covers the following seven core entities:

1. Customers
2. Subscriptions
3. Product Usage
4. Support Tickets
5. Customer Interactions
6. Renewal Records
7. Retention Actions

The model will provide the foundation for the Entity Relationship Diagram (ERD), data dictionary, synthetic dataset generation, and subsequent MySQL database implementation.

### 1.3 Modelling Approach

A relational database approach will be used for the initial implementation.

Each core entity will be represented as a separate logical table. Primary keys will uniquely identify records, while foreign keys will establish relationships between related entities.

The design will support historical records, recurring subscription renewals, periodic product usage monitoring, and retention activity tracking.

The logical model will be refined before physical database implementation to ensure that its structure supports the project's analytical requirements.

## 2. Entity Identification

The logical data model consists of seven core entities. Each entity represents a distinct business information category required by the Renewal Radar solution.

### 2.1 Customers

**Entity Name:** Customers  
**Primary Key:** Customer_ID

Stores the profile and business information of each customer organisation.

It provides the central customer reference for subscriptions, product usage, support tickets, customer interactions, renewal records, and retention actions.

### 2.2 Subscriptions

**Entity Name:** Subscriptions  
**Primary Key:** Subscription_ID  
**Foreign Key:** Customer_ID

Stores customer subscription agreements, including subscription plans, contract periods, subscription status, and annual recurring revenue.

Each subscription belongs to one customer. A customer may have multiple subscriptions over time.

### 2.3 Product Usage

**Entity Name:** Product_Usage  
**Primary Key:** Usage_Record_ID  
**Foreign Keys:** Customer_ID, Subscription_ID

Stores periodic records of customer engagement with the VertexCloud Solutions platform.

Each usage record represents a specific reporting period and is associated with a customer and their relevant subscription.

### 2.4 Support Tickets

**Entity Name:** Support_Tickets  
**Primary Key:** Support_Ticket_ID  
**Foreign Keys:** Customer_ID, Subscription_ID

Stores customer support requests, issue categories, ticket priorities, resolution details, and feedback.

A customer may raise multiple support tickets. A ticket may also be associated with a specific subscription.

### 2.5 Customer Interactions

**Entity Name:** Customer_Interactions  
**Primary Key:** Interaction_ID  
**Foreign Key:** Customer_ID

Stores customer communication and engagement records, including meetings, calls, emails, interaction summaries, and follow-up details.

A customer may have multiple interaction records over time.

### 2.6 Renewal Records

**Entity Name:** Renewal_Records  
**Primary Key:** Renewal_ID  
**Foreign Keys:** Customer_ID, Subscription_ID

Stores renewal events associated with customer subscriptions.

It captures renewal due dates, decisions, outcomes, renewal revenue, and non-renewal reasons.

A subscription may have multiple renewal records across successive renewal periods.

### 2.7 Retention Actions

**Entity Name:** Retention_Actions  
**Primary Key:** Retention_Action_ID  
**Foreign Keys:** Customer_ID, Subscription_ID

Stores retention activities intended to address customer concerns and support renewal decisions.

It captures recommended actions, priorities, assigned owners, deadlines, action status, and recorded outcomes.

A customer or subscription may be associated with multiple retention actions.

## 3. Entity Relationships and Cardinalities

The seven entities will be connected through primary key and foreign key relationships.

The logical data model will use one-to-many relationships wherever a business entity can have multiple related records.

### 3.1 Relationship Definition

| No. | Parent Entity | Child Entity | Relationship | Cardinality |
|---|---|---|---|---|
| 1 | Customers | Subscriptions | One customer may have multiple subscriptions. | 1:M |
| 2 | Customers | Product_Usage | One customer may have multiple usage records. | 1:M |
| 3 | Subscriptions | Product_Usage | One subscription may have multiple usage records. | 1:M |
| 4 | Customers | Support_Tickets | One customer may raise multiple support tickets. | 1:M |
| 5 | Subscriptions | Support_Tickets | One subscription may be associated with multiple support tickets. | 1:M |
| 6 | Customers | Customer_Interactions | One customer may have multiple interaction records. | 1:M |
| 7 | Customers | Renewal_Records | One customer may have multiple renewal records. | 1:M |
| 8 | Subscriptions | Renewal_Records | One subscription may have multiple renewal records across renewal periods. | 1:M |
| 9 | Customers | Retention_Actions | One customer may have multiple retention actions. | 1:M |
| 10 | Subscriptions | Retention_Actions | One subscription may be associated with multiple retention actions. | 1:M |

### 3.2 Relationship Explanations

**Customers to Subscriptions**

A customer may purchase multiple subscriptions over time. Each subscription must belong to one existing customer.

**Customers and Subscriptions to Product Usage**

A customer may generate multiple product usage records across different reporting periods. Each usage record must reference an existing customer and subscription.

**Customers and Subscriptions to Support Tickets**

A customer may raise multiple support tickets. A ticket may be associated with a particular subscription. Subscription association may be left empty when a ticket concerns the overall customer account rather than a specific subscription.

**Customers to Customer Interactions**

A customer may have multiple recorded interactions, including meetings, calls, emails, and follow-up activities. Each interaction must reference an existing customer.

**Customers and Subscriptions to Renewal Records**

A customer may have multiple renewal records because subscriptions can be renewed across successive contract periods. Each renewal record must reference an existing customer and the corresponding subscription.

**Customers and Subscriptions to Retention Actions**

A customer may have multiple retention actions. Actions may relate to a specific subscription or to the overall customer relationship. Subscription association may therefore be optional.

### 3.3 Cardinality Rules

The following rules will guide the database implementation:

- One customer can have multiple subscriptions, but each subscription belongs to only one customer.
- One subscription can have multiple historical product usage records.
- One customer can have multiple support tickets and interaction records.
- One subscription can have multiple associated support tickets.
- One subscription can have multiple renewal records across different renewal periods.
- One customer or subscription can have multiple retention actions.
- Each child record must reference a valid parent record wherever a relationship is required.
- Optional subscription references must be permitted only for support tickets and retention actions where the activity is account-level.

### 3.4 Relationship Integrity Considerations

Where a child entity contains both Customer_ID and Subscription_ID, the database must ensure that the referenced subscription belongs to the same customer.

This consistency must be enforced through appropriate database constraints during physical database design.

Foreign key relationships must prevent invalid references and maintain consistency across the related datasets.

### 3.5 Relationship Design Summary

The proposed logical model uses one-to-many relationships between customers, subscriptions, and their associated business activity records.

This structure supports historical analysis while allowing the project to connect customer profiles, subscription information, product engagement, support experience, renewal outcomes, and retention interventions.

## 4. Primary Key and Foreign Key Definition

Primary keys and foreign keys will be used to maintain record uniqueness and establish valid relationships between the seven database entities.

### 4.1 Primary Key Definition

Each entity will contain a primary key that uniquely identifies every record.

| Entity | Primary Key | Description |
|---|---|---|
| Customers | Customer_ID | Uniquely identifies each customer organisation. |
| Subscriptions | Subscription_ID | Uniquely identifies each subscription agreement. |
| Product_Usage | Usage_Record_ID | Uniquely identifies each product usage record. |
| Support_Tickets | Support_Ticket_ID | Uniquely identifies each support ticket. |
| Customer_Interactions | Interaction_ID | Uniquely identifies each customer interaction. |
| Renewal_Records | Renewal_ID | Uniquely identifies each renewal event. |
| Retention_Actions | Retention_Action_ID | Uniquely identifies each retention action. |

### 4.2 Foreign Key Definition

Foreign keys will connect child records to their corresponding parent records.

| Entity | Foreign Key | References |
|---|---|---|
| Subscriptions | Customer_ID | Customers(Customer_ID) |
| Product_Usage | Customer_ID | Customers(Customer_ID) |
| Product_Usage | Subscription_ID | Subscriptions(Subscription_ID) |
| Support_Tickets | Customer_ID | Customers(Customer_ID) |
| Support_Tickets | Subscription_ID | Subscriptions(Subscription_ID) |
| Customer_Interactions | Customer_ID | Customers(Customer_ID) |
| Renewal_Records | Customer_ID | Customers(Customer_ID) |
| Renewal_Records | Subscription_ID | Subscriptions(Subscription_ID) |
| Retention_Actions | Customer_ID | Customers(Customer_ID) |
| Retention_Actions | Subscription_ID | Subscriptions(Subscription_ID) |

### 4.3 Key Constraints

The following constraints will guide physical database implementation:

- Every primary key must contain a unique, non-null value.
- Every required foreign key must reference an existing parent record.
- Foreign key values must remain consistent with the corresponding parent entity.
- Customer_ID must correctly identify the customer associated with each subscription.
- Where both Customer_ID and Subscription_ID are stored in a child record, the database must ensure that the subscription belongs to the specified customer.
- Subscription_ID may be NULL in Support_Tickets and Retention_Actions when the record relates to the overall customer account rather than a specific subscription.
- Historical records must retain their original identifiers to support reliable analysis.

### 4.4 Referential Integrity

Referential integrity ensures that relationships between database tables remain valid.

The database implementation will use appropriate foreign key constraints to prevent child records from referencing nonexistent customers or subscriptions.

For entities containing both Customer_ID and Subscription_ID, an appropriate composite foreign key design will be considered to prevent mismatched customer and subscription references.

These constraints will be implemented and tested during the MySQL database development stage.

## 5. Entity Participation and Optionality

Entity participation defines whether a record must be associated with another entity or whether the relationship is optional.

The following rules will guide the logical and physical database design.

### 5.1 Customer Participation

- Every subscription must belong to an existing customer.
- Every product usage record must reference an existing customer.
- Every support ticket must reference an existing customer.
- Every customer interaction must reference an existing customer.
- Every renewal record must reference an existing customer.
- Every retention action must reference an existing customer.

A customer record may exist without having any associated subscriptions or activity records.

### 5.2 Subscription Participation

- Every subscription must be associated with one customer.
- Every product usage record must reference one subscription.
- A support ticket may reference a subscription when the issue relates to a specific subscription.
- Every renewal record must reference one subscription.
- A retention action may reference a subscription when the intervention relates to a specific subscription.

Support ticket and retention action records may exist without a Subscription_ID when they concern the overall customer account.

### 5.3 Relationship Optionality Matrix

| Relationship | Parent Participation | Child Participation |
|---|---|---|
| Customers – Subscriptions | Optional | Mandatory |
| Customers – Product_Usage | Optional | Mandatory |
| Subscriptions – Product_Usage | Optional | Mandatory |
| Customers – Support_Tickets | Optional | Mandatory |
| Subscriptions – Support_Tickets | Optional | Optional |
| Customers – Customer_Interactions | Optional | Mandatory |
| Customers – Renewal_Records | Optional | Mandatory |
| Subscriptions – Renewal_Records | Optional | Mandatory |
| Customers – Retention_Actions | Optional | Mandatory |
| Subscriptions – Retention_Actions | Optional | Optional |

### 5.4 Database Implementation Considerations

The following rules will be applied when creating the database:

- Mandatory foreign key fields must not accept NULL values.
- Optional Subscription_ID fields in Support_Tickets and Retention_Actions may accept NULL values.
- Optional relationships must not result in invalid references when a value is provided.
- A child record must not exist without its required parent record.
- Customers without subscriptions or activity records must remain valid customer records.

### 5.5 Business Relevance

These participation rules allow the database to represent different customer scenarios realistically.

For example, a newly registered customer may not yet have generated product usage, support tickets, or renewal records.

Similarly, a customer-level support issue may not relate to a specific subscription.

Allowing appropriate optional relationships ensures that the database can represent these scenarios without creating unnecessary or artificial records.

## 5. Entity Participation and Optionality

Entity participation defines whether a record must be associated with another entity or whether the relationship is optional.

The following rules will guide the logical and physical database design.

### 5.1 Customer Participation

- Every subscription must belong to an existing customer.
- Every product usage record must reference an existing customer.
- Every support ticket must reference an existing customer.
- Every customer interaction must reference an existing customer.
- Every renewal record must reference an existing customer.
- Every retention action must reference an existing customer.

A customer record may exist without having any associated subscriptions or activity records.

### 5.2 Subscription Participation

- Every subscription must be associated with one customer.
- Every product usage record must reference one subscription.
- A support ticket may reference a subscription when the issue relates to a specific subscription.
- Every renewal record must reference one subscription.
- A retention action may reference a subscription when the intervention relates to a specific subscription.

Support ticket and retention action records may exist without a Subscription_ID when they concern the overall customer account.

### 5.3 Relationship Optionality Matrix

| Relationship | Parent Participation | Child Participation |
|---|---|---|
| Customers – Subscriptions | Optional | Mandatory |
| Customers – Product_Usage | Optional | Mandatory |
| Subscriptions – Product_Usage | Optional | Mandatory |
| Customers – Support_Tickets | Optional | Mandatory |
| Subscriptions – Support_Tickets | Optional | Optional |
| Customers – Customer_Interactions | Optional | Mandatory |
| Customers – Renewal_Records | Optional | Mandatory |
| Subscriptions – Renewal_Records | Optional | Mandatory |
| Customers – Retention_Actions | Optional | Mandatory |
| Subscriptions – Retention_Actions | Optional | Optional |

### 5.4 Database Implementation Considerations

The following rules will be applied when creating the database:

- Mandatory foreign key fields must not accept NULL values.
- Optional Subscription_ID fields in Support_Tickets and Retention_Actions may accept NULL values.
- Optional relationships must not result in invalid references when a value is provided.
- A child record must not exist without its required parent record.
- Customers without subscriptions or activity records must remain valid customer records.

### 5.5 Business Relevance

These participation rules allow the database to represent different customer scenarios realistically.

For example, a newly registered customer may not yet have generated product usage, support tickets, or renewal records.

Similarly, a customer-level support issue may not relate to a specific subscription.

Allowing appropriate optional relationships ensures that the database can represent these scenarios without creating unnecessary or artificial records.

## 7. Logical Data Model Structure

The logical data model will consist of seven related entities connected through primary key and foreign key relationships.

The Customers entity will serve as the central reference for customer-related information, while the Subscriptions entity will connect customers to subscription-specific business activities.

### 7.1 Entity Structure

| Entity | Primary Key | Foreign Keys |
|---|---|---|
| Customers | Customer_ID | None |
| Subscriptions | Subscription_ID | Customer_ID |
| Product_Usage | Usage_Record_ID | Customer_ID, Subscription_ID |
| Support_Tickets | Support_Ticket_ID | Customer_ID, Subscription_ID |
| Customer_Interactions | Interaction_ID | Customer_ID |
| Renewal_Records | Renewal_ID | Customer_ID, Subscription_ID |
| Retention_Actions | Retention_Action_ID | Customer_ID, Subscription_ID |

### 7.2 Logical Relationship Overview

The proposed database structure follows this relationship hierarchy:

**Customers**
- Connects to multiple Subscriptions.
- Connects to multiple Product_Usage records.
- Connects to multiple Support_Tickets.
- Connects to multiple Customer_Interactions.
- Connects to multiple Renewal_Records.
- Connects to multiple Retention_Actions.

**Subscriptions**
- Belongs to one Customer.
- Connects to multiple Product_Usage records.
- May connect to multiple Support_Tickets.
- Connects to multiple Renewal_Records.
- May connect to multiple Retention_Actions.

### 7.3 Historical Data Support

The logical model will support historical analysis through multiple records associated with the same customer and subscription.

Examples include:

- Multiple monthly product usage records for a subscription.
- Multiple support tickets over the customer relationship.
- Multiple customer interactions over time.
- Multiple renewal records across successive contract periods.
- Multiple retention actions associated with customer concerns.

This structure will allow the analytical solution to examine customer behaviour and renewal performance across different periods.

### 7.4 Data Model Design Principle

The logical model will maintain a clear separation between customer information, subscription information, and business activity records.

This separation will reduce unnecessary duplication, support consistent data maintenance, and allow related information to be analysed through appropriate database relationships.

The final physical database design will implement the logical structure using appropriate SQL data types, primary key constraints, foreign key constraints, uniqueness rules, and nullability settings.

## 8. Conclusion

This document establishes the proposed logical database structure for the Renewal Radar project.

Seven core entities have been defined, along with their primary keys, foreign keys, relationship cardinalities, participation rules, and business constraints.

The Customers and Subscriptions entities provide the foundation for connecting customer profiles with subscription-related business activities. The remaining entities capture product usage, customer support, interactions, renewal events, and retention actions.

The proposed relational structure is designed to support historical data analysis, maintain referential integrity, minimise unnecessary data duplication, and provide a consistent foundation for business reporting.

The next stage will involve translating this logical model into a visual Entity Relationship Diagram (ERD), followed by the preparation of a detailed data dictionary and physical database design.

The model will be reviewed against the project's analytical requirements before implementation in MySQL.