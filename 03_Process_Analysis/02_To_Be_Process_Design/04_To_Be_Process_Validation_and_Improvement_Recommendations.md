# To-Be Process Validation and Improvement Recommendations

## 1. Document Overview

**Project Name:** Renewal Radar – B2B SaaS Customer Success & Renewal Intelligence System  
**Organisation:** VertexCloud Solutions (Fictional Case Study)  
**Document Name:** To-Be Process Validation and Improvement Recommendations  
**Project Phase:** Process Analysis – To-Be Process Design  
**Prepared By:** Business Analyst  
**Document Status:** Draft

### 1.1 Document Purpose

This document defines the proposed validation approach for the future-state customer subscription renewal management process at VertexCloud Solutions.

It identifies the key process activities, business rules, workflows, and expected outcomes that should be validated before considering the proposed process suitable for implementation.

It also provides recommendations to improve process consistency, customer risk identification, follow-up accountability, departmental coordination, and management reporting.

### 1.2 Validation Approach

The proposed To-Be process will be evaluated through scenario-based testing, business rule verification, CRM workflow testing, data validation, and dashboard review.

Validation will focus on whether the proposed process behaves as documented and whether the supporting project components produce accurate and consistent results.

Since Renewal Radar is a fictional portfolio project using synthetic data, the validation activities will demonstrate functional and analytical consistency rather than prove real-world business impact.

## 2. Process Validation Objectives

The primary objective of process validation is to confirm that the proposed future-state renewal management process is logically structured, aligned with documented business requirements, and supported by the intended CRM and analytical capabilities.

The following objectives will guide the validation activities:

1. **Process Flow Validation:** Verify that the proposed process follows the documented sequence from renewal identification through customer engagement, outcome recording, and management reporting.

2. **Business Rule Validation:** Confirm that the documented decision points, renewal risk categories, follow-up rules, and escalation conditions are consistently applied.

3. **Customer Information Validation:** Verify that customer, subscription, product usage, support, and interaction records are correctly associated and available for renewal assessment.

4. **Risk Assessment Validation:** Check that customer health indicators and renewal risk classifications are calculated and interpreted according to documented rules.

5. **Follow-up Management Validation:** Confirm that follow-up ownership, due dates, priorities, statuses, and escalation activities function as intended.

6. **Departmental Coordination Validation:** Verify that customer concerns requiring Support, Product, or Sales involvement can be assigned and tracked.

7. **Renewal Outcome Validation:** Confirm that renewed, not renewed, and pending outcomes are recorded consistently and remain distinguishable.

8. **Reporting Validation:** Verify that Power BI measures, dashboard visuals, filters, and reported indicators accurately represent the underlying data.

### 2.1 Expected Validation Result

The proposed process should demonstrate logical process continuity, consistent application of business rules, reliable information relationships, traceable follow-up activities, and accurate analytical reporting.

Any identified issues should be documented, prioritised, corrected where appropriate, and retested before the corresponding functionality is considered validated.

## 3. Process Validation Scenarios

The following scenarios are proposed to validate the logical behaviour of the future-state renewal management process.

| Scenario ID | Business Scenario | Expected Process Behaviour |

| VAL-001 | An active customer has an upcoming subscription renewal. | The renewal should be identified and included in the renewal monitoring process. |
| VAL-002 | A customer demonstrates declining product usage and reduced engagement. | The customer should be assessed using the documented health indicators and assigned an appropriate risk category. |
| VAL-003 | A customer has multiple unresolved high-priority support tickets. | The support concerns should be visible during renewal assessment and considered when determining risk. |
| VAL-004 | A high-risk customer has a renewal approaching soon. | The account should receive appropriate priority for Customer Success follow-up. |
| VAL-005 | A follow-up activity reaches its due date without completion. | The overdue status should be identified and the configured escalation process should be evaluated. |
| VAL-006 | A customer concern requires Product or Support involvement. | The relevant department should receive an assigned action that can be tracked through completion. |
| VAL-007 | A customer confirms that they intend to renew. | The confirmed renewal decision should be recorded accurately. |
| VAL-008 | A customer confirms that they do not intend to renew. | The non-renewal decision should be recorded separately from a successful renewal. |
| VAL-009 | A customer has not provided a final renewal decision. | The account should remain pending and continue through the appropriate follow-up process. |
| VAL-010 | Management reviews renewal performance and ARR exposure. | The dashboard should display consistent renewal, risk, and revenue indicators based on the underlying records. |

### 3.1 Scenario Coverage

These scenarios cover the major activities and decision points in the proposed future-state process, including renewal monitoring, customer health assessment, risk prioritisation, follow-up management, departmental coordination, renewal outcome recording, and management reporting.

The scenarios will serve as a reference for subsequent Salesforce CRM testing, analytical validation, and Power BI dashboard verification.

The expected behaviours are proposed validation criteria and should not be interpreted as evidence that every scenario has already passed testing.

## 4. Business Rule Validation

Business rule validation will ensure that the proposed renewal management process applies consistent conditions when identifying upcoming renewals, assessing customer health, classifying renewal risk, managing follow-ups, and recording customer decisions.

The following business rules require validation:

| Rule ID | Validation Area | Validation Requirement | Expected Result |

| BRV-001 | Renewal Identification | Verify that subscriptions approaching their renewal dates are identified correctly. | Eligible upcoming renewals appear in the renewal monitoring process. |
| BRV-002 | Customer Information | Verify that customer and subscription records are correctly associated. | Customer information is linked to the appropriate subscription records. |
| BRV-003 | Product Adoption | Verify that product usage indicators are calculated from available usage records. | Usage indicators reflect the underlying data accurately. |
| BRV-004 | Support Assessment | Verify that unresolved and recurring support issues are included in customer assessment. | Relevant support concerns are visible for renewal review. |
| BRV-005 | Health Assessment | Verify that documented customer health indicators are applied consistently. | Health assessments follow the defined calculation rules. |
| BRV-006 | Risk Classification | Verify that risk categories follow the approved scoring thresholds. | Customers are assigned the correct risk category according to documented rules. |
| BRV-007 | Account Prioritisation | Verify that renewal timelines, risk indicators, and ARR are considered during prioritisation. | Accounts requiring attention receive appropriate priority. |
| BRV-008 | Follow-up Ownership | Verify that each follow-up activity has an assigned owner. | Follow-up responsibilities are identifiable and traceable. |
| BRV-009 | Follow-up Due Dates | Verify that follow-up due dates are recorded and monitored correctly. | Due and overdue activities can be identified accurately. |
| BRV-010 | Escalation | Verify that configured escalation conditions are applied when required. | Eligible overdue activities are flagged or escalated according to the defined rules. |
| BRV-011 | Renewal Outcomes | Verify that renewed, not renewed, and pending outcomes remain distinguishable. | Each customer decision is recorded under the correct outcome category. |
| BRV-012 | ARR Exposure | Verify that ARR associated with at-risk subscriptions is calculated correctly. | Reported ARR at risk matches the underlying eligible subscription records. |
| BRV-013 | Management Reporting | Verify that dashboard measures reflect the validated underlying records. | Reported KPIs and visual summaries are consistent with source data. |

### 4.1 Validation Considerations

Numerical thresholds, scoring weights, and detailed calculation rules for customer health and renewal risk will be finalised during the data analysis stage.

Business rule validation must use the approved definitions and calculation logic established during that stage. Any changes to the rules should be documented to maintain consistency between the business requirements, analytical calculations, CRM configuration, and Power BI reports.

## 5. Validation Methods and Techniques

The proposed future-state process will be validated using a combination of process review, data validation, functional testing, analytical verification, and dashboard testing.

The following methods will be used:

| Validation Method | Description | Project Application |

| Process Flow Review | Review the documented process sequence, activities, decision points, and exception paths. | Verify the To-Be Process Description and Flowchart for logical consistency. |
| Requirements Traceability Review | Compare proposed process capabilities with documented business requirements and business rules. | Verify alignment between the To-Be process, BRD, FRS, and gap analysis. |
| Data Validation | Check record completeness, data types, duplicate records, missing values, and relationships. | Validate customer, subscription, usage, support, interaction, renewal, and retention action datasets using SQL and Python. |
| Functional Testing | Execute defined scenarios to verify that CRM records and configured workflows behave as expected. | Test Salesforce renewal tracking, follow-up management, ownership, notifications, and escalation workflows. |
| Business Rule Testing | Verify calculations, conditions, classifications, and decision rules against approved definitions. | Validate customer health indicators, renewal risk categories, prioritisation rules, and ARR calculations. |
| Analytical Verification | Independently check analytical calculations and compare results against source data. | Validate Python and SQL outputs used in customer health and renewal risk analysis. |
| Dashboard Testing | Check KPI calculations, visual accuracy, filters, relationships, and report consistency. | Validate the five proposed Power BI dashboard pages against the underlying data. |
| User Acceptance Testing (UAT) | Evaluate whether the implemented solution supports the intended business scenarios and user requirements. | Conduct scenario-based testing from the perspectives of Customer Success, Support, Sales, and Management. |

### 5.1 Validation Evidence

Validation evidence should be maintained to demonstrate the results of testing activities.

Relevant evidence may include:

- Process review observations and identified corrections.
- SQL validation queries and execution results.
- Python analysis outputs and validation summaries.
- Salesforce test records, workflow execution results, and screenshots.
- Power BI dashboard screenshots and calculation checks.
- UAT test cases, expected results, actual results, and issue records.

### 5.2 Validation Status Classification

The following status classifications will be used to document validation progress:

- **Not Started:** Validation activity has not yet been performed.
- **In Progress:** Validation activity is currently being performed.
- **Passed:** The actual result meets the documented expected result.
- **Failed:** The actual result does not meet the documented expected result.
- **Blocked:** Validation cannot proceed because of an unresolved dependency or issue.
- **Retest Required:** A previously failed scenario has been corrected and requires another validation attempt.

These classifications will support consistent tracking of validation activities throughout the project.

## 6. Improvement Recommendations

The following recommendations are proposed to strengthen the future-state customer subscription renewal management process and support consistent execution.

| Recommendation ID | Recommendation | Business Justification | Priority |

| REC-001 | Maintain a consolidated customer and subscription information view. | Reduces fragmented information handling and supports informed renewal assessments. | High |
| REC-002 | Establish consistent customer health indicators and documented risk classification rules. | Improves transparency and consistency in renewal risk assessment. | High |
| REC-003 | Introduce systematic monitoring of upcoming renewal dates. | Helps Customer Success teams identify accounts requiring timely engagement. | High |
| REC-004 | Maintain structured follow-up records with assigned owners and due dates. | Strengthens accountability and reduces the possibility of missed follow-up activities. | High |
| REC-005 | Configure appropriate overdue follow-up alerts and escalation workflows. | Improves visibility into delayed activities and supports timely intervention. | High |
| REC-006 | Establish shared visibility into customer concerns requiring departmental action. | Strengthens coordination between Customer Success, Support, Product, and Sales. | Medium |
| REC-007 | Link retention actions to identified customer concerns and risk indicators. | Encourages relevant, evidence-based customer intervention rather than generic retention activities. | Medium |
| REC-008 | Standardise renewal outcome recording. | Improves the consistency and reliability of historical renewal analysis. | High |
| REC-009 | Develop management dashboards with clearly defined KPIs and measures. | Provides better visibility into renewal performance, customer health, and ARR exposure. | High |
| REC-010 | Conduct periodic reviews of risk scoring rules and analytical assumptions. | Helps maintain the relevance and reliability of customer health and risk assessments. | Medium |

### 6.1 Implementation Recommendations

The recommendations should be implemented through a phased approach:

1. **Data Foundation:** Establish consistent customer, subscription, usage, support, interaction, and renewal records.
2. **Process Standardisation:** Define renewal monitoring, customer health assessment, risk classification, and follow-up procedures.
3. **CRM Configuration:** Configure Salesforce records, ownership, workflow automation, notifications, and escalation rules.
4. **Analytical Development:** Develop and validate customer health indicators, renewal risk calculations, and ARR exposure measures using Python and SQL.
5. **Business Intelligence:** Develop Power BI dashboards for renewal monitoring, risk analysis, retention performance, and management reporting.
6. **Testing and Review:** Conduct functional testing, analytical verification, and UAT before considering the proposed capabilities validated.

### 6.2 Continuous Improvement

The future-state process should be reviewed periodically using documented business rules, validation findings, analytical results, and stakeholder feedback.

Changes to customer health indicators, risk thresholds, follow-up procedures, or reporting measures should be documented and tested before being incorporated into the proposed process.

The recommendations represent a proposed improvement roadmap and are not claims that the process has already delivered measurable business benefits.

## 7. Risks and Mitigation Measures

The proposed future-state process depends on reliable information, consistent business rules, effective CRM configuration, and accurate analytical reporting. The following risks should be considered during implementation and validation.

| Risk ID | Potential Risk | Possible Impact | Proposed Mitigation |

| RSK-001 | Incomplete or inaccurate customer information | Customer health assessments and renewal decisions may be based on unreliable information. | Apply data validation rules and perform regular completeness and accuracy checks. |
| RSK-002 | Incorrect customer and subscription relationships | Renewal information and ARR calculations may be associated with the wrong customer. | Establish unique identifiers and validate record relationships. |
| RSK-003 | Inconsistent product usage data | Customer adoption indicators may not accurately represent engagement. | Define consistent usage metrics and validate calculations against source records. |
| RSK-004 | Incorrect risk scoring rules or thresholds | Customers may be assigned inappropriate renewal risk categories. | Document scoring logic, test classification boundaries, and review assumptions. |
| RSK-005 | Missed or incorrectly configured follow-up alerts | Important customer activities may remain unattended. | Test due-date conditions, escalation rules, and notification workflows. |
| RSK-006 | Unclear departmental ownership | Customer concerns may experience delays because responsibilities are not clearly assigned. | Define departmental responsibilities and maintain traceable action ownership. |
| RSK-007 | Inconsistent renewal outcome recording | Renewal and churn reporting may become inaccurate. | Establish standard outcome categories and validate outcome records. |
| RSK-008 | Incorrect Power BI calculations or relationships | Management may receive misleading performance indicators. | Validate DAX measures, data relationships, filters, and dashboard outputs against source data. |
| RSK-009 | Overreliance on analytical risk indicators | Users may treat calculated risk categories as guaranteed predictions of customer behaviour. | Communicate limitations clearly and retain human review in renewal decisions. |
| RSK-010 | Insufficient testing before implementation | Functional or analytical issues may remain undetected. | Execute documented validation scenarios and resolve critical issues before acceptance. |

### 7.1 Risk Management Approach

The identified risks should be monitored throughout data preparation, CRM configuration, analytical development, dashboard implementation, and testing.

Each risk should have an appropriate mitigation measure, and any issue discovered during validation should be recorded with its impact, assigned owner, corrective action, and retest status where applicable.

Risk management should remain an ongoing activity rather than a one-time review.

## 8. Validation Deliverables and Success Criteria

The validation activities will produce documented evidence demonstrating whether the proposed future-state process and its supporting project components meet the defined expectations.

### 8.1 Expected Validation Deliverables

| Deliverable ID | Validation Deliverable | Description |

| VD-001 | Process Review Record | Documents the review of the To-Be process sequence, decisions, responsibilities, and exception paths. |
| VD-002 | Data Validation Results | Records data quality checks, record relationships, completeness, and consistency. |
| VD-003 | Business Rule Validation Results | Documents the verification of customer health indicators, risk classifications, follow-up conditions, and ARR calculations. |
| VD-004 | Salesforce Functional Test Results | Records the results of CRM record, workflow, notification, and escalation testing. |
| VD-005 | Analytical Validation Summary | Documents the verification of Python and SQL calculations and analytical outputs. |
| VD-006 | Power BI Dashboard Validation Results | Records KPI, measure, filter, visual, and reporting accuracy checks. |
| VD-007 | User Acceptance Testing Record | Documents business scenario testing, expected results, actual results, and identified issues. |
| VD-008 | Issue and Retest Log | Tracks identified defects, corrective actions, ownership, and retesting outcomes. |

### 8.2 Success Criteria

The proposed process and supporting components will be considered successfully validated when the following conditions are met:

1. The documented To-Be process sequence is logically consistent and covers the intended renewal management activities.
2. Identified business rules are applied consistently according to their approved definitions.
3. Customer and subscription records maintain valid and accurate relationships.
4. Customer health and renewal risk calculations produce results consistent with the documented analytical rules.
5. Salesforce follow-up ownership, due dates, notifications, and escalation workflows behave as expected in the tested scenarios.
6. Renewal outcomes distinguish between renewed, not renewed, and pending decisions.
7. ARR exposure calculations are consistent with the underlying eligible subscription records.
8. Power BI KPIs, dashboard visuals, and filters produce results consistent with validated source data.
9. Critical and high-impact validation issues are resolved or formally documented with appropriate limitations before acceptance.
10. Relevant validation evidence is maintained for review and future reference.

### 8.3 Acceptance Considerations

Successful validation of the portfolio implementation will demonstrate functional and analytical consistency within the defined project scope.

It will not establish that the proposed solution has achieved actual customer retention improvements, prevented revenue loss, or produced measurable financial benefits in a live organisation.

Such business outcomes would require real operational data, stakeholder evaluation, and post-implementation performance measurement.

## 9. Conclusion

This document establishes a proposed validation approach and a set of improvement recommendations for the future-state customer subscription renewal management process at VertexCloud Solutions.

The validation objectives, business scenarios, business rule checks, testing methods, and success criteria provide a structured approach for evaluating the proposed process and its supporting technology components.

The improvement recommendations focus on strengthening customer information management, renewal monitoring, customer health assessment, risk-based prioritisation, follow-up accountability, departmental coordination, and management reporting.

The identified risks and mitigation measures highlight the importance of data quality, reliable business rules, appropriate CRM configuration, accurate analytical calculations, and systematic testing.

The validation deliverables and acceptance criteria will provide a basis for documenting implementation progress and evaluating whether the proposed capabilities behave as intended.

This document will guide the subsequent data design, analytical development, Salesforce CRM configuration, Power BI implementation, and testing activities.

The proposed process remains a portfolio-level future-state design. Its effectiveness in improving actual customer retention, renewal performance, or revenue outcomes would require evaluation in a live business environment.