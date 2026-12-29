
import streamlit as st
import mysql.connector
from mysql.connector import Error
from datetime import date
import pandas as pd


st.title("Product Usage Management")
st.caption(
    "Monitor customer engagement, product activity, "
    "feature adoption and usage trends."
)


def get_connection():
    config = st.secrets["mysql"]

    return mysql.connector.connect(
        host=config["host"],
        port=int(config["port"]),
        user=config["user"],
        password=config["password"],
        database=config["database"],
        connection_timeout=10
    )


def fetch_all(query, params=None):
    connection = get_connection()
    cursor = connection.cursor(dictionary=True)

    try:
        cursor.execute(query, params or ())
        return cursor.fetchall()
    finally:
        cursor.close()
        connection.close()


def execute_write(query, params):
    connection = get_connection()
    cursor = connection.cursor()

    try:
        cursor.execute(query, params)
        connection.commit()
        return cursor.rowcount
    except Exception:
        connection.rollback()
        raise
    finally:
        cursor.close()
        connection.close()


try:
    usage_records = fetch_all("""
        SELECT
            p.Usage_Record_ID,
            p.Customer_ID,
            c.Customer_Name,
            p.Subscription_ID,
            p.Reporting_Period,
            p.Login_Frequency,
            p.Active_Users,
            p.Feature_Usage,
            p.Feature_Adoption_Indicators,
            p.Usage_Trend,
            p.Last_Activity_Date
        FROM product_usage p
        LEFT JOIN customers c
            ON p.Customer_ID = c.Customer_ID
        ORDER BY p.Reporting_Period DESC
    """)

    customers = fetch_all("""
        SELECT Customer_ID, Customer_Name
        FROM customers
        ORDER BY Customer_Name
    """)

    subscriptions = fetch_all("""
        SELECT Subscription_ID, Customer_ID
        FROM subscriptions
        ORDER BY Subscription_ID
    """)

    trends = fetch_all("""
        SELECT DISTINCT Usage_Trend
        FROM product_usage
        WHERE Usage_Trend IS NOT NULL
        ORDER BY Usage_Trend
    """)

    trend_options = [row["Usage_Trend"] for row in trends]

    if not trend_options:
        trend_options = ["Increasing", "Stable", "Declining"]

    customer_map = {
        row["Customer_ID"]: row["Customer_Name"]
        for row in customers
    }

    subscription_map = {
        row["Subscription_ID"]: row["Customer_ID"]
        for row in subscriptions
    }

    st.success(
        f"Database connected | "
        f"{len(usage_records):,} usage records available"
    )

    # --------------------------------
    # PRODUCT USAGE SUMMARY
    # --------------------------------

    distinct_customers = len({
        row["Customer_ID"] for row in usage_records
    })

    average_logins = (
        sum(row["Login_Frequency"] for row in usage_records)
        / len(usage_records)
        if usage_records else 0
    )

    col1, col2, col3, col4 = st.columns(4)

    col1.metric(
        "Total Usage Records",
        f"{len(usage_records):,}"
    )

    col2.metric(
        "Customers with Usage",
        f"{distinct_customers:,}"
    )

    col3.metric(
        "Average Login Frequency",
        f"{average_logins:.2f}"
    )

    col4.metric(
        "Usage Trends",
        f"{len(trend_options)}"
    )

    st.divider()

    tab1, tab2, tab3 = st.tabs([
        "Search & View Usage",
        "Add Usage Record",
        "Update Usage Record"
    ])

    # --------------------------------
    # TAB 1: SEARCH AND VIEW
    # --------------------------------

    with tab1:

        st.subheader("Search Product Usage Records")

        search = st.text_input(
            "Search by Usage Record ID, Customer ID, "
            "Subscription ID or Customer Name",
            placeholder="Enter an ID or customer name"
        )

        search_text = search.strip().lower()

        filtered = [
            row for row in usage_records
            if search_text in (
                str(row["Usage_Record_ID"]).lower()
                + " "
                + str(row["Customer_ID"]).lower()
                + " "
                + str(row["Subscription_ID"]).lower()
                + " "
                + str(row["Customer_Name"] or "").lower()
            )
        ]

        st.write(f"Matching records: {len(filtered):,}")

        if filtered:

            st.dataframe(
                filtered,
                hide_index=True,
                use_container_width=True
            )

            st.divider()
            st.subheader("Product Usage Profile")

            selected_id = st.selectbox(
                "Select a Usage Record ID",
                options=[
                    row["Usage_Record_ID"]
                    for row in filtered
                ]
            )

            selected = next(
                row for row in usage_records
                if row["Usage_Record_ID"] == selected_id
            )

            col1, col2 = st.columns(2)

            with col1:
                st.write(
                    "**Usage Record ID:**",
                    selected["Usage_Record_ID"]
                )
                st.write(
                    "**Customer ID:**",
                    selected["Customer_ID"]
                )
                st.write(
                    "**Customer Name:**",
                    selected["Customer_Name"]
                )
                st.write(
                    "**Subscription ID:**",
                    selected["Subscription_ID"]
                )
                st.write(
                    "**Reporting Period:**",
                    selected["Reporting_Period"]
                )

            with col2:
                st.write(
                    "**Login Frequency:**",
                    selected["Login_Frequency"]
                )
                st.write(
                    "**Active Users:**",
                    selected["Active_Users"]
                )
                st.write(
                    "**Feature Usage:**",
                    selected["Feature_Usage"]
                )
                st.write(
                    "**Usage Trend:**",
                    selected["Usage_Trend"]
                )
                st.write(
                    "**Last Activity Date:**",
                    selected["Last_Activity_Date"]
                    or "Not available"
                )

            st.write(
                "**Feature Adoption Indicators:**",
                selected["Feature_Adoption_Indicators"]
                or "Not available"
            )

            st.divider()
            st.subheader("Associated Customer Information")

            customer_details = fetch_all("""
                SELECT
                    Customer_ID,
                    Customer_Name,
                    Industry,
                    Business_Size,
                    Region,
                    Customer_Type,
                    Customer_Status
                FROM customers
                WHERE Customer_ID = %s
            """, (selected["Customer_ID"],))

            if customer_details:
                st.dataframe(
                    customer_details,
                    hide_index=True,
                    use_container_width=True
                )

            st.subheader("Associated Subscription Information")

            subscription_details = fetch_all("""
                SELECT
                    Subscription_ID,
                    Subscription_Plan,
                    Subscription_Status,
                    ARR,
                    Billing_Frequency,
                    Subscription_Start_Date,
                    Subscription_End_Date
                FROM subscriptions
                WHERE Subscription_ID = %s
                  AND Customer_ID = %s
            """, (
                selected["Subscription_ID"],
                selected["Customer_ID"]
            ))

            if subscription_details:
                st.dataframe(
                    subscription_details,
                    hide_index=True,
                    use_container_width=True
                )
            else:
                st.info("No associated subscription found.")

        else:
            st.info("No matching usage records found.")

    # --------------------------------
    # TAB 2: ADD USAGE RECORD
    # --------------------------------

    with tab2:

        st.subheader("Add New Product Usage Record")

        st.info(
            "Select an existing customer and one of their "
            "associated subscriptions."
        )

        selected_customer = st.selectbox(
            "Select Customer",
            options=list(customer_map.keys()),
            format_func=lambda cid:
                f"{cid} - {customer_map[cid]}",
                key="add_usage_customer"
        )

        valid_subscriptions = [
            row["Subscription_ID"]
            for row in subscriptions
            if row["Customer_ID"] == selected_customer
        ]

        if not valid_subscriptions:

            st.warning(
                "This customer has no associated subscriptions."
            )

        else:

            with st.form("add_usage_form"):

                usage_id = st.text_input(
                    "Usage Record ID",
                    max_chars=12
                )

                subscription_id = st.selectbox(
                    "Subscription",
                    options=valid_subscriptions
                )

                col1, col2 = st.columns(2)

                with col1:
                    reporting_period = st.date_input(
                        "Reporting Period",
                        value=date.today()
                    )

                    login_frequency = st.number_input(
                        "Login Frequency",
                        min_value=0,
                        value=0,
                        step=1
                    )

                    active_users = st.number_input(
                        "Active Users",
                        min_value=0,
                        value=0,
                        step=1
                    )

                with col2:
                    feature_usage = st.number_input(
                        "Feature Usage",
                        min_value=0,
                        value=0,
                        step=1
                    )

                    usage_trend = st.selectbox(
                        "Usage Trend",
                        options=trend_options
                    )

                    has_last_activity = st.checkbox(
                        "Last Activity Date Available",
                        value=True
                    )

                last_activity_date = None

                if has_last_activity:
                    last_activity_date = st.date_input(
                        "Last Activity Date",
                        value=date.today()
                    )

                feature_indicators = st.text_area(
                    "Feature Adoption Indicators",
                    max_chars=255
                )

                submitted = st.form_submit_button(
                    "Add Usage Record",
                    use_container_width=True
                )

                if submitted:

                    if not usage_id.strip():
                        st.error("Usage Record ID is required.")

                    elif len(usage_id.strip()) > 12:
                        st.error(
                            "Usage Record ID cannot exceed 12 characters."
                        )

                    else:
                        try:
                            execute_write("""
                                INSERT INTO product_usage (
                                    Usage_Record_ID,
                                    Customer_ID,
                                    Subscription_ID,
                                    Reporting_Period,
                                    Login_Frequency,
                                    Active_Users,
                                    Feature_Usage,
                                    Feature_Adoption_Indicators,
                                    Usage_Trend,
                                    Last_Activity_Date
                                )
                                VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
                            """, (
                                usage_id.strip(),
                                selected_customer,
                                subscription_id,
                                reporting_period,
                                login_frequency,
                                active_users,
                                feature_usage,
                                feature_indicators.strip() or None,
                                usage_trend,
                                last_activity_date
                            ))

                            st.success(
                                "Product usage record added successfully!"
                            )
                            st.rerun()

                        except Error as error:
                            st.error(
                                f"Unable to add usage record: {error}"
                            )

    # --------------------------------
    # TAB 3: UPDATE USAGE RECORD
    # --------------------------------

    with tab3:

        st.subheader("Update Product Usage Record")

        if not usage_records:

            st.info("No usage records are available.")

        else:

            update_id = st.selectbox(
                "Select Usage Record to Update",
                options=[
                    row["Usage_Record_ID"]
                    for row in usage_records
                ],
                key="update_usage_selector"
            )

            existing = next(
                row for row in usage_records
                if row["Usage_Record_ID"] == update_id
            )

            st.caption(
                "Usage Record ID, Customer ID and Subscription ID "
                "are preserved to protect existing relationships."
            )

            st.write(
                f"**Customer:** "
                f"{existing['Customer_ID']} - "
                f"{existing['Customer_Name']}"
            )

            st.write(
                f"**Subscription ID:** "
                f"{existing['Subscription_ID']}"
            )

            with st.form("update_usage_form"):

                col1, col2 = st.columns(2)

                with col1:
                    new_reporting_period = st.date_input(
                        "Reporting Period",
                        value=existing["Reporting_Period"]
                    )

                    new_login_frequency = st.number_input(
                        "Login Frequency",
                        min_value=0,
                        value=int(existing["Login_Frequency"]),
                        step=1
                    )

                    new_active_users = st.number_input(
                        "Active Users",
                        min_value=0,
                        value=int(existing["Active_Users"]),
                        step=1
                    )

                with col2:
                    new_feature_usage = st.number_input(
                        "Feature Usage",
                        min_value=0,
                        value=int(existing["Feature_Usage"]),
                        step=1
                    )

                    new_usage_trend = st.selectbox(
                        "Usage Trend",
                        options=trend_options,
                        index=trend_options.index(
                            existing["Usage_Trend"]
                        )
                    )

                    has_new_activity = st.checkbox(
                        "Last Activity Date Available",
                        value=(
                            existing["Last_Activity_Date"] is not None
                        )
                    )

                new_last_activity = None

                if has_new_activity:
                    new_last_activity = st.date_input(
                        "Last Activity Date",
                        value=(
                            existing["Last_Activity_Date"]
                            or date.today()
                        )
                    )

                new_indicators = st.text_area(
                    "Feature Adoption Indicators",
                    value=(
                        existing["Feature_Adoption_Indicators"] or ""
                    ),
                    max_chars=255
                )

                update_submitted = st.form_submit_button(
                    "Save Usage Changes",
                    use_container_width=True
                )

                if update_submitted:

                    try:
                        execute_write("""
                            UPDATE product_usage
                            SET
                                Reporting_Period = %s,
                                Login_Frequency = %s,
                                Active_Users = %s,
                                Feature_Usage = %s,
                                Feature_Adoption_Indicators = %s,
                                Usage_Trend = %s,
                                Last_Activity_Date = %s
                            WHERE Usage_Record_ID = %s
                        """, (
                            new_reporting_period,
                            new_login_frequency,
                            new_active_users,
                            new_feature_usage,
                            new_indicators.strip() or None,
                            new_usage_trend,
                            new_last_activity,
                            update_id
                        ))

                        st.success(
                            "Product usage record updated successfully!"
                        )
                        st.rerun()

                    except Error as error:
                        st.error(
                            f"Unable to update usage record: {error}"
                        )

    # --------------------------------
    # USAGE TREND SUMMARY
    # --------------------------------

    st.divider()
    st.header("Product Usage Trend Distribution")

    trend_data = fetch_all("""
        SELECT
            Usage_Trend,
            COUNT(*) AS Total_Records
        FROM product_usage
        GROUP BY Usage_Trend
        ORDER BY Total_Records DESC
    """)

    if trend_data:
        trend_df = pd.DataFrame(trend_data)

        st.bar_chart(
            trend_df.set_index("Usage_Trend")["Total_Records"]
        )

except Error as error:
    st.error(f"Database connection or query error: {error}")

except Exception as error:
    st.error("Unable to load Product Usage Management.")

    with st.expander("View technical error"):
        st.code(str(error))
