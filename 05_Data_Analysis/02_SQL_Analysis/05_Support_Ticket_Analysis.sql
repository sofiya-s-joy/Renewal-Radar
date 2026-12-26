-- ============================================================
-- QUERY 01: SUPPORT TICKET STATUS DISTRIBUTION
-- ============================================================

SELECT
    Ticket_Status,

    COUNT(*) AS Total_Tickets,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Support_Tickets),
        2
    ) AS Ticket_Percentage

FROM Support_Tickets

GROUP BY Ticket_Status

ORDER BY Total_Tickets DESC;

-- ============================================================
-- QUERY 02: SUPPORT TICKET PRIORITY DISTRIBUTION
-- ============================================================

SELECT
    Ticket_Priority,

    COUNT(*) AS Total_Tickets,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Support_Tickets),
        2
    ) AS Ticket_Percentage

FROM Support_Tickets

GROUP BY Ticket_Priority

ORDER BY Total_Tickets DESC;

-- ============================================================
-- QUERY 03: SUPPORT TICKETS BY ISSUE CATEGORY
-- ============================================================

SELECT
    Ticket_Category,

    COUNT(*) AS Total_Tickets,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Support_Tickets),
        2
    ) AS Ticket_Percentage

FROM Support_Tickets

GROUP BY Ticket_Category

ORDER BY Total_Tickets DESC;

-- ============================================================
-- QUERY 04: TOP 10 CUSTOMERS BY SUPPORT TICKET VOLUME
-- ============================================================

SELECT
    Customer_ID,

    COUNT(*) AS Total_Tickets,

    COUNT(DISTINCT Ticket_Category)
        AS Issue_Categories,

    COUNT(DISTINCT Ticket_Priority)
        AS Priority_Levels

FROM Support_Tickets

GROUP BY Customer_ID

ORDER BY
    Total_Tickets DESC,
    Customer_ID

LIMIT 10;

-- ============================================================
-- QUERY 05: SUPPORT TICKETS BY INDUSTRY
-- ============================================================

SELECT
    c.Industry,

    COUNT(*) AS Total_Tickets,

    COUNT(DISTINCT st.Customer_ID)
        AS Customers_With_Tickets,

    ROUND(
        COUNT(*) * 1.0 /
        COUNT(DISTINCT st.Customer_ID),
        2
    ) AS Avg_Tickets_Per_Customer

FROM Support_Tickets st

INNER JOIN Customers c
    ON st.Customer_ID = c.Customer_ID

GROUP BY c.Industry

ORDER BY Total_Tickets DESC;

-- ============================================================
-- QUERY 06: TICKET PRIORITY BY TICKET STATUS
-- ============================================================

SELECT
    Ticket_Status,
    Ticket_Priority,

    COUNT(*) AS Total_Tickets,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY Ticket_Status
        ),
        2
    ) AS Percentage_Within_Status

FROM Support_Tickets

GROUP BY
    Ticket_Status,
    Ticket_Priority

ORDER BY
    Ticket_Status,
    Total_Tickets DESC;
    
    -- ============================================================
-- QUERY 07: HIGH AND CRITICAL PRIORITY OPEN TICKETS
-- ============================================================

SELECT
    Ticket_Priority,

    COUNT(*) AS Open_Tickets,

    COUNT(DISTINCT Customer_ID)
        AS Customers_Affected

FROM Support_Tickets

WHERE Ticket_Status = 'Open'
  AND Ticket_Priority IN ('High', 'Critical')

GROUP BY Ticket_Priority

ORDER BY Open_Tickets DESC;

-- ============================================================
-- QUERY 08: AVERAGE RESOLUTION TIME BY TICKET PRIORITY
-- ============================================================

SELECT
    Ticket_Priority,

    COUNT(*) AS Total_Tickets,

    COUNT(Resolution_Date) AS Resolved_Tickets,

    ROUND(
        AVG(
            DATEDIFF(Resolution_Date, Ticket_Date)
        ),
        2
    ) AS Avg_Resolution_Days,

    MIN(
        DATEDIFF(Resolution_Date, Ticket_Date)
    ) AS Min_Resolution_Days,

    MAX(
        DATEDIFF(Resolution_Date, Ticket_Date)
    ) AS Max_Resolution_Days

FROM Support_Tickets

WHERE Resolution_Date IS NOT NULL

GROUP BY Ticket_Priority

ORDER BY Avg_Resolution_Days DESC;

DESCRIBE Support_Tickets;

-- ============================================================
-- QUERY 08: AVERAGE RESOLUTION TIME BY TICKET PRIORITY
-- ============================================================

SELECT
    Ticket_Priority,

    COUNT(*) AS Resolved_Tickets,

    ROUND(
        AVG(
            DATEDIFF(Resolution_Date, Ticket_Creation_Date)
        ),
        2
    ) AS Avg_Resolution_Days,

    MIN(
        DATEDIFF(Resolution_Date, Ticket_Creation_Date)
    ) AS Min_Resolution_Days,

    MAX(
        DATEDIFF(Resolution_Date, Ticket_Creation_Date)
    ) AS Max_Resolution_Days

FROM Support_Tickets

WHERE Resolution_Date IS NOT NULL

GROUP BY Ticket_Priority

ORDER BY Avg_Resolution_Days DESC;

-- ============================================================
-- QUERY 09: RESOLUTION TIME BY ISSUE CATEGORY
-- ============================================================

SELECT
    Ticket_Category,

    COUNT(*) AS Resolved_Tickets,

    ROUND(
        AVG(
            DATEDIFF(Resolution_Date, Ticket_Creation_Date)
        ),
        2
    ) AS Avg_Resolution_Days,

    MIN(
        DATEDIFF(Resolution_Date, Ticket_Creation_Date)
    ) AS Min_Resolution_Days,

    MAX(
        DATEDIFF(Resolution_Date, Ticket_Creation_Date)
    ) AS Max_Resolution_Days

FROM Support_Tickets

WHERE Resolution_Date IS NOT NULL

GROUP BY Ticket_Category

ORDER BY Avg_Resolution_Days DESC;

-- ============================================================
-- QUERY 10: RESOLUTION TIME BY CUSTOMER INDUSTRY
-- ============================================================

SELECT
    c.Industry,

    COUNT(*) AS Resolved_Tickets,

    COUNT(DISTINCT st.Customer_ID)
        AS Customers_Represented,

    ROUND(
        AVG(
            DATEDIFF(
                st.Resolution_Date,
                st.Ticket_Creation_Date
            )
        ),
        2
    ) AS Avg_Resolution_Days

FROM Support_Tickets st

INNER JOIN Customers c
    ON st.Customer_ID = c.Customer_ID

WHERE st.Resolution_Date IS NOT NULL

GROUP BY c.Industry

ORDER BY Avg_Resolution_Days DESC;

-- ============================================================
-- QUERY 11: RESOLUTION TIME BY CUSTOMER STATUS
-- ============================================================

SELECT
    c.Customer_Status,

    COUNT(*) AS Resolved_Tickets,

    COUNT(DISTINCT st.Customer_ID)
        AS Customers_Represented,

    ROUND(
        AVG(
            DATEDIFF(
                st.Resolution_Date,
                st.Ticket_Creation_Date
            )
        ),
        2
    ) AS Avg_Resolution_Days

FROM Support_Tickets st

INNER JOIN Customers c
    ON st.Customer_ID = c.Customer_ID

WHERE st.Resolution_Date IS NOT NULL

GROUP BY c.Customer_Status

ORDER BY Avg_Resolution_Days DESC;

-- ============================================================
-- QUERY 12: SUPPORT TICKET VOLUME BY MONTH
-- ============================================================

SELECT
    YEAR(Ticket_Creation_Date) AS Ticket_Year,

    MONTH(Ticket_Creation_Date) AS Ticket_Month,

    MONTHNAME(Ticket_Creation_Date) AS Month_Name,

    COUNT(*) AS Total_Tickets

FROM Support_Tickets

GROUP BY
    YEAR(Ticket_Creation_Date),
    MONTH(Ticket_Creation_Date),
    MONTHNAME(Ticket_Creation_Date)

ORDER BY
    Ticket_Year,
    Ticket_Month;
    
    -- ============================================================
-- QUERY 13: YEAR-OVER-YEAR SUPPORT TICKET GROWTH
-- ============================================================

WITH Annual_Tickets AS (

    SELECT
        YEAR(Ticket_Creation_Date) AS Ticket_Year,
        COUNT(*) AS Total_Tickets

    FROM Support_Tickets

    GROUP BY YEAR(Ticket_Creation_Date)
),

Yearly_Growth AS (

    SELECT
        Ticket_Year,
        Total_Tickets,

        LAG(Total_Tickets) OVER (
            ORDER BY Ticket_Year
        ) AS Previous_Year_Tickets

    FROM Annual_Tickets
)

SELECT
    Ticket_Year,
    Total_Tickets,
    Previous_Year_Tickets,

    ROUND(
        (
            Total_Tickets - Previous_Year_Tickets
        ) * 100.0 / NULLIF(Previous_Year_Tickets, 0),
        2
    ) AS YoY_Growth_Percentage

FROM Yearly_Growth

ORDER BY Ticket_Year;

-- ============================================================
-- QUERY 14: UNRESOLVED TICKETS BY PRIORITY
-- ============================================================

SELECT
    Ticket_Priority,

    COUNT(*) AS Unresolved_Tickets,

    COUNT(DISTINCT Customer_ID)
        AS Customers_Affected,

    ROUND(
        COUNT(*) * 100.0 /
        (
            SELECT COUNT(*)
            FROM Support_Tickets
            WHERE Ticket_Status IN ('Open', 'In Progress')
        ),
        2
    ) AS Percentage_Of_Unresolved

FROM Support_Tickets

WHERE Ticket_Status IN ('Open', 'In Progress')

GROUP BY Ticket_Priority

ORDER BY Unresolved_Tickets DESC;

-- ============================================================
-- QUERY 15: AGE OF UNRESOLVED SUPPORT TICKETS
-- ============================================================

SELECT
    Ticket_Status,
    Ticket_Priority,

    COUNT(*) AS Unresolved_Tickets,

    ROUND(
        AVG(DATEDIFF(CURDATE(), Ticket_Creation_Date)),
        2
    ) AS Avg_Ticket_Age_Days,

    MIN(
        DATEDIFF(CURDATE(), Ticket_Creation_Date)
    ) AS Min_Ticket_Age_Days,

    MAX(
        DATEDIFF(CURDATE(), Ticket_Creation_Date)
    ) AS Max_Ticket_Age_Days

FROM Support_Tickets

WHERE Ticket_Status IN ('Open', 'In Progress')

GROUP BY
    Ticket_Status,
    Ticket_Priority

ORDER BY
    Ticket_Status,
    Avg_Ticket_Age_Days DESC;
    
    -- ============================================================
-- QUERY 16: UNRESOLVED TICKETS BY CUSTOMER INDUSTRY
-- ============================================================

SELECT
    c.Industry,

    COUNT(st.Support_Ticket_ID) AS Unresolved_Tickets,

    COUNT(DISTINCT st.Customer_ID) AS Customers_Affected,

    COUNT(DISTINCT st.Subscription_ID) AS Subscriptions_Affected,

    ROUND(
        COUNT(st.Support_Ticket_ID) * 100.0 /
        (
            SELECT COUNT(*)
            FROM Support_Tickets
            WHERE Ticket_Status IN ('Open', 'In Progress')
        ),
        2
    ) AS Percentage_Of_Unresolved

FROM Support_Tickets st

JOIN Customers c
    ON st.Customer_ID = c.Customer_ID

WHERE st.Ticket_Status IN ('Open', 'In Progress')

GROUP BY c.Industry

ORDER BY Unresolved_Tickets DESC;

-- ============================================================
-- QUERY 17: CUSTOMER FEEDBACK AVAILABILITY
-- ============================================================

SELECT
    CASE
        WHEN Customer_Feedback IS NULL
             OR TRIM(Customer_Feedback) = ''
        THEN 'Feedback Missing'
        ELSE 'Feedback Available'
    END AS Feedback_Status,

    COUNT(*) AS Total_Tickets,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Support_Tickets),
        2
    ) AS Percentage

FROM Support_Tickets

GROUP BY Feedback_Status

ORDER BY Total_Tickets DESC;

-- ============================================================
-- QUERY 18: FEEDBACK AVAILABILITY BY TICKET STATUS
-- ============================================================

SELECT
    Ticket_Status,

    COUNT(*) AS Total_Tickets,

    SUM(
        CASE
            WHEN Customer_Feedback IS NOT NULL
                 AND TRIM(Customer_Feedback) <> ''
            THEN 1
            ELSE 0
        END
    ) AS Feedback_Available,

    SUM(
        CASE
            WHEN Customer_Feedback IS NULL
                 OR TRIM(Customer_Feedback) = ''
            THEN 1
            ELSE 0
        END
    ) AS Feedback_Missing,

    ROUND(
        SUM(
            CASE
                WHEN Customer_Feedback IS NOT NULL
                     AND TRIM(Customer_Feedback) <> ''
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Feedback_Availability_Percentage

FROM Support_Tickets

GROUP BY Ticket_Status

ORDER BY Total_Tickets DESC;

-- ============================================================
-- QUERY 19: CUSTOMER FEEDBACK BY TICKET PRIORITY
-- ============================================================

SELECT
    Ticket_Priority,

    COUNT(*) AS Total_Tickets,

    SUM(
        CASE
            WHEN Customer_Feedback IS NOT NULL
                 AND TRIM(Customer_Feedback) <> ''
            THEN 1
            ELSE 0
        END
    ) AS Feedback_Available,

    SUM(
        CASE
            WHEN Customer_Feedback IS NULL
                 OR TRIM(Customer_Feedback) = ''
            THEN 1
            ELSE 0
        END
    ) AS Feedback_Missing,

    ROUND(
        SUM(
            CASE
                WHEN Customer_Feedback IS NOT NULL
                     AND TRIM(Customer_Feedback) <> ''
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Feedback_Availability_Percentage

FROM Support_Tickets

GROUP BY Ticket_Priority

ORDER BY Total_Tickets DESC;

-- ============================================================
-- QUERY 20: RESOLUTION TIME FIELD VALIDATION
-- ============================================================

SELECT
    Ticket_Status,

    COUNT(*) AS Total_Tickets,

    COUNT(Resolution_Time) AS Records_With_Resolution_Time,

    ROUND(AVG(Resolution_Time), 2) AS Avg_Resolution_Time,

    MIN(Resolution_Time) AS Min_Resolution_Time,

    MAX(Resolution_Time) AS Max_Resolution_Time

FROM Support_Tickets

GROUP BY Ticket_Status

ORDER BY Ticket_Status;

-- ============================================================
-- QUERY 21: STORED VS CALCULATED RESOLUTION TIME
-- ============================================================

SELECT
    Ticket_Status,

    COUNT(*) AS Resolved_Tickets,

    ROUND(
        AVG(Resolution_Time), 2
    ) AS Avg_Stored_Resolution_Time,

    ROUND(
        AVG(
            DATEDIFF(
                Resolution_Date,
                Ticket_Creation_Date
            )
        ), 2
    ) AS Avg_Calendar_Resolution_Days,

    SUM(
        CASE
            WHEN Resolution_Time =
                 DATEDIFF(
                     Resolution_Date,
                     Ticket_Creation_Date
                 )
            THEN 1
            ELSE 0
        END
    ) AS Matching_Records,

    SUM(
        CASE
            WHEN Resolution_Time <>
                 DATEDIFF(
                     Resolution_Date,
                     Ticket_Creation_Date
                 )
            THEN 1
            ELSE 0
        END
    ) AS Non_Matching_Records

FROM Support_Tickets

WHERE Resolution_Date IS NOT NULL
  AND Resolution_Time IS NOT NULL

GROUP BY Ticket_Status

ORDER BY Ticket_Status;

-- ============================================================
-- QUERY 22: RESOLUTION DURATION DISTRIBUTION
-- ============================================================

SELECT
    CASE
        WHEN Resolution_Time <= 30
            THEN '0-30 Days'
        WHEN Resolution_Time <= 90
            THEN '31-90 Days'
        WHEN Resolution_Time <= 180
            THEN '91-180 Days'
        WHEN Resolution_Time <= 365
            THEN '181-365 Days'
        ELSE 'Above 365 Days'
    END AS Resolution_Duration_Band,

    COUNT(*) AS Total_Tickets,

    ROUND(
        COUNT(*) * 100.0 /
        (
            SELECT COUNT(*)
            FROM Support_Tickets
            WHERE Resolution_Time IS NOT NULL
        ),
        2
    ) AS Percentage

FROM Support_Tickets

WHERE Resolution_Time IS NOT NULL

GROUP BY Resolution_Duration_Band

ORDER BY
    CASE Resolution_Duration_Band
        WHEN '0-30 Days' THEN 1
        WHEN '31-90 Days' THEN 2
        WHEN '91-180 Days' THEN 3
        WHEN '181-365 Days' THEN 4
        ELSE 5
    END;
    
    -- ============================================================
-- QUERY 23: TICKET CREATION DATE RANGE
-- ============================================================

SELECT
    MIN(Ticket_Creation_Date) AS Earliest_Ticket_Date,

    MAX(Ticket_Creation_Date) AS Latest_Ticket_Date,

    COUNT(*) AS Total_Tickets,

    COUNT(DISTINCT YEAR(Ticket_Creation_Date))
        AS Number_Of_Years

FROM Support_Tickets;