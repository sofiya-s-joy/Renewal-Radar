# Non-Functional Requirements — Renewal Radar

## 1. Document Purpose

This document defines the non-functional requirements for Renewal Radar, a B2B SaaS Customer Success and Renewal Intelligence System.

These requirements describe the expected quality, usability, consistency, reliability and maintainability of the analytical solution.

The requirements apply to the project prototype and its supporting analytical components.

## 2. Performance Requirements

### NFR-001 — Report Loading Performance

**Description:** Dashboard reports should load and display analytical results within a reasonable time when using the prepared project datasets.

**Priority:** Should Have

**Acceptance Criteria:**
- Standard report pages should load without unnecessary delays.
- Complex visuals should use appropriately designed measures and data models.
- Performance issues should be documented during testing.

### NFR-002 — Analytical Processing Efficiency

**Description:** SQL and Python analysis should process the prepared datasets efficiently without unnecessary duplication or repeated calculations.

**Priority:** Should Have

**Acceptance Criteria:**
- Analytical queries should use appropriate filtering and aggregation.
- Python analysis should use structured and reusable operations where practical.
- Processing results should remain consistent with validated source data.

## 3. Data Accuracy and Consistency

### NFR-003 — Calculation Accuracy

**Description:** Business metrics must follow documented calculation rules and produce consistent results across SQL, Python and Power BI.

**Priority:** Must Have

**Acceptance Criteria:**
- Important calculations must have documented formulas.
- Key metrics must be independently validated.
- Differences between analytical tools must be investigated.
- Duplicate counting must be prevented.

### NFR-004 — Data Consistency

**Description:** Customer, subscription, usage, support, interaction, renewal and retention records must maintain consistent identifiers and categories.

**Priority:** Must Have

**Acceptance Criteria:**
- Shared identifiers must follow consistent formats.
- Standardised categories must be applied.
- Dataset relationships must be validated.
- Data transformations must be documented.

## 4. Usability and Accessibility

### NFR-005 — Dashboard Usability

**Description:** Dashboard reports must present information in a clear and understandable manner for business stakeholders.

**Priority:** Must Have

**Acceptance Criteria:**
- Report titles and visual labels must be meaningful.
- KPI cards must have clearly defined measures.
- Charts must use appropriate visual types.
- Important information must not depend on colour alone.
- Unnecessary visual complexity must be avoided.

### NFR-006 — Business Interpretability

**Description:** Analytical outputs must be understandable to users with general business knowledge and must not require advanced technical knowledge to interpret.

**Priority:** Must Have

**Acceptance Criteria:**
- Business terminology must be used consistently.
- Metric definitions must be available.
- Health and risk classifications must have documented explanations.
- Revenue estimates must be clearly distinguished from confirmed financial results.

## 5. Reliability and Reproducibility

### NFR-007 — Reproducible Analysis

**Description:** Analytical results must be reproducible using the same source data, transformations and calculation rules.

**Priority:** Must Have

**Acceptance Criteria:**
- Source datasets must be preserved.
- SQL queries and Python analysis must be documented.
- Calculation assumptions must be recorded.
- Repeated execution using unchanged inputs should produce consistent results.

### NFR-008 — Error Identification

**Description:** The solution must support identification of errors and inconsistencies in analytical processing.

**Priority:** Should Have

**Acceptance Criteria:**
- Invalid records must be identifiable.
- Failed calculations or data transformations must be investigated.
- Unexpected metric differences must be documented.
- Corrections must be traceable.

## 6. Maintainability and Documentation

### NFR-009 — Modular Organisation

**Description:** Project components must be organised into clearly identifiable folders, datasets, scripts and documentation files.

**Priority:** Must Have

**Acceptance Criteria:**
- Project files must follow a consistent folder structure.
- SQL queries must be organised logically.
- Python notebooks must have meaningful names.
- CRM and dashboard documentation must be maintained separately where appropriate.

### NFR-010 — Documentation Completeness

**Description:** Important business rules, data definitions, calculations, assumptions and implementation decisions must be documented.

**Priority:** Must Have

**Acceptance Criteria:**
- Business requirements must have unique identifiers.
- Functional requirements must be traceable to business requirements.
- Data definitions must be documented.
- Analytical formulas and assumptions must be explained.
- Known limitations must be disclosed.

## 7. Security and Privacy

### NFR-011 — Appropriate Data Handling

**Description:** The solution must use fictional or appropriately anonymised project data and avoid exposing genuine customer information.

**Priority:** Must Have

**Acceptance Criteria:**
- Synthetic project data must be clearly identified.
- No real customer credentials or confidential records may be included.
- Sensitive connection information must not be committed to public repositories.
- Database credentials must not be embedded in shared scripts or documentation.

### NFR-012 — Access and Permission Awareness

**Description:** Project documentation must identify that access to customer and commercial information should be restricted according to business responsibilities in a real implementation.

**Priority:** Should Have

**Acceptance Criteria:**
- Relevant access considerations must be documented.
- Sensitive customer and commercial fields must be recognised.
- The prototype must not be represented as a production-secured enterprise system.

## 8. Scalability and Portability

### NFR-013 — Dataset Scalability

**Description:** The data model and analytical approach should be structured so that larger datasets can be accommodated with reasonable modifications.

**Priority:** Should Have

**Acceptance Criteria:**
- Customer and subscription relationships must be designed correctly.
- Data structures must avoid unnecessary duplication.
- Queries and measures should support additional customer records.
- Known performance limitations must be documented.

### NFR-014 — Tool Compatibility

**Description:** Project components must be maintained in formats compatible with the selected tools and documented workflows.

**Priority:** Should Have

**Acceptance Criteria:**
- SQL scripts must be compatible with the selected MySQL environment.
- Python analysis must use documented libraries and versions where relevant.
- Dashboard files must be compatible with the selected Power BI environment.
- Supporting documentation must use accessible file formats.

## 9. Transparency and Analytical Limitations

### NFR-015 — Transparent Risk Assessment

**Description:** Customer health scores and renewal risk classifications must be explainable using documented indicators and calculation rules.

**Priority:** Must Have

**Acceptance Criteria:**
- Scoring dimensions and weights must be documented.
- Risk category thresholds must be documented.
- Users must be able to examine supporting indicators.
- Missing data limitations must be disclosed.
- Scores must not be presented as guaranteed churn predictions.

### NFR-016 — Synthetic Data Disclosure

**Description:** Reports and project deliverables must clearly disclose the synthetic nature of the project datasets and the limitations of the resulting findings.

**Priority:** Must Have

**Acceptance Criteria:**
- Synthetic data must be labelled in relevant deliverables.
- Calculated findings must be distinguished from real operational outcomes.
- Proposed improvements must not be described as achieved business results.
- Analytical associations must not be presented as proof of causation.

## 10. Non-Functional Requirements Summary

The solution must prioritise accuracy, transparency, usability, reproducibility, maintainability and responsible handling of customer and commercial information.

Performance and scalability expectations apply to the project prototype and must not be interpreted as verified production-level service guarantees.