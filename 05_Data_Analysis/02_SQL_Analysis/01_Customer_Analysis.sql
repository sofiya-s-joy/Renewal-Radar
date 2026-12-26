-- ============================================================
-- RENEWAL RADAR
-- SQL BUSINESS ANALYSIS
-- SECTION 1: CUSTOMER ANALYSIS
-- QUERY 1: CUSTOMER STATUS DISTRIBUTION
-- ============================================================

USE Renewal_Radar;

SELECT
    Customer_Status,
    COUNT(*) AS Customer_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Customers),
        2
    ) AS Customer_Percentage
FROM Customers
GROUP BY Customer_Status
ORDER BY Customer_Count DESC;

-- ============================================================
-- QUERY 2: CUSTOMER TYPE DISTRIBUTION
-- ============================================================

SELECT
    Customer_Type,
    COUNT(*) AS Customer_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Customers),
        2
    ) AS Customer_Percentage
FROM Customers
GROUP BY Customer_Type
ORDER BY Customer_Count DESC;

-- ============================================================
-- QUERY 3: CUSTOMER DISTRIBUTION BY INDUSTRY
-- ============================================================

SELECT
    Industry,
    COUNT(*) AS Customer_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Customers),
        2
    ) AS Customer_Percentage
FROM Customers
GROUP BY Industry
ORDER BY Customer_Count DESC;


-- ============================================================
-- QUERY 4: CUSTOMER DISTRIBUTION BY BUSINESS SIZE
-- ============================================================

SELECT
    Business_Size,
    COUNT(*) AS Customer_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Customers),
        2
    ) AS Customer_Percentage
FROM Customers
GROUP BY Business_Size
ORDER BY Customer_Count DESC;

-- ============================================================
-- QUERY 5: CUSTOMER DISTRIBUTION BY REGION
-- ============================================================

SELECT
    Region,
    COUNT(*) AS Customer_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Customers),
        2
    ) AS Customer_Percentage
FROM Customers
GROUP BY Region
ORDER BY Customer_Count DESC;

-- ============================================================
-- QUERY 6: YEAR-WISE CUSTOMER ACQUISITION
-- ============================================================

SELECT
    YEAR(Customer_Creation_Date) AS Acquisition_Year,
    COUNT(*) AS Customers_Acquired,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Customers),
        2
    ) AS Acquisition_Percentage
FROM Customers
GROUP BY YEAR(Customer_Creation_Date)
ORDER BY Acquisition_Year;

-- ============================================================
-- QUERY 7: MONTHLY CUSTOMER ACQUISITION
-- ============================================================

SELECT
    MONTH(Customer_Creation_Date) AS Month_Number,
    MONTHNAME(Customer_Creation_Date) AS Acquisition_Month,
    COUNT(*) AS Customers_Acquired,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Customers),
        2
    ) AS Acquisition_Percentage
FROM Customers
GROUP BY
    MONTH(Customer_Creation_Date),
    MONTHNAME(Customer_Creation_Date)
ORDER BY Month_Number;

-- ============================================================
-- QUERY 8: QUARTERLY CUSTOMER ACQUISITION
-- ============================================================

SELECT
    QUARTER(Customer_Creation_Date) AS Acquisition_Quarter,
    COUNT(*) AS Customers_Acquired,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Customers),
        2
    ) AS Acquisition_Percentage
FROM Customers
GROUP BY QUARTER(Customer_Creation_Date)
ORDER BY Acquisition_Quarter;

-- ============================================================
-- QUERY 9: CUSTOMER ACQUISITION BY DAY OF WEEK
-- ============================================================

SELECT
    DAYOFWEEK(Customer_Creation_Date) AS Day_Number,
    DAYNAME(Customer_Creation_Date) AS Acquisition_Day,
    COUNT(*) AS Customers_Acquired,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Customers),
        2
    ) AS Acquisition_Percentage
FROM Customers
GROUP BY
    DAYOFWEEK(Customer_Creation_Date),
    DAYNAME(Customer_Creation_Date)
ORDER BY Day_Number;

-- ============================================================
-- QUERY 10: YEAR-OVER-YEAR CUSTOMER GROWTH
-- ============================================================

WITH Yearly_Acquisition AS (
    SELECT
        YEAR(Customer_Creation_Date) AS Acquisition_Year,
        COUNT(*) AS Customers_Acquired
    FROM Customers
    GROUP BY YEAR(Customer_Creation_Date)
),

Acquisition_With_Previous_Year AS (
    SELECT
        Acquisition_Year,
        Customers_Acquired,
        LAG(Customers_Acquired) OVER (
            ORDER BY Acquisition_Year
        ) AS Previous_Year_Customers
    FROM Yearly_Acquisition
)

SELECT
    Acquisition_Year,
    Customers_Acquired,
    Previous_Year_Customers,
    CASE
        WHEN Previous_Year_Customers IS NULL THEN NULL
        ELSE ROUND(
            (Customers_Acquired - Previous_Year_Customers)
            * 100.0 / Previous_Year_Customers,
            2
        )
    END AS YoY_Growth_Percentage
FROM Acquisition_With_Previous_Year
ORDER BY Acquisition_Year;

-- ============================================================
-- QUERY 11: CUSTOMER STATUS BY INDUSTRY
-- ============================================================

SELECT
    Industry,
    COUNT(*) AS Total_Customers,

    SUM(
        CASE
            WHEN Customer_Status = 'Active' THEN 1
            ELSE 0
        END
    ) AS Active_Customers,

    SUM(
        CASE
            WHEN Customer_Status = 'Inactive' THEN 1
            ELSE 0
        END
    ) AS Inactive_Customers,

    ROUND(
        SUM(
            CASE
                WHEN Customer_Status = 'Active' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Active_Customer_Percentage

FROM Customers
GROUP BY Industry
ORDER BY Active_Customers DESC;

-- ============================================================
-- QUERY 12: CUSTOMER STATUS BY BUSINESS SIZE
-- ============================================================

SELECT
    Business_Size,
    COUNT(*) AS Total_Customers,

    SUM(
        CASE
            WHEN Customer_Status = 'Active' THEN 1
            ELSE 0
        END
    ) AS Active_Customers,

    SUM(
        CASE
            WHEN Customer_Status = 'Inactive' THEN 1
            ELSE 0
        END
    ) AS Inactive_Customers,

    ROUND(
        SUM(
            CASE
                WHEN Customer_Status = 'Active' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Active_Customer_Percentage

FROM Customers
GROUP BY Business_Size
ORDER BY Active_Customer_Percentage DESC;

-- ============================================================
-- QUERY 13: CUSTOMER STATUS BY REGION
-- ============================================================

SELECT
    Region,
    COUNT(*) AS Total_Customers,

    SUM(
        CASE
            WHEN Customer_Status = 'Active' THEN 1
            ELSE 0
        END
    ) AS Active_Customers,

    SUM(
        CASE
            WHEN Customer_Status = 'Inactive' THEN 1
            ELSE 0
        END
    ) AS Inactive_Customers,

    ROUND(
        SUM(
            CASE
                WHEN Customer_Status = 'Active' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Active_Customer_Percentage

FROM Customers
GROUP BY Region
ORDER BY Active_Customer_Percentage DESC;