# Functional Requirements Specification (FRS)
## Renewal Radar — B2B SaaS Customer Success and Renewal Intelligence System

## 1. Document Control

| Field | Details |
|---|---|
| Project Name | Renewal Radar |
| Organisation | VertexCloud Solutions |
| Document Type | Functional Requirements Specification |
| Document Version | 1.0 |
| Document Status | Draft |
| Prepared By | Business Analyst (Portfolio Project) |
| Related Document | Business Requirements Document |
| Data Classification | Synthetic Project Data |

## 2. Purpose

This document defines the functional requirements of the proposed Renewal Radar solution.

It describes the specific system behaviours, calculations, information outputs and operational capabilities required to satisfy the business requirements documented in the Business Requirements Document.

Each functional requirement will have a unique identifier and a link to its corresponding business requirement.

The requirements will guide subsequent data design, SQL development, Python analysis, Salesforce configuration, Power BI reporting and user acceptance testing.

## 3. Solution Overview

Renewal Radar is proposed as an integrated customer success and renewal intelligence solution.

The solution will use customer, subscription, product usage, support ticket, customer interaction and renewal information to generate customer-level insights and management reports.

The proposed solution will demonstrate the following capabilities:

- Consolidation of customer and subscription records.
- Analysis of product adoption and customer engagement.
- Monitoring of customer support experience.
- Calculation of customer health indicators.
- Classification of potential renewal risk.
- Identification of upcoming subscription renewals.
- Calculation of ARR and ARR exposure.
- Prioritisation of customer retention interventions.
- Tracking of proposed retention activities.
- Interactive management reporting.

## 4. Functional Requirement Structure

Each functional requirement will contain:

- Requirement ID: Unique functional requirement identifier.
- Requirement Description: Specific behaviour expected from the solution.
- Linked Business Requirement: Corresponding BRD requirement.
- Priority: MoSCoW priority.
- Acceptance Criteria: Conditions used to verify successful implementation.

## 5. System Components

The proposed solution will use the following components:

| Component | Primary Responsibility |
|---|---|
| MySQL | Store structured customer and subscription datasets and perform SQL analysis. |
| Python | Perform data validation, exploratory analysis and analytical calculations. |
| Salesforce | Demonstrate CRM-based customer management and proposed retention workflows. |
| Power BI | Present customer intelligence, renewal risk and business performance insights. |

These components will work together as a portfolio demonstration. They do not represent a fully integrated production deployment.

## 6. Functional Requirements Scope

The functional requirements will cover:

1. Customer and subscription data management.
2. Product usage and engagement analysis.
3. Customer support analysis.
4. Customer health assessment.
5. Renewal risk classification.
6. Renewal timeline monitoring.
7. ARR and revenue exposure calculations.
8. Retention intervention management.
9. Management reporting and dashboard capabilities.

## 7. Requirements Traceability

Every functional requirement must be traceable to one or more business requirements.

This will ensure that the proposed technical solution addresses the original business problem rather than introducing unrelated features.

Functional requirements will be validated against the available synthetic data, technical feasibility and project scope before implementation.

## 8. Customer and Subscription Management

### FR-001 — Customer Record Consolidation

**Description:**

The solution must consolidate customer information using a unique Customer ID.

Customer records must include relevant attributes such as customer name, industry, company size, region and account status.

**Linked Business Requirement:** BR-001

**Priority:** Must Have

**Acceptance Criteria:**
- Each customer record has a unique Customer ID.
- Customer information can be retrieved using Customer ID.
- Duplicate Customer IDs are identified during data validation.
- Customer records can be connected to relevant subscription records.

### FR-002 — Subscription Information Management

**Description:**

The solution must maintain subscription information associated with customer accounts.

Subscription information must include Subscription ID, Customer ID, subscription plan, contract value, start date, end date, renewal date and status.

**Linked Business Requirement:** BR-002

**Priority:** Must Have

**Acceptance Criteria:**
- Every subscription has a unique Subscription ID.
- Every subscription is associated with a valid Customer ID.
- Subscription dates are stored in a consistent format.
- Subscription status uses standardised values.
- Missing or invalid subscription information can be identified.

### FR-003 — Customer-Level Subscription Analysis

**Description:**

The solution must support retrieval and analysis of subscription information at customer-account level.

**Linked Business Requirement:** BR-003

**Priority:** Should Have

**Acceptance Criteria:**
- Subscription records can be linked to customer records.
- Multiple subscriptions belonging to one customer can be identified.
- Customer-level subscription value can be calculated without duplicate counting.
- Historical subscription records can be distinguished from currently active subscriptions.

### FR-004 — Active Subscription Identification

Description:

The solution must identify eligible active subscriptions using subscription dates and recorded status.

Linked Business Requirement: BR-002
Priority: Must Have

Acceptance Criteria:

Active subscriptions are identified using the documented eligibility rules.

Expired and cancelled subscriptions are excluded from active subscription reporting.

Subscription eligibility is evaluated using a defined reporting date.

The resulting active subscription records can be used in ARR calculations.

##FR-005 — Upcoming Renewal Identification

Description:

The solution must calculate the number of calendar days remaining until each eligible subscription's renewal date and identify subscriptions due within the next 90 calendar days.

Linked Business Requirement: BR-012, BR-015

Priority: Must Have

Acceptance Criteria:

The calculation uses a clearly defined reporting date.

Subscriptions due today are included.

Subscriptions due within the next 90 calendar days are included.

Subscriptions beyond the 90-day window are excluded.

Expired or ineligible subscriptions are excluded.

Upcoming renewal records can be reviewed by customer and subscription value.

##FR-006 — Customer and Subscription Data Validation

Description:

The solution must support validation of customer and subscription datasets before analytical use.

Linked Business Requirement: BR-001, BR-002

Priority: Must Have

Acceptance Criteria:

Duplicate customer and subscription identifiers can be detected.

Subscriptions with missing or invalid Customer IDs can be identified.

Invalid date sequences can be flagged.

Missing required fields can be reported.

Validation findings can be documented for correction or exclusion.

## 9. Product Usage and Engagement

### FR-007 — Product Usage Data Consolidation

**Description:**

The solution must consolidate product usage information associated with customer accounts.

Usage records must include Customer ID, reporting period, login frequency, active users and relevant feature usage information.

**Linked Business Requirement:** BR-004

**Priority:** Must Have

**Acceptance Criteria:**
- Every usage record is associated with a valid Customer ID.
- Usage records contain a reporting date or period.
- Login frequency and active user counts are stored separately.
- Duplicate usage records can be identified.
- Missing usage information can be distinguished from genuine zero activity.

### FR-008 — Product Engagement Trend Analysis

**Description:**

The solution must compare customer product engagement across reporting periods to identify changes in usage patterns.

**Linked Business Requirement:** BR-005

**Priority:** Should Have

**Acceptance Criteria:**
- Product usage can be grouped by reporting period.
- Usage across consecutive periods can be compared.
- Increasing, decreasing and stable usage patterns can be identified.
- Missing reporting periods are not automatically interpreted as zero usage.
- Engagement trends can be reviewed at customer and aggregated levels.

### FR-009 — Feature Adoption Analysis

**Description:**

The solution must analyse customer adoption of available product features.

**Linked Business Requirement:** BR-006

**Priority:** Could Have

**Acceptance Criteria:**
- Feature usage can be associated with the relevant customer.
- Features available under a subscription plan can be distinguished from features actually used.
- Feature adoption can be compared across customer segments.
- Underutilised available features can be identified.
- Adoption findings can be presented through analytical reports.

### FR-010 — Customer Engagement Comparison

**Description:**

The solution must support comparison of customer engagement using login frequency, active users and feature usage indicators.

**Linked Business Requirement:** BR-004, BR-005

**Priority:** should Have

**Acceptance Criteria:**
- Engagement indicators can be reviewed together.
- Customer accounts can be compared using consistent reporting periods.
- Engagement patterns can be examined across industries and subscription plans.
- Engagement findings can be used as inputs for customer health assessment.

### FR-011 — Product Adoption Reporting

**Description:**

The solution must present product adoption and engagement findings through analytical reports and dashboards.

**Linked Business Requirement:** BR-004, BR-006, BR-023

**Priority:** Should Have

**Acceptance Criteria:**
- Reports display relevant product usage measures.
- Users can compare adoption across customer segments.
- Usage trends can be examined over time.
- Visualisations use clearly defined measures and reporting periods.

## 10. Product Usage Data Quality Requirements

The solution must distinguish between:

- Genuine zero product activity.
- Missing usage records.
- Incomplete usage records.
- Invalid or duplicate usage records.

Only validated usage information should be included in customer health calculations and engagement reporting.

A decline in usage must be treated as an analytical indicator rather than proof of future non-renewal.

## 11. Customer Support and Experience

### FR-012 — Support Ticket Consolidation

**Description:**

The solution must consolidate customer support ticket information using unique Ticket IDs and Customer IDs.

**Linked Business Requirement:** BR-007

**Priority:** Must Have

**Acceptance Criteria:**
- Every support ticket has a unique Ticket ID.
- Every ticket is associated with a valid Customer ID.
- Ticket creation date, priority, category and status are recorded.
- Duplicate ticket records can be identified.
- Missing or invalid customer relationships can be flagged.

### FR-013 — Support Ticket Status Monitoring

**Description:**

The solution must classify and monitor support tickets using standardised ticket statuses.

**Linked Business Requirement:** BR-007, BR-008

**Priority:** Must Have

**Acceptance Criteria:**
- Tickets use the defined status categories: Open, In Progress, Resolved and Closed.
- Open and In Progress tickets are identified as unresolved.
- Unresolved ticket counts can be calculated by customer.
- Ticket status can be analysed across reporting periods.

### FR-014 — Support Priority Analysis

**Description:**

The solution must support analysis of support tickets according to their priority.

**Linked Business Requirement:** BR-007, BR-008

**Priority:** Must Have

**Acceptance Criteria:**
- Tickets use standardised priority categories: Low, Medium, High and Critical.
- Ticket counts can be grouped by priority.
- High-priority unresolved tickets can be identified.
- Priority information can be reviewed at customer-account level.

### FR-015 — Support Resolution Time Analysis

**Description:**

The solution must calculate support resolution time using valid ticket creation and resolution timestamps.

**Linked Business Requirement:** BR-007

**Priority:** Must Have

**Acceptance Criteria:**
- Resolution time is calculated only for tickets with valid resolution timestamps.
- Unresolved tickets are excluded from completed resolution-time calculations.
- Invalid or missing timestamps are flagged.
- Resolution performance can be compared across ticket categories and priorities.

### FR-016 — Repeated Support Issue Identification

**Description:**

The solution must identify customers experiencing repeated support issues within a defined reporting period.

**Linked Business Requirement:** BR-008

**Priority:** Should Have

**Acceptance Criteria:**
- Multiple support tickets can be identified for the same customer.
- Repeated issue categories can be examined.
- The reporting period used for repeated-issue analysis is documented.
- Customers with recurring support concerns can be flagged for investigation.

### FR-017 — Support Experience and Renewal Analysis

**Description:**

The solution must support investigation of relationships between customer support experience and historical renewal outcomes.

**Linked Business Requirement:** BR-009, BR-013

**Priority:** Should Have

**Acceptance Criteria:**
- Support indicators can be connected to historical renewal records.
- Renewal outcomes can be compared across support-related customer segments.
- Unresolved tickets and resolution delays can be investigated alongside renewal outcomes.
- Analytical findings are presented as associations rather than proven causal relationships.

## 12. Support Data Quality Requirements

The solution must validate:

- Unique Ticket IDs.
- Valid Customer IDs.
- Standardised ticket status and priority values.
- Valid ticket creation and resolution timestamps.
- Missing support information.
- Duplicate support records.

Only validated support information should be used in customer health and renewal risk analysis.

## 13. Customer Health Assessment and Renewal Risk

### FR-018 — Customer Health Indicator Calculation

**Description:**

The solution must calculate customer health indicators using validated product usage, support experience, customer interaction and commercial information.

**Linked Business Requirement:** BR-010

**Priority:** Must Have

**Acceptance Criteria:**
- Health assessment uses documented input indicators.
- Each indicator has a defined calculation or evaluation method.
- Missing data is handled according to documented rules.
- Health calculations can be reproduced using the same input data and rules.
- The underlying indicators can be reviewed alongside the resulting assessment.

### FR-019 — Weighted Customer Health Score

**Description:**

The solution must support calculation of a weighted customer health score using documented assessment dimensions and approved scoring weights.

**Linked Business Requirement:** BR-010, BR-011

**Priority:** Must Have

**Acceptance Criteria:**
- Each assessment dimension has a documented weight.
- The scoring method is consistently applied.
- The combined score follows the documented calculation formula.
- The score can be traced to its underlying indicators.
- Scoring limitations are documented.
- Weights and numerical boundaries are finalised before implementation.

### FR-020 — Customer Health Classification

**Description:**

The solution must classify customer accounts into Healthy, Needs Attention and Critical categories based on documented numerical thresholds.

**Linked Business Requirement:** BR-010

**Priority:** Must Have

**Acceptance Criteria:**
- Each category has a defined numerical range.
- Category boundaries do not overlap.
- Every eligible scored account receives the appropriate classification.
- Accounts with insufficient data are handled separately.
- Category definitions are consistent across SQL, Python and Power BI.

### FR-021 — Renewal Risk Classification

**Description:**

The solution must classify customer accounts into Low Risk, Medium Risk and High Risk categories using documented renewal risk assessment rules.

**Linked Business Requirement:** BR-011, BR-013

**Priority:** Must Have

**Acceptance Criteria:**
- Risk categories have documented classification criteria.
- Risk assessment considers relevant customer health and commercial indicators.
- Risk classifications can be traced to supporting evidence.
- Insufficient information is not automatically interpreted as low risk.
- Risk categories are consistently represented across analytical outputs.

### FR-022 — Customer Risk Factor Identification

**Description:**

The solution must identify and display relevant factors contributing to a customer's potential renewal risk.

**Linked Business Requirement:** BR-013

**Priority:** Should Have

**Acceptance Criteria:**
- Relevant product usage concerns can be identified.
- Support-related concerns can be identified.
- Customer feedback and commercial concerns can be examined.
- Multiple risk factors can be displayed for an individual customer.
- Identified factors are presented as indicators requiring investigation.

### FR-023 — High-Risk Customer Identification

**Description:**

The solution must identify customer accounts classified as High Risk and make them available for prioritised review.

**Linked Business Requirement:** BR-011, BR-018

**Priority:** Must Have

**Acceptance Criteria:**
- High-risk accounts can be filtered and retrieved.
- Each account displays its associated risk category.
- Supporting risk indicators can be reviewed.
- Relevant subscription value and renewal date can be displayed.
- Accounts with insufficient information are not incorrectly presented as validated high-risk accounts.

### FR-024 — Customer Health and Renewal Risk Reporting

**Description:**

The solution must present customer health and renewal risk information through analytical reports and dashboards.

**Linked Business Requirement:** BR-010, BR-011, BR-021, BR-023

**Priority:** Must Have

**Acceptance Criteria:**
- Health category distribution can be reported.
- Renewal risk category distribution can be reported.
- Customer-level health and risk information can be examined.
- Relevant customer segments can be compared.
- Reports clearly identify the measures and classification definitions used.

## 14. Health and Risk Assessment Limitations

Customer health scores and renewal risk classifications are decision-support indicators.

They must not be presented as statistically validated probabilities of churn unless an appropriate probability model has been developed and validated.

The scoring methodology, weights, thresholds and missing-data treatment must be documented before implementation.

Historical associations must not be presented as proof of causation.

## 15. ARR and Commercial Analysis

### FR-025 — Annual Recurring Revenue Calculation

**Description:**

The solution must calculate Annual Recurring Revenue (ARR) using eligible recurring subscription records and documented annualisation rules.

**Linked Business Requirement:** BR-014

**Priority:** Must Have

**Acceptance Criteria:**
- Eligible recurring subscriptions are identified.
- Monthly recurring subscription amounts are annualised consistently.
- Annual subscription amounts are handled without additional annualisation.
- Cancelled, expired and non-recurring records are excluded according to documented rules.
- Multiple eligible subscriptions belonging to one customer are aggregated without duplication.
- Currency and subscription value assumptions are documented.

### FR-026 — Active ARR Reporting

**Description:**

The solution must calculate and report the ARR associated with eligible active subscriptions.

**Linked Business Requirement:** BR-014, BR-021

**Priority:** Must Have

**Acceptance Criteria:**
- Active subscription eligibility follows documented business rules.
- Active ARR is calculated using eligible subscription records.
- ARR can be analysed by customer, subscription plan and industry.
- Duplicate subscription values are not counted.
- The reporting date and calculation method are clearly documented.

### FR-027 — Upcoming Renewal Value Calculation

**Description:**

The solution must calculate the subscription value associated with customer renewals due within the defined reporting period.

**Linked Business Requirement:** BR-015

**Priority:** Must Have

**Acceptance Criteria:**
- Upcoming renewals are identified using the reporting date and renewal date.
- The default upcoming renewal window is the next 90 calendar days.
- Renewals due today are included.
- Renewal value is calculated using the appropriate recurring subscription value.
- Multiple subscriptions are accounted for without duplication.
- Upcoming renewal value can be grouped by renewal month and customer segment.

### FR-028 — ARR at Risk Calculation

**Description:**

The solution must estimate the ARR associated with subscriptions belonging to accounts classified as having renewal risk.

**Linked Business Requirement:** BR-016

**Priority:** Must Have

**Acceptance Criteria:**
- Risk classification is linked to the relevant customer and subscription records.
- ARR associated with eligible at-risk subscriptions is calculated.
- High-risk, medium-risk and low-risk exposure can be examined separately.
- Multiple subscriptions belonging to the same customer are handled correctly.
- The reporting date and eligibility rules are documented.
- ARR at risk is clearly described as potential exposure, not confirmed revenue loss.

### FR-029 — Weighted Revenue at Risk Calculation

**Description:**

The solution must support a weighted revenue exposure calculation using documented risk-category weights.

**Linked Business Requirement:** BR-016

**Priority:** Should Have

**Acceptance Criteria:**
- Each applicable risk category has a documented weight.
- Weighted revenue exposure follows a defined calculation formula.
- Weights are applied consistently to eligible ARR.
- The calculation can be traced to customer and subscription records.
- The result is labelled as an analytical estimate rather than guaranteed financial loss.
- Numerical weights are finalised and documented before implementation.

### FR-030 — Commercial Risk and Expansion Opportunity Analysis

**Description:**

The solution must support analysis of pricing concerns, competitor pressure, subscription suitability and potential expansion opportunities.

**Linked Business Requirement:** BR-017

**Priority:** Should Have

**Acceptance Criteria:**
- Pricing-related concerns can be identified from available customer information.
- Competitor mentions and competitive pressure can be analysed.
- Subscription plans can be compared across customer segments.
- Potential expansion opportunities can be identified from relevant customer information.
- Unconfirmed expansion opportunities are not included in active ARR.
- Commercial observations are presented as opportunities for review, not confirmed revenue.

## 16. Commercial Reporting and Calculation Limitations

ARR and revenue exposure calculations must follow consistent subscription eligibility and annualisation rules.

All revenue-related measures must identify their reporting date, calculation method and applicable filters.

ARR at risk and weighted revenue at risk represent analytical estimates based on the available customer and subscription information. They do not represent confirmed churn, realised revenue loss or guaranteed revenue recovery.

Potential expansion opportunities must remain separate from confirmed recurring revenue.

## 17. Retention Intervention and Recommendation Management

### FR-031 — Retention Action Recommendation

**Description:**

The solution must support evidence-based retention action recommendations based on identified customer health indicators, renewal risk factors and customer concerns.

**Linked Business Requirement:** BR-018

**Priority:** Must Have

**Acceptance Criteria:**
- Recommendations are linked to identifiable customer issues or risk indicators.
- Product adoption concerns can be linked to training or product engagement recommendations.
- Repeated support concerns can be linked to support escalation recommendations.
- Pricing concerns can be linked to commercial review recommendations.
- Competitor pressure can be linked to customer value and product differentiation discussions.
- Recommendations are presented as proposed actions requiring business review.

### FR-032 — Customer Intervention Prioritisation

**Description:**

The solution must support prioritisation of customer accounts for retention intervention using documented business criteria.

**Linked Business Requirement:** BR-019

**Priority:** Must Have

**Acceptance Criteria:**
- Prioritisation considers renewal risk and relevant supporting indicators.
- Associated ARR and renewal timing can be considered.
- High-risk accounts approaching renewal can be highlighted.
- Priority criteria are documented and applied consistently.
- Priority classifications do not automatically imply a guaranteed churn outcome.

### FR-033 — Retention Action Ownership

**Description:**

The solution must support assignment of responsibility for customer retention actions to relevant Customer Success or account management owners.

**Linked Business Requirement:** BR-019

**Priority:** Must Have

**Acceptance Criteria:**
- Each assigned intervention can be associated with an accountable owner.
- Customer and action details are available to the assigned owner.
- Unassigned actions can be identified.
- Ownership information can be used in intervention reporting.

### FR-034 — Retention Action Status Tracking

**Description:**

The solution must support monitoring of retention intervention progress using standardised action statuses.

**Linked Business Requirement:** BR-020

**Priority:** Must Have

**Acceptance Criteria:**
- Supported statuses include Not Started, In Progress, Completed and On Hold.
- Each action can be associated with a customer account.
- Action status can be updated and reported.
- Pending and overdue actions can be identified when relevant dates are available.
- Completed actions are not automatically treated as successful customer retention.

### FR-035 — Intervention Outcome Recording

**Description:**

The solution must support recording available outcomes and observations associated with retention interventions.

**Linked Business Requirement:** BR-020

**Priority:** Should Have

**Acceptance Criteria:**
- Intervention outcomes can be recorded where information is available.
- Customer responses and follow-up observations can be documented.
- The relationship between an intervention and a subsequent renewal outcome can be examined.
- Missing outcome information is not interpreted as intervention failure or success.
- Observed associations are not presented as proof that an intervention caused a renewal.

## 18. Retention Intervention Reporting

Retention reporting must provide visibility into intervention priorities, assigned ownership and action progress.

The solution should help users identify:
- Customers requiring urgent review.
- High-value accounts with upcoming renewals.
- Accounts with unresolved risk factors.
- Actions that have not yet started.
- Actions currently in progress.
- Completed and on-hold interventions.
- Accounts requiring additional investigation.

Recommendations and intervention priorities are decision-support outputs. Final customer engagement decisions remain with the responsible business teams.

## 19. Management Reporting and Dashboard Requirements

### FR-036 — Executive Customer Overview

**Description:**

The solution must provide an executive-level dashboard summarising the overall customer portfolio, recurring revenue position and renewal performance.

**Linked Business Requirement:** BR-021, BR-023

**Priority:** Must Have

**Acceptance Criteria:**
- Total eligible customers can be displayed.
- Active ARR can be displayed.
- Renewals due within the next 90 calendar days can be displayed.
- Renewal rate and churn rate can be reported using documented definitions.
- Relevant monthly renewal and ARR trends can be examined.
- Executive metrics use consistent calculation rules.

### FR-037 — Customer Health and Product Adoption Dashboard

**Description:**

The solution must provide a dashboard for analysing customer health and product adoption patterns.

**Linked Business Requirement:** BR-010, BR-011, BR-023

**Priority:** Must Have

**Acceptance Criteria:**
- Customer health category distribution can be displayed.
- Product usage trends can be examined across reporting periods.
- Feature adoption can be compared.
- Customer usage and health indicators can be examined together.
- Customer-level health details can be accessed through appropriate report views.

### FR-038 — Renewal Risk and Revenue Exposure Dashboard

**Description:**

The solution must provide a dashboard for examining renewal risk and associated recurring revenue exposure.

**Linked Business Requirement:** BR-016, BR-021, BR-023

**Priority:** Must Have

**Acceptance Criteria:**
- High-risk, medium-risk and low-risk account counts can be displayed.
- ARR at risk can be reported.
- Weighted revenue at risk can be displayed where implemented.
- Renewal exposure can be examined by renewal period.
- Customer-level risk details can be reviewed.
- Risk and revenue measures use documented definitions.

### FR-039 — Customer Segmentation and Renewal Performance Dashboard

**Description:**

The solution must provide reporting capabilities for comparing renewal performance across customer segments.

**Linked Business Requirement:** BR-015, BR-021, BR-023

**Priority:** Should Have

**Acceptance Criteria:**
- Renewal outcomes can be analysed by industry.
- Renewal performance can be compared across subscription plans.
- Customer segments can be examined using relevant account characteristics.
- Churn reasons can be summarised where historical records are available.
- Comparisons use consistent reporting periods and denominators.

### FR-040 — Retention Intervention Dashboard

**Description:**

The solution must provide a dashboard for monitoring retention priorities, action ownership and intervention progress.

**Linked Business Requirement:** BR-019, BR-020, BR-021, BR-023

**Priority:** Must Have

**Acceptance Criteria:**
- Customer intervention priorities can be displayed.
- Recommended actions can be examined at customer level.
- Assigned owners can be identified.
- Action status distribution can be reported.
- Accounts requiring urgent intervention can be filtered.
- Associated ARR and renewal dates can be displayed where relevant.

### FR-041 — Customer-Level Detail Reporting

**Description:**

The solution must provide customer-level analytical views combining relevant customer, subscription, product usage, support, health and renewal information.

**Linked Business Requirement:** BR-001, BR-010, BR-011, BR-013, BR-023

**Priority:** Must Have

**Acceptance Criteria:**
- Customer records can be identified using unique customer identifiers.
- Relevant subscription details can be examined.
- Product usage and support information can be reviewed.
- Health and renewal risk classifications can be displayed.
- Associated ARR and renewal dates can be examined.
- Customer-level details reconcile with aggregate reporting.

### FR-042 — Reporting Filters and Segmentation

**Description:**

The solution must support filtering and segmentation of analytical reports using relevant customer and subscription attributes.

**Linked Business Requirement:** BR-022, BR-023

**Priority:** Should Have

**Acceptance Criteria:**
- Reports can be filtered by relevant industry and customer segment.
- Subscription plan and renewal period can be used for analysis.
- Health and risk categories can be used for filtering.
- Filters produce consistent results across applicable report visuals.
- Filter selections do not cause duplicate counting or inconsistent calculations.

### FR-043 — Reporting Date and Metric Definitions

**Description:**

The solution must clearly communicate the reporting date, measure definitions and relevant calculation assumptions used in analytical reports.

**Linked Business Requirement:** BR-021, BR-022

**Priority:** Must Have

**Acceptance Criteria:**
- Reporting date is identifiable.
- Important business metrics have documented definitions.
- Reporting periods are clearly indicated.
- Relevant filters and exclusions are documented.
- Synthetic data and analytical assumptions are clearly disclosed.
- Estimates and historical outcomes are distinguishable in reports.

## 20. Dashboard Reporting Principles

The dashboards must support different levels of business analysis:

1. **Executive level:** Overall customer portfolio, recurring revenue and renewal performance.
2. **Analytical level:** Customer health, product adoption, support experience and renewal risk.
3. **Operational level:** Individual customer concerns, intervention priorities, action ownership and progress.

Dashboard design must prioritise readability, consistent metric definitions, meaningful comparisons and actionable business information.

All dashboards must use validated analytical measures. Synthetic data findings must not be represented as verified real-world company performance.

## 19. Management Reporting and Dashboard Requirements

### FR-036 — Executive Customer Overview

**Description:**

The solution must provide an executive-level dashboard summarising the overall customer portfolio, recurring revenue position and renewal performance.

**Linked Business Requirement:** BR-021, BR-023

**Priority:** Must Have

**Acceptance Criteria:**
- Total eligible customers can be displayed.
- Active ARR can be displayed.
- Renewals due within the next 90 calendar days can be displayed.
- Renewal rate and churn rate can be reported using documented definitions.
- Relevant monthly renewal and ARR trends can be examined.
- Executive metrics use consistent calculation rules.

### FR-037 — Customer Health and Product Adoption Dashboard

**Description:**

The solution must provide a dashboard for analysing customer health and product adoption patterns.

**Linked Business Requirement:** BR-010, BR-011, BR-023

**Priority:** Must Have

**Acceptance Criteria:**
- Customer health category distribution can be displayed.
- Product usage trends can be examined across reporting periods.
- Feature adoption can be compared.
- Customer usage and health indicators can be examined together.
- Customer-level health details can be accessed through appropriate report views.

### FR-038 — Renewal Risk and Revenue Exposure Dashboard

**Description:**

The solution must provide a dashboard for examining renewal risk and associated recurring revenue exposure.

**Linked Business Requirement:** BR-016, BR-021, BR-023

**Priority:** Must Have

**Acceptance Criteria:**
- High-risk, medium-risk and low-risk account counts can be displayed.
- ARR at risk can be reported.
- Weighted revenue at risk can be displayed where implemented.
- Renewal exposure can be examined by renewal period.
- Customer-level risk details can be reviewed.
- Risk and revenue measures use documented definitions.

### FR-039 — Customer Segmentation and Renewal Performance Dashboard

**Description:**

The solution must provide reporting capabilities for comparing renewal performance across customer segments.

**Linked Business Requirement:** BR-015, BR-021, BR-023

**Priority:** Should Have

**Acceptance Criteria:**
- Renewal outcomes can be analysed by industry.
- Renewal performance can be compared across subscription plans.
- Customer segments can be examined using relevant account characteristics.
- Churn reasons can be summarised where historical records are available.
- Comparisons use consistent reporting periods and denominators.

### FR-040 — Retention Intervention Dashboard

**Description:**

The solution must provide a dashboard for monitoring retention priorities, action ownership and intervention progress.

**Linked Business Requirement:** BR-019, BR-020, BR-021, BR-023

**Priority:** Must Have

**Acceptance Criteria:**
- Customer intervention priorities can be displayed.
- Recommended actions can be examined at customer level.
- Assigned owners can be identified.
- Action status distribution can be reported.
- Accounts requiring urgent intervention can be filtered.
- Associated ARR and renewal dates can be displayed where relevant.

### FR-041 — Customer-Level Detail Reporting

**Description:**

The solution must provide customer-level analytical views combining relevant customer, subscription, product usage, support, health and renewal information.

**Linked Business Requirement:** BR-001, BR-010, BR-011, BR-013, BR-023

**Priority:** Must Have

**Acceptance Criteria:**
- Customer records can be identified using unique customer identifiers.
- Relevant subscription details can be examined.
- Product usage and support information can be reviewed.
- Health and renewal risk classifications can be displayed.
- Associated ARR and renewal dates can be examined.
- Customer-level details reconcile with aggregate reporting.

### FR-042 — Reporting Filters and Segmentation

**Description:**

The solution must support filtering and segmentation of analytical reports using relevant customer and subscription attributes.

**Linked Business Requirement:** BR-022, BR-023

**Priority:** Should Have

**Acceptance Criteria:**
- Reports can be filtered by relevant industry and customer segment.
- Subscription plan and renewal period can be used for analysis.
- Health and risk categories can be used for filtering.
- Filters produce consistent results across applicable report visuals.
- Filter selections do not cause duplicate counting or inconsistent calculations.

### FR-043 — Reporting Date and Metric Definitions

**Description:**

The solution must clearly communicate the reporting date, measure definitions and relevant calculation assumptions used in analytical reports.

**Linked Business Requirement:** BR-021, BR-022

**Priority:** Must Have

**Acceptance Criteria:**
- Reporting date is identifiable.
- Important business metrics have documented definitions.
- Reporting periods are clearly indicated.
- Relevant filters and exclusions are documented.
- Synthetic data and analytical assumptions are clearly disclosed.
- Estimates and historical outcomes are distinguishable in reports.

## 20. Dashboard Reporting Principles

The dashboards must support different levels of business analysis:

1. **Executive level:** Overall customer portfolio, recurring revenue and renewal performance.
2. **Analytical level:** Customer health, product adoption, support experience and renewal risk.
3. **Operational level:** Individual customer concerns, intervention priorities, action ownership and progress.

Dashboard design must prioritise readability, consistent metric definitions, meaningful comparisons and actionable business information.

All dashboards must use validated analytical measures. Synthetic data findings must not be represented as verified real-world company performance.


## 21. Data Quality and Validation Requirements

### FR-044 — Customer Data Validation

**Description:**

The solution must validate customer records to ensure that customer information is consistent and usable for analysis.

**Linked Business Requirement:** BR-001

**Priority:** Must Have

**Acceptance Criteria:**
- Customer identifiers must be unique.
- Required customer attributes must be checked for missing values.
- Invalid or inconsistent customer attributes must be identifiable.
- Duplicate customer records must be flagged for investigation.
- Customer records must maintain consistent identifiers across related datasets.

### FR-045 — Subscription Data Validation

**Description:**

The solution must validate subscription records to ensure accurate recurring revenue and renewal analysis.

**Linked Business Requirement:** BR-002, BR-014, BR-015

**Priority:** Must Have

**Acceptance Criteria:**
- Subscription identifiers must be unique.
- Subscription records must reference valid customer identifiers.
- Subscription start and end dates must follow documented validity rules.
- Renewal dates must be checked for inconsistencies.
- Subscription status and recurring value must be validated.
- Invalid or duplicate subscription records must be identifiable.

### FR-046 — Product Usage Data Validation

**Description:**

The solution must validate product usage records before they are included in customer engagement and adoption analysis.

**Linked Business Requirement:** BR-004, BR-005, BR-006

**Priority:** Must Have

**Acceptance Criteria:**
- Usage records must reference valid customer identifiers.
- Reporting periods must be identifiable.
- Duplicate usage records must be detectable.
- Missing values must be distinguished from genuine zero usage.
- Invalid usage values must be identifiable.
- Usage records must follow consistent reporting-period definitions.

### FR-047 — Support Ticket Data Validation

**Description:**

The solution must validate support ticket records to ensure reliable customer experience analysis.

**Linked Business Requirement:** BR-007, BR-008, BR-009

**Priority:** Must Have

**Acceptance Criteria:**
- Support ticket identifiers must be unique.
- Ticket records must reference valid customer identifiers.
- Ticket priority and status must follow defined categories.
- Resolution dates must be logically consistent with ticket creation dates.
- Missing or invalid resolution information must be identifiable.
- Duplicate ticket records must be detectable.

### FR-048 — Customer Interaction and Renewal Data Validation

**Description:**

The solution must validate customer interaction and renewal records before using them in engagement and renewal performance analysis.

**Linked Business Requirement:** BR-013, BR-015, BR-017

**Priority:** Must Have

**Acceptance Criteria:**
- Interaction and renewal records must have identifiable record identifiers.
- Records must reference valid customer identifiers.
- Interaction dates and renewal dates must follow documented validity rules.
- Renewal outcomes must use standardised categories.
- Churn reasons must be distinguishable from missing or unrecorded reasons.
- Competitor and pricing concerns must be recorded using consistent categories where structured fields are used.

### FR-049 — Retention Action Data Validation

**Description:**

The solution must validate retention intervention records to support reliable ownership and progress reporting.

**Linked Business Requirement:** BR-019, BR-020

**Priority:** Must Have

**Acceptance Criteria:**
- Retention action records must have unique identifiers.
- Actions must reference valid customer records.
- Action ownership must be identifiable where assigned.
- Action statuses must follow standardised categories.
- Relevant action dates must be logically consistent.
- Invalid or incomplete action records must be identifiable.

### FR-050 — Cross-Dataset Relationship Validation

**Description:**

The solution must validate relationships between customer, subscription, usage, support, interaction, renewal and retention action datasets.

**Linked Business Requirement:** BR-001, BR-002, BR-004, BR-007, BR-013, BR-019

**Priority:** Must Have

**Acceptance Criteria:**
- Related records must use consistent customer identifiers.
- Invalid references must be identifiable.
- One-to-many relationships must be handled correctly.
- Dataset joins must not unintentionally multiply customer or subscription values.
- Aggregate measures must be validated against their underlying records.

### FR-051 — Data Quality Reporting

**Description:**

The solution must support reporting of relevant data quality issues identified during data preparation and validation.

**Linked Business Requirement:** BR-022

**Priority:** Should Have

**Acceptance Criteria:**
- Missing records or values can be identified.
- Duplicate records can be reported.
- Invalid references can be identified.
- Inconsistent categories and dates can be reported.
- Data quality issues are documented before affected measures are used.
- Exclusions and corrections are traceable.

## 22. Data Quality Principles

The solution must apply consistent data quality checks across all datasets.

Data validation must take place before analytical calculations are treated as reliable.

Missing information must not automatically be interpreted as zero, negative performance or customer risk.

Any corrections, exclusions, assumptions and transformations must be documented so that the analytical results can be reproduced and reviewed.