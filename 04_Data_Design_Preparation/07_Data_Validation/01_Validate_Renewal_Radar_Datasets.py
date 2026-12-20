
# ============================================================
# RENEWAL RADAR
# Synthetic Dataset Validation
# Project: VertexCloud Solutions
# ============================================================

import pandas as pd
from pathlib import Path

# ------------------------------------------------------------
# 1. FOLDER CONFIGURATION
# ------------------------------------------------------------

BASE_DIR = Path(__file__).resolve().parent

DATA_DIR = (
    BASE_DIR.parent
    / "05_Synthetic_Dataset_Generation"
    / "Generated_Datasets"
)

# ------------------------------------------------------------
# 2. LOAD ALL SEVEN DATASETS
# ------------------------------------------------------------

customers_df = pd.read_csv(DATA_DIR / "Customers.csv")

subscriptions_df = pd.read_csv(DATA_DIR / "Subscriptions.csv")

product_usage_df = pd.read_csv(DATA_DIR / "Product_Usage.csv")

support_tickets_df = pd.read_csv(DATA_DIR / "Support_Tickets.csv")

customer_interactions_df = pd.read_csv(
    DATA_DIR / "Customer_Interactions.csv"
)

renewal_records_df = pd.read_csv(
    DATA_DIR / "Renewal_Records.csv"
)

retention_actions_df = pd.read_csv(
    DATA_DIR / "Retention_Actions.csv"
)

# ------------------------------------------------------------
# 3. DATASET COLLECTION
# ------------------------------------------------------------

datasets = {
    "Customers": customers_df,
    "Subscriptions": subscriptions_df,
    "Product Usage": product_usage_df,
    "Support Tickets": support_tickets_df,
    "Customer Interactions": customer_interactions_df,
    "Renewal Records": renewal_records_df,
    "Retention Actions": retention_actions_df
}

# ------------------------------------------------------------
# 4. DISPLAY DATASET SUMMARY
# ------------------------------------------------------------

print("\nRENEWAL RADAR - DATASET VALIDATION")
print("=" * 50)

total_records = 0

for dataset_name, dataframe in datasets.items():

    record_count = len(dataframe)
    total_records += record_count

    print(f"{dataset_name}: {record_count} records")

print("=" * 50)
print(f"TOTAL RECORDS: {total_records}")
print("\nAll seven datasets loaded successfully.")



# ============================================================
# 5. RECORD COUNT AND PRIMARY KEY VALIDATION
# ============================================================

print("\nRECORD COUNT AND PRIMARY KEY VALIDATION")
print("=" * 50)

expected_counts = {
    "Customers": 500,
    "Subscriptions": 600,
    "Product Usage": 7200,
    "Support Tickets": 1000,
    "Customer Interactions": 1500,
    "Renewal Records": 400,
    "Retention Actions": 400
}

primary_keys = {
    "Customers": ("Customer_ID", customers_df),
    "Subscriptions": ("Subscription_ID", subscriptions_df),
    "Product Usage": ("Usage_Record_ID", product_usage_df),
    "Support Tickets": ("Support_Ticket_ID", support_tickets_df),
    "Customer Interactions": ("Interaction_ID", customer_interactions_df),
    "Renewal Records": ("Renewal_ID", renewal_records_df),
    "Retention Actions": ("Retention_Action_ID", retention_actions_df)
}

for dataset_name, dataframe in datasets.items():

    expected = expected_counts[dataset_name]
    actual = len(dataframe)

    if actual == expected:
        print(f"PASS: {dataset_name} record count = {actual}")
    else:
        print(
            f"FAIL: {dataset_name} expected {expected}, "
            f"found {actual}"
        )

for dataset_name, (key_column, dataframe) in primary_keys.items():

    duplicate_count = dataframe[key_column].duplicated().sum()

    if duplicate_count == 0:
        print(f"PASS: {dataset_name} primary key is unique")
    else:
        print(
            f"FAIL: {dataset_name} has "
            f"{duplicate_count} duplicate primary keys"
        )

print("=" * 50)
print("Record count and primary key validation completed.")


# ============================================================
# 6. FOREIGN KEY AND RELATIONSHIP VALIDATION
# ============================================================

print("\nFOREIGN KEY AND RELATIONSHIP VALIDATION")
print("=" * 60)

valid_customer_ids = set(customers_df["Customer_ID"])
valid_subscription_ids = set(subscriptions_df["Subscription_ID"])

# Subscription-to-customer lookup
subscription_customer_map = (
    subscriptions_df.set_index("Subscription_ID")["Customer_ID"]
)

def validate_customer_fk(dataset_name, dataframe):

    invalid_count = (
        ~dataframe["Customer_ID"].isin(valid_customer_ids)
    ).sum()

    if invalid_count == 0:
        print(f"PASS: {dataset_name} customer references are valid")
    else:
        print(
            f"FAIL: {dataset_name} has "
            f"{invalid_count} invalid customer references"
        )


def validate_subscription_fk(dataset_name, dataframe):

    # Null subscription references are allowed in some tables
    linked_records = dataframe[
        dataframe["Subscription_ID"].notna()
    ]

    invalid_count = (
        ~linked_records["Subscription_ID"].isin(
            valid_subscription_ids
        )
    ).sum()

    if invalid_count == 0:
        print(f"PASS: {dataset_name} subscription references are valid")
    else:
        print(
            f"FAIL: {dataset_name} has "
            f"{invalid_count} invalid subscription references"
        )


def validate_customer_subscription_match(dataset_name, dataframe):

    linked_records = dataframe[
        dataframe["Subscription_ID"].notna()
    ]

    expected_customers = linked_records[
        "Subscription_ID"
    ].map(subscription_customer_map)

    invalid_count = (
        expected_customers != linked_records["Customer_ID"]
    ).sum()

    if invalid_count == 0:
        print(
            f"PASS: {dataset_name} customer-subscription "
            "relationships are valid"
        )
    else:
        print(
            f"FAIL: {dataset_name} has "
            f"{invalid_count} mismatched customer-subscription pairs"
        )


# Customer foreign key checks
validate_customer_fk("Subscriptions", subscriptions_df)
validate_customer_fk("Product Usage", product_usage_df)
validate_customer_fk("Support Tickets", support_tickets_df)
validate_customer_fk("Customer Interactions", customer_interactions_df)
validate_customer_fk("Renewal Records", renewal_records_df)
validate_customer_fk("Retention Actions", retention_actions_df)

# Subscription foreign key checks
validate_subscription_fk("Product Usage", product_usage_df)
validate_subscription_fk("Support Tickets", support_tickets_df)
validate_subscription_fk("Renewal Records", renewal_records_df)
validate_subscription_fk("Retention Actions", retention_actions_df)

# Composite relationship checks
validate_customer_subscription_match(
    "Product Usage", product_usage_df
)

validate_customer_subscription_match(
    "Support Tickets", support_tickets_df
)

validate_customer_subscription_match(
    "Renewal Records", renewal_records_df
)

validate_customer_subscription_match(
    "Retention Actions", retention_actions_df
)

print("=" * 60)
print("Foreign key and relationship validation completed.")



# ============================================================
# 7. DATE AND TIMELINE VALIDATION
# ============================================================

print("\nDATE AND TIMELINE VALIDATION")
print("=" * 60)

TODAY = pd.Timestamp("2026-12-20")


def report_date_check(check_name, invalid_count):

    if invalid_count == 0:
        print(f"PASS: {check_name}")
    else:
        print(f"FAIL: {check_name} - {invalid_count} invalid records")


# 1. Customer creation dates
customer_dates = pd.to_datetime(
    customers_df["Customer_Creation_Date"],
    errors="coerce"
)

report_date_check(
    "Customer creation dates are valid and not in the future",
    (customer_dates.isna() | (customer_dates > TODAY)).sum()
)


# 2. Subscription start and end dates
subscription_start = pd.to_datetime(
    subscriptions_df["Subscription_Start_Date"],
    errors="coerce"
)

subscription_end = pd.to_datetime(
    subscriptions_df["Subscription_End_Date"],
    errors="coerce"
)

report_date_check(
    "Subscription start dates precede end dates",
    (
        subscription_start.isna()
        | subscription_end.isna()
        | (subscription_start >= subscription_end)
    ).sum()
)


# 3. Product usage reporting periods
reporting_periods = pd.to_datetime(
    product_usage_df["Reporting_Period"],
    errors="coerce"
)

report_date_check(
    "Product usage reporting periods start on the first day of a month",
    (
        reporting_periods.isna()
        | (reporting_periods.dt.day != 1)
    ).sum()
)


# 4. Product usage last activity dates
last_activity = pd.to_datetime(
    product_usage_df["Last_Activity_Date"],
    errors="coerce"
)

usage_period_end = (
    reporting_periods + pd.offsets.MonthEnd(0)
).clip(upper=TODAY)

has_activity = last_activity.notna()

invalid_activity = has_activity & (
    (last_activity < reporting_periods)
    | (last_activity > usage_period_end)
)

report_date_check(
    "Product usage activity dates fall within reporting periods",
    invalid_activity.sum()
)


# 5. Support ticket resolution dates
ticket_creation = pd.to_datetime(
    support_tickets_df["Ticket_Creation_Date"],
    errors="coerce"
)

ticket_resolution = pd.to_datetime(
    support_tickets_df["Resolution_Date"],
    errors="coerce"
)

resolved_tickets = support_tickets_df["Ticket_Status"].isin(
    ["Resolved", "Closed"]
)

invalid_ticket_dates = (
    ticket_creation.isna()
    | (ticket_creation > TODAY)
    | (
        resolved_tickets
        & (
            ticket_resolution.isna()
            | (ticket_resolution < ticket_creation)
            | (ticket_resolution > TODAY)
        )
    )
    | (
        ~resolved_tickets
        & ticket_resolution.notna()
    )
)

report_date_check(
    "Support ticket creation and resolution dates are logical",
    invalid_ticket_dates.sum()
)


# 6. Customer interaction dates
interaction_dates = pd.to_datetime(
    customer_interactions_df["Interaction_Date"],
    errors="coerce"
)

followup_dates = pd.to_datetime(
    customer_interactions_df["Next_Follow_Up_Date"],
    errors="coerce"
)

invalid_interaction_dates = (
    interaction_dates.isna()
    | (interaction_dates > TODAY)
    | (
        followup_dates.notna()
        & (followup_dates < interaction_dates)
    )
)

report_date_check(
    "Customer interaction and follow-up dates are logical",
    invalid_interaction_dates.sum()
)


# 7. Renewal decision dates
renewal_due = pd.to_datetime(
    renewal_records_df["Renewal_Due_Date"],
    errors="coerce"
)

renewal_decision = pd.to_datetime(
    renewal_records_df["Renewal_Decision_Date"],
    errors="coerce"
)

pending_renewals = (
    renewal_records_df["Renewal_Outcome"] == "Pending"
)

invalid_renewal_dates = (
    renewal_due.isna()
    | (
        renewal_decision.notna()
        & (
            (renewal_decision < renewal_due)
            | (renewal_decision > TODAY)
        )
    )
    | (pending_renewals & renewal_decision.notna())
    | (~pending_renewals & renewal_decision.isna())
)

report_date_check(
    "Renewal due dates and decision dates are logical",
    invalid_renewal_dates.sum()
)


# 8. Retention action completion dates
action_due = pd.to_datetime(
    retention_actions_df["Action_Due_Date"],
    errors="coerce"
)

completion_dates = pd.to_datetime(
    retention_actions_df["Completion_Date"],
    errors="coerce"
)

completed_actions = (
    retention_actions_df["Action_Status"] == "Completed"
)

invalid_action_dates = (
    action_due.isna()
    | (action_due > TODAY)
    | (
        completed_actions
        & (
            completion_dates.isna()
            | (completion_dates < action_due)
            | (completion_dates > TODAY)
        )
    )
    | (
        ~completed_actions
        & completion_dates.notna()
    )
)

report_date_check(
    "Retention action due and completion dates are logical",
    invalid_action_dates.sum()
)

print("=" * 60)
print("Date and timeline validation completed.")



# ============================================================
# 8. MISSING VALUE AND NUMERICAL VALIDATION
# ============================================================

print("\nMISSING VALUE AND NUMERICAL VALIDATION")
print("=" * 60)

def check_missing_values(dataset_name, dataframe, required_columns):

    missing_count = dataframe[required_columns].isna().sum().sum()

    if missing_count == 0:
        print(f"PASS: {dataset_name} mandatory fields have no missing values")
    else:
        print(
            f"FAIL: {dataset_name} has "
            f"{missing_count} missing mandatory values"
        )


# Mandatory fields for each dataset
check_missing_values(
    "Customers",
    customers_df,
    [
        "Customer_ID", "Customer_Name", "Industry",
        "Business_Size", "Region", "Customer_Type",
        "Customer_Status", "Customer_Creation_Date"
    ]
)

check_missing_values(
    "Subscriptions",
    subscriptions_df,
    [
        "Subscription_ID", "Customer_ID", "Subscription_Plan",
        "Subscription_Start_Date", "Subscription_End_Date",
        "Subscription_Status", "ARR", "Billing_Frequency"
    ]
)

check_missing_values(
    "Product Usage",
    product_usage_df,
    [
        "Usage_Record_ID", "Customer_ID", "Subscription_ID",
        "Reporting_Period", "Login_Frequency", "Active_Users",
        "Feature_Usage", "Usage_Trend"
    ]
)

check_missing_values(
    "Support Tickets",
    support_tickets_df,
    [
        "Support_Ticket_ID", "Customer_ID",
        "Ticket_Creation_Date", "Ticket_Category",
        "Ticket_Priority", "Ticket_Status"
    ]
)

check_missing_values(
    "Customer Interactions",
    customer_interactions_df,
    [
        "Interaction_ID", "Customer_ID", "Interaction_Date",
        "Interaction_Channel", "Interaction_Type",
        "Responsible_Employee", "Interaction_Outcome"
    ]
)

check_missing_values(
    "Renewal Records",
    renewal_records_df,
    [
        "Renewal_ID", "Customer_ID", "Subscription_ID",
        "Renewal_Due_Date", "Renewal_Outcome", "Renewal_ARR"
    ]
)

check_missing_values(
    "Retention Actions",
    retention_actions_df,
    [
        "Retention_Action_ID", "Customer_ID",
        "Identified_Customer_Concern", "Recommended_Action",
        "Action_Priority", "Assigned_Owner", "Department",
        "Action_Due_Date", "Action_Status"
    ]
)


# Numerical validation
print("\nNUMERICAL VALUE CHECKS")


def check_non_negative(check_name, invalid_count):

    if invalid_count == 0:
        print(f"PASS: {check_name}")
    else:
        print(f"FAIL: {check_name} - {invalid_count} invalid records")


check_non_negative(
    "Subscription ARR is non-negative",
    (subscriptions_df["ARR"] < 0).sum()
)

check_non_negative(
    "Renewal ARR is non-negative",
    (renewal_records_df["Renewal_ARR"] < 0).sum()
)

check_non_negative(
    "Product usage login frequency is non-negative",
    (product_usage_df["Login_Frequency"] < 0).sum()
)

check_non_negative(
    "Product usage active users are non-negative",
    (product_usage_df["Active_Users"] < 0).sum()
)

check_non_negative(
    "Product feature usage is non-negative",
    (product_usage_df["Feature_Usage"] < 0).sum()
)

check_non_negative(
    "Support ticket resolution time is non-negative",
    (support_tickets_df["Resolution_Time"].dropna() < 0).sum()
)

print("=" * 60)
print("Missing value and numerical validation completed.")



# ============================================================
# 9. CATEGORY AND BUSINESS-RULE VALIDATION
# ============================================================

print("\nCATEGORY AND BUSINESS-RULE VALIDATION")
print("=" * 60)


def validate_categories(dataset_name, dataframe, column, allowed_values):

    invalid_count = (
        ~dataframe[column].isin(allowed_values)
    ).sum()

    if invalid_count == 0:
        print(f"PASS: {dataset_name} - {column} categories are valid")
    else:
        print(
            f"FAIL: {dataset_name} - {column} has "
            f"{invalid_count} invalid values"
        )


# Customer categories
validate_categories(
    "Customers", customers_df, "Customer_Type",
    ["Customer", "Prospect"]
)

validate_categories(
    "Customers", customers_df, "Customer_Status",
    ["Active", "Inactive"]
)

validate_categories(
    "Customers", customers_df, "Business_Size",
    ["Small", "Medium", "Large", "Enterprise"]
)


# Subscription categories
validate_categories(
    "Subscriptions", subscriptions_df, "Subscription_Plan",
    ["Basic", "Professional", "Enterprise"]
)

validate_categories(
    "Subscriptions", subscriptions_df, "Billing_Frequency",
    ["Monthly", "Quarterly", "Annual"]
)

validate_categories(
    "Subscriptions", subscriptions_df, "Subscription_Status",
    ["Active", "Expired", "Cancelled"]
)


# Product usage categories
validate_categories(
    "Product Usage", product_usage_df, "Usage_Trend",
    ["Increasing", "Stable", "Declining"]
)


# Support ticket categories
validate_categories(
    "Support Tickets", support_tickets_df, "Ticket_Priority",
    ["Low", "Medium", "High", "Critical"]
)

validate_categories(
    "Support Tickets", support_tickets_df, "Ticket_Status",
    ["Open", "In Progress", "Resolved", "Closed"]
)


# Customer interaction categories
validate_categories(
    "Customer Interactions", customer_interactions_df,
    "Interaction_Channel",
    ["Email", "Phone", "Video Call", "Meeting"]
)

validate_categories(
    "Customer Interactions", customer_interactions_df,
    "Interaction_Outcome",
    ["Positive", "Neutral", "Negative", "Follow-up Required"]
)


# Renewal categories
validate_categories(
    "Renewal Records", renewal_records_df, "Renewal_Outcome",
    ["Pending", "Renewed", "Not Renewed"]
)


# Retention action categories
validate_categories(
    "Retention Actions", retention_actions_df, "Action_Priority",
    ["Low", "Medium", "High", "Critical"]
)

validate_categories(
    "Retention Actions", retention_actions_df, "Action_Status",
    ["Planned", "In Progress", "Completed", "Cancelled"]
)

validate_categories(
    "Retention Actions", retention_actions_df, "Department",
    [
        "Customer Success",
        "Technical Support",
        "Sales",
        "Account Management"
    ]
)


# Product usage composite uniqueness
duplicate_usage = product_usage_df.duplicated(
    subset=["Subscription_ID", "Reporting_Period"]
).sum()

if duplicate_usage == 0:
    print("PASS: Product usage subscription-month combinations are unique")
else:
    print(
        f"FAIL: Product usage has {duplicate_usage} "
        "duplicate subscription-month combinations"
    )


print("=" * 60)
print("Category and business-rule validation completed.")


# ============================================================
# 10. SUBSCRIPTION USAGE RECORD COUNT VALIDATION
# ============================================================

print("\nSUBSCRIPTION USAGE RECORD COUNT VALIDATION")
print("=" * 60)

usage_counts = product_usage_df.groupby("Subscription_ID").size()

incorrect_counts = usage_counts[usage_counts != 12]

if len(usage_counts) == len(subscriptions_df) and len(incorrect_counts) == 0:
    print("PASS: Every subscription has exactly 12 monthly usage records")
    print(f"PASS: {len(usage_counts)} subscriptions validated")
else:
    print("FAIL: Subscription usage record count mismatch")
    print(f"Subscriptions with usage records: {len(usage_counts)}")
    print(f"Subscriptions with incorrect record counts: {len(incorrect_counts)}")

print("=" * 60)
print("Subscription usage record count validation completed.")


# ============================================================
# 11. RENEWAL DECISION CONSISTENCY VALIDATION
# ============================================================

print("\nRENEWAL DECISION CONSISTENCY VALIDATION")
print("=" * 60)

# Pending renewals should not have a decision date
pending_with_date = (
    (renewal_records_df["Renewal_Outcome"] == "Pending") &
    (renewal_records_df["Renewal_Decision_Date"].notna())
).sum()

# Decided renewals should have a decision date
decided_without_date = (
    (renewal_records_df["Renewal_Outcome"].isin(["Renewed", "Not Renewed"])) &
    (renewal_records_df["Renewal_Decision_Date"].isna())
).sum()

if pending_with_date == 0:
    print("PASS: Pending renewals have no decision date")
else:
    print(f"FAIL: {pending_with_date} pending renewals have a decision date")

if decided_without_date == 0:
    print("PASS: Decided renewals have a decision date")
else:
    print(f"FAIL: {decided_without_date} decided renewals have no decision date")

print("=" * 60)
print("Renewal decision consistency validation completed.")

# ============================================================
# 12. NON-RENEWAL REASON VALIDATION
# ============================================================

print("\nNON-RENEWAL REASON VALIDATION")
print("=" * 60)

# Not Renewed records must have a reason
missing_reason = (
    (renewal_records_df["Renewal_Outcome"] == "Not Renewed") &
    (renewal_records_df["Non_Renewal_Reason"].isna())
).sum()

# Other outcomes should not have a non-renewal reason
unexpected_reason = (
    (renewal_records_df["Renewal_Outcome"].isin(["Renewed", "Pending"])) &
    (renewal_records_df["Non_Renewal_Reason"].notna())
).sum()

if missing_reason == 0:
    print("PASS: All Not Renewed records have a non-renewal reason")
else:
    print(f"FAIL: {missing_reason} Not Renewed records have no reason")

if unexpected_reason == 0:
    print("PASS: Renewed and Pending records have no non-renewal reason")
else:
    print(f"FAIL: {unexpected_reason} Renewed or Pending records have a reason")

print("=" * 60)
print("Non-renewal reason validation completed.")


# ============================================================
# 13. SUPPORT TICKET RESOLUTION CONSISTENCY
# ============================================================

print("\nSUPPORT TICKET RESOLUTION CONSISTENCY")
print("=" * 60)

resolved_statuses = ["Resolved", "Closed"]
unresolved_statuses = ["Open", "In Progress"]

# Resolved and closed tickets must have resolution dates
missing_resolution_date = (
    support_tickets_df["Ticket_Status"].isin(resolved_statuses) &
    support_tickets_df["Resolution_Date"].isna()
).sum()

# Resolved and closed tickets must have resolution times
missing_resolution_time = (
    support_tickets_df["Ticket_Status"].isin(resolved_statuses) &
    support_tickets_df["Resolution_Time"].isna()
).sum()

# Open and in-progress tickets should not have resolution dates
unexpected_resolution_date = (
    support_tickets_df["Ticket_Status"].isin(unresolved_statuses) &
    support_tickets_df["Resolution_Date"].notna()
).sum()

# Open and in-progress tickets should not have resolution times
unexpected_resolution_time = (
    support_tickets_df["Ticket_Status"].isin(unresolved_statuses) &
    support_tickets_df["Resolution_Time"].notna()
).sum()

checks = {
    "Resolved and closed tickets have resolution dates": missing_resolution_date,
    "Resolved and closed tickets have resolution times": missing_resolution_time,
    "Open and in-progress tickets have no resolution dates": unexpected_resolution_date,
    "Open and in-progress tickets have no resolution times": unexpected_resolution_time
}

for description, error_count in checks.items():
    if error_count == 0:
        print(f"PASS: {description}")
    else:
        print(f"FAIL: {description} - {error_count} inconsistent records")

print("=" * 60)
print("Support ticket resolution consistency validation completed.")

# ============================================================
# 14. RETENTION ACTION CONSISTENCY VALIDATION
# ============================================================

print("\nRETENTION ACTION CONSISTENCY VALIDATION")
print("=" * 60)

# Completed actions must have completion dates
missing_completion_date = (
    (retention_actions_df["Action_Status"] == "Completed") &
    (retention_actions_df["Completion_Date"].isna())
).sum()

# Completed actions must have outcomes
missing_action_outcome = (
    (retention_actions_df["Action_Status"] == "Completed") &
    (retention_actions_df["Action_Outcome"].isna())
).sum()

# Planned and in-progress actions should not have completion dates
unexpected_completion_date = (
    retention_actions_df["Action_Status"].isin(["Planned", "In Progress"]) &
    retention_actions_df["Completion_Date"].notna()
).sum()

# Planned and in-progress actions should not have outcomes
unexpected_action_outcome = (
    retention_actions_df["Action_Status"].isin(["Planned", "In Progress"]) &
    retention_actions_df["Action_Outcome"].notna()
).sum()

checks = {
    "Completed actions have completion dates": missing_completion_date,
    "Completed actions have outcomes": missing_action_outcome,
    "Planned and in-progress actions have no completion dates": unexpected_completion_date,
    "Planned and in-progress actions have no outcomes": unexpected_action_outcome
}

for description, error_count in checks.items():
    if error_count == 0:
        print(f"PASS: {description}")
    else:
        print(f"FAIL: {description} - {error_count} inconsistent records")

print("=" * 60)
print("Retention action consistency validation completed.")


# ============================================================
# 15. PRODUCT USAGE ACTIVITY CONSISTENCY
# ============================================================

print("\nPRODUCT USAGE ACTIVITY CONSISTENCY")
print("=" * 60)

# Identify records with no recorded usage
zero_usage = (
    (product_usage_df["Login_Frequency"] == 0) &
    (product_usage_df["Active_Users"] == 0) &
    (product_usage_df["Feature_Usage"] == 0)
)

# Inactive records should not have a last activity date
inactive_with_date = (
    zero_usage &
    product_usage_df["Last_Activity_Date"].notna()
).sum()

# Records with usage should have a last activity date
active_without_date = (
    (~zero_usage) &
    product_usage_df["Last_Activity_Date"].isna()
).sum()

if inactive_with_date == 0:
    print("PASS: Records with zero usage have no last activity date")
else:
    print(f"FAIL: {inactive_with_date} zero-usage records have a last activity date")

if active_without_date == 0:
    print("PASS: Records with usage have a last activity date")
else:
    print(f"FAIL: {active_without_date} usage records have no last activity date")

print("=" * 60)
print("Product usage activity consistency validation completed.")


# ============================================================
# 16. RETENTION ACTION DATE CONSISTENCY
# ============================================================

print("\nRETENTION ACTION DATE CONSISTENCY")
print("=" * 60)

due_dates = pd.to_datetime(
    retention_actions_df["Action_Due_Date"]
)

completion_dates = pd.to_datetime(
    retention_actions_df["Completion_Date"]
)

# Completion dates should not be earlier than due dates
completed_before_due = (
    (retention_actions_df["Action_Status"] == "Completed") &
    (completion_dates < due_dates)
).sum()

# Completion dates should not be later than today's date
completion_in_future = (
    completion_dates > pd.Timestamp.today().normalize()
).sum()

if completed_before_due == 0:
    print("PASS: No completed actions have completion dates before due dates")
else:
    print(f"FAIL: {completed_before_due} actions were completed before their due dates")

if completion_in_future == 0:
    print("PASS: No retention action completion dates are in the future")
else:
    print(f"FAIL: {completion_in_future} completion dates are in the future")

print("=" * 60)
print("Retention action date consistency validation completed.")


# ============================================================
# 17. RENEWAL DATE CONSISTENCY VALIDATION
# ============================================================

print("\nRENEWAL DATE CONSISTENCY VALIDATION")
print("=" * 60)

renewal_due_dates = pd.to_datetime(
    renewal_records_df["Renewal_Due_Date"]
)

renewal_decision_dates = pd.to_datetime(
    renewal_records_df["Renewal_Decision_Date"]
)

# Decisions should not occur before the renewal due date
decision_before_due = (
    renewal_decision_dates.notna() &
    (renewal_decision_dates < renewal_due_dates)
).sum()

# Decisions should not occur in the future
decision_in_future = (
    renewal_decision_dates >
    pd.Timestamp.today().normalize()
).sum()

if decision_before_due == 0:
    print("PASS: No renewal decisions occur before their due dates")
else:
    print(f"FAIL: {decision_before_due} renewal decisions occur before due dates")

if decision_in_future == 0:
    print("PASS: No renewal decisions are dated in the future")
else:
    print(f"FAIL: {decision_in_future} renewal decisions are dated in the future")

print("=" * 60)
print("Renewal date consistency validation completed.")


# ============================================================
# 18. CUSTOMER-SUBSCRIPTION RELATIONSHIP CONSISTENCY
# ============================================================

print("\nCUSTOMER-SUBSCRIPTION RELATIONSHIP CONSISTENCY")
print("=" * 60)

subscription_customer_map = subscriptions_df.set_index(
    "Subscription_ID"
)["Customer_ID"]

expected_customer_ids = (
    product_usage_df["Subscription_ID"]
    .map(subscription_customer_map)
)

mismatched_relationships = (
    product_usage_df["Customer_ID"] != expected_customer_ids
).sum()

if mismatched_relationships == 0:
    print("PASS: All Product Usage records match their subscription's customer")
else:
    print(
        f"FAIL: {mismatched_relationships} Product Usage records "
        "have mismatched customer-subscription relationships"
    )

print("=" * 60)
print("Customer-subscription relationship validation completed.")


# ============================================================
# 19. RENEWAL AND SUBSCRIPTION DATE ALIGNMENT
# ============================================================

print("\nRENEWAL AND SUBSCRIPTION DATE ALIGNMENT")
print("=" * 60)

subscription_end_dates = subscriptions_df.set_index(
    "Subscription_ID"
)["Subscription_End_Date"]

expected_renewal_dates = (
    renewal_records_df["Subscription_ID"]
    .map(subscription_end_dates)
)

actual_renewal_dates = pd.to_datetime(
    renewal_records_df["Renewal_Due_Date"]
)

expected_renewal_dates = pd.to_datetime(
    expected_renewal_dates
)

date_mismatches = (
    actual_renewal_dates != expected_renewal_dates
).sum()

if date_mismatches == 0:
    print("PASS: All renewal due dates match subscription end dates")
else:
    print(f"FAIL: {date_mismatches} renewal records have mismatched dates")

print("=" * 60)
print("Renewal and subscription date alignment validation completed.")

# ============================================================
# 20. SUPPORT AND RETENTION RELATIONSHIP CONSISTENCY
# ============================================================

print("\nSUPPORT AND RETENTION RELATIONSHIP CONSISTENCY")
print("=" * 60)

subscription_customer_map = subscriptions_df.set_index(
    "Subscription_ID"
)["Customer_ID"]


def validate_optional_subscription_relationship(dataset_name, dataframe):

    records_with_subscription = dataframe[
        dataframe["Subscription_ID"].notna()
    ]

    expected_customer_ids = (
        records_with_subscription["Subscription_ID"]
        .map(subscription_customer_map)
    )

    mismatches = (
        records_with_subscription["Customer_ID"] != expected_customer_ids
    ).sum()

    if mismatches == 0:
        print(
            f"PASS: {dataset_name} subscription and customer "
            "relationships are consistent"
        )
    else:
        print(
            f"FAIL: {dataset_name} has {mismatches} "
            "mismatched relationships"
        )


validate_optional_subscription_relationship(
    "Support Tickets",
    support_tickets_df
)

validate_optional_subscription_relationship(
    "Retention Actions",
    retention_actions_df
)

print("=" * 60)
print("Support and retention relationship validation completed.")


