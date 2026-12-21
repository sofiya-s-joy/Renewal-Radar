# Renewal Radar – Database Schema Implementation Documentation

## 1. Project Overview

**Project Name:** Renewal Radar – B2B SaaS Customer Success & Renewal Intelligence System

**Organisation:** VertexCloud Solutions (Fictional)

**Database Name:** Renewal_Radar

**Database Platform:** MySQL 8.0

**Purpose:** To implement a relational database that stores customer, subscription, product usage, support ticket, customer interaction, renewal, and retention action information for customer success and renewal intelligence analysis.

All datasets used in this project are synthetic and created for portfolio demonstration purposes.

## 2. Database Implementation

The Renewal_Radar database was successfully created in MySQL Workbench.

The database was implemented using SQL `CREATE DATABASE` and `CREATE TABLE` statements.

The database contains seven relational tables:

| No. | Table Name | Purpose |
|---|---|---|
| 1 | Customers | Stores customer information and business details. |
| 2 | Subscriptions | Stores subscription plans, dates, status, and Annual Recurring Revenue (ARR). |
| 3 | Product_Usage | Stores monthly product usage and adoption information. |
| 4 | Support_Tickets | Stores customer support requests and resolution information. |
| 5 | Customer_Interactions | Stores customer communication and interaction records. |
| 6 | Renewal_Records | Stores renewal due dates, decisions, outcomes, and renewal ARR. |
| 7 | Retention_Actions | Stores identified customer concerns and recommended retention activities. |

## 3. Database Design and Constraints

The following database design elements were implemented:

- Primary keys were defined for all seven tables.
- Foreign keys were established to maintain relationships between customers, subscriptions, and related records.
- Composite foreign keys were implemented where required to maintain customer-subscription consistency.
- Appropriate SQL data types were assigned based on the data dictionary.
- Mandatory fields were defined using `NOT NULL`.
- Optional fields were permitted to contain `NULL`.
- Unique constraints were implemented for subscription and reporting-period combinations in Product_Usage.
- Check constraints were implemented for applicable numerical and date conditions.

The database uses the InnoDB storage engine to support relational integrity and foreign key constraints.

## 4. Table Structure Verification

After creating the database tables, their structures were checked using the MySQL `DESCRIBE` statement.

The following checks were completed:

1. Verified that all seven tables were created.
2. Checked the column names in each table.
3. Checked the assigned SQL data types.
4. Verified primary key definitions.
5. Verified foreign key indexing.
6. Checked mandatory and optional fields through their NULL settings.

All seven table structures were verified against the project's data dictionary.

## 5. SQL Commands Used

The following SQL commands were used during implementation and verification:

- `CREATE DATABASE` – Creates the Renewal_Radar database.
- `USE` – Selects the database for subsequent operations.
- `CREATE TABLE` – Creates the seven relational tables.
- `SHOW TABLES` – Displays the tables available in the database.
- `DESCRIBE` – Displays the structure of an individual table.

## 6. Implementation Outcome

The database schema implementation was completed successfully.

The following outcomes were confirmed:

- Renewal_Radar database created successfully.
- Seven relational tables created successfully.
- Primary keys and foreign key definitions implemented.
- Required database constraints included.
- All seven table structures checked against the data dictionary.
- SQL verification script saved for documentation and future reference.

## 7. Next Implementation Stage

The next stage will involve importing the seven generated synthetic CSV datasets into their corresponding MySQL tables.

Data import and post-import integrity checks will be documented separately.

---

**Project:** Renewal Radar  
**Phase:** Phase 4 – Data Design and Preparation  
**Section:** SQL Database Implementation  
**Organisation:** VertexCloud Solutions (Fictional)