# User Stories and Acceptance Criteria — Renewal Radar

## 1. Document Purpose

This document translates Renewal Radar's business and functional requirements into user stories and acceptance criteria.

User stories describe the capabilities required by different business stakeholders from their perspective.

The acceptance criteria define the conditions that must be satisfied for each story to be considered complete.

## 2. User Story Format

User stories follow this standard format:

As a [stakeholder], I want [capability], so that [business benefit].

## 3. Customer and Subscription Intelligence

### US-001 — View Consolidated Customer Information

As a Customer Success Manager, I want to view consolidated customer information so that I can understand each customer's profile and business relationship.

**Linked Requirements:** BR-001, FR-001

**Acceptance Criteria:**
- Customer records can be identified using unique customer IDs.
- Relevant customer attributes are available.
- Duplicate customer records can be identified.
- Customer information can be examined consistently.

### US-002 — Review Subscription Details

As a Sales and Account Manager, I want to review customer subscription details so that I can understand subscription plans, values and renewal dates.

**Linked Requirements:** BR-002, FR-002

**Acceptance Criteria:**
- Subscription details are linked to the correct customer.
- Subscription plans and recurring values are available.
- Subscription status is identifiable.
- Renewal dates can be reviewed.

### US-003 — Identify Upcoming Renewals

As a Customer Success Manager, I want to identify subscriptions due for renewal within the next 90 calendar days so that I can prepare for renewal discussions.

**Linked Requirements:** BR-012, BR-015, FR-005, FR-027

**Acceptance Criteria:**
- The reporting date is applied consistently.
- Renewals due today are included.
- Renewals due within the next 90 calendar days are identified.
- Associated subscription values can be examined.

## 4. Product Adoption and Customer Experience

### US-004 — Monitor Product Engagement

As a Customer Success Manager, I want to review product usage trends so that I can identify customers whose engagement is declining.

**Linked Requirements:** BR-004, BR-005, FR-007, FR-008

**Acceptance Criteria:**
- Product usage is linked to customer IDs.
- Usage can be examined across reporting periods.
- Declining engagement can be identified using comparable periods.
- Missing usage information is not automatically treated as zero.

### US-005 — Examine Feature Adoption

As a Product Manager, I want to analyse feature adoption so that I can understand which product capabilities customers are using.

**Linked Requirements:** BR-006, FR-009, FR-011

**Acceptance Criteria:**
- Feature usage can be compared.
- Adoption can be analysed across customer segments.
- Missing and incomplete usage records are identifiable.

### US-006 — Review Customer Support Experience

As a Customer Support Manager, I want to examine support tickets and their resolution status so that I can identify unresolved and recurring customer problems.

**Linked Requirements:** BR-007, BR-008, FR-012, FR-013, FR-016

**Acceptance Criteria:**
- Support tickets are linked to customers.
- Ticket priority and status can be reviewed.
- Resolution time can be analysed where available.
- Repeated support issues can be identified.

### US-007 — Investigate Support-Related Renewal Concerns

As a Customer Success Manager, I want to examine support experience alongside renewal information so that I can investigate whether unresolved customer issues may affect renewal discussions.

**Linked Requirements:** BR-009, BR-013, FR-017

**Acceptance Criteria:**
- Support information can be examined alongside renewal records.
- Relevant support concerns can be identified.
- Historical associations are distinguishable from proven causes.

## 5. Customer Health and Renewal Risk

### US-008 — Assess Customer Health

As a Customer Success Manager, I want to review customer health indicators and scores so that I can identify accounts requiring additional attention.

**Linked Requirements:** BR-010, FR-018, FR-019

**Acceptance Criteria:**
- Health indicators are based on documented inputs.
- Scoring follows a documented calculation method.
- Scores can be traced to their underlying indicators.
- Missing information is handled transparently.

### US-009 — View Customer Health Categories

As a Customer Success Manager, I want to classify customers into health categories so that I can understand the overall condition of the customer portfolio.

**Linked Requirements:** BR-010, FR-020

**Acceptance Criteria:**
- Healthy, Needs Attention and Critical categories are supported.
- Category thresholds are documented.
- Accounts with insufficient information are handled separately.

### US-010 — Identify Renewal Risk

As a Customer Success Manager, I want to identify customers with potential renewal risk so that I can investigate accounts requiring proactive attention.

**Linked Requirements:** BR-011, BR-013, FR-021, FR-023

**Acceptance Criteria:**
- Low, Medium and High Risk classifications follow documented rules.
- Risk classifications can be examined at customer level.
- Supporting indicators are available.
- Insufficient data is not automatically classified as low risk.

### US-011 — Understand Risk Factors

As a Customer Success Manager, I want to examine the factors contributing to potential renewal risk so that I can select appropriate follow-up actions.

**Linked Requirements:** BR-013, FR-022

**Acceptance Criteria:**
- Product usage concerns can be identified.
- Support concerns can be identified.
- Pricing and competitor concerns can be examined.
- Multiple contributing indicators can be reviewed together.

## 6. Revenue and Commercial Analysis

### US-012 — Monitor Active ARR

As a Senior Manager, I want to understand active Annual Recurring Revenue so that I can review the recurring revenue position of the customer portfolio.

**Linked Requirements:** BR-014, FR-025, FR-026

**Acceptance Criteria:**
- Eligible recurring subscriptions are included.
- Annualisation follows documented rules.
- Duplicate subscription values are prevented.
- Active ARR can be examined across relevant segments.

### US-013 — Understand Upcoming Renewal Value

As a Senior Manager, I want to review the value of upcoming renewals so that I can understand the recurring revenue associated with the renewal pipeline.

**Linked Requirements:** BR-015, FR-027

**Acceptance Criteria:**
- Upcoming renewals follow the defined 90-day window.
- Associated subscription values are calculated consistently.
- Renewal value can be analysed by renewal period.

### US-014 — Monitor ARR at Risk

As a Senior Manager, I want to understand ARR associated with at-risk customer accounts so that I can assess potential recurring revenue exposure.

**Linked Requirements:** BR-016, FR-028, FR-029

**Acceptance Criteria:**
- ARR at risk follows documented eligibility rules.
- Exposure can be analysed by risk category.
- Weighted revenue exposure follows documented weights where implemented.
- Estimates are not presented as confirmed revenue loss.

### US-015 — Investigate Commercial Opportunities

As a Sales and Account Manager, I want to examine pricing concerns, competitor pressure and potential expansion opportunities so that I can prepare appropriate commercial discussions.

**Linked Requirements:** BR-017, FR-030

**Acceptance Criteria:**
- Pricing concerns can be identified.
- Competitor pressure can be examined.
- Potential expansion opportunities can be recorded.
- Unconfirmed opportunities are excluded from active ARR.

## 7. Retention Intervention Management

### US-016 — Receive Retention Action Recommendations

As a Customer Success Manager, I want to review recommended retention actions so that I can respond to identified customer concerns.

**Linked Requirements:** BR-018, FR-031

**Acceptance Criteria:**
- Recommendations are linked to relevant risk indicators.
- Suggested actions address identifiable customer concerns.
- Recommendations remain subject to business review.

### US-017 — Prioritise Customer Interventions

As a Customer Success Manager, I want to prioritise accounts using renewal risk, renewal timing and associated ARR so that I can focus attention on important customer situations.

**Linked Requirements:** BR-019, FR-032

**Acceptance Criteria:**
- Prioritisation follows documented criteria.
- Relevant renewal dates and ARR are available.
- High-priority accounts can be identified.

### US-018 — Track Intervention Ownership and Progress

As a Customer Success Manager, I want to assign and monitor retention actions so that responsibility and progress are visible.

**Linked Requirements:** BR-019, BR-020, FR-033, FR-034

**Acceptance Criteria:**
- Actions can be associated with customer accounts.
- Owners can be identified.
- Action statuses can be updated.
- Pending and overdue actions can be examined where dates are available.

### US-019 — Review Intervention Outcomes

As a Senior Manager, I want to examine recorded intervention outcomes so that I can understand the progress and observed results of retention activities.

**Linked Requirements:** BR-020, FR-035

**Acceptance Criteria:**
- Available intervention outcomes can be recorded.
- Subsequent renewal outcomes can be examined.
- Missing outcome information is not treated as success or failure.
- Observed associations are not presented as proven causation.

## 8. Management Reporting

### US-020 — Review Executive Performance

As a Senior Manager, I want to review an executive dashboard so that I can understand customer portfolio health, recurring revenue and renewal performance.

**Linked Requirements:** BR-021, BR-023, FR-036

**Acceptance Criteria:**
- Executive KPIs are available.
- Renewal and ARR trends can be examined.
- Metric definitions are consistent.

### US-021 — Compare Customer Segments

As a Senior Manager, I want to compare customer segments and renewal outcomes so that I can identify differences in business performance across segments.

**Linked Requirements:** BR-021, BR-022, FR-039, FR-042

**Acceptance Criteria:**
- Customer segments can be compared.
- Renewal outcomes can be analysed by industry and subscription plan.
- Reporting periods and denominators are consistent.

### US-022 — Review Customer-Level Information

As a Customer Success Manager, I want to examine customer-level information in one analytical view so that I can investigate the factors influencing an individual account's renewal situation.

**Linked Requirements:** BR-001, BR-010, BR-011, BR-013, BR-023, FR-041

**Acceptance Criteria:**
- Customer and subscription information is available.
- Usage and support details can be examined.
- Health and risk classifications are displayed.
- ARR and renewal dates can be reviewed.

### US-023 — Monitor Retention Activities

As a Senior Manager, I want to review intervention priorities, assigned owners and action progress so that I can monitor retention activity across the customer portfolio.

**Linked Requirements:** BR-019, BR-020, BR-021, BR-023, FR-040

**Acceptance Criteria:**
- Intervention priorities are visible.
- Assigned owners can be identified.
- Action statuses can be summarised.
- High-priority accounts can be filtered.

## 9. Data Quality and Reliability

### US-024 — Identify Data Quality Issues

As a Business Analyst, I want to identify missing, duplicated and inconsistent records so that analytical outputs are based on validated information.

**Linked Requirements:** BR-022, FR-044 to FR-051

**Acceptance Criteria:**
- Duplicate records can be identified.
- Missing values can be reported.
- Invalid relationships can be identified.
- Data corrections and exclusions are documented.

### US-025 — Understand Analytical Definitions

As a Business Stakeholder, I want to understand the definitions and assumptions behind reported metrics so that I can interpret dashboard findings correctly.

**Linked Requirements:** BR-022, BR-023, FR-043

**Acceptance Criteria:**
- Important metric definitions are documented.
- Reporting dates and filters are identifiable.
- Synthetic data is clearly disclosed.
- Estimates and historical outcomes are distinguished.

## 10. User Story Implementation Principles

- User stories describe intended stakeholder capabilities, not proof of implemented functionality.
- Acceptance criteria must be validated during implementation and testing.
- Requirements and user stories must maintain traceability.
- Any changes to business rules or calculation logic must be documented.
- Synthetic project data must be clearly distinguished from real operational data.