-- ============================================================
-- PROJECT: RENEWAL RADAR
-- DATABASE: Renewal_Radar
-- FILE: Data Integrity Validation
-- PURPOSE: Validate dataset completeness, consistency,
--          relationships, business rules and duplicate records.
-- ============================================================

USE Renewal_Radar;


-- ============================================================
-- SECTION 1: TABLE RECORD COUNT VALIDATION
-- EXPECTED TOTAL RECORDS: 11,600
-- ============================================================

SELECT 'Customers' AS Table_Name, COUNT(*) AS Total_Records
FROM Customers

UNION ALL

SELECT 'Subscriptions', COUNT(*)
FROM Subscriptions

UNION ALL

SELECT 'Product_Usage', COUNT(*)
FROM Product_Usage

UNION ALL

SELECT 'Support_Tickets', COUNT(*)
FROM Support_Tickets

UNION ALL

SELECT 'Customer_Interactions', COUNT(*)
FROM Customer_Interactions

UNION ALL

SELECT 'Renewal_Records', COUNT(*)
FROM Renewal_Records

UNION ALL

SELECT 'Retention_Actions', COUNT(*)
FROM Retention_Actions;

-- ============================================================
-- SECTION 2: PRIMARY KEY AND NULL VALIDATION
-- PURPOSE: Check primary key completeness and uniqueness.
-- ============================================================

SELECT
    'Customers' AS Table_Name,
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Customer_ID) AS Unique_IDs,
    SUM(Customer_ID IS NULL) AS Missing_IDs
FROM Customers

UNION ALL

SELECT
    'Subscriptions',
    COUNT(*),
    COUNT(DISTINCT Subscription_ID),
    SUM(Subscription_ID IS NULL)
FROM Subscriptions

UNION ALL

SELECT
    'Product_Usage',
    COUNT(*),
    COUNT(DISTINCT Usage_Record_ID),
    SUM(Usage_Record_ID IS NULL)
FROM Product_Usage

UNION ALL

SELECT
    'Support_Tickets',
    COUNT(*),
    COUNT(DISTINCT Support_Ticket_ID),
    SUM(Support_Ticket_ID IS NULL)
FROM Support_Tickets

UNION ALL

SELECT
    'Customer_Interactions',
    COUNT(*),
    COUNT(DISTINCT Interaction_ID),
    SUM(Interaction_ID IS NULL)
FROM Customer_Interactions

UNION ALL

SELECT
    'Renewal_Records',
    COUNT(*),
    COUNT(DISTINCT Renewal_ID),
    SUM(Renewal_ID IS NULL)
FROM Renewal_Records

UNION ALL

SELECT
    'Retention_Actions',
    COUNT(*),
    COUNT(DISTINCT Retention_Action_ID),
    SUM(Retention_Action_ID IS NULL)
FROM Retention_Actions;


-- ============================================================
-- SECTION 3: FOREIGN KEY RELATIONSHIP VALIDATION
-- PURPOSE: Identify missing parent records.
-- EXPECTED INVALID REFERENCES: 0
-- ============================================================

-- Subscriptions -> Customers

SELECT
    'Subscriptions -> Customers' AS Relationship_Name,
    COUNT(*) AS Total_Records,
    SUM(c.Customer_ID IS NULL) AS Invalid_References
FROM Subscriptions s
LEFT JOIN Customers c
    ON s.Customer_ID = c.Customer_ID;


-- Product Usage -> Customers

SELECT
    'Product Usage -> Customers',
    COUNT(*),
    SUM(c.Customer_ID IS NULL)
FROM Product_Usage p
LEFT JOIN Customers c
    ON p.Customer_ID = c.Customer_ID;


-- Product Usage -> Subscriptions

SELECT
    'Product Usage -> Subscriptions',
    COUNT(*),
    SUM(s.Subscription_ID IS NULL)
FROM Product_Usage p
LEFT JOIN Subscriptions s
    ON p.Subscription_ID = s.Subscription_ID;


-- Support Tickets -> Customers

SELECT
    'Support Tickets -> Customers',
    COUNT(*),
    SUM(c.Customer_ID IS NULL)
FROM Support_Tickets t
LEFT JOIN Customers c
    ON t.Customer_ID = c.Customer_ID;


-- Support Tickets -> Subscriptions (Optional)

SELECT
    'Support Tickets -> Subscriptions',
    COUNT(*),
    SUM(
        t.Subscription_ID IS NOT NULL
        AND s.Subscription_ID IS NULL
    )
FROM Support_Tickets t
LEFT JOIN Subscriptions s
    ON t.Subscription_ID = s.Subscription_ID;


-- Customer Interactions -> Customers

SELECT
    'Customer Interactions -> Customers',
    COUNT(*),
    SUM(c.Customer_ID IS NULL)
FROM Customer_Interactions i
LEFT JOIN Customers c
    ON i.Customer_ID = c.Customer_ID;


-- Retention Actions -> Customers

SELECT
    'Retention Actions -> Customers',
    COUNT(*),
    SUM(c.Customer_ID IS NULL)
FROM Retention_Actions r
LEFT JOIN Customers c
    ON r.Customer_ID = c.Customer_ID;


-- Retention Actions -> Subscriptions (Optional)

SELECT
    'Retention Actions -> Subscriptions',
    COUNT(*),
    SUM(
        r.Subscription_ID IS NOT NULL
        AND s.Subscription_ID IS NULL
    )
FROM Retention_Actions r
LEFT JOIN Subscriptions s
    ON r.Subscription_ID = s.Subscription_ID;


-- Renewal Records -> Customers

SELECT
    'Renewal Records -> Customers',
    COUNT(*),
    SUM(c.Customer_ID IS NULL)
FROM Renewal_Records r
LEFT JOIN Customers c
    ON r.Customer_ID = c.Customer_ID;


-- Renewal Records -> Subscriptions

SELECT
    'Renewal Records -> Subscriptions',
    COUNT(*),
    SUM(s.Subscription_ID IS NULL)
FROM Renewal_Records r
LEFT JOIN Subscriptions s
    ON r.Subscription_ID = s.Subscription_ID;

-- ============================================================
-- SECTION 4: DATE VALIDATION
-- PURPOSE: Check mandatory dates, optional dates and
--          invalid date sequences.
-- ============================================================

-- Customers

SELECT
    'Customers' AS Table_Name,
    COUNT(*) AS Total_Records,
    SUM(Customer_Creation_Date IS NULL) AS Missing_Dates
FROM Customers;


-- Subscriptions

SELECT
    'Subscriptions' AS Table_Name,
    COUNT(*) AS Total_Records,
    SUM(Subscription_Start_Date IS NULL) AS Missing_Start_Dates,
    SUM(Subscription_End_Date IS NULL) AS Missing_End_Dates,
    SUM(Subscription_End_Date < Subscription_Start_Date) AS Invalid_Date_Sequences
FROM Subscriptions;


-- Product Usage

SELECT
    'Product Usage' AS Table_Name,
    COUNT(*) AS Total_Records,
    SUM(Reporting_Period IS NULL) AS Missing_Reporting_Periods,
    SUM(Last_Activity_Date IS NULL) AS Missing_Activity_Dates,
    SUM(
        Last_Activity_Date IS NOT NULL
        AND Last_Activity_Date < Reporting_Period
    ) AS Activity_Before_Reporting_Period
FROM Product_Usage;


-- Support Tickets

SELECT
    'Support Tickets' AS Table_Name,
    COUNT(*) AS Total_Records,
    SUM(Ticket_Creation_Date IS NULL) AS Missing_Creation_Dates,
    SUM(Resolution_Date IS NULL) AS Missing_Resolution_Dates,
    SUM(Resolution_Date < Ticket_Creation_Date) AS Invalid_Date_Sequences
FROM Support_Tickets;


-- Customer Interactions

SELECT
    'Customer Interactions' AS Table_Name,
    COUNT(*) AS Total_Records,
    SUM(Interaction_Date IS NULL) AS Missing_Interaction_Dates,
    SUM(Next_Follow_Up_Date IS NULL) AS Missing_Follow_Up_Dates,
    SUM(Next_Follow_Up_Date < Interaction_Date) AS Invalid_Date_Sequences
FROM Customer_Interactions;


-- Renewal Records

SELECT
    'Renewal Records' AS Table_Name,
    COUNT(*) AS Total_Records,
    SUM(Renewal_Due_Date IS NULL) AS Missing_Due_Dates,
    SUM(Renewal_Decision_Date IS NULL) AS Missing_Decision_Dates,
    SUM(Renewal_Decision_Date < Renewal_Due_Date) AS Decisions_Before_Due_Date
FROM Renewal_Records;


-- Retention Actions

SELECT
    'Retention Actions' AS Table_Name,
    COUNT(*) AS Total_Records,
    SUM(Action_Due_Date IS NULL) AS Missing_Due_Dates,
    SUM(Completion_Date IS NULL) AS Missing_Completion_Dates,
    SUM(Completion_Date < Action_Due_Date) AS Completion_Before_Due_Date
FROM Retention_Actions;

-- ============================================================
-- SECTION 5: BUSINESS-RULE CONSISTENCY VALIDATION
-- PURPOSE: Verify consistency between status fields
--          and their corresponding date fields.
-- ============================================================

-- Support Tickets: Ticket Status vs Resolution Date

SELECT
    Ticket_Status,
    COUNT(*) AS Total_Records,
    SUM(Resolution_Date IS NULL) AS Missing_Resolution_Dates,
    SUM(Resolution_Date IS NOT NULL) AS Available_Resolution_Dates
FROM Support_Tickets
GROUP BY Ticket_Status
ORDER BY Ticket_Status;


-- Retention Actions: Action Status vs Completion Date

SELECT
    Action_Status,
    COUNT(*) AS Total_Records,
    SUM(Completion_Date IS NULL) AS Missing_Completion_Dates,
    SUM(Completion_Date IS NOT NULL) AS Available_Completion_Dates
FROM Retention_Actions
GROUP BY Action_Status
ORDER BY Action_Status;


-- Renewal Records: Renewal Outcome vs Decision Date

SELECT
    Renewal_Outcome,
    COUNT(*) AS Total_Records,
    SUM(Renewal_Decision_Date IS NULL) AS Missing_Decision_Dates,
    SUM(Renewal_Decision_Date IS NOT NULL) AS Available_Decision_Dates
FROM Renewal_Records
GROUP BY Renewal_Outcome
ORDER BY Renewal_Outcome;


-- Customer Interactions: Outcome vs Next Follow-up Date

SELECT
    Interaction_Outcome,
    COUNT(*) AS Total_Records,
    SUM(Next_Follow_Up_Date IS NULL) AS Missing_Follow_Up_Dates,
    SUM(Next_Follow_Up_Date IS NOT NULL) AS Available_Follow_Up_Dates
FROM Customer_Interactions
GROUP BY Interaction_Outcome
ORDER BY Interaction_Outcome;


-- Subscriptions: Subscription Status vs End Date

SELECT
    Subscription_Status,
    COUNT(*) AS Total_Records,
    SUM(Subscription_End_Date < CURDATE()) AS End_Date_Passed,
    SUM(Subscription_End_Date >= CURDATE()) AS End_Date_Not_Passed
FROM Subscriptions
GROUP BY Subscription_Status
ORDER BY Subscription_Status;

-- ============================================================
-- SECTION 6: CATEGORICAL DATA VALIDATION
-- PURPOSE: Identify NULL and blank values in key
--          categorical fields.
-- EXPECTED MISSING OR BLANK VALUES: 0
-- ============================================================

-- Customers

SELECT
    'Customers' AS Table_Name,
    SUM(Customer_Status IS NULL OR TRIM(Customer_Status) = '') AS Missing_Customer_Status,
    SUM(Customer_Type IS NULL OR TRIM(Customer_Type) = '') AS Missing_Customer_Type,
    SUM(Business_Size IS NULL OR TRIM(Business_Size) = '') AS Missing_Business_Size
FROM Customers;


-- Subscriptions

SELECT
    'Subscriptions' AS Table_Name,
    SUM(Subscription_Status IS NULL OR TRIM(Subscription_Status) = '') AS Missing_Subscription_Status,
    SUM(Subscription_Plan IS NULL OR TRIM(Subscription_Plan) = '') AS Missing_Subscription_Plan,
    SUM(Billing_Frequency IS NULL OR TRIM(Billing_Frequency) = '') AS Missing_Billing_Frequency
FROM Subscriptions;


-- Product Usage

SELECT
    'Product Usage' AS Table_Name,
    SUM(Usage_Trend IS NULL OR TRIM(Usage_Trend) = '') AS Missing_Usage_Trend
FROM Product_Usage;


-- Support Tickets

SELECT
    'Support Tickets' AS Table_Name,
    SUM(Ticket_Status IS NULL OR TRIM(Ticket_Status) = '') AS Missing_Ticket_Status,
    SUM(Ticket_Priority IS NULL OR TRIM(Ticket_Priority) = '') AS Missing_Ticket_Priority
FROM Support_Tickets;


-- Customer Interactions

SELECT
    'Customer Interactions' AS Table_Name,
    SUM(Interaction_Type IS NULL OR TRIM(Interaction_Type) = '') AS Missing_Interaction_Type,
    SUM(Interaction_Outcome IS NULL OR TRIM(Interaction_Outcome) = '') AS Missing_Interaction_Outcome
FROM Customer_Interactions;


-- Retention Actions

SELECT
    'Retention Actions' AS Table_Name,
    SUM(Action_Priority IS NULL OR TRIM(Action_Priority) = '') AS Missing_Action_Priority,
    SUM(Action_Status IS NULL OR TRIM(Action_Status) = '') AS Missing_Action_Status
FROM Retention_Actions;


-- Renewal Records

SELECT
    'Renewal Records' AS Table_Name,
    SUM(Renewal_Outcome IS NULL OR TRIM(Renewal_Outcome) = '') AS Missing_Renewal_Outcome
FROM Renewal_Records;

-- ============================================================
-- SECTION 7: NUMERIC DATA VALIDATION
-- PURPOSE: Identify negative and missing numeric values.
-- ============================================================

-- Product Usage

SELECT
    'Product Usage' AS Table_Name,
    SUM(Login_Frequency < 0) AS Negative_Login_Frequency,
    SUM(Active_Users < 0) AS Negative_Active_Users,
    SUM(Feature_Usage < 0) AS Negative_Feature_Usage
FROM Product_Usage;


-- Support Tickets

SELECT
    'Support Tickets' AS Table_Name,
    SUM(Resolution_Time < 0) AS Negative_Resolution_Time,
    SUM(Resolution_Time IS NULL) AS Missing_Resolution_Time
FROM Support_Tickets;


-- Subscriptions

SELECT
    'Subscriptions' AS Table_Name,
    SUM(ARR < 0) AS Negative_ARR,
    SUM(ARR IS NULL) AS Missing_ARR,
    MIN(ARR) AS Minimum_ARR,
    MAX(ARR) AS Maximum_ARR
FROM Subscriptions;


-- Renewal Records

SELECT
    'Renewal Records' AS Table_Name,
    SUM(Renewal_ARR < 0) AS Negative_Renewal_ARR,
    SUM(Renewal_ARR IS NULL) AS Missing_Renewal_ARR,
    MIN(Renewal_ARR) AS Minimum_Renewal_ARR,
    MAX(Renewal_ARR) AS Maximum_Renewal_ARR
FROM Renewal_Records;


-- Cross-table ARR consistency

SELECT
    COUNT(*) AS Total_Renewal_Records,
    SUM(r.Renewal_ARR <> s.ARR) AS ARR_Mismatches
FROM Renewal_Records r
INNER JOIN Subscriptions s
    ON r.Subscription_ID = s.Subscription_ID;

-- ============================================================
-- SECTION 8: DUPLICATE BUSINESS-RECORD VALIDATION
-- PURPOSE: Identify repeated business-record combinations.
-- NOTE: Results require investigation before classifying
--       any records as actual duplicates.
-- ============================================================

-- Renewal Records

SELECT
    Customer_ID,
    Subscription_ID,
    Renewal_Due_Date,
    COUNT(*) AS Duplicate_Count
FROM Renewal_Records
GROUP BY Customer_ID, Subscription_ID, Renewal_Due_Date
HAVING COUNT(*) > 1;


-- Subscriptions

SELECT
    Customer_ID,
    Subscription_Plan,
    Subscription_Start_Date,
    COUNT(*) AS Duplicate_Count
FROM Subscriptions
GROUP BY Customer_ID, Subscription_Plan, Subscription_Start_Date
HAVING COUNT(*) > 1;


-- Support Tickets

SELECT
    Customer_ID,
    Ticket_Creation_Date,
    Ticket_Category,
    COUNT(*) AS Duplicate_Count
FROM Support_Tickets
GROUP BY Customer_ID, Ticket_Creation_Date, Ticket_Category
HAVING COUNT(*) > 1;


-- Customer Interactions

SELECT
    Customer_ID,
    Interaction_Date,
    Interaction_Type,
    COUNT(*) AS Duplicate_Count
FROM Customer_Interactions
GROUP BY Customer_ID, Interaction_Date, Interaction_Type
HAVING COUNT(*) > 1;


-- Retention Actions

SELECT
    Customer_ID,
    Subscription_ID,
    Identified_Customer_Concern,
    Recommended_Action,
    Action_Due_Date,
    COUNT(*) AS Duplicate_Count
FROM Retention_Actions
GROUP BY
    Customer_ID,
    Subscription_ID,
    Identified_Customer_Concern,
    Recommended_Action,
    Action_Due_Date
HAVING COUNT(*) > 1;


-- Product Usage

SELECT
    Subscription_ID,
    Reporting_Period,
    COUNT(*) AS Duplicate_Count
FROM Product_Usage
GROUP BY Subscription_ID, Reporting_Period
HAVING COUNT(*) > 1;

-- ============================================================
-- SECTION 9: PRIMARY KEY UNIQUENESS VALIDATION
-- PURPOSE: Confirm that primary key values are unique.
-- EXPECTED DUPLICATE PRIMARY KEYS: 0
-- ============================================================

SELECT
    'Customers' AS Table_Name,
    Customer_ID AS Primary_Key,
    COUNT(*) AS Duplicate_Count
FROM Customers
GROUP BY Customer_ID
HAVING COUNT(*) > 1;


SELECT
    'Subscriptions' AS Table_Name,
    Subscription_ID AS Primary_Key,
    COUNT(*) AS Duplicate_Count
FROM Subscriptions
GROUP BY Subscription_ID
HAVING COUNT(*) > 1;


SELECT
    'Product_Usage' AS Table_Name,
    Usage_Record_ID AS Primary_Key,
    COUNT(*) AS Duplicate_Count
FROM Product_Usage
GROUP BY Usage_Record_ID
HAVING COUNT(*) > 1;


SELECT
    'Support_Tickets' AS Table_Name,
    Support_Ticket_ID AS Primary_Key,
    COUNT(*) AS Duplicate_Count
FROM Support_Tickets
GROUP BY Support_Ticket_ID
HAVING COUNT(*) > 1;


SELECT
    'Customer_Interactions' AS Table_Name,
    Interaction_ID AS Primary_Key,
    COUNT(*) AS Duplicate_Count
FROM Customer_Interactions
GROUP BY Interaction_ID
HAVING COUNT(*) > 1;


SELECT
    'Renewal_Records' AS Table_Name,
    Renewal_ID AS Primary_Key,
    COUNT(*) AS Duplicate_Count
FROM Renewal_Records
GROUP BY Renewal_ID
HAVING COUNT(*) > 1;


SELECT
    'Retention_Actions' AS Table_Name,
    Retention_Action_ID AS Primary_Key,
    COUNT(*) AS Duplicate_Count
FROM Retention_Actions
GROUP BY Retention_Action_ID
HAVING COUNT(*) > 1;