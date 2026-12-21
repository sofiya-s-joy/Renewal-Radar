
-- ============================================================
-- RENEWAL RADAR
-- B2B SaaS Customer Success & Renewal Intelligence System
-- Database and Table Creation
-- ============================================================

CREATE DATABASE IF NOT EXISTS Renewal_Radar;

USE Renewal_Radar;

-- ============================================================
-- 1. CUSTOMERS
-- ============================================================

CREATE TABLE Customers (
    Customer_ID VARCHAR(10) PRIMARY KEY,
    Customer_Name VARCHAR(150) NOT NULL,
    Industry VARCHAR(80) NOT NULL,
    Business_Size VARCHAR(30) NOT NULL,
    Region VARCHAR(60) NOT NULL,
    Customer_Type VARCHAR(30) NOT NULL,
    Customer_Status VARCHAR(30) NOT NULL,
    Customer_Creation_Date DATE NOT NULL
) ENGINE=InnoDB;

-- ============================================================
-- 2. SUBSCRIPTIONS
-- ============================================================

CREATE TABLE Subscriptions (
    Subscription_ID VARCHAR(12) PRIMARY KEY,
    Customer_ID VARCHAR(10) NOT NULL,
    Subscription_Plan VARCHAR(50) NOT NULL,
    Subscription_Start_Date DATE NOT NULL,
    Subscription_End_Date DATE NOT NULL,
    Subscription_Status VARCHAR(30) NOT NULL,
    ARR DECIMAL(12,2) NOT NULL,
    Billing_Frequency VARCHAR(20) NOT NULL,

    UNIQUE KEY uq_subscription_customer (Subscription_ID, Customer_ID),

    CONSTRAINT fk_subscriptions_customer
        FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID),

    CONSTRAINT chk_subscription_dates
        CHECK (Subscription_Start_Date < Subscription_End_Date),

    CONSTRAINT chk_subscription_arr
        CHECK (ARR >= 0)
) ENGINE=InnoDB;

-- ============================================================
-- 3. PRODUCT USAGE
-- ============================================================

CREATE TABLE Product_Usage (
    Usage_Record_ID VARCHAR(12) PRIMARY KEY,
    Customer_ID VARCHAR(10) NOT NULL,
    Subscription_ID VARCHAR(12) NOT NULL,
    Reporting_Period DATE NOT NULL,
    Login_Frequency INT NOT NULL,
    Active_Users INT NOT NULL,
    Feature_Usage INT NOT NULL,
    Feature_Adoption_Indicators VARCHAR(255),
    Usage_Trend VARCHAR(20) NOT NULL,
    Last_Activity_Date DATE,

    UNIQUE KEY uq_subscription_reporting_period
        (Subscription_ID, Reporting_Period),

    CONSTRAINT fk_usage_customer
        FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID),

    CONSTRAINT fk_usage_subscription_customer
        FOREIGN KEY (Subscription_ID, Customer_ID)
        REFERENCES Subscriptions(Subscription_ID, Customer_ID),

    CONSTRAINT chk_usage_metrics
        CHECK (
            Login_Frequency >= 0
            AND Active_Users >= 0
            AND Feature_Usage >= 0
        )
) ENGINE=InnoDB;

-- ============================================================
-- 4. SUPPORT TICKETS
-- ============================================================

CREATE TABLE Support_Tickets (
    Support_Ticket_ID VARCHAR(12) PRIMARY KEY,
    Customer_ID VARCHAR(10) NOT NULL,
    Subscription_ID VARCHAR(12),
    Ticket_Creation_Date DATE NOT NULL,
    Ticket_Category VARCHAR(50) NOT NULL,
    Ticket_Priority VARCHAR(20) NOT NULL,
    Ticket_Status VARCHAR(30) NOT NULL,
    Resolution_Date DATE,
    Resolution_Time INT,
    Customer_Feedback VARCHAR(500),

    CONSTRAINT fk_tickets_customer
        FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID),

    CONSTRAINT fk_tickets_subscription_customer
        FOREIGN KEY (Subscription_ID, Customer_ID)
        REFERENCES Subscriptions(Subscription_ID, Customer_ID)
) ENGINE=InnoDB;

-- ============================================================
-- 5. CUSTOMER INTERACTIONS
-- ============================================================

CREATE TABLE Customer_Interactions (
    Interaction_ID VARCHAR(12) PRIMARY KEY,
    Customer_ID VARCHAR(10) NOT NULL,
    Interaction_Date DATE NOT NULL,
    Interaction_Channel VARCHAR(30) NOT NULL,
    Interaction_Type VARCHAR(50) NOT NULL,
    Interaction_Summary VARCHAR(500),
    Responsible_Employee VARCHAR(100) NOT NULL,
    Interaction_Outcome VARCHAR(50) NOT NULL,
    Next_Follow_Up_Date DATE,

    CONSTRAINT fk_interactions_customer
        FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID)
) ENGINE=InnoDB;

-- ============================================================
-- 6. RENEWAL RECORDS
-- ============================================================

CREATE TABLE Renewal_Records (
    Renewal_ID VARCHAR(12) PRIMARY KEY,
    Customer_ID VARCHAR(10) NOT NULL,
    Subscription_ID VARCHAR(12) NOT NULL,
    Renewal_Due_Date DATE NOT NULL,
    Renewal_Decision_Date DATE,
    Renewal_Outcome VARCHAR(30) NOT NULL,
    Renewal_ARR DECIMAL(12,2) NOT NULL,
    Non_Renewal_Reason VARCHAR(255),

    CONSTRAINT fk_renewals_customer
        FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID),

    CONSTRAINT fk_renewals_subscription_customer
        FOREIGN KEY (Subscription_ID, Customer_ID)
        REFERENCES Subscriptions(Subscription_ID, Customer_ID),

    CONSTRAINT chk_renewal_arr
        CHECK (Renewal_ARR >= 0)
) ENGINE=InnoDB;

-- ============================================================
-- 7. RETENTION ACTIONS
-- ============================================================

CREATE TABLE Retention_Actions (
    Retention_Action_ID VARCHAR(12) PRIMARY KEY,
    Customer_ID VARCHAR(10) NOT NULL,
    Subscription_ID VARCHAR(12),
    Identified_Customer_Concern VARCHAR(255) NOT NULL,
    Recommended_Action VARCHAR(255) NOT NULL,
    Action_Priority VARCHAR(20) NOT NULL,
    Assigned_Owner VARCHAR(100) NOT NULL,
    Department VARCHAR(50) NOT NULL,
    Action_Due_Date DATE NOT NULL,
    Action_Status VARCHAR(30) NOT NULL,
    Completion_Date DATE,
    Action_Outcome VARCHAR(255),

    CONSTRAINT fk_retention_customer
        FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID),

    CONSTRAINT fk_retention_subscription_customer
        FOREIGN KEY (Subscription_ID, Customer_ID)
        REFERENCES Subscriptions(Subscription_ID, Customer_ID)
) ENGINE=InnoDB;

-- ============================================================
-- END OF DATABASE AND TABLE CREATION
-- ============================================================
