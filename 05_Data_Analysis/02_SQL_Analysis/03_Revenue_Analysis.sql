-- ============================================================
-- RENEWAL RADAR
-- SQL BUSINESS ANALYSIS
-- SECTION 3: REVENUE ANALYSIS
-- QUERY 1: TOP 10 CUSTOMERS BY SUBSCRIPTION ARR
-- ============================================================

USE Renewal_Radar;

SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.Industry,
    c.Customer_Status,

    COUNT(s.Subscription_ID) AS Total_Subscriptions,

    SUM(s.ARR) AS Total_ARR,

    SUM(
        CASE
            WHEN s.Subscription_Status = 'Active'
            THEN s.ARR
            ELSE 0
        END
    ) AS Active_ARR

FROM Customers c

INNER JOIN Subscriptions s
    ON c.Customer_ID = s.Customer_ID

GROUP BY
    c.Customer_ID,
    c.Customer_Name,
    c.Industry,
    c.Customer_Status

ORDER BY Total_ARR DESC

LIMIT 10;


-- ============================================================
-- QUERY 2: TOP 10 CUSTOMERS BY ACTIVE SUBSCRIPTION ARR
-- ============================================================

SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.Industry,
    c.Customer_Status,

    COUNT(s.Subscription_ID) AS Active_Subscriptions,

    SUM(s.ARR) AS Active_ARR

FROM Customers c

INNER JOIN Subscriptions s
    ON c.Customer_ID = s.Customer_ID

WHERE s.Subscription_Status = 'Active'

GROUP BY
    c.Customer_ID,
    c.Customer_Name,
    c.Industry,
    c.Customer_Status

ORDER BY Active_ARR DESC

LIMIT 10;

-- ============================================================
-- QUERY 3: CUSTOMER-LEVEL REVENUE CONCENTRATION
-- ============================================================

WITH Customer_Revenue AS (
    SELECT
        c.Customer_ID,
        c.Customer_Name,
        SUM(s.ARR) AS Total_ARR
    FROM Customers c
    INNER JOIN Subscriptions s
        ON c.Customer_ID = s.Customer_ID
    GROUP BY
        c.Customer_ID,
        c.Customer_Name
),

Revenue_Ranking AS (
    SELECT
        Customer_ID,
        Customer_Name,
        Total_ARR,

        DENSE_RANK() OVER (
            ORDER BY Total_ARR DESC
        ) AS Revenue_Rank,

        SUM(Total_ARR) OVER (
            ORDER BY Total_ARR DESC, Customer_ID
        ) AS Cumulative_ARR

    FROM Customer_Revenue
)

SELECT
    Customer_ID,
    Customer_Name,
    Total_ARR,
    Revenue_Rank,
    Cumulative_ARR,

    ROUND(
        Cumulative_ARR * 100.0 /
        (SELECT SUM(ARR) FROM Subscriptions),
        2
    ) AS Cumulative_Revenue_Percentage

FROM Revenue_Ranking
ORDER BY Total_ARR DESC, Customer_ID
LIMIT 10;

-- ============================================================
-- QUERY 4: OVERALL SUBSCRIPTION REVENUE KPI SUMMARY
-- ============================================================

SELECT
    COUNT(*) AS Total_Subscriptions,

    SUM(ARR) AS Total_Subscription_ARR,

    SUM(
        CASE
            WHEN Subscription_Status = 'Active'
            THEN ARR
            ELSE 0
        END
    ) AS Active_Subscription_ARR,

    ROUND(AVG(ARR), 2) AS Average_Subscription_ARR,

    MIN(ARR) AS Lowest_Subscription_ARR,

    MAX(ARR) AS Highest_Subscription_ARR

FROM Subscriptions;

-- ============================================================
-- QUERY 5: SUBSCRIPTION ARR BY START YEAR
-- ============================================================

SELECT
    YEAR(Subscription_Start_Date) AS Subscription_Start_Year,

    COUNT(*) AS Total_Subscriptions,

    SUM(ARR) AS Total_ARR,

    SUM(
        CASE
            WHEN Subscription_Status = 'Active'
            THEN ARR
            ELSE 0
        END
    ) AS Active_ARR,

    ROUND(
        SUM(ARR) * 100.0 /
        (SELECT SUM(ARR) FROM Subscriptions),
        2
    ) AS ARR_Percentage

FROM Subscriptions
GROUP BY YEAR(Subscription_Start_Date)
ORDER BY Subscription_Start_Year;

-- ============================================================
-- QUERY 6: CUSTOMER REVENUE SEGMENTATION BY QUINTILE
-- ============================================================

WITH Customer_Revenue AS (
    SELECT
        c.Customer_ID,
        c.Customer_Name,
        SUM(s.ARR) AS Customer_ARR
    FROM Customers c
    INNER JOIN Subscriptions s
        ON c.Customer_ID = s.Customer_ID
    GROUP BY
        c.Customer_ID,
        c.Customer_Name
),

Revenue_Quintiles AS (
    SELECT
        Customer_ID,
        Customer_Name,
        Customer_ARR,

        NTILE(5) OVER (
            ORDER BY Customer_ARR DESC, Customer_ID
        ) AS Revenue_Quintile

    FROM Customer_Revenue
)

SELECT
    Revenue_Quintile,
    COUNT(*) AS Customer_Count,
    SUM(Customer_ARR) AS Total_ARR,

    ROUND(AVG(Customer_ARR), 2) AS Average_Customer_ARR,

    ROUND(
        SUM(Customer_ARR) * 100.0 /
        (SELECT SUM(ARR) FROM Subscriptions),
        2
    ) AS Revenue_Percentage

FROM Revenue_Quintiles
GROUP BY Revenue_Quintile
ORDER BY Revenue_Quintile;

-- ============================================================
-- QUERY 7: ARR DISTRIBUTION BY REGION
-- ============================================================

SELECT 
    c.Region,
    COUNT(s.Subscription_ID) AS Total_Subscriptions,
    SUM(s.ARR) AS Total_ARR,
    SUM(CASE
        WHEN s.Subscription_Status = 'Active' THEN s.ARR
        ELSE 0
    END) AS Active_ARR,
    ROUND(SUM(s.ARR) * 100.0 / (SELECT 
                    SUM(ARR)
                FROM
                    Subscriptions),
            2) AS ARR_Percentage
FROM
    Customers c
        INNER JOIN
    Subscriptions s ON c.Customer_ID = s.Customer_ID
GROUP BY c.Region
ORDER BY Total_ARR DESC;


-- ============================================================
-- QUERY 8: AVERAGE ARR PER CUSTOMER BY REGION
-- ============================================================

SELECT
    c.Region,

    COUNT(DISTINCT c.Customer_ID)
        AS Customers_With_Subscriptions,

    COUNT(s.Subscription_ID)
        AS Total_Subscriptions,

    SUM(s.ARR)
        AS Total_ARR,

    ROUND(
        SUM(s.ARR) / COUNT(DISTINCT c.Customer_ID),
        2
    ) AS Average_ARR_Per_Customer

FROM Customers c

INNER JOIN Subscriptions s
    ON c.Customer_ID = s.Customer_ID

GROUP BY c.Region

ORDER BY Average_ARR_Per_Customer DESC;

-- ============================================================
-- QUERY 9: ARR BY CUSTOMER ACQUISITION YEAR
-- ============================================================

SELECT
    YEAR(c.Customer_Creation_Date) AS Customer_Acquisition_Year,

    COUNT(DISTINCT c.Customer_ID) AS Total_Customers,

    COUNT(DISTINCT
        CASE
            WHEN s.Subscription_ID IS NOT NULL
            THEN c.Customer_ID
        END
    ) AS Customers_With_Subscriptions,

    COUNT(s.Subscription_ID) AS Total_Subscriptions,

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
    ) AS Active_ARR,

    ROUND(
        COALESCE(SUM(s.ARR), 0) * 100.0 /
        (SELECT SUM(ARR) FROM Subscriptions),
        2
    ) AS ARR_Percentage

FROM Customers c

LEFT JOIN Subscriptions s
    ON c.Customer_ID = s.Customer_ID

GROUP BY YEAR(c.Customer_Creation_Date)

ORDER BY Customer_Acquisition_Year;

-- ============================================================
-- QUERY 10: ARR BY SUBSCRIPTION PLAN AND BILLING FREQUENCY
-- ============================================================

SELECT
    Subscription_Plan,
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

GROUP BY
    Subscription_Plan,
    Billing_Frequency

ORDER BY
    Subscription_Plan,
    Total_ARR DESC;


