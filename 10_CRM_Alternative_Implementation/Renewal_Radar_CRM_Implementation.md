# RENEWAL RADAR
## CRM Implementation — Alternative Solution

**Project:** Renewal Radar — B2B SaaS Customer Success & Renewal Intelligence System

**Component:** Customer Relationship Management (CRM)

**Implementation Technologies:** Python, Streamlit and MySQL

**Database Records:** 11,600

**- CRM Modules: 7 → CRM Management Modules: 7 + Central Dashboard
- Seven CRM modules were developed: → Seven CRM management modules and a central dashboard were developed

**Implementation Status:** Locally implemented and tested

---

# 1. Project Overview

Renewal Radar is a B2B SaaS Customer Success and Renewal Intelligence System designed to support customer management, subscription monitoring, product usage analysis, customer support, communication history, renewal tracking and retention activities.

The CRM component provides a centralized interface for accessing and managing customer-related business information.

The implementation uses Python and Streamlit for the application interface and MySQL as the relational database.

The solution integrates with the existing Renewal Radar database, containing 11,600 synthetic business records across seven related tables.

# 2. Business Objectives

The CRM application was developed to:

1. Centralize customer information.
2. Manage customer subscriptions and billing details.
3. Monitor customer product usage and engagement.
4. Manage customer support tickets.
5. Maintain customer communication history.
6. Track renewal dates, decisions and outcomes.
7. Organize customer retention activities.
8. Provide access to related customer and subscription information.
9. Support record searching, viewing, creation and updating.
10. Improve visibility into Customer Success and renewal operations.

# 3. Technology Stack

| Technology | Purpose |
|---|---|
| Python | Application logic and database interaction |
| Streamlit | Interactive browser-based CRM interface |
| MySQL | Relational database management |
| MySQL Connector | Python-to-MySQL connectivity |
| Pandas | Tabular data handling and presentation |
| MySQL Workbench | Database administration and validation |

# 4. Database Overview

The application uses seven relational database tables.

| Database Table | Description | Records |
|---|---|---:|
| Customers | Customer profiles and business information | 500 |
| Subscriptions | Subscription plans, billing and ARR | 600 |
| Product Usage | Product engagement and adoption information | 7,200 |
| Support Tickets | Customer support and resolution information | 1,000 |
| Customer Interactions | Customer communications and follow-ups | 1,500 |
| Renewal Records | Renewal dates, decisions and outcomes | 400 |
| Retention Actions | Customer concerns and retention activities | 400 |
| **Total** | | **11,600** |

Customer_ID connects customer records with their associated subscriptions, usage records, support tickets, interactions, renewals and retention activities.

Subscription_ID connects subscription-related usage, support, renewal and retention information.

# 5. CRM Application Modules

## 5.1 CRM Dashboard

The main dashboard provides an overview of important Customer Success and subscription metrics.

**Features:**
- Total customer count.
- Total subscription count.
- Total ARR and Active ARR.
- Renewal record count.
- Product usage record count.
- Support ticket count.
- Retention action count.
- Customer status distribution.
- Subscription status distribution.
- Renewal outcome distribution.
- Renewal record preview.
- Database inventory.

**Validated Dashboard Metrics**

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

## 5.2 Customer Management

**Purpose:** Manage customer profiles and access related subscription information.

**Features:**
- View all customer records.
- Search by Customer ID and Customer Name.
- View complete customer profiles.
- View associated subscriptions.
- Add new customers.
- Update existing customer information.

**Testing:** Customer searching, profile viewing, associated subscription retrieval, record creation and updating were tested.

Original customer record count verified: **500**.

## 5.3 Subscription Management

**Purpose:** Manage subscription information, billing details and recurring revenue.

**Features:**
- View all subscription records.
- Search by Subscription ID, Customer ID and Customer Name.
- View complete subscription profiles.
- Access associated customer information.
- Add new subscriptions.
- Update existing subscriptions.
- View subscription revenue metrics.

**Validated Metrics**

| KPI | Value |
|---|---:|
| Total Subscriptions | 600 |
| Active Subscriptions | 221 |
| Total ARR | ₹61,456,169.00 |
| Active ARR | ₹19,963,255.00 |

**Testing:** Subscription searching, profile viewing, customer information retrieval, record creation and updating were tested.

Original subscription record count verified: **600**.

## 5.4 Product Usage Management

**Purpose:** Monitor product engagement, login activity and feature adoption.

**Features:**
- View product usage records.
- Search by Usage Record ID, Customer ID, Subscription ID and Customer Name.
- View complete usage profiles.
- View associated customer information.
- View associated subscription information.
- Add usage records.
- Update usage records.
- View product usage trend distribution.

**Dataset:** 7,200 product usage records.

**Additional Metric:** 344 customers with usage records.

**Testing:** Search, profile viewing, associated record retrieval, usage record creation and updating, and trend chart presentation were tested.

Original product usage record count verified: **7,200**.

## 5.5 Support Ticket Management

**Purpose:** Manage customer support requests, ticket priorities and resolution information.

**Features:**
- View support tickets.
- Search by Ticket ID, Customer ID, Subscription ID and Customer Name.
- View complete ticket profiles.
- Access associated customer information.
- Access associated subscription information.
- Add support tickets.
- Update ticket details.
- View ticket status distribution.

**Validated Metrics**

| Ticket Status | Records |
|---|---:|
| Open | 229 |
| In Progress | 244 |
| Closed | 258 |
| Resolved | 269 |
| **Total** | **1,000** |

Additional metrics:
- Closed and Resolved combined: 527.
- Average recorded resolution time: 255.0.

**Testing:** Ticket searching, profiles, associated information, record creation, updating and status chart presentation were tested.

Original support ticket count verified: **1,000**.

## 5.6 Customer Interaction Management

**Purpose:** Maintain customer communication history and follow-up information.

**Features:**
- View customer interactions.
- Search by Interaction ID, Customer ID and Customer Name.
- View complete interaction profiles.
- View associated customer information.
- Access customer interaction history.
- Add new interactions.
- Update existing interactions.
- Schedule follow-up dates.
- View interaction channel distribution.

**Validated Metrics**

| Metric | Value |
|---|---:|
| Total Interactions | 1,500 |
| Customers with Interactions | 485 |
| Scheduled Follow-ups | 394 |

**Testing:** Interaction searching, profile viewing, customer information retrieval, interaction history, record creation, updating and channel chart presentation were tested.

Original interaction count verified: **1,500**.

## 5.7 Renewal Management

**Purpose:** Track customer renewals, renewal decisions, outcomes and renewal revenue.

**Features:**
- View renewal records.
- Search by Renewal ID, Customer ID, Subscription ID and Customer Name.
- View complete renewal profiles.
- Access associated customer information.
- Access associated subscription information.
- Add renewal records.
- Update renewal information.
- Track renewal due dates and decision dates.
- Track renewal outcomes and non-renewal reasons.
- View renewal outcome distribution.

**Validated Metrics**

| Renewal Outcome | Records |
|---|---:|
| Renewed | 186 |
| Not Renewed | 60 |
| Pending | 154 |
| **Total** | **400** |

Total Renewal ARR: **₹42,940,606.00**.

**Testing:** Renewal searching, profile viewing, associated record retrieval, record creation, updating and outcome chart presentation were tested.

Original renewal record count verified: **400**.

## 5.8 Retention Action Management

**Purpose:** Organize customer concerns, recommended retention actions and action completion information.

**Features:**
- View retention action records.
- Search by Action ID, Customer ID, Subscription ID, Customer Name and Assigned Owner.
- View complete retention action profiles.
- Access associated customer information.
- Access associated subscription information.
- Add retention actions.
- Update existing retention actions.
- Manage action priorities.
- Track assigned owners and departments.
- Track due dates and completion dates.
- Record action outcomes.
- View retention action status distribution.

**Dataset:** 400 retention action records.

**Testing:** Searching, profile viewing, associated information retrieval, record creation, updating and status chart presentation were tested.

Original retention action count verified: **400**.

---

# 6. CRM Functionality Summary

The application provides the following common capabilities across its modules:

| Functionality | Description |
|---|---|
| Record Viewing | Display existing business records |
| Search | Locate records using relevant identifiers and names |
| Profile Viewing | Access complete details of selected records |
| Relationship Viewing | Retrieve associated customer and subscription information |
| Record Creation | Insert new business records |
| Record Updating | Modify existing business information |
| Charts | Present relevant business distributions and summaries |

# 7. Salesforce Technology Decision

Salesforce was initially considered as the CRM implementation platform.

During implementation, technical difficulties were encountered with the record import process and related customer-subscription associations.

An alternative solution was selected using Python, Streamlit and the existing MySQL database.

This approach reused the prepared datasets and allowed the development of a functional CRM interface without repeating the completed data analysis.

The final CRM implementation is based on Python, Streamlit and MySQL. Salesforce was not delivered as the final operational CRM component.

# 8. Final Data Validation

The database was audited after the CRM implementation and functional testing.

| Database Table | Verified Records |
|---|---:|
| Customers | 500 |
| Subscriptions | 600 |
| Product Usage | 7,200 |
| Support Tickets | 1,000 |
| Customer Interactions | 1,500 |
| Renewal Records | 400 |
| Retention Actions | 400 |
| **Total** | **11,600** |

The final record counts match the original Renewal Radar dataset.

# 9. Business Value

The CRM application brings together important Customer Success operations within a centralized interface.

It provides:

- Improved visibility into customer information.
- Easier access to subscription details and recurring revenue.
- Visibility into product engagement and usage trends.
- Access to customer support history.
- Centralized customer communication records.
- Renewal outcome visibility.
- Organized retention activities.
- Access to related business records through customer and subscription identifiers.

The application demonstrates the practical use of relational data, Python application logic and interactive reporting in a Customer Success environment.

# 10. Conclusion

Renewal Radar's CRM component was implemented as a Python and Streamlit application connected to an existing MySQL database containing 11,600 synthetic business records.

Seven CRM modules were developed:

1. CRM Dashboard.
2. Customer Management.
3. Subscription Management.
4. Product Usage Management.
5. Support Ticket Management.
6. Customer Interaction Management.
7. Renewal Management.
8. Retention Action Management.

The application supports customer and subscription information management, record searching, profile viewing, record creation, record updating and interactive business charts.

All seven database tables were verified against the original dataset counts.

Together with the previously completed spreadsheet analysis, SQL analysis, Python analysis and Power BI dashboards, the CRM application forms the operational management component of the Renewal Radar project.

**Final CRM Technology Stack:**

Python | Streamlit | MySQL | MySQL Connector | Pandas

**Project:** Renewal Radar — B2B SaaS Customer Success & Renewal Intelligence System

**Implementation Outcome:** Seven-module CRM application implemented and locally tested using the existing MySQL database.

---

*End of CRM Implementation Documentation.*