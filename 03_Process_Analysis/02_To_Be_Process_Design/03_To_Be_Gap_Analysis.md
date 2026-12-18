# To-Be Gap Analysis

## 1. Document Overview

**Project Name:** Renewal Radar – B2B SaaS Customer Success & Renewal Intelligence System  
**Organisation:** VertexCloud Solutions (Fictional Case Study)  
**Document Name:** To-Be Gap Analysis  
**Project Phase:** Process Analysis – To-Be Process Design  
**Prepared By:** Business Analyst  
**Document Status:** Draft

### 1.1 Document Purpose

This document analyses the gaps between the existing (As-Is) customer subscription renewal management process and the proposed future-state (To-Be) process at VertexCloud Solutions.

The analysis identifies current process limitations, defines the improvements required, and explains how the proposed Renewal Radar solution addresses those gaps through consolidated customer information, structured renewal risk assessment, systematic follow-up management, cross-department coordination, and improved management reporting.

### 1.2 Analysis Basis

This gap analysis is based on the previously documented As-Is Process Description, As-Is Process Analysis, To-Be Process Description, and To-Be Process Flowchart.

## 2. As-Is vs To-Be Process Comparison

The following table compares the existing customer subscription renewal management process with the proposed future-state process.

| Process Area | As-Is Process | Proposed To-Be Process |

| Customer Information | Customer information is collected from multiple disconnected sources. | Relevant customer, subscription, usage, support, and interaction information is consolidated into a centralised view. |
| Renewal Monitoring | Upcoming renewals are identified with limited centralised monitoring. | Upcoming renewals are systematically tracked using subscription and renewal records. |
| Product Usage Review | Product usage information may not be consistently available during renewal assessments. | Product adoption and usage trends are included in customer health assessments. |
| Support Information | Support concerns may be reviewed separately from other customer information. | Support tickets, unresolved issues, and resolution patterns are considered during renewal risk assessment. |
| Customer Health Assessment | Risk identification may depend on individual judgement and fragmented information. | A structured customer health assessment uses documented indicators and transparent risk categories. |
| Renewal Risk Prioritisation | Customers may not be consistently prioritised according to renewal risk and commercial exposure. | Accounts are prioritised using risk category, renewal date, customer concerns, and associated ARR. |
| Follow-up Management | Follow-ups may be tracked inconsistently across individuals or communication records. | Follow-up activities are recorded with assigned owners, due dates, priorities, and statuses. |
| Department Coordination | Coordination between Customer Success, Support, Product, and Sales may involve separate communication channels. | Cross-department concerns and actions are tracked through a coordinated process. |
| Retention Actions | Retention activities may vary depending on individual judgement and available information. | Proposed retention actions are aligned with identified customer concerns and documented in action records. |
| Renewal Outcome Recording | Renewal outcomes may be recorded without a consistent consolidated view. | Renewal decisions and outcomes are systematically recorded for analysis and reporting. |
| Management Reporting | Management visibility into renewal risk, follow-up progress, and ARR exposure may be limited. | Centralised reporting provides visibility into renewal performance, risk indicators, ARR exposure, and retention activities. |

### 2.1 Overall Comparison

The proposed To-Be process introduces a more structured and information-driven approach to subscription renewal management. It aims to reduce fragmented information handling, improve early identification of renewal concerns, establish consistent follow-up practices, and provide management with better visibility into customer health and renewal performance.

These improvements represent proposed future-state capabilities. Their actual effectiveness will need to be evaluated through testing and validation using the project's synthetic dataset.

## 3. Identified Process Gaps

Based on the As-Is and To-Be process comparison, the following gaps have been identified.

| Gap ID | Identified Gap | Current Limitation | Required Improvement |

| GAP-001 | Fragmented Customer Information | Customer, subscription, product usage, support, and interaction information is maintained across separate sources. | Establish a consolidated customer information view. |
| GAP-002 | Limited Renewal Visibility | Upcoming subscription renewals are not monitored through a unified renewal tracking process. | Introduce structured renewal monitoring and visibility. |
| GAP-003 | Incomplete Product Adoption Assessment | Product usage and feature adoption may not be consistently considered during renewal reviews. | Include product usage indicators and adoption trends in customer health assessments. |
| GAP-004 | Limited Support Issue Visibility | Unresolved support tickets and recurring customer issues may not be considered together with renewal information. | Integrate relevant support information into renewal risk reviews. |
| GAP-005 | Inconsistent Risk Assessment | Customer renewal risk may be assessed differently depending on individual judgement and available information. | Introduce transparent health indicators and standardised risk categories. |
| GAP-006 | Inadequate Risk-Based Prioritisation | Follow-up priorities may not consistently reflect customer risk, renewal timelines, and ARR exposure. | Prioritise accounts using documented risk and commercial indicators. |
| GAP-007 | Unstructured Follow-up Tracking | Follow-up ownership, due dates, and completion statuses may not be consistently documented. | Maintain structured follow-up records with clear accountability. |
| GAP-008 | Delayed Cross-Department Coordination | Customer concerns requiring Support, Product, or Sales involvement may take time to reach the relevant teams. | Establish coordinated ownership and tracking of departmental actions. |
| GAP-009 | Inconsistent Retention Action Planning | Retention activities may not be systematically linked to identified customer concerns. | Document relevant retention actions, owners, priorities, and progress. |
| GAP-010 | Limited Renewal Outcome Analysis | Renewal decisions and outcomes may not be consistently consolidated for performance analysis. | Maintain structured renewal outcome records. |
| GAP-011 | Limited Management Reporting | Management may lack a consolidated view of renewal performance, customer risk, follow-up progress, and ARR exposure. | Develop centralised dashboards and performance reporting. |

### 3.1 Gap Analysis Summary

The identified gaps indicate that the existing scenario requires improvements in information consolidation, renewal monitoring, customer health assessment, risk prioritisation, follow-up accountability, departmental coordination, and management reporting.

The proposed Renewal Radar solution is intended to address these gaps through a structured renewal management process supported by CRM records, customer analytics, and business intelligence reporting.


## 4. Proposed Solutions to Address Identified Gaps

The following solutions are proposed to address the identified process gaps and support the transition towards the future-state renewal management process.

| Gap ID | Proposed Solution | Expected Process Improvement |

| GAP-001 | Consolidate customer profiles, subscription details, product usage, support records, and interaction history into a unified customer view. | Reduces fragmented information handling and improves access to relevant customer information. |
| GAP-002 | Maintain structured subscription and renewal records with upcoming renewal dates and monitoring indicators. | Improves visibility into upcoming renewals and supports timely action. |
| GAP-003 | Incorporate login frequency, active users, feature adoption, and usage trends into customer health assessments. | Provides better visibility into customer engagement and product adoption. |
| GAP-004 | Include support ticket priority, unresolved issues, recurring complaints, and resolution information in renewal reviews. | Helps identify customer experience concerns that may affect renewal decisions. |
| GAP-005 | Establish documented customer health indicators and transparent High, Medium, and Low renewal risk categories. | Encourages consistent and explainable risk assessment. |
| GAP-006 | Prioritise accounts using renewal timelines, risk indicators, customer concerns, and associated ARR. | Helps Customer Success teams focus on accounts requiring earlier attention. |
| GAP-007 | Record follow-up owners, due dates, priorities, statuses, and completion details in structured CRM records. | Improves accountability and follow-up visibility. |
| GAP-008 | Coordinate customer concerns through assigned departmental actions and shared CRM information. | Improves visibility and coordination across relevant departments. |
| GAP-009 | Maintain retention action records linked to customer concerns, with assigned owners and progress statuses. | Supports more structured and traceable retention activities. |
| GAP-010 | Record renewal decisions and outcomes in a consistent format. | Supports reliable renewal performance analysis. |
| GAP-011 | Develop Power BI dashboards covering renewal performance, customer health, risk exposure, and intervention progress. | Improves management visibility and supports evidence-based decisions. |

### 4.1 Proposed Solution Approach

The proposed solutions will be supported by three complementary components:

1. **Salesforce CRM:** Serves as the proposed centralised platform for customer, subscription, renewal, follow-up, and retention action records, along with relevant workflow automation.
2. **Python and SQL Analysis:** Support data preparation, validation, analytical calculations, and transparent customer health and renewal risk assessment.
3. **Power BI Reporting:** Provides interactive dashboards for monitoring renewal performance, customer health, ARR exposure, and retention activities.

These components represent the proposed project solution architecture. Their capabilities and effectiveness will be demonstrated and evaluated through the project's synthetic data and implementation activities.

## 5. Gap Prioritisation

The identified gaps are prioritised according to their potential impact on customer renewal management, customer experience, operational efficiency, and management decision-making.

The prioritisation is indicative and represents the proposed project design. It is not based on measured organisational impact or actual implementation effort.

| Gap ID | Identified Gap | Priority | Justification |

| GAP-001 | Fragmented Customer Information | High | Consolidated customer information is essential for reliable renewal assessments and decision-making. |
| GAP-002 | Limited Renewal Visibility | High | Timely identification of upcoming renewals is necessary to initiate appropriate customer engagement. |
| GAP-003 | Incomplete Product Adoption Assessment | High | Product usage provides important insight into customer engagement and potential renewal concerns. |
| GAP-004 | Limited Support Issue Visibility | High | Unresolved and recurring support issues may influence customer satisfaction and renewal decisions. |
| GAP-005 | Inconsistent Risk Assessment | High | Standardised risk assessment is necessary for consistent identification and classification of renewal concerns. |
| GAP-006 | Inadequate Risk-Based Prioritisation | High | Risk-based prioritisation helps direct attention towards accounts requiring earlier intervention. |
| GAP-007 | Unstructured Follow-up Tracking | High | Clear ownership and follow-up tracking are necessary to maintain accountability and prevent missed actions. |
| GAP-008 | Delayed Cross-Department Coordination | Medium | Better coordination can improve the handling of customer concerns requiring multiple departments. |
| GAP-009 | Inconsistent Retention Action Planning | Medium | Structured retention actions improve traceability and alignment between identified concerns and proposed interventions. |
| GAP-010 | Limited Renewal Outcome Analysis | High | Consistent outcome records are required to analyse renewal performance and historical trends. |
| GAP-011 | Limited Management Reporting | Medium | Consolidated reporting improves visibility into renewal performance and supports management decisions. |

### 5.1 Prioritisation Rationale

**High Priority:** These gaps directly affect renewal visibility, customer risk identification, prioritisation, follow-up accountability, and the reliability of renewal outcome analysis. Addressing them is essential to establishing the proposed future-state process.

**Medium Priority:** These gaps improve coordination, retention activity management, and management visibility. They complement the core renewal management capabilities and strengthen the overall solution.

### 5.2 Prioritisation Limitations

The priority classifications are based on qualitative business analysis of the fictional scenario. They do not represent quantified financial impact, implementation complexity, or validated stakeholder rankings. Priorities may be reviewed as the project progresses and additional analytical findings become available.

## 6. Expected Benefits of the Proposed To-Be Process

The proposed future-state process is expected to improve customer subscription renewal management through better information visibility, structured risk assessment, consistent follow-up practices, and data-driven decision support.

The following benefits are anticipated:

| Benefit Area | Expected Benefit |

| Customer Information Management | Provides a consolidated view of customer profiles, subscriptions, product usage, support issues, and interaction history. |
| Renewal Monitoring | Improves visibility into upcoming subscription renewals and helps teams initiate timely engagement. |
| Customer Health Assessment | Supports more consistent evaluation of customer engagement, product adoption, and service experience. |
| Renewal Risk Identification | Helps identify customers who may require additional attention based on documented risk indicators. |
| Risk-Based Prioritisation | Enables Customer Success teams to prioritise accounts according to risk levels, renewal timelines, and ARR exposure. |
| Follow-up Accountability | Improves ownership, due-date tracking, escalation visibility, and follow-up completion monitoring. |
| Departmental Coordination | Provides better visibility into customer concerns and actions involving Support, Product, and Sales teams. |
| Retention Action Management | Encourages structured, concern-based retention activities with documented owners and progress. |
| Renewal Performance Analysis | Supports analysis of renewal outcomes, renewal rates, churn patterns, and associated ARR. |
| Management Decision Support | Provides consolidated dashboards and indicators to support informed business decisions. |

### 6.1 Overall Expected Business Value

The proposed Renewal Radar solution is intended to shift renewal management from a fragmented and largely reactive approach towards a more structured, proactive, and evidence-based process.

By bringing relevant customer information together and introducing consistent renewal monitoring and follow-up practices, the solution aims to help Customer Success teams identify potential renewal concerns earlier and manage customer interventions more effectively.

The proposed analytical and reporting capabilities are also expected to improve management visibility into customer health, renewal performance, and ARR exposure.

These benefits are expected outcomes of the proposed design and are not claims of achieved business improvements. Their effectiveness will need to be assessed through implementation testing and appropriate evaluation using the project's synthetic dataset.

## 7. Gap Analysis Traceability Matrix

The following matrix establishes traceability between the identified process gaps, proposed improvements, and the project components responsible for supporting those improvements.

| Gap ID | Proposed Improvement | Supporting Project Component | Validation Approach |

| GAP-001 | Consolidated customer information | Salesforce CRM, SQL | Validate customer and related record availability and relationships. |
| GAP-002 | Structured renewal monitoring | Salesforce CRM, SQL, Power BI | Validate renewal dates, upcoming renewal identification, and reporting. |
| GAP-003 | Product adoption assessment | Python, SQL, Power BI | Validate usage indicators, adoption calculations, and customer-level analysis. |
| GAP-004 | Support issue visibility | Salesforce CRM, SQL, Power BI | Validate support ticket information and its availability in customer analysis. |
| GAP-005 | Standardised health and risk assessment | Python, SQL, Power BI | Validate documented indicators, scoring calculations, and risk classifications. |
| GAP-006 | Risk-based account prioritisation | Python, SQL, Power BI | Validate account prioritisation using risk, renewal timing, and ARR indicators. |
| GAP-007 | Structured follow-up tracking | Salesforce CRM | Test follow-up ownership, due dates, status updates, and escalation workflows. |
| GAP-008 | Cross-department coordination | Salesforce CRM | Test shared information visibility and departmental action tracking. |
| GAP-009 | Structured retention action management | Salesforce CRM, Power BI | Validate retention action records, ownership, status, and reporting. |
| GAP-010 | Consistent renewal outcome recording | Salesforce CRM, SQL | Validate renewal outcome records and analytical consistency. |
| GAP-011 | Centralised management reporting | Power BI | Validate dashboard calculations, filters, visuals, and reported indicators. |

### 7.1 Traceability Significance

This matrix ensures that each identified process gap is connected to a proposed improvement and a corresponding project component.

It also provides a basis for planning implementation and testing activities during subsequent project phases.

The validation approaches describe planned checks. They do not indicate that all proposed capabilities have already been implemented or successfully tested.

## 8. Assumptions, Dependencies and Limitations

### 8.1 Assumptions

The gap analysis is based on the following assumptions:

1. VertexCloud Solutions is a fictional B2B SaaS organisation with an annual subscription-based business model.
2. Customer Success teams are responsible for monitoring customer relationships and coordinating renewal activities.
3. Relevant customer, subscription, product usage, support, and interaction information can be made available for analysis.
4. Salesforce CRM is proposed as the centralised platform for customer records, renewal tracking, follow-ups, and retention action management.
5. Python and SQL will support data preparation, validation, and analytical calculations.
6. Power BI will support management reporting and business performance monitoring.
7. The proposed future-state process will be demonstrated using synthetic project data rather than actual organisational records.

### 8.2 Dependencies

The successful implementation and evaluation of the proposed improvements depend on:

- Availability of sufficiently complete and consistent customer and subscription information.
- Reliable relationships between customer, subscription, usage, support, interaction, and renewal records.
- Clearly defined business rules for customer health assessment and renewal risk classification.
- Appropriate Salesforce configuration and automation.
- Consistent recording of follow-up activities and retention actions.
- Accurate analytical calculations and Power BI reporting.
- Successful testing of relevant CRM workflows and reporting outputs.

### 8.3 Limitations

The following limitations apply to this gap analysis:

1. The analysis is based on a fictional business scenario and has not been validated through actual stakeholder interviews or operational records.
2. The identified As-Is process limitations are scenario-based assumptions rather than confirmed organisational findings.
3. The proposed improvements have not yet been evaluated in a live business environment.
4. Customer health indicators, risk scoring weights, and classification thresholds will require further definition and validation during data analysis.
5. ARR at risk represents the subscription value associated with identified risk indicators and does not guarantee future revenue loss.
6. Any potential retention or revenue improvement will require separate evaluation and cannot be assumed from the proposed process design alone.
7. The proposed solution is a portfolio-level business analysis and decision-support project, not a production-ready enterprise renewal management platform.

### 8.4 Impact on Project Implementation

These assumptions, dependencies, and limitations will guide the subsequent data design, analysis, CRM configuration, dashboard development, and testing activities.

Any findings produced during implementation will be interpreted within the scope of the synthetic dataset and documented project assumptions.

## 9. Conclusion

The To-Be Gap Analysis identifies the key differences between the existing scenario-based customer subscription renewal management process and the proposed future-state process at VertexCloud Solutions.

The analysis highlights important improvement areas, including fragmented customer information, limited renewal visibility, inconsistent risk assessment, unstructured follow-up management, delayed departmental coordination, and limited management reporting.

The proposed Renewal Radar solution addresses these gaps through consolidated customer information, structured renewal monitoring, transparent customer health and risk assessment, systematic follow-up tracking, coordinated retention activities, and centralised business intelligence reporting.

The gap prioritisation and traceability matrices establish a clear connection between current process limitations, proposed improvements, and the technical components intended to support them.

This analysis provides the foundation for the next stages of the project, including data design and preparation, analytical development, CRM configuration, dashboard implementation, and testing.

Although the proposed improvements have not been validated in a live organisational environment, the documented future-state design establishes a structured and traceable approach for demonstrating how business analysis and technology can support more informed customer subscription renewal management.