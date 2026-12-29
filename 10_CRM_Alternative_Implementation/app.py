
import streamlit as st
import mysql.connector
import pandas as pd

st.set_page_config(
    page_title="Renewal Radar CRM",
    page_icon="🔎",
    layout="wide"
)

TABLES = [
    "customers",
    "subscriptions",
    "product_usage",
    "support_tickets",
    "customer_interactions",
    "renewal_records",
    "retention_actions"
]


def load_dashboard_data():
    config = st.secrets["mysql"]

    connection = mysql.connector.connect(
        host=config["host"],
        port=int(config["port"]),
        user=config["user"],
        password=config["password"],
        database=config["database"],
        connection_timeout=10
    )

    cursor = connection.cursor(dictionary=True)

    try:
        # Verify database connection
        cursor.execute("SELECT DATABASE() AS database_name")
        database_name = cursor.fetchone()["database_name"]

        # Count records in all seven tables
        inventory = []

        for table in TABLES:
            cursor.execute(
                f"SELECT COUNT(*) AS total FROM `{table}`"
            )
            count = cursor.fetchone()["total"]

            inventory.append({
                "Table": table.replace("_", " ").title(),
                "Records": count
            })

        # Calculate subscription ARR
        cursor.execute("""
            SELECT
                COALESCE(SUM(ARR), 0) AS total_arr,
                COALESCE(
                    SUM(
                        CASE
                            WHEN LOWER(TRIM(Subscription_Status)) = 'active'
                            THEN ARR
                            ELSE 0
                        END
                    ), 0
                ) AS active_arr
            FROM subscriptions
        """)
        arr_data = cursor.fetchone()

        # Customer status distribution
        cursor.execute("""
            SELECT Customer_Status AS category,
                   COUNT(*) AS total
            FROM customers
            GROUP BY Customer_Status
            ORDER BY total DESC
        """)
        customer_status = cursor.fetchall()

        # Subscription status distribution
        cursor.execute("""
            SELECT Subscription_Status AS category,
                   COUNT(*) AS total
            FROM subscriptions
            GROUP BY Subscription_Status
            ORDER BY total DESC
        """)
        subscription_status = cursor.fetchall()

        # Renewal outcome distribution
        cursor.execute("""
            SELECT Renewal_Outcome AS category,
                   COUNT(*) AS total
            FROM renewal_records
            GROUP BY Renewal_Outcome
            ORDER BY total DESC
        """)
        renewal_outcomes = cursor.fetchall()

        # Upcoming and historical renewal records
        cursor.execute("""
            SELECT
                Renewal_ID,
                Customer_ID,
                Subscription_ID,
                Renewal_Due_Date,
                Renewal_Outcome,
                Renewal_ARR
            FROM renewal_records
            ORDER BY Renewal_Due_Date ASC
            LIMIT 10
        """)
        upcoming_renewals = cursor.fetchall()

        return {
            "database": database_name,
            "inventory": inventory,
            "arr": arr_data,
            "customer_status": customer_status,
            "subscription_status": subscription_status,
            "renewal_outcomes": renewal_outcomes,
            "renewals": upcoming_renewals
        }

    finally:
        cursor.close()
        connection.close()


# Application heading
st.title("🔎 Renewal Radar")
st.subheader("Customer Success & Renewal Intelligence CRM")

st.caption(
    "Centralized customer, subscription, usage, "
    "support and renewal management."
)

st.divider()

# Load database information
try:
    data = load_dashboard_data()

    st.success(
        f"Connected to MySQL database: {data['database']}"
    )

    # Main KPI cards
    inventory = {
        item["Table"].lower().replace(" ", "_"): item["Records"]
        for item in data["inventory"]
    }

    col1, col2, col3, col4 = st.columns(4)

    col1.metric(
        "Total Customers",
        f"{inventory['customers']:,}"
    )

    col2.metric(
        "Total Subscriptions",
        f"{inventory['subscriptions']:,}"
    )

    col3.metric(
        "Total ARR",
        f"{float(data['arr']['total_arr']):,.2f}"
    )

    col4.metric(
        "Renewal Records",
        f"{inventory['renewal_records']:,}"
    )

    st.divider()

    # Additional business indicators
    st.header("Business Overview")

    col1, col2, col3, col4 = st.columns(4)

    col1.metric(
        "Active ARR",
        f"{float(data['arr']['active_arr']):,.2f}"
    )

    col2.metric(
        "Product Usage Records",
        f"{inventory['product_usage']:,}"
    )

    col3.metric(
        "Support Tickets",
        f"{inventory['support_tickets']:,}"
    )

    col4.metric(
        "Retention Actions",
        f"{inventory['retention_actions']:,}"
    )

    st.divider()

    # Distribution charts
    st.header("Customer & Subscription Insights")

    col1, col2 = st.columns(2)

    with col1:
        st.subheader("Customer Status")

        df = pd.DataFrame(data["customer_status"])

        if not df.empty:
            st.bar_chart(
                df.set_index("category")["total"]
            )
        else:
            st.info("No customer status data available.")

    with col2:
        st.subheader("Subscription Status")

        df = pd.DataFrame(data["subscription_status"])

        if not df.empty:
            st.bar_chart(
                df.set_index("category")["total"]
            )
        else:
            st.info("No subscription status data available.")

    st.divider()

    # Renewal insights
    st.header("Renewal Intelligence")

    df = pd.DataFrame(data["renewal_outcomes"])

    if not df.empty:
        st.subheader("Renewal Outcome Distribution")

        st.bar_chart(
            df.set_index("category")["total"]
        )

    st.subheader("Renewal Records")

    renewal_df = pd.DataFrame(data["renewals"])

    if not renewal_df.empty:
        st.dataframe(
            renewal_df,
            hide_index=True,
            use_container_width=True
        )
    else:
        st.info("No renewal records available.")

    st.divider()

    # Full database inventory
    st.header("Database Inventory")

    inventory_df = pd.DataFrame(data["inventory"])

    st.dataframe(
        inventory_df,
        hide_index=True,
        use_container_width=True
    )

    st.caption(
        "Renewal Radar CRM | MySQL Database | "
        "Synthetic Business Dataset"
    )

except Exception as error:
    st.error("Unable to load the CRM dashboard.")

    with st.expander("View technical error"):
        st.code(str(error))
