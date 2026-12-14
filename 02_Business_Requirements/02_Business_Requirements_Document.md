# Business Requirements Document (BRD)
## Renewal Radar — B2B SaaS Customer Success and Renewal Intelligence System

## 1. Document Control

| Field | Details |
|---|---|
| Project Name | Renewal Radar |
| Organisation | VertexCloud Solutions |
| Document Type | Business Requirements Document |
| Document Version | 1.0 |
| Document Status | Draft |
| Prepared By | Business Analyst (Portfolio Project) |
| Business Domain | B2B SaaS Customer Success and Subscription Renewals |
| Data Classification | Synthetic Project Data |

## 2. Executive Summary

VertexCloud Solutions is a fictional B2B SaaS company that provides cloud-based business management software through annual subscription plans.

As its customer base grows, the company faces challenges in monitoring customer engagement, identifying potential renewal risks and understanding factors that may contribute to subscription non-renewal.

Customer information is distributed across different business functions, including Customer Success, Customer Support, Sales and Account Management, and Product.

This limits the company's ability to obtain a consolidated understanding of customer health, product adoption, support experience and recurring revenue exposure.

The Renewal Radar project proposes an integrated customer success and renewal intelligence solution.

The solution will combine customer profiles, subscription records, product usage information, support tickets, customer interactions and historical renewal outcomes to provide meaningful business insights.

Through SQL analysis, Python-based investigation, Salesforce CRM solution design and Power BI dashboards, the project will demonstrate how business information can support proactive customer retention decisions.

The intended outcome is a structured decision-support solution that helps stakeholders identify customers requiring attention, understand potential renewal risks, estimate ARR exposure and prioritise appropriate retention interventions.

## 3. Business Background

VertexCloud Solutions operates in the B2B SaaS industry and serves approximately 500 business customer accounts.

The company provides annual software subscriptions to customers across industries such as manufacturing, retail, logistics, financial services, information technology and professional services.

Its customer-related activities involve multiple departments:

- Customer Success
- Customer Support
- Sales and Account Management
- Product
- Senior Management

Each department maintains information relevant to customer relationships and subscription renewals.

However, the lack of a consolidated analytical view creates challenges in connecting customer engagement, product adoption, support experience and commercial information.

## 4. Business Problem Statement

The organisation lacks a structured, consolidated approach to monitoring customer health and identifying potential subscription renewal risks.

Declining product usage, unresolved support issues, pricing concerns, competitor pressure and reduced customer engagement may indicate that a customer requires attention.

Without combining these indicators with subscription details and historical renewal outcomes, the organisation may struggle to identify potential risks early, understand contributing factors and prioritise retention activities.

Renewal Radar aims to address this business problem through integrated analysis and decision-support reporting.

## 5. BRD Purpose

This document defines the business needs, objectives, scope, stakeholder expectations and high-level requirements of the proposed Renewal Radar solution.

It will serve as the foundation for subsequent functional requirements, technical design, implementation planning and testing activities.

The document is intended to maintain alignment between the identified business problem and the capabilities proposed in the final solution.

## 6. Project Objectives

The project aims to:

1. Consolidate customer and subscription information.
2. Analyse product adoption and customer engagement.
3. Investigate customer support experience.
4. Assess customer health and potential renewal risk.
5. Estimate recurring revenue associated with at-risk accounts.
6. Investigate factors associated with historical non-renewal.
7. Prioritise customer retention interventions.
8. Provide management with meaningful customer and renewal intelligence.

## 7. Document Limitations

This BRD is prepared for a fictional portfolio project.

All organisational details, customer records, subscription values and analytical findings will be based on synthetic data.

Business assumptions and proposed requirements will be clearly distinguished from validated analytical results.

No actual stakeholder interviews or production-system assessments have been conducted.

## 8. Business Requirements

The following business requirements describe the capabilities and outcomes expected from the proposed Renewal Radar solution.

Each requirement has a unique identifier for traceability throughout the project.

### 8.1 Customer and Subscription Intelligence

**BR-001 — Consolidated Customer Information**

The solution must provide a consolidated view of customer profiles, including customer identifiers, industry, company size, region and account information.

**BR-002 — Subscription Visibility**

The solution must provide visibility into customer subscription plans, contract values, subscription start dates, renewal dates and subscription status.

**BR-003 — Customer-Level Subscription Analysis**

The solution must support analysis of customer accounts alongside their associated subscription information.

### 8.2 Product Adoption and Engagement

**BR-004 — Product Usage Monitoring**

The solution must enable analysis of customer product usage, including login frequency, active users and feature adoption.

**BR-005 — Engagement Trend Analysis**

The solution must identify changes in customer product engagement over time.

**BR-006 — Feature Adoption Analysis**

The solution must allow stakeholders to compare feature adoption across customer accounts and business segments.

### 8.3 Customer Support and Experience

**BR-007 — Support Performance Visibility**

The solution must provide visibility into support tickets, including issue categories, priority, status and resolution time.

**BR-008 — Unresolved Issue Identification**

The solution must identify customer accounts with open, unresolved or repeated support issues.

**BR-009 — Support Experience Analysis**

The solution must support investigation of relationships between customer support experience and historical renewal outcomes.

### 8.4 Customer Health and Renewal Risk

**BR-010 — Customer Health Assessment**

The solution must assess customer health using documented and explainable indicators derived from available customer data.

**BR-011 — Renewal Risk Classification**

The solution must classify customer accounts into defined renewal risk categories using transparent assessment rules.

**BR-012 — Renewal Timeline Monitoring**

The solution must identify upcoming subscription renewals within defined time periods.

**BR-013 — Risk Factor Investigation**

The solution must enable investigation of factors associated with potential renewal risk, including declining usage, support issues, pricing concerns and competitor pressure.

### 8.5 Commercial and Revenue Analysis

**BR-014 — Annual Recurring Revenue Analysis**

The solution must calculate and report Annual Recurring Revenue (ARR) using documented subscription value and annualisation rules.

**BR-015 — Upcoming Renewal Value**

The solution must estimate the subscription value associated with customers approaching renewal within a defined period.

**BR-016 — ARR at Risk**

The solution must estimate recurring revenue associated with accounts classified as at risk.

**BR-017 — Commercial Concern Analysis**

The solution must provide visibility into pricing dissatisfaction, competitor mentions and potential expansion opportunities.

### 8.6 Retention Decision Support

**BR-018 — Retention Intervention Prioritisation**

The solution must support prioritisation of customer accounts requiring retention attention using risk indicators, renewal timelines and commercial exposure.

**BR-019 — Recommended Retention Actions**

The solution must provide evidence-based proposed retention actions appropriate to identified customer risk factors.

**BR-020 — Intervention Tracking**

The solution must support recording and monitoring of proposed retention actions, including assigned ownership and action status.

### 8.7 Management Reporting

**BR-021 — Executive Reporting**

The solution must provide management-level visibility into customer accounts, recurring revenue, renewal performance and potential renewal risks.

**BR-022 — Customer and Segment Analysis**

The solution must support comparison of customer health, adoption and renewal outcomes across relevant customer segments.

**BR-023 — Interactive Business Intelligence Reporting**

The solution must provide interactive dashboards that allow stakeholders to explore relevant customer, product, support and renewal information.

## 9. Business Requirement Prioritisation

The requirements will use the MoSCoW prioritisation method.

- **Must Have:** Essential capabilities required to achieve the primary project objectives.
- **Should Have:** Important capabilities that provide additional business value.
- **Could Have:** Useful capabilities that can be included if time and resources permit.
- **Won't Have (This Release):** Capabilities intentionally excluded from the current project scope.

Priorities will be assigned during the requirements prioritisation exercise.

## 10. Business Requirement Limitations

- Requirements describe proposed business capabilities, not completed technical implementations.
- Risk assessments will use explainable indicators rather than guaranteed predictions.
- ARR at risk represents revenue associated with potentially at-risk accounts, not confirmed revenue loss.
- Renewal and retention findings will be based on synthetic project data.
- All requirements will be reviewed against data availability and project feasibility before implementation.


## 11. Business Requirement Prioritisation — MoSCoW

The following prioritisation reflects the proposed project objectives, business value and portfolio implementation feasibility.

### 11.1 Must Have (M)

These requirements are essential to the core Renewal Radar solution.

| Requirement ID | Requirement | Business Justification |

| BR-001 | Consolidated Customer Information | Establishes a reliable customer-level view. |
| BR-002 | Subscription Visibility | Provides essential contract and renewal information. |
| BR-004 | Product Usage Monitoring | Enables customer engagement analysis. |
| BR-007 | Support Performance Visibility | Provides visibility into customer support experience. |
| BR-010 | Customer Health Assessment | Establishes explainable customer health indicators. |
| BR-011 | Renewal Risk Classification | Enables consistent risk categorisation. |
| BR-012 | Renewal Timeline Monitoring | Identifies approaching renewal dates. |
| BR-014 | Annual Recurring Revenue Analysis | Establishes the recurring revenue baseline. |
| BR-016 | ARR at Risk | Quantifies subscription value associated with at-risk accounts. |
| BR-018 | Retention Intervention Prioritisation | Supports prioritisation of customer success activities. |
| BR-021 | Executive Reporting | Provides management-level business visibility. |
| BR-023 | Interactive Business Intelligence Reporting | Enables stakeholders to explore business performance. |

### 11.2 Should Have (S)

These requirements provide important analytical depth and strengthen decision-making.

| Requirement ID | Requirement | Business Justification |

| BR-003 | Customer-Level Subscription Analysis | Connects customer and subscription information. |
| BR-005 | Engagement Trend Analysis | Helps identify declining engagement. |
| BR-008 | Unresolved Issue Identification | Highlights accounts experiencing support difficulties. |
| BR-009 | Support Experience Analysis | Investigates support-related renewal patterns. |
| BR-013 | Risk Factor Investigation | Explains potential contributors to renewal risk. |
| BR-015 | Upcoming Renewal Value | Measures subscription value approaching renewal. |
| BR-017 | Commercial Concern Analysis | Identifies pricing and competitor-related concerns. |
| BR-019 | Recommended Retention Actions | Connects identified risks with proposed interventions. |
| BR-022 | Customer and Segment Analysis | Enables comparisons across customer groups. |

### 11.3 Could Have (C)

These requirements provide additional operational value but are not essential to the initial analytical outcome.

| Requirement ID | Requirement | Business Justification |

| BR-006 | Feature Adoption Analysis | Provides more detailed insight into product adoption. |
| BR-020 | Intervention Tracking | Adds visibility into retention action ownership and progress. |

### 11.4 Won't Have in This Release (W)

The following capabilities are excluded from the current portfolio project:

- Production-grade automated renewal prediction.
- Live integration with external billing platforms.
- Automatic customer payments or subscription processing.
- Direct customer communication through a production messaging system.
- Guaranteed churn prevention or revenue recovery.

These exclusions maintain a realistic project scope and avoid presenting a portfolio demonstration as a production deployment.

## 12. Prioritisation Rationale

The Must Have requirements establish the minimum capabilities needed to consolidate customer information, assess potential renewal risks, quantify recurring revenue exposure and support management reporting.

The Should Have requirements strengthen investigation and explainability by connecting product usage, support management reporting.

The Should Have requirements strengthen investigation and explainability by connecting product usage, support experience and commercial concerns with renewal outcomes.

The Could Have requirements provide additional operational detail that can be implemented after the essential analytical capabilities are established.

The prioritisation will be reviewed against data availability, technical feasibility and implementation progress.

13. Prioritisation Limitations

These priorities represent a proposed Business Analyst assessment for the fictional VertexCloud Solutions organisation.

They have not been approved by actual business stakeholders and may be revised during solution design.