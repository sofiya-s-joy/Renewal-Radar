-- ============================================================
-- RENEWAL RADAR
-- SQL BUSINESS ANALYSIS
-- SECTION 2: SUBSCRIPTION ANALYSIS
-- QUERY 1: SUBSCRIPTION STATUS DISTRIBUTION
-- ============================================================

USE Renewal_Radar;

SELECT
    Subscription_Status,
    COUNT(*) AS Subscription_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Subscriptions),
        2
    ) AS Subscription_Percentage
FROM Subscriptions
GROUP BY Subscription_Status
ORDER BY Subscription_Count DESC;

-- ============================================================
-- QUERY 2: SUBSCRIPTION PLAN DISTRIBUTION
-- ============================================================

SELECT
    Subscription_Plan,
    COUNT(*) AS Subscription_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Subscriptions),
        2
    ) AS Subscription_Percentage
FROM Subscriptions
GROUP BY Subscription_Plan
ORDER BY Subscription_Count DESC;

-- ============================================================
-- QUERY 3: BILLING FREQUENCY DISTRIBUTION
-- ============================================================

SELECT
    Billing_Frequency,
    COUNT(*) AS Subscription_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Subscriptions),
        2
    ) AS Subscription_Percentage
FROM Subscriptions
GROUP BY Billing_Frequency
ORDER BY Subscription_Count DESC;

-- ============================================================
-- QUERY 4: SUBSCRIPTION STATUS BY PLAN
-- ============================================================

SELECT
    Subscription_Plan,
    COUNT(*) AS Total_Subscriptions,

    SUM(
        CASE
            WHEN Subscription_Status = 'Active' THEN 1
            ELSE 0
        END
    ) AS Active_Subscriptions,

    SUM(
        CASE
            WHEN Subscription_Status = 'Cancelled' THEN 1
            ELSE 0
        END
    ) AS Cancelled_Subscriptions,

    SUM(
        CASE
            WHEN Subscription_Status = 'Expired' THEN 1
            ELSE 0
        END
    ) AS Expired_Subscriptions

FROM Subscriptions
GROUP BY Subscription_Plan
ORDER BY Total_Subscriptions DESC;

-- ============================================================
-- QUERY 5: SUBSCRIPTION STATUS BY BILLING FREQUENCY
-- ============================================================

SELECT
    Billing_Frequency,
    COUNT(*) AS Total_Subscriptions,

    SUM(
        CASE
            WHEN Subscription_Status = 'Active' THEN 1
            ELSE 0
        END
    ) AS Active_Subscriptions,

    SUM(
        CASE
            WHEN Subscription_Status = 'Cancelled' THEN 1
            ELSE 0
        END
    ) AS Cancelled_Subscriptions,

    SUM(
        CASE
            WHEN Subscription_Status = 'Expired' THEN 1
            ELSE 0
        END
    ) AS Expired_Subscriptions,

    ROUND(
        SUM(
            CASE
                WHEN Subscription_Status = 'Active' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Active_Subscription_Percentage

FROM Subscriptions
GROUP BY Billing_Frequency
ORDER BY Active_Subscription_Percentage DESC;

-- ============================================================
-- QUERY 6: SUBSCRIPTION PLAN BY BILLING FREQUENCY
-- ============================================================

SELECT
    Subscription_Plan,
    Billing_Frequency,
    COUNT(*) AS Subscription_Count,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Subscriptions),
        2
    ) AS Percentage_of_Total_Subscriptions
FROM Subscriptions
GROUP BY
    Subscription_Plan,
    Billing_Frequency
ORDER BY
    Subscription_Plan,
    Subscription_Count DESC;
    
    -- ============================================================
-- QUERY 7: NUMBER OF SUBSCRIPTIONS PER CUSTOMER
-- ============================================================

WITH Customer_Subscription_Count AS (
    SELECT
        c.Customer_ID,
        COUNT(s.Subscription_ID) AS Subscription_Count
    FROM Customers c
    LEFT JOIN Subscriptions s
        ON c.Customer_ID = s.Customer_ID
    GROUP BY c.Customer_ID
)

SELECT
    Subscription_Count,
    COUNT(*) AS Customer_Count,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Customers),
        2
    ) AS Customer_Percentage
FROM Customer_Subscription_Count
GROUP BY Subscription_Count
ORDER BY Subscription_Count;

-- ============================================================
-- QUERY 8: SUBSCRIPTION DURATION BY STATUS
-- ============================================================

SELECT
    Subscription_Status,
    COUNT(*) AS Subscription_Count,

    ROUND(
        AVG(
            DATEDIFF(
                Subscription_End_Date,
                Subscription_Start_Date
            )
        ),
        2
    ) AS Average_Duration_Days,

    MIN(
        DATEDIFF(
            Subscription_End_Date,
            Subscription_Start_Date
        )
    ) AS Minimum_Duration_Days,

    MAX(
        DATEDIFF(
            Subscription_End_Date,
            Subscription_Start_Date
        )
    ) AS Maximum_Duration_Days

FROM Subscriptions
GROUP BY Subscription_Status
ORDER BY Average_Duration_Days DESC;

-- ============================================================
-- QUERY 9: ARR DISTRIBUTION BY SUBSCRIPTION STATUS
-- ============================================================

SELECT
    Subscription_Status,
    COUNT(*) AS Subscription_Count,

    SUM(ARR) AS Total_ARR,

    ROUND(
        SUM(ARR) * 100.0 /
        (SELECT SUM(ARR) FROM Subscriptions),
        2
    ) AS ARR_Percentage,

    ROUND(AVG(ARR), 2) AS Average_ARR,

    MIN(ARR) AS Minimum_ARR,
    MAX(ARR) AS Maximum_ARR

FROM Subscriptions
GROUP BY Subscription_Status
ORDER BY Total_ARR DESC;

-- ============================================================
-- QUERY 10: ARR DISTRIBUTION BY SUBSCRIPTION PLAN
-- ============================================================

SELECT
    Subscription_Plan,
    COUNT(*) AS Subscription_Count,
    SUM(ARR) AS Total_ARR,

    ROUND(
        SUM(ARR) * 100.0 /
        (SELECT SUM(ARR) FROM Subscriptions),
        2
    ) AS ARR_Percentage,

    ROUND(AVG(ARR), 2) AS Average_ARR

FROM Subscriptions
GROUP BY Subscription_Plan
ORDER BY Total_ARR DESC;

-- ============================================================
-- QUERY 11: ARR DISTRIBUTION BY BILLING FREQUENCY
-- ============================================================

SELECT
    Billing_Frequency,
    COUNT(*) AS Subscription_Count,
    SUM(ARR) AS Total_ARR,

    ROUND(
        SUM(ARR) * 100.0 /
        (SELECT SUM(ARR) FROM Subscriptions),
        2
    ) AS ARR_Percentage,

    ROUND(AVG(ARR), 2) AS Average_ARR

FROM Subscriptions
GROUP BY Billing_Frequency
ORDER BY Total_ARR DESC;

-- ============================================================
-- QUERY 12: ACTIVE ARR DISTRIBUTION BY SUBSCRIPTION PLAN
-- ============================================================

SELECT
    Subscription_Plan,
    COUNT(*) AS Active_Subscription_Count,

    SUM(ARR) AS Active_ARR,

    ROUND(
        SUM(ARR) * 100.0 /
        (
            SELECT SUM(ARR)
            FROM Subscriptions
            WHERE Subscription_Status = 'Active'
        ),
        2
    ) AS Active_ARR_Percentage,

    ROUND(AVG(ARR), 2) AS Average_Active_ARR

FROM Subscriptions
WHERE Subscription_Status = 'Active'
GROUP BY Subscription_Plan
ORDER BY Active_ARR DESC;

-- ============================================================
-- QUERY 13: SUBSCRIPTION ANALYSIS BY CUSTOMER INDUSTRY
-- ============================================================

SELECT
    c.Industry,

    COUNT(s.Subscription_ID) AS Total_Subscriptions,

    SUM(
        CASE
            WHEN s.Subscription_Status = 'Active' THEN 1
            ELSE 0
        END
    ) AS Active_Subscriptions,

    SUM(s.ARR) AS Total_ARR,

    SUM(
        CASE
            WHEN s.Subscription_Status = 'Active' THEN s.ARR
            ELSE 0
        END
    ) AS Active_ARR,

    ROUND(
        SUM(
            CASE
                WHEN s.Subscription_Status = 'Active' THEN s.ARR
                ELSE 0
            END
        ) * 100.0 / NULLIF(SUM(s.ARR), 0),
        2
    ) AS Active_ARR_Percentage

FROM Customers c
INNER JOIN Subscriptions s
    ON c.Customer_ID = s.Customer_ID

GROUP BY c.Industry
ORDER BY Total_ARR DESC;

-- ============================================================
-- QUERY 14: SUBSCRIPTION ANALYSIS BY CUSTOMER TYPE
-- ============================================================

SELECT
    c.Customer_Type,

    COUNT(DISTINCT c.Customer_ID) AS Total_Customers,

    COUNT(DISTINCT
        CASE
            WHEN s.Subscription_ID IS NOT NULL
            THEN c.Customer_ID
        END
    ) AS Customers_With_Subscriptions,

    COUNT(s.Subscription_ID) AS Total_Subscriptions,

    SUM(
        CASE
            WHEN s.Subscription_Status = 'Active' THEN 1
            ELSE 0
        END
    ) AS Active_Subscriptions,

    COALESCE(SUM(s.ARR), 0) AS Total_ARR,

    COALESCE(
        SUM(
            CASE
                WHEN s.Subscription_Status = 'Active'
                THEN s.ARR
                ELSE 0
            END
        ),
        0
    ) AS Active_ARR

FROM Customers c

LEFT JOIN Subscriptions s
    ON c.Customer_ID = s.Customer_ID

GROUP BY c.Customer_Type
ORDER BY Total_ARR DESC;

-- ============================================================
-- QUERY 15: SUBSCRIPTION ANALYSIS BY CUSTOMER STATUS
-- ============================================================

SELECT
    c.Customer_Status,

    COUNT(DISTINCT c.Customer_ID) AS Total_Customers,

    COUNT(s.Subscription_ID) AS Total_Subscriptions,

    SUM(
        CASE
            WHEN s.Subscription_Status = 'Active'
            THEN 1
            ELSE 0
        END
    ) AS Active_Subscriptions,

    SUM(
        CASE
            WHEN s.Subscription_Status = 'Cancelled'
            THEN 1
            ELSE 0
        END
    ) AS Cancelled_Subscriptions,

    SUM(
        CASE
            WHEN s.Subscription_Status = 'Expired'
            THEN 1
            ELSE 0
        END
    ) AS Expired_Subscriptions,

    COALESCE(SUM(s.ARR), 0) AS Total_ARR,

    COALESCE(
        SUM(
            CASE
                WHEN s.Subscription_Status = 'Active'
                THEN s.ARR
                ELSE 0
            END
        ),
        0
    ) AS Active_ARR

FROM Customers c

LEFT JOIN Subscriptions s
    ON c.Customer_ID = s.Customer_ID

GROUP BY c.Customer_Status
ORDER BY Total_ARR DESC;

-- ============================================================
-- QUERY 16: ACTIVE SUBSCRIPTIONS UNDER INACTIVE CUSTOMERS
-- ============================================================

SELECT
    COUNT(DISTINCT c.Customer_ID)
        AS Inactive_Customers_With_Active_Subscriptions,

    COUNT(s.Subscription_ID)
        AS Active_Subscription_Count,

    SUM(s.ARR)
        AS Active_Subscription_ARR,

    ROUND(
        COUNT(s.Subscription_ID) * 100.0 /
        (
            SELECT COUNT(*)
            FROM Subscriptions
            WHERE Subscription_Status = 'Active'
        ),
        2
    ) AS Percentage_of_All_Active_Subscriptions

FROM Customers c

INNER JOIN Subscriptions s
    ON c.Customer_ID = s.Customer_ID

WHERE c.Customer_Status = 'Inactive'
  AND s.Subscription_Status = 'Active';
  
  -- ============================================================
-- QUERY 17: INACTIVE CUSTOMERS WITH ACTIVE SUBSCRIPTION DETAILS
-- ============================================================

SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.Industry,
    c.Region,
    c.Customer_Status,
    s.Subscription_ID,
    s.Subscription_Plan,
    s.Subscription_Start_Date,
    s.Subscription_End_Date,
    s.ARR

FROM Customers c

INNER JOIN Subscriptions s
    ON c.Customer_ID = s.Customer_ID

WHERE c.Customer_Status = 'Inactive'
  AND s.Subscription_Status = 'Active'

ORDER BY s.ARR DESC

LIMIT 10;

-- ============================================================
-- QUERY 18: ACTIVE SUBSCRIPTIONS UNDER INACTIVE CUSTOMERS
-- BY INDUSTRY
-- ============================================================

SELECT
    c.Industry,

    COUNT(DISTINCT c.Customer_ID)
        AS Inactive_Customers,

    COUNT(s.Subscription_ID)
        AS Active_Subscription_Count,

    SUM(s.ARR)
        AS Active_Subscription_ARR,

    ROUND(AVG(s.ARR), 2)
        AS Average_Active_ARR

FROM Customers c

INNER JOIN Subscriptions s
    ON c.Customer_ID = s.Customer_ID

WHERE c.Customer_Status = 'Inactive'
  AND s.Subscription_Status = 'Active'

GROUP BY c.Industry
ORDER BY Active_Subscription_ARR DESC;