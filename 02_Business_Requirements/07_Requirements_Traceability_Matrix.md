# Requirements Traceability Matrix — Renewal Radar

## 1. Document Purpose

The Requirements Traceability Matrix (RTM) establishes relationships between business requirements, functional requirements, user stories and non-functional requirements.

It provides a structured method for tracking requirements throughout analysis, design, implementation and testing.

## 2. Traceability Structure

The project uses the following requirement identifiers:

- BR: Business Requirement
- FR: Functional Requirement
- NFR: Non-Functional Requirement
- US: User Story

## 3. Business-to-Functional Requirements Traceability

| Business Requirement | Related Functional Requirements |
|---|---|
| BR-001 — Customer Information | FR-001, FR-006, FR-041, FR-044, FR-050 |
| BR-002 — Subscription Information | FR-002, FR-004, FR-006, FR-045 |
| BR-003 — Customer-Level Subscription Analysis | FR-003 |
| BR-004 — Product Usage Consolidation | FR-007, FR-010, FR-011, FR-046 |
| BR-005 — Product Engagement Trends | FR-008, FR-010 |
| BR-006 — Feature Adoption | FR-009, FR-011, FR-046 |
| BR-007 — Support Ticket Analysis | FR-012, FR-013, FR-014, FR-015, FR-047 |
| BR-008 — Repeated Support Issues | FR-013, FR-014, FR-016, FR-047 |
| BR-009 — Support Experience Analysis | FR-017, FR-047 |
| BR-010 — Customer Health Assessment | FR-018, FR-019, FR-020, FR-024, FR-037 |
| BR-011 — Renewal Risk Classification | FR-019, FR-021, FR-023, FR-024, FR-037, FR-038 |
| BR-012 — Upcoming Renewal Identification | FR-005 |
| BR-013 — Renewal Risk Factors | FR-017, FR-021, FR-022, FR-023, FR-041, FR-048 |
| BR-014 — Annual Recurring Revenue | FR-025, FR-026, FR-045 |
| BR-015 — Upcoming Renewal Value | FR-005, FR-027, FR-039, FR-048 |
| BR-016 — Revenue at Risk | FR-028, FR-029, FR-038 |
| BR-017 — Commercial Analysis | FR-030, FR-048 |
| BR-018 — Retention Recommendations | FR-031 |
| BR-019 — Intervention Prioritisation and Ownership | FR-032, FR-033, FR-040, FR-049 |
| BR-020 — Retention Action Tracking | FR-034, FR-035, FR-040, FR-049 |
| BR-021 — Management Reporting | FR-036, FR-038, FR-039, FR-040, FR-041, FR-043 |
| BR-022 — Data Quality and Reporting Consistency | FR-042, FR-043, FR-051 |
| BR-023 — Analytical Dashboard Reporting | FR-024, FR-036, FR-037, FR-038, FR-039, FR-040, FR-041 |

## 4. Business-to-User Story Traceability

| Business Requirement | Related User Stories |
|---|---|
| BR-001 | US-001, US-022, US-024 |
| BR-002 | US-002, US-003 |
| BR-003 | US-002 |
| BR-004 | US-004, US-022 |
| BR-005 | US-004 |
| BR-006 | US-005 |
| BR-007 | US-006, US-007 |
| BR-008 | US-006 |
| BR-009 | US-007 |
| BR-010 | US-008, US-009, US-010, US-020, US-022 |
| BR-011 | US-008, US-010, US-011, US-020, US-022 |
| BR-012 | US-003 |
| BR-013 | US-007, US-010, US-011, US-022 |
| BR-014 | US-012 |
| BR-015 | US-003, US-013, US-021 |
| BR-016 | US-014 |
| BR-017 | US-015 |
| BR-018 | US-016 |
| BR-019 | US-017, US-018, US-023 |
| BR-020 | US-018, US-019, US-023 |
| BR-021 | US-020, US-021, US-023 |
| BR-022 | US-021, US-024, US-025 |
| BR-023 | US-020, US-021, US-022, US-023 |

## 5. Non-Functional Requirements Traceability

| Non-Functional Requirement | Relevant Project Components |
|---|---|
| NFR-001 — Report Loading Performance | Power BI dashboards |
| NFR-002 — Analytical Processing Efficiency | SQL and Python analysis |
| NFR-003 — Calculation Accuracy | SQL, Python and Power BI |
| NFR-004 — Data Consistency | All project datasets |
| NFR-005 — Dashboard Usability | All dashboard pages |
| NFR-006 — Business Interpretability | Reports and analytical outputs |
| NFR-007 — Reproducible Analysis | SQL scripts and Python notebooks |
| NFR-008 — Error Identification | Data validation and testing |
| NFR-009 — Modular Organisation | Project folders and technical assets |
| NFR-010 — Documentation Completeness | All project documentation |
| NFR-011 — Appropriate Data Handling | Datasets, credentials and GitHub repository |
| NFR-012 — Access and Permission Awareness | Salesforce and solution design |
| NFR-013 — Dataset Scalability | Data model and analytical queries |
| NFR-014 — Tool Compatibility | MySQL, Python and Power BI |
| NFR-015 — Transparent Risk Assessment | Health scoring and renewal risk analysis |
| NFR-016 — Synthetic Data Disclosure | Reports and final deliverables |

## 6. Traceability Validation Status

The following activities must be verified as the project progresses:

| Validation Activity | Current Status |
|---|---|
| Business requirements documented | Documented |
| Functional requirements documented | Documented |
| User stories documented | Documented |
| Non-functional requirements documented | Documented |
| Business-to-functional mapping | Initial mapping prepared |
| Business-to-user story mapping | Initial mapping prepared |
| Non-functional traceability | Initial mapping prepared |
| Requirement implementation verification | Pending |
| Acceptance criteria testing | Pending |
| UAT sign-off | Pending |

## 7. Traceability Maintenance Rules

1. Every requirement must have a unique identifier.
2. Changes to business requirements must be reflected in linked functional requirements.
3. New functional requirements must be linked to an appropriate business need.
4. User stories must reflect the relevant stakeholder requirements.
5. Acceptance criteria must be validated during testing.
6. Requirement changes must be documented.
7. Requirements that are not implemented must have their status and reasons recorded.
8. Traceability must be reviewed before final project sign-off.

## 8. Important Limitations

This matrix represents the initial requirements traceability design.

The presence of a relationship between requirements does not mean that the functionality has already been implemented or tested.

All mappings must be reviewed during requirements validation. Any gaps, incorrect links or changes identified during implementation must be corrected.

The project uses fictional business scenarios and synthetic datasets. Requirements and proposed system capabilities must not be presented as verified operational outcomes.