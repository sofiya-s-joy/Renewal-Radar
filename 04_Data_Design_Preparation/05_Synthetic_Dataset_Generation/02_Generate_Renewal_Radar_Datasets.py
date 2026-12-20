# ============================================================
# RENEWAL RADAR
# Synthetic Dataset Generation
# Project: VertexCloud Solutions
# ============================================================

import pandas as pd
import numpy as np
import random

from datetime import date, datetime, timedelta
from pathlib import Path

# ------------------------------------------------------------
# 1. CONFIGURATION
# ------------------------------------------------------------

RANDOM_SEED = 42

random.seed(RANDOM_SEED)
np.random.seed(RANDOM_SEED)

TODAY = date(2026, 12, 20)

BASE_DIR = Path(__file__).resolve().parent
OUTPUT_DIR = BASE_DIR / "Generated_Datasets"

OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

# Target dataset sizes

CUSTOMER_COUNT = 500
SUBSCRIPTION_COUNT = 600
PRODUCT_USAGE_COUNT = 7200
SUPPORT_TICKET_COUNT = 1000
INTERACTION_COUNT = 1500
RENEWAL_COUNT = 400
RETENTION_ACTION_COUNT = 400

# ------------------------------------------------------------
# 2. SYNTHETIC BUSINESS CATEGORIES
# ------------------------------------------------------------

INDUSTRIES = [
    "Information Technology",
    "Healthcare",
    "Finance",
    "Manufacturing",
    "Retail",
    "Education",
    "Telecommunications",
    "Logistics",
    "Professional Services",
    "Real Estate"
]

BUSINESS_SIZES = [
    "Small",
    "Medium",
    "Large",
    "Enterprise"
]

REGIONS = [
    "North India",
    "South India",
    "East India",
    "West India",
    "Central India",
    "International"
]

SUBSCRIPTION_PLANS = [
    "Basic",
    "Professional",
    "Enterprise"
]

BILLING_FREQUENCIES = [
    "Monthly",
    "Quarterly",
    "Annual"
]

SUBSCRIPTION_STATUSES = [
    "Active",
    "Expired",
    "Cancelled"
]

USAGE_TRENDS = [
    "Increasing",
    "Stable",
    "Declining"
]

TICKET_CATEGORIES = [
    "Technical Issue",
    "Billing Issue",
    "Product Functionality",
    "Account Access",
    "Integration Issue",
    "Performance Issue"
]

TICKET_PRIORITIES = [
    "Low",
    "Medium",
    "High",
    "Critical"
]

TICKET_STATUSES = [
    "Open",
    "In Progress",
    "Resolved",
    "Closed"
]

INTERACTION_CHANNELS = [
    "Email",
    "Phone",
    "Video Call",
    "Meeting"
]

INTERACTION_TYPES = [
    "Renewal Discussion",
    "Customer Check-in",
    "Product Feedback",
    "Issue Follow-up",
    "Account Review"
]

INTERACTION_OUTCOMES = [
    "Positive",
    "Neutral",
    "Negative",
    "Follow-up Required"
]

RENEWAL_OUTCOMES = [
    "Pending",
    "Renewed",
    "Not Renewed"
]

NON_RENEWAL_REASONS = [
    "Budget Constraints",
    "Product Dissatisfaction",
    "Low Product Adoption",
    "Competitor Selection",
    "Business Closure"
]

ACTION_PRIORITIES = [
    "Low",
    "Medium",
    "High",
    "Critical"
]

ACTION_STATUSES = [
    "Planned",
    "In Progress",
    "Completed",
    "Cancelled"
]

DEPARTMENTS = [
    "Customer Success",
    "Technical Support",
    "Sales",
    "Account Management"
]

# ------------------------------------------------------------
# 3. HELPER FUNCTIONS
# ------------------------------------------------------------

def random_date(start_date, end_date):
    """Generate a random date within the given range."""

    if start_date > end_date:
        raise ValueError("Start date cannot be after end date.")

    days = (end_date - start_date).days

    return start_date + timedelta(
        days=random.randint(0, days)
    )


def month_start(value):
    """Return the first day of a date's month."""

    return date(value.year, value.month, 1)


def add_months(value, months):
    """Add calendar months to a date."""

    month_index = value.month - 1 + months

    year = value.year + month_index // 12
    month = month_index % 12 + 1

    return date(year, month, 1)


def weighted_choice(values, weights):
    """Select a value using predefined probabilities."""

    return random.choices(
        values,
        weights=weights,
        k=1
    )[0]


print("Renewal Radar synthetic data generation initialized.")
print(f"Output folder: {OUTPUT_DIR}")


# ============================================================
# 1. CUSTOMERS DATASET
# ============================================================

customer_records = []

for i in range(1, CUSTOMER_COUNT + 1):

    customer_id = f"CUST{i:04d}"

    customer_records.append({
        "Customer_ID": customer_id,
        "Customer_Name": f"Customer {i:04d}",
        "Industry": random.choice(INDUSTRIES),
        "Business_Size": random.choice(BUSINESS_SIZES),
        "Region": random.choice(REGIONS),
        "Customer_Type": random.choice(["Customer", "Prospect"]),
        "Customer_Status": random.choice(["Active", "Inactive"]),
        "Customer_Creation_Date": random_date(
            date(2022, 1, 1), TODAY
        )
    })

customers_df = pd.DataFrame(customer_records)

customers_df.to_csv(
    OUTPUT_DIR / "Customers.csv",
    index=False
)

print("Customers dataset generated successfully.")
print(f"Customer records: {len(customers_df)}")


# ============================================================
# 2. SUBSCRIPTIONS DATASET
# ============================================================

subscription_records = []

customer_ids = customers_df["Customer_ID"].tolist()

for i in range(1, SUBSCRIPTION_COUNT + 1):

    subscription_id = f"SUB{i:04d}"
    customer_id = random.choice(customer_ids)

    plan = random.choice([
        "Basic",
        "Professional",
        "Enterprise"
    ])

    billing_frequency = random.choice([
        "Monthly",
        "Quarterly",
        "Annual"
    ])

    start_date = random_date(
        date(2023, 1, 1), TODAY
    )

    subscription_months = random.choice([12, 12, 24, 36])
    end_date = add_months(start_date, subscription_months)

    # Determine annual recurring revenue (ARR)
    if plan == "Basic":
        annual_price = random.randint(12000, 30000)
    elif plan == "Professional":
        annual_price = random.randint(36000, 90000)
    else:
        annual_price = random.randint(100000, 300000)

    if billing_frequency == "Monthly":
        arr = annual_price
    elif billing_frequency == "Quarterly":
        arr = annual_price
    else:
        arr = annual_price

    # Determine subscription status
    if random.random() < 0.08:
        subscription_status = "Cancelled"
    elif end_date < TODAY:
        subscription_status = "Expired"
    else:
        subscription_status = "Active"

    subscription_records.append({
        "Subscription_ID": subscription_id,
        "Customer_ID": customer_id,
        "Subscription_Plan": plan,
        "Subscription_Start_Date": start_date,
        "Subscription_End_Date": end_date,
        "Subscription_Status": subscription_status,
        "ARR": round(arr, 2),
        "Billing_Frequency": billing_frequency
    })

subscriptions_df = pd.DataFrame(subscription_records)

subscriptions_df.to_csv(
    OUTPUT_DIR / "Subscriptions.csv",
    index=False
)

print("Subscriptions dataset generated successfully.")
print(f"Subscription records: {len(subscriptions_df)}")


# ============================================================
# 3. PRODUCT USAGE DATASET
# ============================================================

usage_records = []

feature_names = [
    "Analytics",
    "Automation",
    "Reporting",
    "Integrations",
    "Collaboration"
]

reporting_months = [
    date(2026, month, 1)
    for month in range(1, 13)
]

for _, subscription in subscriptions_df.iterrows():

    subscription_id = subscription["Subscription_ID"]
    customer_id = subscription["Customer_ID"]

    usage_trend = random.choice([
        "Increasing",
        "Stable",
        "Declining"
    ])

    base_logins = random.randint(10, 50)
    base_users = random.randint(5, 100)
    base_features = random.randint(1, 5)

    for month_index, reporting_period in enumerate(reporting_months):

        usage_id = f"USAGE{len(usage_records) + 1:05d}"

        period_end = min(
            add_months(reporting_period, 1) - timedelta(days=1),
            TODAY,
            subscription["Subscription_End_Date"]
        )

        if (
            reporting_period < subscription["Subscription_Start_Date"]
            or reporting_period > subscription["Subscription_End_Date"]
        ):
            login_frequency = 0
            active_users = 0
            feature_usage = 0
            feature_adoption = None
            last_activity_date = None

        else:

            if usage_trend == "Increasing":
                trend_factor = 1 + (month_index * 0.05)
            elif usage_trend == "Declining":
                trend_factor = max(0.3, 1 - (month_index * 0.05))
            else:
                trend_factor = 1

            login_frequency = max(
                0, int(base_logins * trend_factor + random.randint(-5, 5))
            )

            active_users = max(
                0, int(base_users * trend_factor + random.randint(-5, 5))
            )

            feature_usage = max(
                0, int(base_features * trend_factor + random.randint(-1, 1))
            )

            adopted_features = random.sample(
                feature_names,
                k=random.randint(1, len(feature_names))
            )

            feature_adoption = ", ".join(adopted_features)

            last_activity_date = random_date(
                reporting_period,
                period_end
            )

        usage_records.append({
            "Usage_Record_ID": usage_id,
            "Customer_ID": customer_id,
            "Subscription_ID": subscription_id,
            "Reporting_Period": reporting_period,
            "Login_Frequency": login_frequency,
            "Active_Users": active_users,
            "Feature_Usage": feature_usage,
            "Feature_Adoption_Indicators": feature_adoption,
            "Usage_Trend": usage_trend,
            "Last_Activity_Date": last_activity_date
        })

product_usage_df = pd.DataFrame(usage_records)

product_usage_df.to_csv(
    OUTPUT_DIR / "Product_Usage.csv",
    index=False
)

print("Product Usage dataset generated successfully.")
print(f"Product Usage records: {len(product_usage_df)}")



# ============================================================
# 4. SUPPORT TICKETS DATASET
# ============================================================

support_ticket_records = []

customer_subscription_map = (
    subscriptions_df.groupby("Customer_ID")["Subscription_ID"]
    .apply(list)
    .to_dict()
)

for i in range(1, SUPPORT_TICKET_COUNT + 1):

    ticket_id = f"TICK{i:05d}"

    customer_id = random.choice(customer_ids)

    # Some tickets are not linked to a specific subscription
    if random.random() < 0.15:
        subscription_id = None
    else:
        available_subscriptions = customer_subscription_map.get(
            customer_id, []
        )

        subscription_id = (
            random.choice(available_subscriptions)
            if available_subscriptions else None
        )

    ticket_creation_date = random_date(
        date(2024, 1, 1), TODAY
    )

    ticket_category = random.choice([
        "Technical Issue",
        "Billing Issue",
        "Product Functionality",
        "Account Access",
        "Integration Issue",
        "Performance Issue"
    ])

    ticket_priority = random.choice([
        "Low",
        "Medium",
        "High",
        "Critical"
    ])

    ticket_status = random.choice([
        "Open",
        "In Progress",
        "Resolved",
        "Closed"
    ])

    resolution_date = None
    resolution_time = None
    customer_feedback = None

    if ticket_status in ["Resolved", "Closed"]:

        resolution_date = random_date(
            ticket_creation_date, TODAY
        )

        resolution_time = (
            resolution_date - ticket_creation_date
        ).days

        customer_feedback = random.choice([
            "Issue resolved satisfactorily",
            "Support response was helpful",
            "Resolution took longer than expected",
            "Partially satisfied with the resolution",
            "Very satisfied with the support"
        ])

    support_ticket_records.append({
        "Support_Ticket_ID": ticket_id,
        "Customer_ID": customer_id,
        "Subscription_ID": subscription_id,
        "Ticket_Creation_Date": ticket_creation_date,
        "Ticket_Category": ticket_category,
        "Ticket_Priority": ticket_priority,
        "Ticket_Status": ticket_status,
        "Resolution_Date": resolution_date,
        "Resolution_Time": resolution_time,
        "Customer_Feedback": customer_feedback
    })

support_tickets_df = pd.DataFrame(support_ticket_records)

support_tickets_df.to_csv(
    OUTPUT_DIR / "Support_Tickets.csv",
    index=False
)

print("Support Tickets dataset generated successfully.")
print(f"Support Ticket records: {len(support_tickets_df)}")


# ============================================================
# 5. CUSTOMER INTERACTIONS DATASET
# ============================================================

interaction_records = []

employee_names = [
    "Aarav Sharma",
    "Priya Nair",
    "Rahul Mehta",
    "Ananya Rao",
    "Vikram Singh",
    "Sneha Iyer",
    "Arjun Patel",
    "Kavya Menon",
    "Rohan Gupta",
    "Meera Joshi"
]

interaction_summaries = [
    "Discussed customer product adoption and usage.",
    "Reviewed upcoming subscription renewal requirements.",
    "Collected feedback about product functionality.",
    "Followed up on previously reported support issues.",
    "Discussed account performance and customer satisfaction.",
    "Reviewed customer concerns and potential improvements.",
    "Discussed opportunities for increased product adoption.",
    "Reviewed current subscription and service experience."
]

for i in range(1, INTERACTION_COUNT + 1):

    interaction_id = f"INT{i:05d}"

    customer_id = random.choice(customer_ids)

    interaction_date = random_date(
        date(2024, 1, 1), TODAY
    )

    interaction_channel = random.choice([
        "Email",
        "Phone",
        "Video Call",
        "Meeting"
    ])

    interaction_type = random.choice([
        "Renewal Discussion",
        "Customer Check-in",
        "Product Feedback",
        "Issue Follow-up",
        "Account Review"
    ])

    interaction_outcome = random.choice([
        "Positive",
        "Neutral",
        "Negative",
        "Follow-up Required"
    ])

    next_follow_up_date = None

    if interaction_outcome == "Follow-up Required":
        next_follow_up_date = interaction_date + timedelta(
            days=random.randint(2, 14)
        )

    interaction_records.append({
        "Interaction_ID": interaction_id,
        "Customer_ID": customer_id,
        "Interaction_Date": interaction_date,
        "Interaction_Channel": interaction_channel,
        "Interaction_Type": interaction_type,
        "Interaction_Summary": random.choice(interaction_summaries),
        "Responsible_Employee": random.choice(employee_names),
        "Interaction_Outcome": interaction_outcome,
        "Next_Follow_Up_Date": next_follow_up_date
    })

customer_interactions_df = pd.DataFrame(interaction_records)

customer_interactions_df.to_csv(
    OUTPUT_DIR / "Customer_Interactions.csv",
    index=False
)

print("Customer Interactions dataset generated successfully.")
print(f"Customer Interaction records: {len(customer_interactions_df)}")


# ============================================================
# 6. RENEWAL RECORDS DATASET
# ============================================================

renewal_records = []

# Select 400 different subscriptions for renewal tracking
renewal_subscriptions = subscriptions_df.sample(
    n=RENEWAL_COUNT,
    random_state=RANDOM_SEED
)

for i, (_, subscription) in enumerate(
    renewal_subscriptions.iterrows(), start=1
):

    renewal_id = f"REN{i:04d}"

    customer_id = subscription["Customer_ID"]
    subscription_id = subscription["Subscription_ID"]

    renewal_due_date = subscription["Subscription_End_Date"]

    renewal_arr = float(subscription["ARR"])

    renewal_decision_date = None
    non_renewal_reason = None

    # Past-due renewals receive a historical decision
    if renewal_due_date < TODAY:

        renewal_outcome = random.choices(
            ["Renewed", "Not Renewed"],
            weights=[75, 25],
            k=1
        )[0]

        renewal_decision_date = random_date(
            renewal_due_date, TODAY
        )

        if renewal_outcome == "Not Renewed":
            non_renewal_reason = random.choice([
                "Budget Constraints",
                "Product Dissatisfaction",
                "Low Product Adoption",
                "Competitor Selection",
                "Business Closure"
            ])

    else:

        renewal_outcome = "Pending"

    renewal_records.append({
        "Renewal_ID": renewal_id,
        "Customer_ID": customer_id,
        "Subscription_ID": subscription_id,
        "Renewal_Due_Date": renewal_due_date,
        "Renewal_Decision_Date": renewal_decision_date,
        "Renewal_Outcome": renewal_outcome,
        "Renewal_ARR": round(renewal_arr, 2),
        "Non_Renewal_Reason": non_renewal_reason
    })

renewal_records_df = pd.DataFrame(renewal_records)

renewal_records_df.to_csv(
    OUTPUT_DIR / "Renewal_Records.csv",
    index=False
)

print("Renewal Records dataset generated successfully.")
print(f"Renewal records: {len(renewal_records_df)}")


# ============================================================
# 7. RETENTION ACTIONS DATASET
# ============================================================

retention_action_records = []

retention_concerns = [
    "Declining product usage",
    "Low feature adoption",
    "Frequent technical support requests",
    "Unresolved customer complaints",
    "Upcoming subscription renewal",
    "Low customer engagement",
    "Billing concerns",
    "Negative customer feedback"
]

recommended_actions = [
    "Schedule a customer success review",
    "Arrange product training session",
    "Conduct a technical issue review",
    "Schedule a renewal discussion",
    "Provide product adoption guidance",
    "Arrange an account health assessment",
    "Escalate unresolved customer concerns",
    "Conduct a customer satisfaction follow-up"
]

action_outcomes = [
    "Customer concern addressed",
    "Product training completed",
    "Customer follow-up completed",
    "Issue escalated for further review",
    "Renewal discussion initiated",
    "Additional monitoring required"
]

for i in range(1, RETENTION_ACTION_COUNT + 1):

    action_id = f"ACT{i:04d}"

    customer_id = random.choice(customer_ids)

    # Some retention actions are linked to a subscription
    if random.random() < 0.85:

        available_subscriptions = customer_subscription_map.get(
            customer_id, []
        )

        subscription_id = (
            random.choice(available_subscriptions)
            if available_subscriptions else None
        )

    else:
        subscription_id = None

    action_priority = random.choice([
        "Low",
        "Medium",
        "High",
        "Critical"
    ])

    action_due_date = random_date(
        date(2025, 1, 1),
        TODAY
    )

    action_status = random.choices(
        ["Planned", "In Progress", "Completed", "Cancelled"],
        weights=[25, 25, 40, 10],
        k=1
    )[0]

    completion_date = None
    action_outcome = None

    if action_status == "Completed":

        completion_date = random_date(
            action_due_date,
            TODAY
        )

        action_outcome = random.choice(action_outcomes)

    elif action_status == "Cancelled":

        action_outcome = "Action cancelled"

    retention_action_records.append({
        "Retention_Action_ID": action_id,
        "Customer_ID": customer_id,
        "Subscription_ID": subscription_id,
        "Identified_Customer_Concern": random.choice(
            retention_concerns
        ),
        "Recommended_Action": random.choice(
            recommended_actions
        ),
        "Action_Priority": action_priority,
        "Assigned_Owner": random.choice(employee_names),
        "Department": random.choice([
            "Customer Success",
            "Technical Support",
            "Sales",
            "Account Management"
        ]),
        "Action_Due_Date": action_due_date,
        "Action_Status": action_status,
        "Completion_Date": completion_date,
        "Action_Outcome": action_outcome
    })

retention_actions_df = pd.DataFrame(retention_action_records)

retention_actions_df.to_csv(
    OUTPUT_DIR / "Retention_Actions.csv",
    index=False
)

print("Retention Actions dataset generated successfully.")
print(f"Retention Action records: {len(retention_actions_df)}")

