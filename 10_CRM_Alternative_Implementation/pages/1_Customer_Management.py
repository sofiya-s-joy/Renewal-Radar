
import streamlit as st
import mysql.connector
from mysql.connector import Error
from datetime import date
import pandas as pd

st.title("Customer Management")
st.caption(
    "Search, view, add and update customer information "
    "within Renewal Radar."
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
    customers = fetch_all("""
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
        ORDER BY Customer_Name
    """)

    st.success(
        f"Connected successfully | {len(customers):,} customers available"
    )

    if not customers:
        st.info("No customer records are currently available.")
        st.stop()

    customer_map = {
        row["Customer_ID"]: row["Customer_Name"]
        for row in customers
    }

    tab1, tab2, tab3 = st.tabs([
        "Search & View Customers",
        "Add Customer",
        "Update Customer"
    ])

    # -------------------------------------
    # TAB 1: SEARCH AND VIEW CUSTOMERS
    # -------------------------------------

    with tab1:
        st.subheader("Search Customer Records")

        search = st.text_input(
            "Search by Customer ID or Customer Name",
            placeholder="Enter Customer ID or customer name"
        )

        filtered = [
            customer for customer in customers
            if search.strip().lower() in
            (
                customer["Customer_ID"].lower()
                + " "
                + customer["Customer_Name"].lower()
            )
        ]

        st.write(f"Matching customers: {len(filtered)}")

        if filtered:
            st.dataframe(
                filtered,
                hide_index=True,
                use_container_width=True
            )

            selected_id = st.selectbox(
                "Select a customer to view the complete profile",
                options=[row["Customer_ID"] for row in filtered],
                format_func=lambda cid:
                    f"{cid} - {customer_map[cid]}"
            )

            selected = next(
                row for row in customers
                if row["Customer_ID"] == selected_id
            )

            st.divider()
            st.subheader("Customer Profile")

            col1, col2 = st.columns(2)

            with col1:
                st.write("**Customer ID:**", selected["Customer_ID"])
                st.write("**Customer Name:**", selected["Customer_Name"])
                st.write("**Industry:**", selected["Industry"])
                st.write("**Business Size:**", selected["Business_Size"])

            with col2:
                st.write("**Region:**", selected["Region"])
                st.write("**Customer Type:**", selected["Customer_Type"])
                st.write("**Customer Status:**", selected["Customer_Status"])
                st.write(
                    "**Creation Date:**",
                    selected["Customer_Creation_Date"]
                )

            st.divider()
            st.subheader("Associated Subscriptions")

            subscriptions = fetch_all("""
                SELECT
                    Subscription_ID,
                    Subscription_Plan,
                    Subscription_Start_Date,
                    Subscription_End_Date,
                    Subscription_Status,
                    ARR,
                    Billing_Frequency
                FROM subscriptions
                WHERE Customer_ID = %s
                ORDER BY Subscription_Start_Date DESC
            """, (selected_id,))

            if subscriptions:
                st.dataframe(
                    subscriptions,
                    hide_index=True,
                    use_container_width=True
                )
            else:
                st.info("No subscriptions associated with this customer.")

        else:
            st.info("No matching customer records found.")

    # -------------------------------------
    # TAB 2: ADD NEW CUSTOMER
    # -------------------------------------

    with tab2:
        st.subheader("Add New Customer")

        st.info(
            "Complete all required fields to create a new customer record."
        )

        with st.form("add_customer_form"):

            col1, col2 = st.columns(2)

            with col1:
                customer_id = st.text_input(
                    "Customer ID",
                    max_chars=10
                )

                customer_name = st.text_input(
                    "Customer Name",
                    max_chars=150
                )

                industry = st.text_input(
                    "Industry",
                    max_chars=80
                )

                business_size = st.text_input(
                    "Business Size",
                    max_chars=30
                )

            with col2:
                region = st.text_input(
                    "Region",
                    max_chars=60
                )

                customer_type = st.text_input(
                    "Customer Type",
                    value="Customer",
                    max_chars=30
                )

                customer_status = st.text_input(
                    "Customer Status",
                    value="Active",
                    max_chars=30
                )

                creation_date = st.date_input(
                    "Customer Creation Date",
                    value=date.today()
                )

            submitted = st.form_submit_button(
                "Add Customer",
                use_container_width=True
            )

            if submitted:
                required = [
                    customer_id,
                    customer_name,
                    industry,
                    business_size,
                    region,
                    customer_type,
                    customer_status
                ]

                if not all(value.strip() for value in required):
                    st.error("Please complete every required field.")

                elif len(customer_id.strip()) > 10:
                    st.error("Customer ID cannot exceed 10 characters.")

                else:
                    try:
                        execute_write("""
                            INSERT INTO customers (
                                Customer_ID,
                                Customer_Name,
                                Industry,
                                Business_Size,
                                Region,
                                Customer_Type,
                                Customer_Status,
                                Customer_Creation_Date
                            )
                            VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
                        """, (
                            customer_id.strip(),
                            customer_name.strip(),
                            industry.strip(),
                            business_size.strip(),
                            region.strip(),
                            customer_type.strip(),
                            customer_status.strip(),
                            creation_date
                        ))

                        st.success("Customer added successfully!")
                        st.rerun()

                    except Error as error:
                        st.error(f"Unable to add customer: {error}")

    # -------------------------------------
    # TAB 3: UPDATE EXISTING CUSTOMER
    # -------------------------------------

    with tab3:
        st.subheader("Update Customer Information")

        update_id = st.selectbox(
            "Choose a customer to update",
            options=list(customer_map.keys()),
            format_func=lambda cid:
                f"{cid} - {customer_map[cid]}",
            key="update_customer_selector"
        )

        existing = next(
            row for row in customers
            if row["Customer_ID"] == update_id
        )

        st.caption(
            "Customer ID is the primary key and cannot be changed here."
        )

        with st.form("update_customer_form"):

            col1, col2 = st.columns(2)

            with col1:
                new_name = st.text_input(
                    "Customer Name",
                    value=existing["Customer_Name"]
                )

                new_industry = st.text_input(
                    "Industry",
                    value=existing["Industry"]
                )

                new_business_size = st.text_input(
                    "Business Size",
                    value=existing["Business_Size"]
                )

                new_region = st.text_input(
                    "Region",
                    value=existing["Region"]
                )

            with col2:
                new_type = st.text_input(
                    "Customer Type",
                    value=existing["Customer_Type"]
                )

                new_status = st.text_input(
                    "Customer Status",
                    value=existing["Customer_Status"]
                )

                new_creation_date = st.date_input(
                    "Customer Creation Date",
                    value=existing["Customer_Creation_Date"]
                )

            update_submitted = st.form_submit_button(
                "Save Customer Changes",
                use_container_width=True
            )

            if update_submitted:

                fields = [
                    new_name,
                    new_industry,
                    new_business_size,
                    new_region,
                    new_type,
                    new_status
                ]

                if not all(value.strip() for value in fields):
                    st.error("All fields must contain a value.")

                else:
                    try:
                        execute_write("""
                            UPDATE customers
                            SET
                                Customer_Name = %s,
                                Industry = %s,
                                Business_Size = %s,
                                Region = %s,
                                Customer_Type = %s,
                                Customer_Status = %s,
                                Customer_Creation_Date = %s
                            WHERE Customer_ID = %s
                        """, (
                            new_name.strip(),
                            new_industry.strip(),
                            new_business_size.strip(),
                            new_region.strip(),
                            new_type.strip(),
                            new_status.strip(),
                            new_creation_date,
                            update_id
                        ))

                        st.success("Customer updated successfully!")
                        st.rerun()

                    except Error as error:
                        st.error(f"Unable to update customer: {error}")

except Error as error:
    st.error(f"Database connection or query error: {error}")
