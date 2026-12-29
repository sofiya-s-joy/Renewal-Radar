
import streamlit as st
import mysql.connector
from mysql.connector import Error
from datetime import date
import pandas as pd


st.title("Retention Action Management")
st.caption(
    "Manage customer concerns, recommended retention actions, "
    "priorities, ownership and completion status."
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
    allowed_columns = [
        "Action_Priority",
        "Department",
        "Action_Status"
    ]

    if column not in allowed_columns:
        raise ValueError("Invalid column.")

    rows = fetch_all(
        f"""
        SELECT DISTINCT `{column}` AS value
        FROM retention_actions
        WHERE `{column}` IS NOT NULL
        ORDER BY `{column}`
        """
    )

    return [row["value"] for row in rows]


try:
    actions = fetch_all("""
        SELECT
            r.Retention_Action_ID,
            r.Customer_ID,
            c.Customer_Name,
            r.Subscription_ID,
            s.Subscription_Plan,
            r.Identified_Customer_Concern,
            r.Recommended_Action,
            r.Action_Priority,
            r.Assigned_Owner,
            r.Department,
            r.Action_Due_Date,
            r.Action_Status,
            r.Completion_Date,
            r.Action_Outcome
        FROM retention_actions r
        LEFT JOIN customers c
            ON r.Customer_ID = c.Customer_ID
        LEFT JOIN subscriptions s
            ON r.Subscription_ID = s.Subscription_ID
           AND r.Customer_ID = s.Customer_ID
        ORDER BY r.Action_Due_Date ASC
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

    priority_options = get_distinct_values("Action_Priority")
    department_options = get_distinct_values("Department")
    status_options = get_distinct_values("Action_Status")

    customer_map = {
        row["Customer_ID"]: row["Customer_Name"]
        for row in customers
    }

    st.success(
        f"Database connected | "
        f"{len(actions):,} retention actions available"
    )

    # -------------------------------------
    # RETENTION ACTION SUMMARY
    # -------------------------------------

    total_actions = len(actions)

    completed_actions = sum(
        1 for row in actions
        if str(row["Action_Status"]).strip().lower() == "completed"
    )

    today = date.today()

    overdue_actions = sum(
        1 for row in actions
        if (
            row["Action_Due_Date"] < today
            and str(row["Action_Status"]).strip().lower()
            not in ("completed", "closed", "cancelled", "canceled")
        )
    )

    customers_with_actions = len({
        row["Customer_ID"] for row in actions
    })

    col1, col2, col3, col4 = st.columns(4)

    col1.metric(
        "Total Retention Actions",
        f"{total_actions:,}"
    )

    col2.metric(
        "Completed Actions",
        f"{completed_actions:,}"
    )

    col3.metric(
        "Past-Due Actions",
        f"{overdue_actions:,}"
    )

    col4.metric(
        "Customers with Actions",
        f"{customers_with_actions:,}"
    )

    st.divider()

    tab1, tab2, tab3 = st.tabs([
        "Search & View Actions",
        "Add Retention Action",
        "Update Retention Action"
    ])

    # -------------------------------------
    # TAB 1: SEARCH AND VIEW
    # -------------------------------------

    with tab1:

        st.subheader("Search Retention Actions")

        search = st.text_input(
            "Search by Action ID, Customer ID, "
            "Subscription ID, Customer Name or Assigned Owner",
            placeholder="Enter an ID, name or owner"
        )

        search_text = search.strip().lower()

        filtered = [
            row for row in actions
            if search_text in (
                str(row["Retention_Action_ID"]).lower()
                + " "
                + str(row["Customer_ID"]).lower()
                + " "
                + str(row["Subscription_ID"] or "").lower()
                + " "
                + str(row["Customer_Name"] or "").lower()
                + " "
                + str(row["Assigned_Owner"]).lower()
                + " "
                + str(row["Identified_Customer_Concern"]).lower()
            )
        ]

        st.write(f"Matching actions: {len(filtered):,}")

        if filtered:

            st.dataframe(
                filtered,
                hide_index=True,
                use_container_width=True
            )

            st.divider()
            st.subheader("Retention Action Profile")

            selected_id = st.selectbox(
                "Select a Retention Action ID",
                options=[
                    row["Retention_Action_ID"]
                    for row in filtered
                ]
            )

            selected = next(
                row for row in actions
                if row["Retention_Action_ID"] == selected_id
            )

            col1, col2 = st.columns(2)

            with col1:
                st.write(
                    "**Retention Action ID:**",
                    selected["Retention_Action_ID"]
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
                    selected["Subscription_ID"] or "Not associated"
                )
                st.write(
                    "**Action Priority:**",
                    selected["Action_Priority"]
                )
                st.write(
                    "**Department:**",
                    selected["Department"]
                )

            with col2:
                st.write(
                    "**Assigned Owner:**",
                    selected["Assigned_Owner"]
                )
                st.write(
                    "**Action Due Date:**",
                    selected["Action_Due_Date"]
                )
                st.write(
                    "**Action Status:**",
                    selected["Action_Status"]
                )
                st.write(
                    "**Completion Date:**",
                    selected["Completion_Date"] or "Not completed"
                )

            st.divider()

            st.subheader("Identified Customer Concern")
            st.info(selected["Identified_Customer_Concern"])

            st.subheader("Recommended Retention Action")
            st.write(selected["Recommended_Action"])

            st.subheader("Action Outcome")

            if selected["Action_Outcome"]:
                st.success(selected["Action_Outcome"])
            else:
                st.info("No action outcome recorded yet.")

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

            if selected["Subscription_ID"]:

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
            st.info("No matching retention actions found.")

    # -------------------------------------
    # TAB 2: ADD RETENTION ACTION
    # -------------------------------------

    with tab2:

        st.subheader("Add New Retention Action")

        selected_customer = st.selectbox(
            "Select Customer",
            options=list(customer_map.keys()),
            format_func=lambda cid:
                f"{cid} - {customer_map[cid]}",
            key="add_retention_customer"
        )

        valid_subscriptions = [
            row["Subscription_ID"]
            for row in subscriptions
            if row["Customer_ID"] == selected_customer
        ]

        subscription_options = [None] + valid_subscriptions

        with st.form("add_retention_form"):

            action_id = st.text_input(
                "Retention Action ID",
                max_chars=12
            )

            subscription_id = st.selectbox(
                "Associated Subscription (Optional)",
                options=subscription_options,
                format_func=lambda sid:
                    "No subscription" if sid is None else sid
            )

            col1, col2 = st.columns(2)

            with col1:
                concern = st.text_area(
                    "Identified Customer Concern",
                    max_chars=255
                )

                recommended_action = st.text_area(
                    "Recommended Action",
                    max_chars=255
                )

                priority = st.selectbox(
                    "Action Priority",
                    options=priority_options
                )

                assigned_owner = st.text_input(
                    "Assigned Owner",
                    max_chars=100
                )

            with col2:
                department = st.selectbox(
                    "Department",
                    options=department_options
                )

                due_date = st.date_input(
                    "Action Due Date",
                    value=date.today()
                )

                status = st.selectbox(
                    "Action Status",
                    options=status_options
                )

                has_completion_date = st.checkbox(
                    "Completion Date Available",
                    value=False
                )

                completion_date = st.date_input(
                    "Completion Date",
                    value=date.today()
                )

            outcome = st.text_area(
                "Action Outcome",
                max_chars=255
            )

            submitted = st.form_submit_button(
                "Add Retention Action",
                use_container_width=True
            )

            if submitted:

                required = [
                    action_id.strip(),
                    concern.strip(),
                    recommended_action.strip(),
                    assigned_owner.strip()
                ]

                if not all(required):
                    st.error(
                        "Please complete all required fields."
                    )

                elif len(action_id.strip()) > 12:
                    st.error(
                        "Retention Action ID cannot exceed 12 characters."
                    )

                else:

                    final_completion_date = (
                        completion_date
                        if has_completion_date else None
                    )

                    try:
                        execute_write("""
                            INSERT INTO retention_actions (
                                Retention_Action_ID,
                                Customer_ID,
                                Subscription_ID,
                                Identified_Customer_Concern,
                                Recommended_Action,
                                Action_Priority,
                                Assigned_Owner,
                                Department,
                                Action_Due_Date,
                                Action_Status,
                                Completion_Date,
                                Action_Outcome
                            )
                            VALUES (
                                %s, %s, %s, %s, %s, %s,
                                %s, %s, %s, %s, %s, %s
                            )
                        """, (
                            action_id.strip(),
                            selected_customer,
                            subscription_id,
                            concern.strip(),
                            recommended_action.strip(),
                            priority,
                            assigned_owner.strip(),
                            department,
                            due_date,
                            status,
                            final_completion_date,
                            outcome.strip() or None
                        ))

                        st.success(
                            "Retention action added successfully!"
                        )
                        st.rerun()

                    except Error as error:
                        st.error(
                            f"Unable to add retention action: {error}"
                        )

    # -------------------------------------
    # TAB 3: UPDATE RETENTION ACTION
    # -------------------------------------

    with tab3:

        st.subheader("Update Retention Action")

        if not actions:

            st.info("No retention actions are available.")

        else:

            update_id = st.selectbox(
                "Select Retention Action to Update",
                options=[
                    row["Retention_Action_ID"]
                    for row in actions
                ],
                key="update_retention_selector"
            )

            existing = next(
                row for row in actions
                if row["Retention_Action_ID"] == update_id
            )

            st.write("**Action ID:**", update_id)
            st.write("**Customer ID:**", existing["Customer_ID"])
            st.write(
                "**Subscription ID:**",
                existing["Subscription_ID"] or "Not associated"
            )

            st.caption(
                "Customer and Subscription relationships are preserved "
                "when updating the existing action."
            )

            with st.form("update_retention_form"):

                col1, col2 = st.columns(2)

                with col1:
                    new_concern = st.text_area(
                        "Identified Customer Concern",
                        value=existing["Identified_Customer_Concern"],
                        max_chars=255
                    )

                    new_recommended_action = st.text_area(
                        "Recommended Action",
                        value=existing["Recommended_Action"],
                        max_chars=255
                    )

                    new_priority = st.selectbox(
                        "Action Priority",
                        options=priority_options,
                        index=priority_options.index(
                            existing["Action_Priority"]
                        )
                    )

                    new_owner = st.text_input(
                        "Assigned Owner",
                        value=existing["Assigned_Owner"],
                        max_chars=100
                    )

                with col2:
                    new_department = st.selectbox(
                        "Department",
                        options=department_options,
                        index=department_options.index(
                            existing["Department"]
                        )
                    )

                    new_due_date = st.date_input(
                        "Action Due Date",
                        value=existing["Action_Due_Date"]
                    )

                    new_status = st.selectbox(
                        "Action Status",
                        options=status_options,
                        index=status_options.index(
                            existing["Action_Status"]
                        )
                    )

                    has_new_completion_date = st.checkbox(
                        "Completion Date Available",
                        value=(
                            existing["Completion_Date"] is not None
                        )
                    )

                    new_completion_date = st.date_input(
                        "Completion Date",
                        value=(
                            existing["Completion_Date"]
                            or date.today()
                        )
                    )

                new_outcome = st.text_area(
                    "Action Outcome",
                    value=existing["Action_Outcome"] or "",
                    max_chars=255
                )

                update_submitted = st.form_submit_button(
                    "Save Retention Action Changes",
                    use_container_width=True
                )

                if update_submitted:

                    required = [
                        new_concern.strip(),
                        new_recommended_action.strip(),
                        new_owner.strip()
                    ]

                    if not all(required):
                        st.error(
                            "Please complete all required fields."
                        )

                    else:

                        final_completion_date = (
                            new_completion_date
                            if has_new_completion_date else None
                        )

                        try:
                            execute_write("""
                                UPDATE retention_actions
                                SET
                                    Identified_Customer_Concern = %s,
                                    Recommended_Action = %s,
                                    Action_Priority = %s,
                                    Assigned_Owner = %s,
                                    Department = %s,
                                    Action_Due_Date = %s,
                                    Action_Status = %s,
                                    Completion_Date = %s,
                                    Action_Outcome = %s
                                WHERE Retention_Action_ID = %s
                            """, (
                                new_concern.strip(),
                                new_recommended_action.strip(),
                                new_priority,
                                new_owner.strip(),
                                new_department,
                                new_due_date,
                                new_status,
                                final_completion_date,
                                new_outcome.strip() or None,
                                update_id
                            ))

                            st.success(
                                "Retention action updated successfully!"
                            )
                            st.rerun()

                        except Error as error:
                            st.error(
                                f"Unable to update retention action: {error}"
                            )

    # -------------------------------------
    # ACTION STATUS DISTRIBUTION
    # -------------------------------------

    st.divider()
    st.header("Retention Action Status Distribution")

    status_data = fetch_all("""
        SELECT
            Action_Status,
            COUNT(*) AS Total_Records
        FROM retention_actions
        GROUP BY Action_Status
        ORDER BY Total_Records DESC
    """)

    if status_data:

        status_df = pd.DataFrame(status_data)

        st.bar_chart(
            status_df.set_index("Action_Status")["Total_Records"]
        )

except Error as error:
    st.error(f"Database connection or query error: {error}")

except Exception as error:
    st.error("Unable to load Retention Action Management.")

    with st.expander("View technical error"):
        st.code(str(error))
