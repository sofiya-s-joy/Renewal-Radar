
# Renewal Radar — Python Data Analysis

## 1. Project Overview
Renewal Radar is a B2B SaaS Customer Success and Renewal Intelligence System.
Python was used to analyse customer profiles, subscriptions, product usage,
support tickets, customer interactions, renewal records and retention actions.

## 2. Dataset Overview

| Dataset | Records |
|---|---:|
| Customers | 500 |
| Subscriptions | 600 |
| Product Usage | 7,200 |
| Support Tickets | 1,000 |
| Customer Interactions | 1,500 |
| Renewal Records | 400 |
| Retention Actions | 400 |
| **Total** | **11,600** |

## 3. Tools and Libraries
- Python
- Pandas
- NumPy
- Matplotlib
- JupyterLab

## 4. Data Preparation
- Loaded seven CSV datasets using Pandas.
- Converted date columns to datetime format.
- Reviewed missing values and data types.
- Performed 14 business-rule validation checks.
- All 14 validation checks passed.
- Retained meaningful missing values where they represented
  business conditions, such as unresolved tickets and pending renewals.

## 5. Descriptive Analysis

### Product Usage
- Total usage records: 7,200.
- Zero-usage records: 4,070 (56.53%).
- Recorded-usage records: 3,130 (43.47%).
- Average monthly logins decreased from 13.78 in January
  to 11.17 in December 2026.
- Zero-usage percentage increased from 52.67% to 58.50%.

### Support Tickets
- Total tickets: 1,000.
- Resolved or closed: 527 (52.7%).
- Open or in progress: 473 (47.3%).
- Critical and high-priority tickets: 495 (49.5%).

### Customer Interactions
- Total interactions: 1,500.
- Positive interactions: 367.
- Negative interactions: 374.
- Follow-up required: 394.

### Renewal Analysis
- Total renewal records: 400.
- Renewed: 186.
- Pending: 154.
- Not renewed: 60.
- Decisioned renewal rate: 75.61%, calculated using
  186 renewed records out of 246 decisioned records.

### Retention Actions
- Total retention actions: 400.
- Completed: 155 (38.75%).
- Planned: 113.
- In progress: 102.
- Cancelled: 30.

## 6. Customer 360 Integration
Aggregated six datasets at customer level and merged them
with the customer master using Customer_ID.

Validation results:
- Total customers: 500.
- Unique customer IDs: 500.
- Duplicate customer IDs: 0.
- Customers with subscription records: 344.
- Customers without subscription records: 156.

## 7. Customer Risk Analysis

Created six exploratory risk indicators:
1. Zero product usage.
2. Open support tickets.
3. Negative customer interactions.
4. Pending renewals.
5. Unsuccessful renewals.
6. Incomplete retention actions.

Risk signal distribution:
- 0 signals: 61 customers.
- 1 signal: 142 customers.
- 2 signals: 180 customers.
- 3 signals: 87 customers.
- 4 signals: 26 customers.
- 5 signals: 4 customers.

Risk categorisation:
- Low Risk: 203 customers (40.60%).
- Medium Risk: 267 customers (53.40%).
- High Risk: 30 customers (6.00%).

A total of 297 customers (59.40%) were categorised
as Medium or High Risk.

## 8. Key Business Insights
- Product usage indicators weakened over the observed year.
- A substantial proportion of support tickets remained open
  or in progress.
- Negative customer interactions slightly exceeded positive ones.
- Pending renewals require further customer-success attention.
- Retention action completion was below half of all recorded actions.
- Customer-level integration enables combined analysis of
  engagement, support, renewal and retention indicators.
- Medium and high risk customers represent an opportunity
  for prioritised customer-success intervention.

## 9. Limitations
- The datasets are synthetic and represent a simulated business.
- Risk categories use rule-based indicators and are not
  validated churn predictions.
- Multiple records may exist for each customer.
- Missing values were retained where they represented
  meaningful business conditions.
- Support resolution-time values should be reviewed for
  operational realism before real-world application.

## 10. Deliverables
- Renewal_Radar_Python_Analysis.ipynb
- Customer_360_Risk_Analysis.csv
- Renewal_Radar_Python_Analysis_Documentation.md

## 11. Conclusion
Python analysis integrated multiple business datasets into
a customer-level view and identified customer engagement,
support, renewal and retention signals.

The resulting analysis provides a foundation for customer
success monitoring, risk investigation and future dashboard
development.
