
import streamlit as st
import mysql.connector
from mysql.connector import Error
from datetime import date
import pandas as pd


st.title("Customer Interaction Management")
st.caption(
    "Manage customer communication history, interaction outcomes "
    "and upcoming follow-up activities."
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
        "Interaction_Channel",
        "Interaction_Type",
        "Interaction_Outcome"
    ]

    if column not in allowed_columns:
        raise ValueError("Invalid column.")

    rows = fetch_all(
        f"""
        SELECT DISTINCT `{column}` AS value
        FROM customer_interactions
        WHERE `{column}` IS NOT NULL
        ORDER BY `{column}`
        """
    )

    return [row["value"] for row in rows]


try:
    interactions = fetch_all("""
        SELECT
            i.Interaction_ID,
            i.Customer_ID,
            c.Customer_Name,
            i.Interaction_Date,
            i.Interaction_Channel,
            i.Interaction_Type,
            i.Interaction_Summary,
            i.Responsible_Employee,
            i.Interaction_Outcome,
            i.Next_Follow_Up_Date
        FROM customer_interactions i
        LEFT JOIN customers c
            ON i.Customer_ID = c.Customer_ID
        ORDER BY i.Interaction_Date DESC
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

    channel_options = get_distinct_values("Interaction_Channel")
    type_options = get_distinct_values("Interaction_Type")
    outcome_options = get_distinct_values("Interaction_Outcome")

    if not channel_options:
        channel_options = ["Email", "Phone", "Meeting"]

    if not type_options:
        type_options = ["Follow-up", "Review", "Discussion"]

    if not outcome_options:
        outcome_options = ["Completed", "Pending"]

    st.success(
        f"Database connected | "
        f"{len(interactions):,} interactions available"
    )

    # -------------------------------------
    # INTERACTION SUMMARY
    # -------------------------------------

    total_interactions = len(interactions)

    unique_customers = len({
        row["Customer_ID"] for row in interactions
    })

    follow_up_count = sum(
        1 for row in interactions
        if row["Next_Follow_Up_Date"] is not None
    )

    col1, col2, col3 = st.columns(3)

    col1.metric(
        "Total Interactions",
        f"{total_interactions:,}"
    )

    col2.metric(
        "Customers with Interactions",
        f"{unique_customers:,}"
    )

    col3.metric(
        "Scheduled Follow-ups",
        f"{follow_up_count:,}"
    )

    st.divider()

    tab1, tab2, tab3 = st.tabs([
        "Search & View Interactions",
        "Add Interaction",
        "Update Interaction"
    ])

    # -------------------------------------
    # TAB 1: SEARCH AND VIEW
    # -------------------------------------

    with tab1:

        st.subheader("Search Customer Interactions")

        search = st.text_input(
            "Search by Interaction ID, Customer ID or Customer Name",
            placeholder="Enter an ID or customer name"
        )

        search_text = search.strip().lower()

        filtered = [
            row for row in interactions
            if search_text in (
                str(row["Interaction_ID"]).lower()
                + " "
                + str(row["Customer_ID"]).lower()
                + " "
                + str(row["Customer_Name"] or "").lower()
            )
        ]

        st.write(f"Matching interactions: {len(filtered):,}")

        if filtered:

            st.dataframe(
                filtered,
                hide_index=True,
                use_container_width=True
            )

            st.divider()
            st.subheader("Interaction Profile")

            selected_id = st.selectbox(
                "Select an Interaction ID",
                options=[
                    row["Interaction_ID"]
                    for row in filtered
                ]
            )

            selected = next(
                row for row in interactions
                if row["Interaction_ID"] == selected_id
            )

            col1, col2 = st.columns(2)

            with col1:
                st.write(
                    "**Interaction ID:**",
                    selected["Interaction_ID"]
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
                    "**Interaction Date:**",
                    selected["Interaction_Date"]
                )
                st.write(
                    "**Interaction Channel:**",
                    selected["Interaction_Channel"]
                )

            with col2:
                st.write(
                    "**Interaction Type:**",
                    selected["Interaction_Type"]
                )
                st.write(
                    "**Responsible Employee:**",
                    selected["Responsible_Employee"]
                )
                st.write(
                    "**Interaction Outcome:**",
                    selected["Interaction_Outcome"]
                )
                st.write(
                    "**Next Follow-up Date:**",
                    selected["Next_Follow_Up_Date"]
                    or "Not scheduled"
                )

            st.subheader("Interaction Summary")

            st.info(
                selected["Interaction_Summary"]
                or "No interaction summary recorded."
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
                    Customer_Status,
                    Customer_Creation_Date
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
                st.info("No associated customer found.")

            st.subheader("Customer Interaction History")

            history = fetch_all("""
                SELECT
                    Interaction_ID,
                    Interaction_Date,
                    Interaction_Channel,
                    Interaction_Type,
                    Interaction_Outcome,
                    Responsible_Employee,
                    Next_Follow_Up_Date
                FROM customer_interactions
                WHERE Customer_ID = %s
                ORDER BY Interaction_Date DESC
            """, (selected["Customer_ID"],))

            if history:
                st.dataframe(
                    history,
                    hide_index=True,
                    use_container_width=True
                )

        else:
            st.info("No matching interaction records found.")

    # -------------------------------------
    # TAB 2: ADD INTERACTION
    # -------------------------------------

    with tab2:

        st.subheader("Add New Customer Interaction")

        st.info(
            "Select an existing customer and enter the "
            "communication details."
        )

        with st.form("add_interaction_form"):

            interaction_id = st.text_input(
                "Interaction ID",
                max_chars=12
            )

            customer_id = st.selectbox(
                "Customer",
                options=list(customer_map.keys()),
                format_func=lambda cid:
                    f"{cid} - {customer_map[cid]}"
            )

            col1, col2 = st.columns(2)

            with col1:
                interaction_date = st.date_input(
                    "Interaction Date",
                    value=date.today()
                )

                interaction_channel = st.selectbox(
                    "Interaction Channel",
                    options=channel_options
                )

                interaction_type = st.selectbox(
                    "Interaction Type",
                    options=type_options
                )

            with col2:
                responsible_employee = st.text_input(
                    "Responsible Employee",
                    max_chars=100
                )

                interaction_outcome = st.selectbox(
                    "Interaction Outcome",
                    options=outcome_options
                )

                has_follow_up = st.checkbox(
                    "Schedule Next Follow-up",
                    value=False
                )

                next_follow_up = st.date_input(
                    "Next Follow-up Date",
                    value=date.today()
                )

            interaction_summary = st.text_area(
                "Interaction Summary",
                max_chars=500
            )

            submitted = st.form_submit_button(
                "Add Interaction",
                use_container_width=True
            )

            if submitted:

                if not interaction_id.strip():
                    st.error("Interaction ID is required.")

                elif len(interaction_id.strip()) > 12:
                    st.error("Interaction ID cannot exceed 12 characters.")

                elif not responsible_employee.strip():
                    st.error("Responsible Employee is required.")

                elif (
                    has_follow_up
                    and next_follow_up < interaction_date
                ):
                    st.error(
                        "Follow-up date cannot be earlier "
                        "than the interaction date."
                    )

                else:

                    follow_up_date = (
                        next_follow_up if has_follow_up else None
                    )

                    try:
                        execute_write("""
                            INSERT INTO customer_interactions (
                                Interaction_ID,
                                Customer_ID,
                                Interaction_Date,
                                Interaction_Channel,
                                Interaction_Type,
                                Interaction_Summary,
                                Responsible_Employee,
                                Interaction_Outcome,
                                Next_Follow_Up_Date
                            )
                            VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
                        """, (
                            interaction_id.strip(),
                            customer_id,
                            interaction_date,
                            interaction_channel,
                            interaction_type,
                            interaction_summary.strip() or None,
                            responsible_employee.strip(),
                            interaction_outcome,
                            follow_up_date
                        ))

                        st.success(
                            "Customer interaction added successfully!"
                        )
                        st.rerun()

                    except Error as error:
                        st.error(
                            f"Unable to add interaction: {error}"
                        )

    # -------------------------------------
    # TAB 3: UPDATE INTERACTION
    # -------------------------------------

    with tab3:

        st.subheader("Update Customer Interaction")

        if not interactions:

            st.info("No interaction records are available.")

        else:

            update_id = st.selectbox(
                "Select Interaction to Update",
                options=[
                    row["Interaction_ID"]
                    for row in interactions
                ],
                key="update_interaction_selector"
            )

            existing = next(
                row for row in interactions
                if row["Interaction_ID"] == update_id
            )

            st.write("**Interaction ID:**", update_id)

            with st.form("update_interaction_form"):

                update_customer = st.selectbox(
                    "Customer",
                    options=list(customer_map.keys()),
                    index=list(customer_map.keys()).index(
                        existing["Customer_ID"]
                    ),
                    format_func=lambda cid:
                        f"{cid} - {customer_map[cid]}"
                )

                col1, col2 = st.columns(2)

                with col1:
                    new_date = st.date_input(
                        "Interaction Date",
                        value=existing["Interaction_Date"]
                    )

                    new_channel = st.selectbox(
                        "Interaction Channel",
                        options=channel_options,
                        index=channel_options.index(
                            existing["Interaction_Channel"]
                        )
                    )

                    new_type = st.selectbox(
                        "Interaction Type",
                        options=type_options,
                        index=type_options.index(
                            existing["Interaction_Type"]
                        )
                    )

                with col2:
                    new_employee = st.text_input(
                        "Responsible Employee",
                        value=existing["Responsible_Employee"],
                        max_chars=100
                    )

                    new_outcome = st.selectbox(
                        "Interaction Outcome",
                        options=outcome_options,
                        index=outcome_options.index(
                            existing["Interaction_Outcome"]
                        )
                    )

                    has_follow_up = st.checkbox(
                        "Next Follow-up Date Available",
                        value=(
                            existing["Next_Follow_Up_Date"] is not None
                        )
                    )

                    new_follow_up = st.date_input(
                        "Next Follow-up Date",
                        value=(
                            existing["Next_Follow_Up_Date"]
                            or date.today()
                        )
                    )

                new_summary = st.text_area(
                    "Interaction Summary",
                    value=existing["Interaction_Summary"] or "",
                    max_chars=500
                )

                update_submitted = st.form_submit_button(
                    "Save Interaction Changes",
                    use_container_width=True
                )

                if update_submitted:

                    if not new_employee.strip():
                        st.error("Responsible Employee is required.")

                    elif (
                        has_follow_up
                        and new_follow_up < new_date
                    ):
                        st.error(
                            "Follow-up date cannot be earlier "
                            "than the interaction date."
                        )

                    else:

                        follow_up_date = (
                            new_follow_up if has_follow_up else None
                        )

                        try:
                            execute_write("""
                                UPDATE customer_interactions
                                SET
                                    Customer_ID = %s,
                                    Interaction_Date = %s,
                                    Interaction_Channel = %s,
                                    Interaction_Type = %s,
                                    Interaction_Summary = %s,
                                    Responsible_Employee = %s,
                                    Interaction_Outcome = %s,
                                    Next_Follow_Up_Date = %s
                                WHERE Interaction_ID = %s
                            """, (
                                update_customer,
                                new_date,
                                new_channel,
                                new_type,
                                new_summary.strip() or None,
                                new_employee.strip(),
                                new_outcome,
                                follow_up_date,
                                update_id
                            ))

                            st.success(
                                "Customer interaction updated successfully!"
                            )
                            st.rerun()

                        except Error as error:
                            st.error(
                                f"Unable to update interaction: {error}"
                            )

    # -------------------------------------
    # INTERACTION CHANNEL DISTRIBUTION
    # -------------------------------------

    st.divider()
    st.header("Interaction Channel Distribution")

    channel_data = fetch_all("""
        SELECT
            Interaction_Channel,
            COUNT(*) AS Total_Records
        FROM customer_interactions
        GROUP BY Interaction_Channel
        ORDER BY Total_Records DESC
    """)

    if channel_data:
        channel_df = pd.DataFrame(channel_data)

        st.bar_chart(
            channel_df.set_index("Interaction_Channel")[
                "Total_Records"
            ]
        )

except Error as error:
    st.error(f"Database connection or query error: {error}")

except Exception as error:
    st.error("Unable to load Customer Interaction Management.")

    with st.expander("View technical error"):
        st.code(str(error))
