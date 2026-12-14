# Renewal Radar — Business Rules

## 1. Purpose

This document defines the business rules that govern customer information, subscriptions, product usage, support experience, renewal risk assessment and recurring revenue analysis within the proposed Renewal Radar solution.

These rules establish consistent definitions for SQL analysis, Python investigation, Salesforce solution design and Power BI reporting.

All rules are proposed for the fictional VertexCloud Solutions organisation and will be applied to synthetic project data.

## 2. Customer and Subscription Business Rules

### BRULE-001 — Unique Customer Identification

Every customer account must have a unique Customer ID.

The Customer ID will be used to connect customer information with subscriptions, product usage, support tickets, customer interactions and renewal records.

### BRULE-002 — Customer Record Consistency

Customer information must maintain consistent identifiers and standardised values across related datasets.

Duplicate customer records must be identified and investigated before analytical reporting.

### BRULE-003 — Customer Account Status

Each customer account must have a clearly defined account status.

Proposed account statuses include:

- Active
- Inactive

An inactive account must not automatically be treated as churned. Subscription and renewal records must be considered separately.

### BRULE-004 — Subscription Identification

Every subscription record must have a unique Subscription ID.

Each subscription must be associated with a valid Customer ID.

### BRULE-005 — Subscription Period

Each subscription must contain a start date, end date or renewal date, subscription plan and contract value.

Subscription dates must follow a valid chronological sequence.

### BRULE-006 — Annual Subscription Model

VertexCloud Solutions operates using an annual subscription model.

Subscription values must be represented consistently for annual recurring revenue analysis.

If subscription records contain non-annual billing amounts, they must be annualised using documented conversion rules before inclusion in ARR calculations.

### BRULE-007 — Active Subscription

A subscription may be classified as active when it is within its valid subscription period and has not been cancelled or otherwise terminated.

The subscription status must be evaluated using its dates and recorded status.

### BRULE-008 — Upcoming Renewal

A subscription will be classified as an upcoming renewal when its renewal date falls within the next 90 calendar days, including the current date.

The reporting date must be used as the reference date for this calculation.

### BRULE-009 — Renewal Date Validity

A subscription renewal date must not precede its subscription start date.

Invalid or missing dates must be flagged for data quality investigation.

### BRULE-010 — Customer-to-Subscription Relationship

A customer may have one or more subscription records over time.

Every subscription must belong to one valid customer account.

Historical subscriptions must be retained where necessary to analyse previous renewal outcomes.

## 3. Customer and Subscription Rule Summary

The customer and subscription datasets must provide a reliable foundation for customer-level analysis.

Unique identifiers, valid dates, consistent account statuses and standardised subscription values must be maintained before calculating renewal metrics or assessing recurring revenue exposure.

## 4. Product Usage and Engagement Business Rules

### BRULE-011 — Product Usage Records

Every product usage record must be associated with a valid Customer ID.

Usage records must include a reporting date or period so that engagement can be analysed over time.

### BRULE-012 — Login Frequency

Login frequency represents the number of recorded customer login events within a defined reporting period.

Login counts must not be interpreted as unique users.

### BRULE-013 — Active Users

Active users represent the number of distinct users who performed at least one qualifying activity during the reporting period.

A consistent activity definition and reporting period must be applied.

### BRULE-014 — Feature Adoption

Feature adoption measures the use of available product features by customer accounts.

The analysis must distinguish between features available under a customer's subscription plan and features that the customer actually uses.

### BRULE-015 — Declining Product Engagement

Declining engagement may be identified by comparing usage across consecutive reporting periods.

The comparison must use consistent time intervals and must account for missing usage records.

A decline in usage is an indicator for investigation, not proof that a customer will churn.

### BRULE-016 — Product Usage Data Quality

Missing usage records must not automatically be interpreted as zero usage.

Missing, incomplete and genuine zero-activity records must be distinguished during data preparation.

## 5. Customer Support and Experience Business Rules

### BRULE-017 — Support Ticket Identification

Every support ticket must have a unique Ticket ID and be associated with a valid Customer ID.

### BRULE-018 — Support Ticket Status

Support tickets must use standardised status values.

Proposed statuses include:

- Open
- In Progress
- Resolved
- Closed

Only tickets classified as Open or In Progress will be treated as unresolved for the primary support-risk analysis.

### BRULE-019 — Support Ticket Priority

Support tickets must use standardised priority categories.

Proposed categories:

- Low
- Medium
- High
- Critical

Priority values must be consistent across the support dataset.

### BRULE-020 — Support Resolution Time

Support resolution time represents the elapsed time between ticket creation and resolution.

Unresolved tickets must not be assigned a completed resolution duration.

Missing timestamps must be flagged for data quality investigation.

### BRULE-021 — Repeated Support Issues

Repeated support issues may be identified when a customer generates multiple tickets within a defined reporting period or repeatedly reports similar issue categories.

The reporting period and issue-matching approach must be documented.

### BRULE-022 — Support Experience as a Risk Indicator

A high number of unresolved tickets, repeated complaints or extended resolution times may contribute to customer risk assessment.

Support indicators must be interpreted alongside product usage, customer interactions and subscription information.

A support issue alone must not automatically classify a customer as high risk.

## 6. Product and Support Rule Summary

Product engagement and customer support information provide important indicators of customer experience.

Usage patterns, active users, feature adoption, unresolved tickets and resolution delays must be evaluated using consistent definitions.

These indicators will contribute to customer health investigation and renewal risk assessment, subject to data quality and the availability of historical records.

## 7. Customer Health and Renewal Risk Business Rules

### BRULE-023 — Customer Health Assessment

Customer health must be assessed using a combination of documented indicators.

The proposed assessment dimensions are:

- Product adoption and engagement.
- Customer support experience.
- Customer interaction and feedback.
- Subscription and commercial concerns.

The assessment must use available, validated customer information.

### BRULE-024 — Health Score Components

The proposed customer health assessment will use a weighted scoring model.

Each assessment dimension must have a documented scoring method and weight.

The combined score must be calculated using consistent rules across customer accounts.

The scoring method, weights and limitations must be documented before implementation.

### BRULE-025 — Health Score Interpretation

The health score will represent an analytical indicator of customer condition.

It must not be presented as a guaranteed prediction of customer renewal or churn.

The score must be interpreted alongside the underlying indicators and available historical outcomes.

### BRULE-026 — Customer Health Categories

Customers will be classified into three proposed health categories:

- Healthy
- Needs Attention
- Critical

The numerical boundaries for these categories must be established and documented before implementation.

### BRULE-027 — Renewal Risk Classification

Renewal risk will be assessed using customer health indicators, renewal timing, historical outcomes and relevant commercial concerns.

The proposed risk categories are:

- Low Risk
- Medium Risk
- High Risk

Risk classification must follow documented assessment rules.

### BRULE-028 — High-Risk Customer Identification

A customer may be classified as high risk when the combined evidence indicates significant potential renewal concerns.

Examples include:

- Substantial decline in product engagement.
- Multiple unresolved high-priority support issues.
- Repeated negative customer feedback.
- Explicit pricing dissatisfaction.
- Recorded competitor consideration.

No single indicator must automatically determine high-risk classification without an explicitly documented rule.

### BRULE-029 — Renewal Risk Review

Customer renewal risk must be reviewed alongside the subscription renewal date.

Accounts approaching renewal with significant risk indicators should receive higher retention attention.

### BRULE-030 — Historical Renewal Outcomes

Historical renewal records must distinguish between:

- Renewed
- Not Renewed

Where appropriate, additional outcomes such as Pending or Under Negotiation may be recorded separately.

Pending outcomes must not be treated as confirmed renewals or churn.

### BRULE-031 — Risk Assessment Limitations

Risk categories and health scores are intended to support investigation and decision-making.

Historical associations must not automatically be interpreted as proof of causation or as guaranteed future outcomes.

## 8. Commercial and Revenue Business Rules

### BRULE-032 — Annual Recurring Revenue (ARR)

ARR represents the annualised recurring subscription value associated with eligible active subscriptions.

For annual subscriptions:

ARR = Annual Recurring Subscription Value

For subscriptions with other billing frequencies, documented annualisation rules must be applied.

One-time fees and non-recurring charges must be excluded.

### BRULE-033 — Upcoming Renewal Value

Upcoming renewal value represents the subscription value associated with eligible subscriptions whose renewal dates fall within the defined reporting period.

The reporting period must be consistently applied.

### BRULE-034 — ARR at Risk

ARR at risk represents the annual recurring subscription value associated with customer accounts classified as high renewal risk.

It indicates potential commercial exposure and must not be reported as confirmed revenue loss.

### BRULE-035 — Weighted Revenue at Risk

Weighted revenue at risk may be calculated by multiplying each eligible subscription's ARR by its documented risk weight.

The risk weights must be defined and disclosed.

This measure is an analytical exposure scenario, not a statistically calibrated probability of revenue loss.

### BRULE-036 — Pricing and Competitor Concerns

Pricing dissatisfaction and competitor mentions must be captured using standardised categories where possible.

These indicators may contribute to risk investigation and retention prioritisation.

Their presence must not automatically imply that a customer will not renew.

### BRULE-037 — Expansion Opportunities

Potential expansion opportunities must be recorded separately from confirmed subscription revenue.

Unconfirmed expansion opportunities must not be included in active ARR.

## 9. Risk and Revenue Rule Summary

Customer health and renewal risk must be assessed through transparent, documented rules.

Commercial exposure must be calculated using consistent subscription definitions.

ARR at risk and weighted revenue at risk must be clearly distinguished from actual lost revenue, confirmed churn and guaranteed future outcomes.

## 10. Retention Intervention Business Rules

### BRULE-038 — Retention Action Identification

Retention actions must be proposed based on identified customer risk indicators and supporting evidence.

Examples include:

| Identified Concern | Proposed Retention Action |
|---|---|
| Low feature adoption | Product training or guided demonstration |
| Declining engagement | Customer Success review |
| Repeated technical complaints | Priority support escalation |
| Pricing dissatisfaction | Subscription value and plan review |
| Competitor consideration | Product differentiation discussion |
| Expansion opportunity | Additional capability assessment |

### BRULE-039 — Intervention Ownership

Every recorded retention intervention must have an assigned responsible owner.

The owner must belong to an appropriate business function.

### BRULE-040 — Intervention Status

Retention interventions must use standardised status values.

Proposed statuses:

- Not Started
- In Progress
- Completed
- On Hold

### BRULE-041 — Intervention Prioritisation

Interventions should be prioritised using:

- Customer renewal risk.
- Renewal date proximity.
- ARR exposure.
- Severity of identified customer concerns.
- Availability of supporting evidence.

### BRULE-042 — Intervention Outcome Tracking

Where intervention outcomes are available, the solution should record the action taken and its observed result.

An intervention being completed must not automatically be interpreted as a successful customer retention outcome.

## 11. Reporting and Dashboard Business Rules

### BRULE-043 — Consistent Reporting Definitions

All business reports must use consistent definitions for customer counts, ARR, renewal outcomes, risk categories and reporting periods.

### BRULE-044 — Reporting Date

Time-sensitive calculations, including upcoming renewals and renewal risk summaries, must use a clearly defined reporting date.

### BRULE-045 — Customer-Level Reporting

Reports must support analysis at both customer-account level and aggregated business level.

### BRULE-046 — Customer Segmentation

Customer analysis should support relevant segmentation dimensions, including:

- Industry.
- Company size.
- Region.
- Subscription plan.

### BRULE-047 — Data Validation

Records with missing identifiers, invalid dates, inconsistent categories or broken relationships must be investigated before being used in final reporting.

### BRULE-048 — Synthetic Data Disclosure

All project dashboards and analytical reports must clearly disclose that the underlying company and dataset are fictional and synthetic.

### BRULE-049 — Interpretation of Analytical Findings

Correlations, patterns and risk indicators must be presented as analytical findings rather than proven causal relationships.

## 12. Business Rule Governance

The business rules in this document establish the proposed calculation and interpretation standards for Renewal Radar.

Before implementation:

- Rules must be checked against available data fields.
- Calculation logic must be documented.
- Inconsistent or ambiguous definitions must be resolved.
- Related SQL queries and Python calculations must follow the approved definitions.
- Power BI measures must use consistent business logic.
- Relevant rules must be validated during testing.

Changes to business rules must be documented so that the corresponding analytical calculations and reports remain consistent.

## 13. Final Conclusion

The Renewal Radar business rules establish a common foundation for customer intelligence, product adoption analysis, support experience investigation, renewal risk assessment, commercial analysis, retention intervention prioritisation and management reporting.

These rules will guide the project's data design, analytical calculations, CRM solution design and dashboard development.

All rules are proposed assumptions for the fictional VertexCloud Solutions organisation and will be refined where required during implementation.

## 14. Additional Revenue Calculation Rule

### BRULE-050 — Subscription Aggregation and Double-Counting Prevention

When calculating customer-level or company-level ARR, each eligible active subscription must be counted only once.

Where a customer has multiple eligible active subscriptions, their recurring values may be aggregated to calculate the customer's total ARR.

Expired, cancelled, terminated and non-recurring subscription records must be excluded from active ARR calculations.

The same subscription must not be duplicated when customer, subscription and renewal datasets are joined for analytical reporting.

All ARR calculations must follow the documented reporting date and subscription eligibility rules.