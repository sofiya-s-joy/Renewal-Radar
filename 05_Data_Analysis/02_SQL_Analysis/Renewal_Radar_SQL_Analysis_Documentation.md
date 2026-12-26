# Renewal Radar — SQL Data Analysis Documentation

## 1. Project Overview

**Project Name:** Renewal Radar — B2B SaaS Customer Success & Renewal Intelligence System

**Company:** VertexCloud Solutions (Fictional B2B SaaS Company)

**Analysis Tool:** MySQL Workbench 8.0 CE

**Database:** `Renewal_Radar`

**Analysis Type:** Exploratory Data Analysis, Business Analysis, Revenue Analysis, Customer Success Analysis, Renewal Analysis, Retention Analysis, and Data Quality Validation.

### Project Objective

The objective of this SQL analysis is to examine customer information, subscription performance, revenue distribution, product usage, support operations, customer interactions, renewal outcomes, and retention activities.

The analysis aims to identify business patterns, understand customer behaviour, examine subscription and renewal trends, identify potential customer-success concerns, and evaluate the quality and consistency of the underlying data.

The findings will support the development of a Business Analyst portfolio project demonstrating practical SQL querying, data analysis, business interpretation, and data validation skills.

---

## 2. Database Overview

The Renewal Radar database contains seven interconnected tables and 11,600 records.

| Table Name | Total Records | Purpose |
|---|---:|---|
| Customers | 500 | Customer profiles, demographics, business information, and customer status |
| Subscriptions | 600 | Subscription plans, billing information, subscription status, and ARR |
| Product_Usage | 7,200 | Monthly product usage and feature adoption information |
| Support_Tickets | 1,000 | Customer support requests, ticket status, priority, and resolution information |
| Customer_Interactions | 1,500 | Customer communication history, interaction outcomes, and follow-up information |
| Renewal_Records | 400 | Renewal dates, renewal decisions, renewal outcomes, and renewal ARR |
| Retention_Actions | 400 | Customer concerns, recommended retention activities, action priorities, and completion information |
| **Total** | **11,600** | **Seven relational tables** |

### Database Relationships

The analysis uses the relationships between the seven tables to connect customer information with subscriptions, product usage, support tickets, interactions, renewal records, and retention actions.

Important relationships include:

- Customers and Subscriptions through `Customer_ID`.
- Subscriptions and Product_Usage through `Subscription_ID`.
- Customers and Support_Tickets through `Customer_ID`.
- Customers and Customer_Interactions through `Customer_ID`.
- Customers and Renewal_Records through `Customer_ID`.
- Subscriptions and Renewal_Records through `Subscription_ID`.
- Customers and Retention_Actions through `Customer_ID`.
- Subscriptions and Retention_Actions through `Subscription_ID`, where available.

Retention actions can be associated with a customer without being associated with a specific subscription. Therefore, customer-level and subscription-level actions are treated separately where appropriate.

---

## 3. SQL Analysis Structure

The SQL analysis was divided into eight independent scripts to organize the business questions and make the analysis easier to review and maintain.

| No. | SQL Script | Queries |
|---|---|---:|
| 01 | Customer Analysis | 13 |
| 02 | Subscription Analysis | 18 |
| 03 | Revenue Analysis | 10 |
| 04 | Product Usage Analysis | 20 |
| 05 | Support Ticket Analysis | 23 |
| 06 | Customer Interaction Analysis | 22 |
| 07 | Renewal Analysis | 19 |
| 08 | Retention Analysis | 36 |
| **Total** | **8 SQL scripts** | **161** |

All eight scripts were executed and reviewed in MySQL Workbench.

---

# 4. Detailed SQL Analysis

## 4.1 Customer Analysis

**Script:** `01_Customer_Analysis.sql`

**Number of Queries:** 13

**Business Objective:**

To understand the customer base, examine customer characteristics, and identify patterns across customer types, customer statuses, business sizes, industries, and geographical regions.

### Analysis Areas

The customer analysis examined:

1. Overall customer distribution.
2. Active and inactive customer distribution.
3. Customer type distribution.
4. Customer status and customer type comparisons.
5. Customer segmentation.
6. Customer distribution across business sizes.
7. Customer distribution across industries.
8. Geographical customer distribution.
9. Customer status comparisons across business segments.
10. Customer characteristics and segmentation patterns.
11. Business-size-related customer activity.
12. Active customer distribution across business sizes.
13. Regional customer status distribution.

### Key Findings

- Total customers: 500.
- Active customers: 236.
- Inactive customers: 264.
- Medium business-size customers had the highest observed active rate at 49.58%.
- Enterprise business-size customers had the lowest observed active rate at 45.04%.
- North India recorded the highest regional active rate at 57.53%.
- International customers recorded the lowest regional active rate at 34.12%.
- West India recorded an active rate of 36.90%.

### Business Interpretation

Customer segmentation helps identify differences in customer composition and activity across business sizes and geographical regions.

The regional and business-size comparisons provide useful starting points for investigating customer engagement and customer-success strategies.

However, customer status alone does not explain why a customer becomes inactive. Further investigation using product usage, support tickets, customer interactions, and renewal records is required.

---

## 4.2 Subscription Analysis

**Script:** `02_Subscription_Analysis.sql`

**Number of Queries:** 18

**Business Objective:**

To examine the subscription portfolio, understand subscription status, analyse subscription-plan distribution, and identify patterns across billing frequencies and customer segments.

### Analysis Areas

The subscription analysis examined:

1. Overall subscription distribution.
2. Subscription status distribution.
3. Subscription-plan distribution.
4. Billing-frequency distribution.
5. Subscription status across subscription plans.
6. Subscription status across billing frequencies.
7. Subscription distribution across customer segments.
8. Subscription distribution across industries.
9. Subscription distribution across geographical regions.
10. Subscription-plan comparisons.
11. Billing-frequency comparisons.
12. Active subscription distribution.
13. Cancelled subscription distribution.
14. Expired subscription distribution.
15. Subscription-related customer comparisons.
16. Subscription characteristics across customer segments.
17. Subscription portfolio comparisons.
18. Overall subscription status and distribution patterns.

### Key Findings

Total subscriptions: 600.

| Subscription Status | Count | Percentage |
|---|---:|---:|
| Expired | 342 | 57.00% |
| Active | 221 | 36.83% |
| Cancelled | 37 | 6.17% |
| **Total** | **600** | **100.00%** |

Subscription-plan distribution:

| Subscription Plan | Count | Percentage |
|---|---:|---:|
| Enterprise | 221 | 36.83% |
| Basic | 204 | 34.00% |
| Professional | 175 | 29.17% |
| **Total** | **600** | **100.00%** |

### Business Interpretation

Expired subscriptions form the largest portion of the subscription portfolio, while active subscriptions represent approximately 36.83%.

This makes it important to examine subscription renewal outcomes and customer engagement patterns rather than relying only on the current subscription status.

The subscription analysis provides the foundation for revenue analysis, renewal analysis, and customer retention investigation.

---

## 4.3 Revenue Analysis

**Script:** `03_Revenue_Analysis.sql`

**Number of Queries:** 10

**Business Objective:**

To evaluate subscription-related revenue metrics and understand how annual recurring revenue is distributed across subscription plans and other business segments.

### Analysis Areas

The revenue analysis examined:

1. Total subscription ARR.
2. Active subscription ARR.
3. Average subscription ARR.
4. Highest subscription ARR.
5. Lowest subscription ARR.
6. Revenue distribution across subscription plans.
7. Revenue comparisons across subscription categories.
8. Revenue contribution across customer segments.
9. Subscription revenue distribution.
10. Overall revenue metrics and comparisons.

### Business Interpretation

Annual Recurring Revenue (ARR) is an important SaaS business metric used to understand the annualized value of recurring subscriptions.

The analysis provides a financial perspective on the subscription portfolio and helps distinguish subscription volume from subscription value.

The revenue analysis should be interpreted alongside subscription status and renewal outcomes. Subscription ARR, renewal ARR, and recognized revenue are not interchangeable financial measures.

---

## 4.4 Product Usage Analysis

**Script:** `04_Product_Usage_Analysis.sql`

**Number of Queries:** 20

**Business Objective:**

To examine product engagement, identify usage patterns, investigate feature adoption, and understand how product activity can support customer-success and renewal analysis.

### Analysis Areas

The product usage analysis examined:

1. Total product usage records.
2. Usage distribution across subscriptions.
3. Usage trends.
4. Monthly product usage patterns.
5. Usage across subscription plans.
6. Usage across customer segments.
7. Usage across industries.
8. Usage across geographical regions.
9. Usage comparisons across subscription categories.
10. Product engagement patterns.
11. Zero-usage records.
12. Subscription-level engagement categories.
13. Customers with intermittent usage.
14. Customers with consistently zero usage.
15. Customers with usage across all recorded months.
16. Feature adoption indicators.
17. Feature adoption distribution.
18. Usage trend comparisons.
19. Last activity date analysis.
20. Product usage data completeness.

### Key Findings

- Total product usage records: 7,200.
- Total subscriptions represented: 600.
- Each subscription has 12 monthly usage records.
- Zero-usage records: 4,070.
- Subscriptions with intermittent zero usage: 285 (47.50%).
- Subscriptions with zero usage across all 12 recorded months: 191 (31.83%).
- Subscriptions with usage in every recorded month: 124 (20.67%).

Subscription-level usage trend labels:

| Usage Trend | Subscriptions |
|---|---:|
| Declining | 227 |
| Stable | 188 |
| Increasing | 185 |
| **Total** | **600** |

### Feature Adoption Findings

There were 3,130 populated Feature_Adoption_Indicators records and 4,070 blank records.

Feature adoption percentages should be interpreted independently because multiple features may be adopted by the same subscription.

### Important Data Limitation

The `Usage_Trend` field is a predefined trend label and does not necessarily correspond to the actual month-by-month usage measurements.

The analysis also identified that zero-usage records align with NULL `Last_Activity_Date` values.

Therefore, the trend labels should not be treated as independently calculated proof of increasing or declining product engagement.

### Business Interpretation

Product usage is an important indicator for understanding customer engagement.

Customers with repeated zero-usage records or limited feature adoption may warrant further investigation by customer-success teams.

However, zero usage alone does not establish churn risk. It should be interpreted alongside subscription information, support history, customer feedback, and renewal outcomes.

---

## 4.5 Support Ticket Analysis

**Script:** `05_Support_Ticket_Analysis.sql`

**Number of Queries:** 23

**Business Objective:**

To understand customer support operations, analyse ticket status and priority, examine resolution patterns, and identify potentially important customer-support concerns.

### Analysis Areas

The support ticket analysis examined:

1. Total support tickets.
2. Ticket status distribution.
3. Ticket priority distribution.
4. Ticket status across priority levels.
5. Unresolved ticket distribution.
6. High- and Critical-priority unresolved tickets.
7. Ticket distribution across customer segments.
8. Ticket distribution across subscription categories.
9. Ticket distribution across industries.
10. Ticket distribution across geographical regions.
11. Ticket resolution information.
12. Resolution time.
13. Average resolution time.
14. Resolution-time categories.
15. Long-running support tickets.
16. Customer feedback availability.
17. Feedback distribution.
18. Ticket status and feedback comparisons.
19. Support ticket trends.
20. Ticket date coverage.
21. Resolution-related comparisons.
22. Customer reference validation.
23. Overall support data consistency.

### Key Findings

Total support tickets: 1,000.

| Ticket Status | Count |
|---|---:|
| Resolved | 269 |
| Closed | 258 |
| In Progress | 244 |
| Open | 229 |
| **Total** | **1,000** |

Additional findings:

- Resolved and Closed tickets: 527.
- Open and In Progress tickets: 473.
- High and Critical unresolved tickets: 222.
- High and Critical unresolved tickets represent 46.93% of unresolved tickets.
- Resolution information was available for 527 resolved or closed tickets.
- Resolution time was consistent with the date difference between ticket creation and resolution for all 527 records.
- 270 of the 527 resolved or closed tickets (51.24%) had resolution durations exceeding 180 calendar days.
- Customer feedback was available for 527 records and missing for 473 records.

### Important Data Limitations

Resolution durations are unusually long, with more than half of the resolved and closed tickets exceeding 180 calendar days.

This should be highlighted as a synthetic-data limitation rather than presented as evidence of actual operational performance.

Customer feedback is only populated for resolved and closed tickets. Therefore, feedback comparisons do not represent the entire ticket population.

### Business Interpretation

The support analysis highlights the importance of unresolved ticket monitoring and ticket-priority management.

The presence of a substantial number of High- and Critical-priority unresolved tickets suggests that customer-success teams should monitor high-priority open concerns.

Support-ticket information can also be investigated alongside product usage, customer interactions, and renewal outcomes to understand customer experience more comprehensively.

---

## 4.6 Customer Interaction Analysis

**Script:** `06_Customer_Interaction_Analysis.sql`

**Number of Queries:** 22

**Business Objective:**

To understand customer communication patterns, examine interaction channels and outcomes, evaluate follow-up scheduling, and analyse customer engagement across different business segments.

### Analysis Areas

The customer interaction analysis examined:

1. Total customer interactions.
2. Interaction channel distribution.
3. Interaction type distribution.
4. Interaction outcome distribution.
5. Interaction outcomes across channels.
6. Yearly interaction distribution.
7. Year-over-year interaction growth.
8. Monthly interaction patterns.
9. Day-of-week interaction distribution.
10. Interaction outcomes across years.
11. Interaction outcomes across interaction types.
12. Interaction distribution by customer status.
13. Interaction distribution by customer type.
14. Interaction distribution by geographical region.
15. Interaction distribution by industry.
16. Employee interaction workload.
17. Follow-up scheduling distribution.
18. Follow-up scheduling across interaction outcomes and types.
19. Follow-up scheduling time intervals.
20. Follow-up date chronology.
21. Interaction date coverage.
22. Customer reference validation.

### Key Findings

Total customer interactions: 1,500.

#### Interaction Channels

| Channel | Interactions | Percentage |
|---|---:|---:|
| Video Call | 383 | 25.53% |
| Email | 381 | 25.40% |
| Meeting | 379 | 25.27% |
| Phone | 357 | 23.80% |
| **Total** | **1,500** | **100.00%** |

Video Calls were the most frequently used interaction channel, while Meetings reached the highest number of distinct customers.

#### Interaction Types

| Interaction Type | Count |
|---|---:|
| Issue Follow-up | 325 |
| Renewal Discussion | 313 |
| Product Feedback | 295 |
| Account Review | 291 |
| Customer Check-in | 276 |

#### Interaction Outcomes

| Outcome | Count | Percentage |
|---|---:|---:|
| Follow-up Required | 394 | 26.27% |
| Negative | 374 | 24.93% |
| Positive | 367 | 24.47% |
| Neutral | 365 | 24.33% |
| **Total** | **1,500** | **100.00%** |

Follow-up Required is an action-oriented outcome and should not be interpreted as a sentiment category.

#### Yearly Interaction Distribution

| Year | Interactions |
|---|---:|
| 2024 | 526 |
| 2025 | 467 |
| 2026 | 507 |

- 2025 year-over-year change: -11.22%.
- 2026 year-over-year change: +8.57%.

#### Follow-up Scheduling

| Follow-up Category | Interactions | Percentage |
|---|---:|---:|
| No follow-up scheduled | 1,106 | 73.73% |
| Follow-up scheduled | 394 | 26.27% |
| **Total** | **1,500** | **100.00%** |

All 394 Follow-up Required interactions had scheduled follow-up dates.

Follow-up intervals:

| Follow-up Interval | Count | Average Days |
|---|---:|---:|
| 1–7 days | 160 | 4.55 |
| 8–14 days | 234 | 10.79 |
| **Total** | **394** | — |

All 394 scheduled follow-ups were dated after their corresponding interaction dates.

#### Customer Reference Validation

- Total interactions: 1,500.
- Valid customer references: 1,500.
- Invalid references: 0.

### Important Data Limitations

The interaction dataset covers 2024-01-01 through 2026-12-20. December 2026 is incomplete.

The exact alignment between Follow-up Required outcomes and scheduled follow-up dates suggests a predefined synthetic-data rule. It should not be interpreted as proof that follow-ups were completed successfully.

Employee interaction counts represent workload distribution, not employee performance.

### Business Interpretation

Customer interaction analysis provides visibility into communication channels, engagement frequency, interaction outcomes, and follow-up scheduling.

The findings can support the identification of customer groups requiring additional attention and help customer-success teams understand the distribution of relationship-management activities.

---

## 4.7 Renewal Analysis

**Script:** `07_Renewal_Analysis.sql`

**Number of Queries:** 19

**Business Objective:**

To examine renewal outcomes, analyse renewal ARR, investigate non-renewal reasons, compare renewal performance across business segments, and understand upcoming renewal opportunities.

### Analysis Areas

The renewal analysis examined:

1. Renewal outcome distribution.
2. Renewal outcomes across due-date years.
3. Renewal outcomes across subscription plans.
4. Renewal outcomes across billing frequencies.
5. Renewal outcomes across industries.
6. Renewal outcomes across geographical regions.
7. Renewal ARR across renewal outcomes.
8. Renewal ARR across subscription plans.
9. Renewal ARR across industries.
10. Renewal ARR across regions.
11. Non-renewal reasons.
12. Renewal decision time.
13. Renewal decision timing categories.
14. Pending renewal pipeline.
15. Renewal due-date year distribution.
16. Renewal date coverage.
17. Renewal decision-date consistency.
18. Customer and subscription reference validation.
19. Customer-subscription ownership validation.

### Key Findings

Total renewal records: 400.

#### Renewal Outcomes

| Renewal Outcome | Count | Percentage |
|---|---:|---:|
| Renewed | 186 | 46.50% |
| Pending | 154 | 38.50% |
| Not Renewed | 60 | 15.00% |
| **Total** | **400** | **100.00%** |

The 46.50% Renewed share is not a final renewal success rate because 154 records remain Pending.

#### Renewal Outcomes by Subscription Plan

| Plan | Renewed | Pending | Not Renewed |
|---|---:|---:|---:|
| Basic | 52 | 57 | 21 |
| Enterprise | 88 | 48 | 23 |
| Professional | 46 | 49 | 16 |

Enterprise had the highest observed renewal share among the three subscription plans.

#### Renewal Outcomes by Industry

Healthcare recorded the highest observed renewal share at 64.44%.

Information Technology recorded the lowest observed renewal share at 36.00% and the highest non-renewal share at 32.00%.

These percentages are descriptive and should be considered alongside the relatively small sample sizes.

#### Renewal ARR by Outcome

| Renewal Outcome | Records | Renewal ARR | Average Renewal ARR |
|---|---:|---:|---:|
| Renewed | 186 | ₹2,23,43,744 | ₹1,20,127.66 |
| Pending | 154 | ₹1,43,91,769 | ₹93,453.05 |
| Not Renewed | 60 | ₹62,05,093 | ₹1,03,418.22 |
| **Total** | **400** | **₹4,29,40,606** | — |

The total renewal ARR represented in the dataset is ₹4,29,40,606.

This is renewal-record ARR, not recognized accounting revenue.

#### Non-Renewal Reasons

| Non-Renewal Reason | Records | Percentage |
|---|---:|---:|
| Product Dissatisfaction | 15 | 25.00% |
| Business Closure | 14 | 23.33% |
| Budget Constraints | 13 | 21.67% |
| Low Product Adoption | 9 | 15.00% |
| Competitor Selection | 9 | 15.00% |
| **Total** | **60** | **100.00%** |

Product Dissatisfaction was the most frequent recorded non-renewal reason.

#### Pending Renewal Pipeline

As of 26 December 2026:

- Pending renewal records: 154.
- Pending renewal ARR: ₹1,43,91,769.
- Overdue pending renewals: 0.
- Due today: 0.
- Upcoming pending renewals: 154.

All pending records had future renewal due dates.

#### Renewal Decision Timing

Among the 246 decided renewal records:

- 4 decisions occurred on the due date.
- 242 decisions occurred after the due date.
- 0 decisions occurred before the due date.

The average recorded decision time was 232.85 days after the due date for Not Renewed records and 219.94 days for Renewed records.

These unusually long durations should be treated as synthetic-data patterns, not proof of actual customer decision delays.

#### Data Quality Validation

- All 400 renewal records had valid customer references.
- All 400 renewal records had valid subscription references.
- All 400 customer-subscription ownership relationships matched.
- All 186 Renewed records had decision dates.
- All 60 Not Renewed records had decision dates.
- All 154 Pending records had NULL decision dates.
- No decision-date/status mismatches were found.

### Important Data Limitations

The renewal dataset contains records with due dates extending to 2029.

All records due in 2027, 2028, and 2029 were Pending in the dataset.

The 2026 renewal period may also be incomplete. Therefore, renewal outcomes should not be compared across years without considering the different levels of maturity and the pending records.

### Business Interpretation

Renewal analysis provides visibility into renewal outcomes, renewal ARR, non-renewal reasons, and upcoming renewal opportunities.

The analysis identifies areas that may deserve additional attention, including product dissatisfaction, low product adoption, and pending renewal decisions.

Renewal analysis becomes more meaningful when combined with product usage, customer support, and customer interaction information.

---

## 4.8 Retention Analysis

**Script:** `08_Retention_Analysis.sql`

**Number of Queries:** 36

**Business Objective:**

To examine retention activities, identify customer concerns, analyse action priorities and progress, investigate overdue activities, and validate customer and subscription relationships.

### Analysis Areas

The retention analysis examined:

1. Retention action status distribution.
2. Retention actions by priority.
3. Action status across priority levels.
4. Retention actions by customer concern.
5. Retention actions by recommended action.
6. Retention actions by department.
7. Owner-level action distribution.
8. Retention action status verification.
9. Owner-level status breakdown.
10. Due-date status distribution.
11. Overdue actions by priority.
12. Overdue rate within each priority.
13. Overdue actions by department.
14. Overdue actions by owner.
15. Overdue aging categories.
16. Overdue aging across priority levels.
17. Completion timing.
18. Average completion delay across priority levels.
19. Completed action outcomes.
20. Action outcomes across departments.
21. Retention actions by subscription linkage.
22. Retention actions by subscription plan.
23. Retention actions by subscription plan and priority.
24. Retention actions by customer type.
25. Retention actions by customer status.
26. Retention actions by geographical region.
27. Retention actions by industry.
28. Action status across customer types.
29. Action status across customer statuses.
30. Action status across departments.
31. Completion-date data quality.
32. Action-outcome data quality.
33. Outcomes for cancelled actions.
34. Subscription reference validation.
35. Customer-subscription ownership validation.
36. Customer reference validation.

### Key Findings

Total retention actions: 400.

#### Retention Action Status

| Action Status | Count | Percentage |
|---|---:|---:|
| Completed | 155 | 38.75% |
| Planned | 113 | 28.25% |
| In Progress | 102 | 25.50% |
| Cancelled | 30 | 7.50% |
| **Total** | **400** | **100.00%** |

There were 215 Planned or In Progress actions, representing 53.75% of the total.

#### Retention Action Priority

| Priority | Count | Percentage |
|---|---:|---:|
| Critical | 96 | 24.00% |
| High | 109 | 27.25% |
| Medium | 103 | 25.75% |
| Low | 92 | 23.00% |
| **Total** | **400** | **100.00%** |

High and Critical actions together represented 51.25% of the total.

#### Customer Concerns

The most frequently recorded concerns were:

| Customer Concern | Actions |
|---|---:|
| Low customer engagement | 65 |
| Frequent technical support requests | 61 |
| Negative customer feedback | 52 |
| Upcoming subscription renewal | 51 |
| Unresolved customer complaints | 48 |
| Low feature adoption | 43 |
| Billing concerns | 41 |
| Declining product usage | 39 |
| **Total** | **400** |

Low customer engagement and frequent technical support requests together accounted for 31.50% of the actions.

#### Recommended Actions

| Recommended Action | Count |
|---|---:|
| Escalate unresolved customer concerns | 61 |
| Schedule customer success review | 58 |
| Account health assessment | 52 |
| Renewal discussion | 51 |
| Product training | 47 |
| Product adoption guidance | 47 |
| Technical issue review | 43 |
| Customer satisfaction follow-up | 41 |
| **Total** | **400** |

#### Department Distribution

| Department | Actions | Percentage |
|---|---:|---:|
| Account Management | 108 | 27.00% |
| Technical Support | 102 | 25.50% |
| Sales | 96 | 24.00% |
| Customer Success | 94 | 23.50% |
| **Total** | **400** | **100.00%** |

Each department had 10 distinct assigned owners.

#### Overdue Actions

As of 26 December 2026:

| Due-Date Status | Actions | Percentage |
|---|---:|---:|
| Overdue - Open | 215 | 53.75% |
| Completed | 155 | 38.75% |
| Cancelled | 30 | 7.50% |
| **Total** | **400** | **100.00%** |

The overdue-open category includes Planned and In Progress actions whose due dates have passed.

#### Overdue Actions by Priority

| Priority | Overdue Actions | Overdue Rate Within Priority |
|---|---:|---:|
| Critical | 56 | 58.33% |
| Medium | 57 | 55.34% |
| Low | 48 | 52.17% |
| High | 54 | 49.54% |
| **Total** | **215** | **53.75%** |

Critical actions had the highest overdue rate within their priority category.

#### Overdue Actions by Department

| Department | Total Actions | Overdue Actions | Overdue Rate |
|---|---:|---:|---:|
| Account Management | 108 | 61 | 56.48% |
| Customer Success | 94 | 52 | 55.32% |
| Sales | 96 | 53 | 55.21% |
| Technical Support | 102 | 49 | 48.04% |
| **Total** | **400** | **215** | **53.75%** |

Account Management had the highest overdue action count and rate, while Technical Support had the lowest overdue rate.

These figures describe the recorded workflow and should not be interpreted as employee or department performance scores.

#### Overdue Aging

| Overdue Age | Actions | Percentage |
|---|---:|---:|
| 1–30 days | 12 | 5.58% |
| 31–60 days | 10 | 4.65% |
| 61–90 days | 9 | 4.19% |
| Above 90 days | 184 | 85.58% |
| **Total** | **215** | **100.00%** |

A total of 203 overdue actions, representing 94.42%, were overdue by more than 30 days.

The aging calculation measures the number of days elapsed since the action due date, not the time since the action was created.

#### Completion Timing

All 155 completed actions were recorded as completed after their due dates.

Average completion delay by priority:

| Priority | Completed Actions | Average Delay |
|---|---:|---:|
| High | 49 | 189.71 days |
| Medium | 35 | 186.31 days |
| Critical | 32 | 175.72 days |
| Low | 39 | 152.18 days |
| **Total** | **155** | — |

The unusually long delays should be highlighted as a limitation of the synthetic dataset.

#### Completed Action Outcomes

| Action Outcome | Completed Actions |
|---|---:|
| Customer concern addressed | 32 |
| Product training completed | 30 |
| Customer follow-up completed | 27 |
| Renewal discussion initiated | 23 |
| Additional monitoring required | 22 |
| Issue escalated for further review | 21 |
| **Total** | **155** |

These outcomes represent recorded operational activities. They do not independently verify customer retention or successful renewal.

#### Subscription Linkage

| Linkage Category | Actions | Distinct Customers |
|---|---:|---:|
| Subscription Linked | 230 | 161 |
| Customer Level Only | 170 | 132 |
| **Total** | **400** | — |

The subscription-plan analysis therefore uses only the 230 subscription-linked actions.

#### Retention Actions by Subscription Plan

| Subscription Plan | Actions | Distinct Customers |
|---|---:|---:|
| Basic | 91 | 72 |
| Enterprise | 80 | 58 |
| Professional | 59 | 45 |
| **Total** | **230** | — |

These are action counts and should not be presented as plan-specific retention rates.

#### Customer Type and Status

Customer type distribution:

| Customer Type | Actions | Distinct Customers | Percentage |
|---|---:|---:|---:|
| Prospect | 211 | 145 | 52.75% |
| Customer | 189 | 130 | 47.25% |
| **Total** | **400** | — | **100.00%** |

Customer status distribution:

| Customer Status | Actions | Distinct Customers | Percentage |
|---|---:|---:|---:|
| Active | 201 | 137 | 50.25% |
| Inactive | 199 | 138 | 49.75% |
| **Total** | **400** | — | **100.00%** |

The almost equal distribution shows that retention-related actions were recorded for both Active and Inactive customers, as well as Prospects.

#### Geographical Distribution

| Region | Actions | Distinct Customers | Percentage |
|---|---:|---:|---:|
| West India | 75 | 51 | 18.75% |
| Central India | 72 | 49 | 18.00% |
| East India | 72 | 49 | 18.00% |
| International | 70 | 45 | 17.50% |
| South India | 56 | 43 | 14.00% |
| North India | 55 | 38 | 13.75% |
| **Total** | **400** | — | **100.00%** |

West India had the highest retention-action volume.

#### Industry Distribution

| Industry | Actions | Distinct Customers | Percentage |
|---|---:|---:|---:|
| Logistics | 52 | 36 | 13.00% |
| Healthcare | 48 | 32 | 12.00% |
| Education | 46 | 28 | 11.50% |
| Retail | 45 | 31 | 11.25% |
| Manufacturing | 43 | 32 | 10.75% |
| Finance | 38 | 27 | 9.50% |
| Professional Services | 36 | 25 | 9.00% |
| Telecommunications | 34 | 25 | 8.50% |
| Information Technology | 33 | 20 | 8.25% |
| Real Estate | 25 | 19 | 6.25% |
| **Total** | **400** | — | **100.00%** |

Logistics had the highest action volume, while Real Estate had the lowest.

#### Status Across Customer Types

| Customer Type | Completed | Planned | In Progress | Cancelled |
|---|---:|---:|---:|---:|
| Customer | 76 | 51 | 48 | 14 |
| Prospect | 79 | 62 | 54 | 16 |

Customers had a completion share of 40.21%, compared with 37.44% for Prospects.

#### Status Across Customer Status

| Customer Status | Completed | Planned | In Progress | Cancelled |
|---|---:|---:|---:|---:|
| Active | 78 | 64 | 44 | 15 |
| Inactive | 77 | 49 | 58 | 15 |

Completion shares were almost identical between Active and Inactive customers.

#### Status Across Departments

| Department | Completed | In Progress | Planned | Cancelled |
|---|---:|---:|---:|---:|
| Account Management | 33 | 33 | 28 | 14 |
| Customer Success | 37 | 23 | 29 | 5 |
| Sales | 38 | 21 | 32 | 5 |
| Technical Support | 47 | 25 | 24 | 6 |
| **Total** | **155** | **102** | **113** | **30** |

Technical Support had the highest completion share at 46.08%. Account Management had the highest cancellation share at 12.96%.

### Retention Data Quality and Relationship Validation

The retention analysis included important data quality and relational checks.

**Completion-date validation:**

- Completed actions: 155 with completion dates.
- Non-completed actions: 245 without completion dates.
- Mismatches: 0.

**Action-outcome validation:**

- Completed actions: all 155 had outcomes.
- Cancelled actions: all 30 had the outcome "Action cancelled".
- Planned actions: all 113 had NULL outcomes.
- In Progress actions: all 102 had NULL outcomes.

The initial validation rule assumed that only Completed actions should have an outcome. Inspection showed that Cancelled actions also use the field to document their cancellation.

Therefore, the 30 cancelled records were not classified as actual data errors.

**Subscription reference validation:**

- Subscription-linked actions: 230.
- Valid subscription references: 230.
- Invalid subscription references: 0.
- Customer-level actions without subscription links: 170.

**Customer-subscription ownership validation:**

- Subscription-linked actions: 230.
- Matching ownership records: 230.
- Ownership mismatches: 0.

**Customer reference validation:**

- Total actions: 400.
- Distinct customers referenced: 275.
- Valid customer references: 400.
- Invalid customer references: 0.

### Business Interpretation

The retention analysis highlights the scale of outstanding retention activities and the importance of monitoring action priorities and deadlines.

The most significant finding is that 215 actions (53.75%) were overdue and open, with 184 of those overdue by more than 90 days.

This indicates a substantial backlog in the synthetic retention workflow and provides a useful basis for discussing action monitoring, escalation procedures, and customer-success process improvements.

---

# 5. Overall Business Findings

The combined SQL analysis provides an integrated view of the fictional SaaS business.

The main findings are:

1. **Customer portfolio:** The database contains 500 customers, including 236 Active and 264 Inactive customers.

2. **Subscription portfolio:** The database contains 600 subscriptions, of which 221 are Active, 342 are Expired, and 37 are Cancelled.

3. **Product engagement:** The product usage dataset contains 7,200 monthly records, including 4,070 zero-usage records.

4. **Customer support:** There are 1,000 support tickets, with 473 Open or In Progress tickets.

5. **Customer communication:** There are 1,500 customer interactions, with 394 interactions requiring follow-up.

6. **Renewal performance:** The renewal dataset contains 400 records, including 186 Renewed, 154 Pending, and 60 Not Renewed.

7. **Renewal ARR:** The 400 renewal records represent ₹4,29,40,606 in renewal ARR.

8. **Retention activities:** There are 400 retention actions, of which 155 are Completed, 113 are Planned, 102 are In Progress, and 30 are Cancelled.

9. **Retention backlog:** There are 215 overdue open retention actions, and 85.58% of them are more than 90 days overdue.

10. **Relational integrity:** The customer, subscription, and ownership checks performed in the renewal and retention analyses returned no invalid references or ownership mismatches.

### Cross-Functional Business Perspective

The SQL analysis demonstrates how separate business datasets can be examined together to investigate potential relationships between:

- Customer status and subscription activity.
- Product engagement and renewal outcomes.
- Support issues and customer experience.
- Customer interactions and follow-up requirements.
- Renewal outcomes and recurring subscription value.
- Retention actions and outstanding customer concerns.

These relationships provide opportunities for deeper analysis in subsequent stages of the project.

However, descriptive SQL comparisons alone do not establish causation or predict customer churn.

---

# 6. Data Quality and Validation Summary

Data validation was performed alongside the business analysis.

The following checks were completed:

| Validation Area | Result |
|---|---|
| Product usage record distribution | 7,200 records reviewed |
| Support ticket resolution-time consistency | 527 resolved/closed records matched |
| Customer interaction references | 1,500 valid references |
| Renewal customer references | 400 valid references |
| Renewal subscription references | 400 valid references |
| Renewal customer-subscription ownership | 400 matching records |
| Renewal decision-date consistency | No mismatches |
| Retention completion-date consistency | No mismatches |
| Retention customer references | 400 valid references |
| Retention subscription references | 230 valid references |
| Retention customer-subscription ownership | 230 matching records |
| Retention outcome field | Cancellation outcomes identified and explained |

### Important Data Limitations

The project uses synthetic data. Therefore, the findings demonstrate analytical methods and business interpretation rather than actual company performance.

Important limitations include:

- Product usage trend labels are predefined and do not necessarily reflect calculated monthly trends.
- Product usage records contain a high number of zero-usage entries.
- Support ticket resolution durations are unusually long.
- Customer feedback is only available for resolved and closed tickets.
- December 2026 interaction data is incomplete.
- Renewal records include future due dates through 2029.
- Pending renewals must not be counted as successful renewals.
- Renewal ARR should not be confused with recognized revenue.
- Retention action outcomes represent operational labels, not verified retention results.
- Retention action aging and completion delays are unusually high.
- Action counts across segments do not automatically represent segment-specific churn or retention rates.

These limitations should be considered when interpreting the analysis and presenting findings.

---

# 7. SQL Skills Demonstrated

The project demonstrates the practical application of the following SQL concepts.

### SQL Fundamentals

- SELECT
- FROM
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- DISTINCT
- LIMIT

### Aggregate Functions

- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()

### Conditional Logic

- CASE WHEN
- Conditional aggregation
- NULL handling
- Business-rule validation

### Joins

- INNER JOIN
- LEFT JOIN
- Multi-table joins
- Customer and subscription relationship analysis

### Mathematical and Formatting Functions

- ROUND()
- Percentage calculations
- Date difference calculations
- Conditional percentage distributions

### Date Functions

- DATEDIFF()
- YEAR()
- MONTH()
- Date comparisons
- Date-range analysis
- Overdue aging calculations

### Window Functions

- SUM() OVER()
- PARTITION BY
- Percentage distribution within groups

### Data Quality Techniques

- NULL validation
- Reference validation
- Ownership validation
- Status-date consistency checks
- Duplicate-aware counting
- Cross-table integrity checks

### Business Analysis Skills

- Translating business questions into SQL queries.
- Identifying relevant business metrics.
- Comparing business segments.
- Interpreting operational patterns.
- Identifying potential business concerns.
- Distinguishing descriptive findings from causal conclusions.
- Communicating analytical results through structured documentation.

---

# 8. Final SQL Analysis Summary

The Renewal Radar SQL analysis consists of eight scripts and 161 executed queries covering the major business areas of the fictional SaaS organization.

The analysis includes customer segmentation, subscription distribution, revenue metrics, product engagement, support operations, customer interactions, renewal outcomes, and retention activities.

The SQL work also includes cross-table analysis and data quality checks to validate customer references, subscription references, ownership relationships, date consistency, and operational status information.

The analysis provides the foundation for the next stages of the Renewal Radar project.

## SQL Analysis Completion Status

| Component | Status |
|---|---|
| Customer Analysis | Completed |
| Subscription Analysis | Completed |
| Revenue Analysis | Completed |
| Product Usage Analysis | Completed |
| Support Ticket Analysis | Completed |
| Customer Interaction Analysis | Completed |
| Renewal Analysis | Completed |
| Retention Analysis | Completed |
| SQL Query Execution and Review | Completed |
| SQL Documentation | Completed |

**Total SQL Scripts:** 8

**Total SQL Queries:** 161

**Database Records Analysed:** 11,600

**Analysis Environment:** MySQL Workbench 8.0 CE

---

# 9. Conclusion

The SQL analysis phase of Renewal Radar successfully explored the major operational and customer-related datasets within the VertexCloud Solutions database.

Through 161 SQL queries, the project examined customer characteristics, subscription activity, recurring revenue, product engagement, customer support, communication history, renewal outcomes, and retention workflows.

The analysis identified important patterns, including the large proportion of expired subscriptions, substantial zero-usage records, unresolved support tickets, pending renewals, and overdue retention actions.

It also demonstrated the importance of validating relational data and interpreting synthetic datasets carefully.

The completed SQL analysis establishes a foundation for the next phase of Renewal Radar: **Python-based Data Analysis and Visualization**.

The overall project objective is to combine database analysis, Python, business intelligence, and business analysis techniques into a practical portfolio project demonstrating the ability to work with structured business data and translate findings into meaningful insights.

---

**Project:** Renewal Radar — B2B SaaS Customer Success & Renewal Intelligence System

**Organization:** VertexCloud Solutions (Fictional)

**SQL Database:** Renewal_Radar

**Documentation:** SQL Data Analysis Documentation

**Status:** Completed
