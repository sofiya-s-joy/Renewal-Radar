
-- ============================================================
-- RENEWAL RADAR
-- CSV DATA IMPORT SCRIPT
-- ============================================================

USE Renewal_Radar;

-- NOTE:
-- These import commands have already been executed successfully.
-- Do not execute them again against the populated tables.

-- 1. CUSTOMERS
-- 500 records were already present and verified.
-- No duplicate import was performed.

-- 2. SUBSCRIPTIONS
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Subscriptions.csv'
INTO TABLE Subscriptions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- 3. PRODUCT USAGE
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Product_Usage.csv'
INTO TABLE Product_Usage
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Usage_Record_ID,
    Customer_ID,
    Subscription_ID,
    Reporting_Period,
    Login_Frequency,
    Active_Users,
    Feature_Usage,
    Feature_Adoption_Indicators,
    Usage_Trend,
    @Last_Activity_Date
)
SET Last_Activity_Date =
    CASE
        WHEN @Last_Activity_Date IS NULL
             OR TRIM(@Last_Activity_Date) = ''
        THEN NULL
        ELSE @Last_Activity_Date
    END;

-- 4. SUPPORT TICKETS
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Support_Tickets.csv'
INTO TABLE Support_Tickets
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Support_Ticket_ID,
    Customer_ID,
    @Subscription_ID,
    Ticket_Creation_Date,
    Ticket_Category,
    Ticket_Priority,
    Ticket_Status,
    @Resolution_Date,
    @Resolution_Time,
    @Customer_Feedback
)
SET
    Subscription_ID = NULLIF(@Subscription_ID, ''),
    Resolution_Date = NULLIF(@Resolution_Date, ''),
    Resolution_Time = NULLIF(@Resolution_Time, ''),
    Customer_Feedback = NULLIF(@Customer_Feedback, '');

-- 5. CUSTOMER INTERACTIONS
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Customer_Interactions.csv'
INTO TABLE Customer_Interactions
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Interaction_ID,
    Customer_ID,
    Interaction_Date,
    Interaction_Channel,
    Interaction_Type,
    Interaction_Summary,
    Responsible_Employee,
    Interaction_Outcome,
    @Next_Follow_Up_Date
)
SET Next_Follow_Up_Date =
    NULLIF(@Next_Follow_Up_Date, '');

-- 6. RENEWAL RECORDS
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Renewal_Records.csv'
INTO TABLE Renewal_Records
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Renewal_ID,
    Customer_ID,
    Subscription_ID,
    Renewal_Due_Date,
    @Renewal_Decision_Date,
    Renewal_Outcome,
    Renewal_ARR,
    @Non_Renewal_Reason
)
SET
    Renewal_Decision_Date =
        NULLIF(@Renewal_Decision_Date, ''),
    Non_Renewal_Reason =
        NULLIF(@Non_Renewal_Reason, '');

-- 7. RETENTION ACTIONS
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Retention_Actions.csv'
INTO TABLE Retention_Actions
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Retention_Action_ID,
    Customer_ID,
    @Subscription_ID,
    Identified_Customer_Concern,
    Recommended_Action,
    Action_Priority,
    Assigned_Owner,
    Department,
    Action_Due_Date,
    Action_Status,
    @Completion_Date,
    @Action_Outcome
)
SET
    Subscription_ID = NULLIF(@Subscription_ID, ''),
    Completion_Date = NULLIF(@Completion_Date, ''),
    Action_Outcome = NULLIF(@Action_Outcome, '');

-- ============================================================
-- FINAL IMPORT VALIDATION RESULTS
-- ============================================================

-- Customers:             500
-- Subscriptions:         600
-- Product_Usage:        7200
-- Support_Tickets:      1000
-- Customer_Interactions:1500
-- Renewal_Records:       400
-- Retention_Actions:     400

-- TOTAL RECORDS:       11600

-- All seven tables verified.
-- No skipped records or import warnings were reported
-- for the six successful imports.

-- ============================================================
-- END OF CSV DATA IMPORT SCRIPT
-- ============================================================
