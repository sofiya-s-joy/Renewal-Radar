
import streamlit as st
import mysql.connector
from mysql.connector import Error
from datetime import date
import pandas as pd


st.title("Renewal Management")
st.caption(
    "Manage customer renewals, renewal decisions, "
    "due dates, outcomes and renewal revenue."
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


def get_distinct_values(column):
    allowed_columns = ["Renewal_Outcome"]

    if column not in allowed_columns:
        raise ValueError("Invalid column.")

    rows = fetch_all(
        f"""
        SELECT DISTINCT `{column}` AS value
        FROM renewal_records
        WHERE `{column}` IS NOT NULL
        ORDER BY `{column}`
        """
    )

    return [row["value"] for row in rows]


try:
    renewals = fetch_all("""
        SELECT
            r.Renewal_ID,
            r.Customer_ID,
            c.Customer_Name,
            r.Subscription_ID,
            s.Subscription_Plan,
            r.Renewal_Due_Date,
            r.Renewal_Decision_Date,
            r.Renewal_Outcome,
            r.Renewal_ARR,
            r.Non_Renewal_Reason
        FROM renewal_records r
        LEFT JOIN customers c
            ON r.Customer_ID = c.Customer_ID
        LEFT JOIN subscriptions s
            ON r.Subscription_ID = s.Subscription_ID
           AND r.Customer_ID = s.Customer_ID
        ORDER BY r.Renewal_Due_Date ASC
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

    outcome_options = get_distinct_values("Renewal_Outcome")

    if not outcome_options:
        outcome_options = [
            "Renewed",
            "Not Renewed",
            "Pending"
        ]

    customer_map = {
        row["Customer_ID"]: row["Customer_Name"]
        for row in customers
    }

    st.success(
        f"Database connected | "
        f"{len(renewals):,} renewal records available"
    )

    # -------------------------------------
    # RENEWAL SUMMARY
    # -------------------------------------

    total_records = len(renewals)

    renewed_count = sum(
        1 for row in renewals
        if str(row["Renewal_Outcome"]).strip().lower() == "renewed"
    )

    not_renewed_count = sum(
        1 for row in renewals
        if str(row["Renewal_Outcome"]).strip().lower()
        in ("not renewed", "not_renewed")
    )

    pending_count = sum(
        1 for row in renewals
        if str(row["Renewal_Outcome"]).strip().lower() == "pending"
    )

    total_renewal_arr = sum(
        float(row["Renewal_ARR"] or 0)
        for row in renewals
    )

    col1, col2, col3, col4 = st.columns(4)

    col1.metric(
        "Total Renewal Records",
        f"{total_records:,}"
    )

    col2.metric(
        "Renewed",
        f"{renewed_count:,}"
    )

    col3.metric(
        "Not Renewed",
        f"{not_renewed_count:,}"
    )

    col4.metric(
        "Pending",
        f"{pending_count:,}"
    )

    st.metric(
        "Total Renewal ARR",
        f"₹{total_renewal_arr:,.2f}"
    )

    st.divider()

    tab1, tab2, tab3 = st.tabs([
        "Search & View Renewals",
        "Add Renewal Record",
        "Update Renewal Record"
    ])

    # -------------------------------------
    # TAB 1: SEARCH AND VIEW
    # -------------------------------------

    with tab1:

        st.subheader("Search Renewal Records")

        search = st.text_input(
            "Search by Renewal ID, Customer ID, "
            "Subscription ID or Customer Name",
            placeholder="Enter an ID or customer name"
        )

        search_text = search.strip().lower()

        filtered = [
            row for row in renewals
            if search_text in (
                str(row["Renewal_ID"]).lower()
                + " "
                + str(row["Customer_ID"]).lower()
                + " "
                + str(row["Subscription_ID"]).lower()
                + " "
                + str(row["Customer_Name"] or "").lower()
            )
        ]

        st.write(f"Matching renewal records: {len(filtered):,}")

        if filtered:

            st.dataframe(
                filtered,
                hide_index=True,
                use_container_width=True
            )

            st.divider()
            st.subheader("Renewal Profile")

            selected_id = st.selectbox(
                "Select a Renewal ID",
                options=[
                    row["Renewal_ID"]
                    for row in filtered
                ]
            )

            selected = next(
                row for row in renewals
                if row["Renewal_ID"] == selected_id
            )

            col1, col2 = st.columns(2)

            with col1:
                st.write(
                    "**Renewal ID:**",
                    selected["Renewal_ID"]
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
                    "**Subscription Plan:**",
                    selected["Subscription_Plan"] or "Not available"
                )

            with col2:
                st.write(
                    "**Renewal Due Date:**",
                    selected["Renewal_Due_Date"]
                )
                st.write(
                    "**Renewal Decision Date:**",
                    selected["Renewal_Decision_Date"]
                    or "Not recorded"
                )
                st.write(
                    "**Renewal Outcome:**",
                    selected["Renewal_Outcome"]
                )
                st.write(
                    "**Renewal ARR:**",
                    f"₹{float(selected['Renewal_ARR']):,.2f}"
                )

            st.write("**Non-Renewal Reason:**")

            if selected["Non_Renewal_Reason"]:
                st.warning(selected["Non_Renewal_Reason"])
            else:
                st.info("No non-renewal reason recorded.")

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
                    Subscription_Start_Date,
                    Subscription_End_Date,
                    Subscription_Status,
                    ARR,
                    Billing_Frequency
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
                st.info("No matching subscription found.")

        else:
            st.info("No matching renewal records found.")

    # -------------------------------------
    # TAB 2: ADD RENEWAL RECORD
    # -------------------------------------

    with tab2:

        st.subheader("Add New Renewal Record")

        st.info(
            "Select an existing customer and one of their "
            "associated subscriptions."
        )

        selected_customer = st.selectbox(
            "Select Customer",
            options=list(customer_map.keys()),
            format_func=lambda cid:
                f"{cid} - {customer_map[cid]}",
            key="add_renewal_customer"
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

            with st.form("add_renewal_form"):

                renewal_id = st.text_input(
                    "Renewal ID",
                    max_chars=12
                )

                subscription_id = st.selectbox(
                    "Subscription",
                    options=valid_subscriptions
                )

                col1, col2 = st.columns(2)

                with col1:
                    due_date = st.date_input(
                        "Renewal Due Date",
                        value=date.today()
                    )

                    renewal_outcome = st.selectbox(
                        "Renewal Outcome",
                        options=outcome_options
                    )

                with col2:
                    has_decision_date = st.checkbox(
                        "Renewal Decision Date Available",
                        value=False
                    )

                    decision_date = st.date_input(
                        "Renewal Decision Date",
                        value=date.today()
                    )

                    renewal_arr = st.number_input(
                        "Renewal ARR",
                        min_value=0.0,
                        value=10000.0,
                        step=1000.0,
                        format="%.2f"
                    )

                non_renewal_reason = st.text_area(
                    "Non-Renewal Reason",
                    max_chars=255
                )

                submitted = st.form_submit_button(
                    "Add Renewal Record",
                    use_container_width=True
                )

                if submitted:

                    if not renewal_id.strip():
                        st.error("Renewal ID is required.")

                    elif len(renewal_id.strip()) > 12:
                        st.error("Renewal ID cannot exceed 12 characters.")

                    else:

                        final_decision_date = (
                            decision_date
                            if has_decision_date else None
                        )

                        final_reason = (
                            non_renewal_reason.strip() or None
                        )

                        try:
                            execute_write("""
                                INSERT INTO renewal_records (
                                    Renewal_ID,
                                    Customer_ID,
                                    Subscription_ID,
                                    Renewal_Due_Date,
                                    Renewal_Decision_Date,
                                    Renewal_Outcome,
                                    Renewal_ARR,
                                    Non_Renewal_Reason
                                )
                                VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
                            """, (
                                renewal_id.strip(),
                                selected_customer,
                                subscription_id,
                                due_date,
                                final_decision_date,
                                renewal_outcome,
                                renewal_arr,
                                final_reason
                            ))

                            st.success(
                                "Renewal record added successfully!"
                            )
                            st.rerun()

                        except Error as error:
                            st.error(
                                f"Unable to add renewal record: {error}"
                            )

    # -------------------------------------
    # TAB 3: UPDATE RENEWAL RECORD
    # -------------------------------------

    with tab3:

        st.subheader("Update Renewal Record")

        if not renewals:

            st.info("No renewal records are available.")

        else:

            update_id = st.selectbox(
                "Select Renewal Record to Update",
                options=[
                    row["Renewal_ID"]
                    for row in renewals
                ],
                key="update_renewal_selector"
            )

            existing = next(
                row for row in renewals
                if row["Renewal_ID"] == update_id
            )

            st.write("**Renewal ID:**", update_id)
            st.write("**Customer ID:**", existing["Customer_ID"])
            st.write("**Subscription ID:**", existing["Subscription_ID"])

            st.caption(
                "The existing Customer and Subscription relationships "
                "are preserved during updates."
            )

            with st.form("update_renewal_form"):

                col1, col2 = st.columns(2)

                with col1:
                    new_due_date = st.date_input(
                        "Renewal Due Date",
                        value=existing["Renewal_Due_Date"]
                    )

                    new_outcome = st.selectbox(
                        "Renewal Outcome",
                        options=outcome_options,
                        index=outcome_options.index(
                            existing["Renewal_Outcome"]
                        )
                    )

                    has_new_decision_date = st.checkbox(
                        "Renewal Decision Date Available",
                        value=(
                            existing["Renewal_Decision_Date"] is not None
                        )
                    )

                    new_decision_date = st.date_input(
                        "Renewal Decision Date",
                        value=(
                            existing["Renewal_Decision_Date"]
                            or date.today()
                        )
                    )

                with col2:
                    new_arr = st.number_input(
                        "Renewal ARR",
                        min_value=0.0,
                        value=float(existing["Renewal_ARR"]),
                        step=1000.0,
                        format="%.2f"
                    )

                    new_reason = st.text_area(
                        "Non-Renewal Reason",
                        value=existing["Non_Renewal_Reason"] or "",
                        max_chars=255
                    )

                update_submitted = st.form_submit_button(
                    "Save Renewal Changes",
                    use_container_width=True
                )

                if update_submitted:

                    final_decision_date = (
                        new_decision_date
                        if has_new_decision_date else None
                    )

                    try:
                        execute_write("""
                            UPDATE renewal_records
                            SET
                                Renewal_Due_Date = %s,
                                Renewal_Decision_Date = %s,
                                Renewal_Outcome = %s,
                                Renewal_ARR = %s,
                                Non_Renewal_Reason = %s
                            WHERE Renewal_ID = %s
                        """, (
                            new_due_date,
                            final_decision_date,
                            new_outcome,
                            new_arr,
                            new_reason.strip() or None,
                            update_id
                        ))

                        st.success(
                            "Renewal record updated successfully!"
                        )
                        st.rerun()

                    except Error as error:
                        st.error(
                            f"Unable to update renewal record: {error}"
                        )

    # -------------------------------------
    # RENEWAL OUTCOME DISTRIBUTION
    # -------------------------------------

    st.divider()
    st.header("Renewal Outcome Distribution")

    outcome_data = fetch_all("""
        SELECT
            Renewal_Outcome,
            COUNT(*) AS Total_Records
        FROM renewal_records
        GROUP BY Renewal_Outcome
        ORDER BY Total_Records DESC
    """)

    if outcome_data:

        outcome_df = pd.DataFrame(outcome_data)

        st.bar_chart(
            outcome_df.set_index("Renewal_Outcome")["Total_Records"]
        )

except Error as error:
    st.error(f"Database connection or query error: {error}")

except Exception as error:
    st.error("Unable to load Renewal Management.")

    with st.expander("View technical error"):
        st.code(str(error))
