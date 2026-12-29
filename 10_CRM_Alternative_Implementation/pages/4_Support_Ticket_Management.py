
import streamlit as st
import mysql.connector
from mysql.connector import Error
from datetime import date
import pandas as pd


st.title("Support Ticket Management")
st.caption(
    "Manage customer support tickets, priorities, "
    "resolution details and customer feedback."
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
        "Ticket_Category",
        "Ticket_Priority",
        "Ticket_Status"
    ]

    if column not in allowed_columns:
        raise ValueError("Invalid column.")

    rows = fetch_all(
        f"""
        SELECT DISTINCT `{column}` AS value
        FROM support_tickets
        WHERE `{column}` IS NOT NULL
        ORDER BY `{column}`
        """
    )

    return [row["value"] for row in rows]


try:
    tickets = fetch_all("""
        SELECT
            t.Support_Ticket_ID,
            t.Customer_ID,
            c.Customer_Name,
            t.Subscription_ID,
            s.Subscription_Plan,
            t.Ticket_Creation_Date,
            t.Ticket_Category,
            t.Ticket_Priority,
            t.Ticket_Status,
            t.Resolution_Date,
            t.Resolution_Time,
            t.Customer_Feedback
        FROM support_tickets t
        LEFT JOIN customers c
            ON t.Customer_ID = c.Customer_ID
        LEFT JOIN subscriptions s
            ON t.Subscription_ID = s.Subscription_ID
           AND t.Customer_ID = s.Customer_ID
        ORDER BY t.Ticket_Creation_Date DESC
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

    category_options = get_distinct_values("Ticket_Category")
    priority_options = get_distinct_values("Ticket_Priority")
    status_options = get_distinct_values("Ticket_Status")

    customer_map = {
        row["Customer_ID"]: row["Customer_Name"]
        for row in customers
    }

    st.success(
        f"Database connected | {len(tickets):,} support tickets available"
    )

    # -------------------------------------
    # SUPPORT TICKET SUMMARY
    # -------------------------------------

    total_tickets = len(tickets)

    open_tickets = sum(
        1 for row in tickets
        if str(row["Ticket_Status"]).strip().lower() == "open"
    )

    in_progress_tickets = sum(
        1 for row in tickets
        if str(row["Ticket_Status"]).strip().lower()
        in ("in progress", "in-progress")
    )

    closed_tickets = sum(
        1 for row in tickets
        if str(row["Ticket_Status"]).strip().lower()
        in ("closed", "resolved")
    )

    resolved_times = [
        int(row["Resolution_Time"])
        for row in tickets
        if row["Resolution_Time"] is not None
    ]

    average_resolution_time = (
        sum(resolved_times) / len(resolved_times)
        if resolved_times else 0
    )

    col1, col2, col3, col4 = st.columns(4)

    col1.metric("Total Support Tickets", f"{total_tickets:,}")
    col2.metric("Open Tickets", f"{open_tickets:,}")
    col3.metric("In Progress Tickets", f"{in_progress_tickets:,}")
    col4.metric("Closed / Resolved", f"{closed_tickets:,}")

    st.metric(
        "Average Recorded Resolution Time",
        f"{average_resolution_time:.2f}",
        help="Calculated using records with a non-null Resolution_Time."
    )

    st.divider()

    tab1, tab2, tab3 = st.tabs([
        "Search & View Tickets",
        "Add Support Ticket",
        "Update Support Ticket"
    ])

    # -------------------------------------
    # TAB 1: SEARCH AND VIEW
    # -------------------------------------

    with tab1:

        st.subheader("Search Support Tickets")

        search = st.text_input(
            "Search by Ticket ID, Customer ID, "
            "Subscription ID or Customer Name",
            placeholder="Enter an ID or customer name"
        )

        search_text = search.strip().lower()

        filtered = [
            row for row in tickets
            if search_text in (
                str(row["Support_Ticket_ID"]).lower()
                + " "
                + str(row["Customer_ID"]).lower()
                + " "
                + str(row["Subscription_ID"] or "").lower()
                + " "
                + str(row["Customer_Name"] or "").lower()
            )
        ]

        st.write(f"Matching tickets: {len(filtered):,}")

        if filtered:

            st.dataframe(
                filtered,
                hide_index=True,
                use_container_width=True
            )

            st.divider()
            st.subheader("Support Ticket Profile")

            selected_id = st.selectbox(
                "Select a Support Ticket ID",
                options=[
                    row["Support_Ticket_ID"]
                    for row in filtered
                ]
            )

            selected = next(
                row for row in tickets
                if row["Support_Ticket_ID"] == selected_id
            )

            col1, col2 = st.columns(2)

            with col1:
                st.write(
                    "**Ticket ID:**",
                    selected["Support_Ticket_ID"]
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
                    "**Ticket Category:**",
                    selected["Ticket_Category"]
                )
                st.write(
                    "**Ticket Priority:**",
                    selected["Ticket_Priority"]
                )

            with col2:
                st.write(
                    "**Ticket Status:**",
                    selected["Ticket_Status"]
                )
                st.write(
                    "**Creation Date:**",
                    selected["Ticket_Creation_Date"]
                )
                st.write(
                    "**Resolution Date:**",
                    selected["Resolution_Date"] or "Not resolved"
                )
                st.write(
                    "**Resolution Time:**",
                    selected["Resolution_Time"]
                    if selected["Resolution_Time"] is not None
                    else "Not available"
                )
                st.write(
                    "**Subscription Plan:**",
                    selected["Subscription_Plan"] or "Not available"
                )

            st.write("**Customer Feedback:**")

            st.info(
                selected["Customer_Feedback"]
                or "No customer feedback recorded."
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

            if selected["Subscription_ID"]:

                st.subheader("Associated Subscription Information")

                subscription_details = fetch_all("""
                    SELECT
                        Subscription_ID,
                        Subscription_Plan,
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
            st.info("No matching support tickets found.")

    # -------------------------------------
    # TAB 2: ADD SUPPORT TICKET
    # -------------------------------------

    with tab2:

        st.subheader("Add New Support Ticket")

        selected_customer = st.selectbox(
            "Select Customer",
            options=list(customer_map.keys()),
            format_func=lambda cid:
                f"{cid} - {customer_map[cid]}",
                key="add_ticket_customer"
        )

        customer_subscriptions = [
            row["Subscription_ID"]
            for row in subscriptions
            if row["Customer_ID"] == selected_customer
        ]

        subscription_options = [None] + customer_subscriptions

        with st.form("add_support_ticket_form"):

            ticket_id = st.text_input(
                "Support Ticket ID",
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
                creation_date = st.date_input(
                    "Ticket Creation Date",
                    value=date.today()
                )

                ticket_category = st.selectbox(
                    "Ticket Category",
                    options=category_options
                )

                ticket_priority = st.selectbox(
                    "Ticket Priority",
                    options=priority_options
                )

            with col2:
                ticket_status = st.selectbox(
                    "Ticket Status",
                    options=status_options
                )

                include_resolution = st.checkbox(
                    "Add resolution details",
                    value=False
                )

                resolution_date_input = st.date_input(
                    "Resolution Date",
                    value=date.today()
                )

                resolution_time_input = st.number_input(
                    "Resolution Time",
                    min_value=0,
                    value=0,
                    step=1
                )

            feedback = st.text_area(
                "Customer Feedback",
                max_chars=500
            )

            submitted = st.form_submit_button(
                "Add Support Ticket",
                use_container_width=True
            )

            if submitted:

                if not ticket_id.strip():
                    st.error("Support Ticket ID is required.")

                elif len(ticket_id.strip()) > 12:
                    st.error("Ticket ID cannot exceed 12 characters.")

                else:

                    resolution_date = (
                        resolution_date_input
                        if include_resolution else None
                    )

                    resolution_time = (
                        resolution_time_input
                        if include_resolution else None
                    )

                    try:
                        execute_write("""
                            INSERT INTO support_tickets (
                                Support_Ticket_ID,
                                Customer_ID,
                                Subscription_ID,
                                Ticket_Creation_Date,
                                Ticket_Category,
                                Ticket_Priority,
                                Ticket_Status,
                                Resolution_Date,
                                Resolution_Time,
                                Customer_Feedback
                            )
                            VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
                        """, (
                            ticket_id.strip(),
                            selected_customer,
                            subscription_id,
                            creation_date,
                            ticket_category,
                            ticket_priority,
                            ticket_status,
                            resolution_date,
                            resolution_time,
                            feedback.strip() or None
                        ))

                        st.success(
                            "Support ticket added successfully!"
                        )
                        st.rerun()

                    except Error as error:
                        st.error(
                            f"Unable to add support ticket: {error}"
                        )

    # -------------------------------------
    # TAB 3: UPDATE SUPPORT TICKET
    # -------------------------------------

    with tab3:

        st.subheader("Update Support Ticket")

        if not tickets:

            st.info("No support tickets are available.")

        else:

            update_id = st.selectbox(
                "Select Support Ticket to Update",
                options=[
                    row["Support_Ticket_ID"]
                    for row in tickets
                ],
                key="update_ticket_selector"
            )

            existing = next(
                row for row in tickets
                if row["Support_Ticket_ID"] == update_id
            )

            update_customer = st.selectbox(
                "Customer",
                options=list(customer_map.keys()),
                index=list(customer_map.keys()).index(
                    existing["Customer_ID"]
                ),
                format_func=lambda cid:
                    f"{cid} - {customer_map[cid]}",
                key="update_ticket_customer"
            )

            valid_subscriptions = [
                row["Subscription_ID"]
                for row in subscriptions
                if row["Customer_ID"] == update_customer
            ]

            subscription_options = [None] + valid_subscriptions

            current_subscription = (
                existing["Subscription_ID"]
                if existing["Subscription_ID"] in valid_subscriptions
                else None
            )

            selected_subscription_index = (
                subscription_options.index(current_subscription)
            )

            with st.form("update_support_ticket_form"):

                st.write("**Ticket ID:**", update_id)

                update_subscription = st.selectbox(
                    "Associated Subscription (Optional)",
                    options=subscription_options,
                    index=selected_subscription_index,
                    format_func=lambda sid:
                        "No subscription" if sid is None else sid
                )

                col1, col2 = st.columns(2)

                with col1:

                    new_creation_date = st.date_input(
                        "Ticket Creation Date",
                        value=existing["Ticket_Creation_Date"]
                    )

                    new_category = st.selectbox(
                        "Ticket Category",
                        options=category_options,
                        index=category_options.index(
                            existing["Ticket_Category"]
                        )
                    )

                    new_priority = st.selectbox(
                        "Ticket Priority",
                        options=priority_options,
                        index=priority_options.index(
                            existing["Ticket_Priority"]
                        )
                    )

                with col2:

                    new_status = st.selectbox(
                        "Ticket Status",
                        options=status_options,
                        index=status_options.index(
                            existing["Ticket_Status"]
                        )
                    )

                    has_resolution_date = st.checkbox(
                        "Resolution Date Available",
                        value=(
                            existing["Resolution_Date"] is not None
                        )
                    )

                    new_resolution_date = st.date_input(
                        "Resolution Date",
                        value=(
                            existing["Resolution_Date"] or date.today()
                        )
                    )

                    has_resolution_time = st.checkbox(
                        "Resolution Time Available",
                        value=(
                            existing["Resolution_Time"] is not None
                        )
                    )

                    new_resolution_time = st.number_input(
                        "Resolution Time",
                        min_value=0,
                        value=int(existing["Resolution_Time"] or 0),
                        step=1
                    )

                new_feedback = st.text_area(
                    "Customer Feedback",
                    value=existing["Customer_Feedback"] or "",
                    max_chars=500
                )

                update_submitted = st.form_submit_button(
                    "Save Support Ticket Changes",
                    use_container_width=True
                )

                if update_submitted:

                    resolution_date = (
                        new_resolution_date
                        if has_resolution_date else None
                    )

                    resolution_time = (
                        new_resolution_time
                        if has_resolution_time else None
                    )

                    try:
                        execute_write("""
                            UPDATE support_tickets
                            SET
                                Customer_ID = %s,
                                Subscription_ID = %s,
                                Ticket_Creation_Date = %s,
                                Ticket_Category = %s,
                                Ticket_Priority = %s,
                                Ticket_Status = %s,
                                Resolution_Date = %s,
                                Resolution_Time = %s,
                                Customer_Feedback = %s
                            WHERE Support_Ticket_ID = %s
                        """, (
                            update_customer,
                            update_subscription,
                            new_creation_date,
                            new_category,
                            new_priority,
                            new_status,
                            resolution_date,
                            resolution_time,
                            new_feedback.strip() or None,
                            update_id
                        ))

                        st.success(
                            "Support ticket updated successfully!"
                        )
                        st.rerun()

                    except Error as error:
                        st.error(
                            f"Unable to update support ticket: {error}"
                        )

    # -------------------------------------
    # TICKET STATUS DISTRIBUTION
    # -------------------------------------

    st.divider()
    st.header("Support Ticket Status Distribution")

    status_data = fetch_all("""
        SELECT
            Ticket_Status,
            COUNT(*) AS Total_Records
        FROM support_tickets
        GROUP BY Ticket_Status
        ORDER BY Total_Records DESC
    """)

    if status_data:

        status_df = pd.DataFrame(status_data)

        st.bar_chart(
            status_df.set_index("Ticket_Status")["Total_Records"]
        )

except Error as error:
    st.error(f"Database connection or query error: {error}")

except Exception as error:
    st.error("Unable to load Support Ticket Management.")

    with st.expander("View technical error"):
        st.code(str(error))
