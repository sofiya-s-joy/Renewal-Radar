
import streamlit as st
import mysql.connector
from mysql.connector import Error
from datetime import date, timedelta


st.title("Subscription Management")
st.caption(
    "Manage subscription records, customer associations, "
    "plans, billing and annual recurring revenue."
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


def get_options(column):
    allowed_columns = [
        "Subscription_Plan",
        "Subscription_Status",
        "Billing_Frequency"
    ]

    if column not in allowed_columns:
        raise ValueError("Invalid column selection.")

    rows = fetch_all(
        f"SELECT DISTINCT `{column}` AS value "
        f"FROM subscriptions ORDER BY `{column}`"
    )

    return [row["value"] for row in rows if row["value"] is not None]


try:
    subscriptions = fetch_all("""
        SELECT
            s.Subscription_ID,
            s.Customer_ID,
            c.Customer_Name,
            s.Subscription_Plan,
            s.Subscription_Start_Date,
            s.Subscription_End_Date,
            s.Subscription_Status,
            s.ARR,
            s.Billing_Frequency
        FROM subscriptions s
        LEFT JOIN customers c
            ON s.Customer_ID = c.Customer_ID
        ORDER BY s.Subscription_ID
    """)

    customers = fetch_all("""
        SELECT Customer_ID, Customer_Name
        FROM customers
        ORDER BY Customer_Name
    """)

    customer_map = {
        row["Customer_ID"]: row["Customer_Name"]
        for row in customers
    }

    plan_options = get_options("Subscription_Plan")
    status_options = get_options("Subscription_Status")
    billing_options = get_options("Billing_Frequency")

    st.success(
        f"Database connected | "
        f"{len(subscriptions):,} subscriptions available"
    )

    # -----------------------------------
    # SUBSCRIPTION SUMMARY
    # -----------------------------------

    total_arr = sum(
        float(row["ARR"] or 0)
        for row in subscriptions
    )

    active_arr = sum(
        float(row["ARR"] or 0)
        for row in subscriptions
        if str(row["Subscription_Status"]).strip().lower() == "active"
    )

    active_count = sum(
        1 for row in subscriptions
        if str(row["Subscription_Status"]).strip().lower() == "active"
    )

    col1, col2, col3, col4 = st.columns(4)

    col1.metric("Total Subscriptions", f"{len(subscriptions):,}")
    col2.metric("Active Subscriptions", f"{active_count:,}")
    col3.metric("Total ARR", f"₹{total_arr:,.2f}")
    col4.metric("Active ARR", f"₹{active_arr:,.2f}")

    st.divider()

    tab1, tab2, tab3 = st.tabs([
        "Search & View Subscriptions",
        "Add Subscription",
        "Update Subscription"
    ])

    # -----------------------------------
    # TAB 1: SEARCH AND VIEW
    # -----------------------------------

    with tab1:

        st.subheader("Search Subscription Records")

        search = st.text_input(
            "Search by Subscription ID, Customer ID or Customer Name",
            placeholder="Enter an ID or customer name"
        )

        search_text = search.strip().lower()

        filtered = [
            row for row in subscriptions
            if search_text in (
                str(row["Subscription_ID"]).lower()
                + " "
                + str(row["Customer_ID"]).lower()
                + " "
                + str(row["Customer_Name"] or "").lower()
            )
        ]

        st.write(f"Matching subscriptions: {len(filtered):,}")

        if filtered:

            display_columns = [
                "Subscription_ID",
                "Customer_ID",
                "Customer_Name",
                "Subscription_Plan",
                "Subscription_Status",
                "ARR",
                "Billing_Frequency"
            ]

            st.dataframe(
                [{key: row[key] for key in display_columns}
                 for row in filtered],
                hide_index=True,
                use_container_width=True
            )

            st.divider()
            st.subheader("Subscription Profile")

            selected_id = st.selectbox(
                "Select a subscription",
                options=[
                    row["Subscription_ID"]
                    for row in filtered
                ]
            )

            selected = next(
                row for row in subscriptions
                if row["Subscription_ID"] == selected_id
            )

            col1, col2 = st.columns(2)

            with col1:
                st.write("**Subscription ID:**",
                         selected["Subscription_ID"])
                st.write("**Subscription Plan:**",
                         selected["Subscription_Plan"])
                st.write("**Subscription Status:**",
                         selected["Subscription_Status"])
                st.write("**Billing Frequency:**",
                         selected["Billing_Frequency"])

            with col2:
                st.write("**Start Date:**",
                         selected["Subscription_Start_Date"])
                st.write("**End Date:**",
                         selected["Subscription_End_Date"])
                st.write("**ARR:**",
                         f"₹{float(selected['ARR']):,.2f}")

            st.divider()
            st.subheader("Associated Customer Information")

            st.write("**Customer ID:**", selected["Customer_ID"])
            st.write(
                "**Customer Name:**",
                selected["Customer_Name"] or "Not found"
            )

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

        else:
            st.info("No matching subscription records found.")

    # -----------------------------------
    # TAB 2: ADD SUBSCRIPTION
    # -----------------------------------

    with tab2:

        st.subheader("Add New Subscription")

        st.info(
            "Enter a unique Subscription ID and select "
            "an existing Customer."
        )

        with st.form("add_subscription_form"):

            subscription_id = st.text_input(
                "Subscription ID",
                max_chars=12
            )

            customer_id = st.selectbox(
                "Customer",
                options=list(customer_map.keys()),
                format_func=lambda cid:
                    f"{cid} - {customer_map[cid]}"
            )

            subscription_plan = st.selectbox(
                "Subscription Plan",
                options=plan_options
            )

            col1, col2 = st.columns(2)

            with col1:
                start_date = st.date_input(
                    "Subscription Start Date",
                    value=date.today()
                )

                subscription_status = st.selectbox(
                    "Subscription Status",
                    options=status_options
                )

            with col2:
                end_date = st.date_input(
                    "Subscription End Date",
                    value=date.today() + timedelta(days=365)
                )

                billing_frequency = st.selectbox(
                    "Billing Frequency",
                    options=billing_options
                )

            arr = st.number_input(
                "Annual Recurring Revenue (ARR)",
                min_value=0.0,
                value=10000.0,
                step=1000.0,
                format="%.2f"
            )

            submitted = st.form_submit_button(
                "Add Subscription",
                use_container_width=True
            )

            if submitted:

                if not subscription_id.strip():
                    st.error("Subscription ID is required.")

                elif len(subscription_id.strip()) > 12:
                    st.error("Subscription ID cannot exceed 12 characters.")

                elif start_date >= end_date:
                    st.error("End Date must be after Start Date.")

                else:
                    try:
                        execute_write("""
                            INSERT INTO subscriptions (
                                Subscription_ID,
                                Customer_ID,
                                Subscription_Plan,
                                Subscription_Start_Date,
                                Subscription_End_Date,
                                Subscription_Status,
                                ARR,
                                Billing_Frequency
                            )
                            VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
                        """, (
                            subscription_id.strip(),
                            customer_id,
                            subscription_plan,
                            start_date,
                            end_date,
                            subscription_status,
                            arr,
                            billing_frequency
                        ))

                        st.success("Subscription added successfully!")
                        st.rerun()

                    except Error as error:
                        st.error(f"Unable to add subscription: {error}")

    # -----------------------------------
    # TAB 3: UPDATE SUBSCRIPTION
    # -----------------------------------

    with tab3:

        st.subheader("Update Subscription Information")

        if not subscriptions:
            st.info("No subscriptions available to update.")

        else:

            update_id = st.selectbox(
                "Select subscription to update",
                options=[
                    row["Subscription_ID"]
                    for row in subscriptions
                ],
                key="update_subscription_selector"
            )

            existing = next(
                row for row in subscriptions
                if row["Subscription_ID"] == update_id
            )

            current_customer_index = list(customer_map.keys()).index(
                existing["Customer_ID"]
            )

            with st.form("update_subscription_form"):

                st.write("**Subscription ID:**", update_id)

                update_customer = st.selectbox(
                    "Customer",
                    options=list(customer_map.keys()),
                    index=current_customer_index,
                    format_func=lambda cid:
                        f"{cid} - {customer_map[cid]}"
                )

                update_plan = st.selectbox(
                    "Subscription Plan",
                    options=plan_options,
                    index=plan_options.index(
                        existing["Subscription_Plan"]
                    )
                )

                col1, col2 = st.columns(2)

                with col1:
                    update_start = st.date_input(
                        "Start Date",
                        value=existing["Subscription_Start_Date"]
                    )

                    update_status = st.selectbox(
                        "Subscription Status",
                        options=status_options,
                        index=status_options.index(
                            existing["Subscription_Status"]
                        )
                    )

                with col2:
                    update_end = st.date_input(
                        "End Date",
                        value=existing["Subscription_End_Date"]
                    )

                    update_billing = st.selectbox(
                        "Billing Frequency",
                        options=billing_options,
                        index=billing_options.index(
                            existing["Billing_Frequency"]
                        )
                    )

                update_arr = st.number_input(
                    "Annual Recurring Revenue (ARR)",
                    min_value=0.0,
                    value=float(existing["ARR"]),
                    step=1000.0,
                    format="%.2f"
                )

                update_submitted = st.form_submit_button(
                    "Save Subscription Changes",
                    use_container_width=True
                )

                if update_submitted:

                    if update_start >= update_end:
                        st.error(
                            "End Date must be after Start Date."
                        )

                    else:
                        try:
                            execute_write("""
                                UPDATE subscriptions
                                SET
                                    Customer_ID = %s,
                                    Subscription_Plan = %s,
                                    Subscription_Start_Date = %s,
                                    Subscription_End_Date = %s,
                                    Subscription_Status = %s,
                                    ARR = %s,
                                    Billing_Frequency = %s
                                WHERE Subscription_ID = %s
                            """, (
                                update_customer,
                                update_plan,
                                update_start,
                                update_end,
                                update_status,
                                update_arr,
                                update_billing,
                                update_id
                            ))

                            st.success(
                                "Subscription updated successfully!"
                            )
                            st.rerun()

                        except Error as error:
                            st.error(
                                f"Unable to update subscription: {error}"
                            )

except Error as error:
    st.error(f"Database connection or query error: {error}")

except Exception as error:
    st.error("Unable to load Subscription Management.")

    with st.expander("View technical error"):
        st.code(str(error))
