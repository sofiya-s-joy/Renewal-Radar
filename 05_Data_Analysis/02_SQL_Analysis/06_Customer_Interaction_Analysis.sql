DESCRIBE Customer_Interactions;

-- ============================================================
-- QUERY 01: CUSTOMER INTERACTIONS BY CHANNEL
-- ============================================================

SELECT
    Interaction_Channel,

    COUNT(*) AS Total_Interactions,

    COUNT(DISTINCT Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Customer_Interactions),
        2
    ) AS Interaction_Percentage

FROM Customer_Interactions

GROUP BY Interaction_Channel

ORDER BY Total_Interactions DESC;

-- ============================================================
-- QUERY 02: CUSTOMER INTERACTIONS BY INTERACTION TYPE
-- ============================================================

SELECT
    Interaction_Type,

    COUNT(*) AS Total_Interactions,

    COUNT(DISTINCT Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Customer_Interactions),
        2
    ) AS Interaction_Percentage

FROM Customer_Interactions

GROUP BY Interaction_Type

ORDER BY Total_Interactions DESC;

-- ============================================================
-- QUERY 03: CUSTOMER INTERACTIONS BY OUTCOME
-- ============================================================

SELECT
    Interaction_Outcome,

    COUNT(*) AS Total_Interactions,

    COUNT(DISTINCT Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Customer_Interactions),
        2
    ) AS Outcome_Percentage

FROM Customer_Interactions

GROUP BY Interaction_Outcome

ORDER BY Total_Interactions DESC;

-- ============================================================
-- QUERY 04: INTERACTION OUTCOMES BY CHANNEL
-- ============================================================

SELECT
    Interaction_Channel,

    Interaction_Outcome,

    COUNT(*) AS Total_Interactions,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY Interaction_Channel
        ),
        2
    ) AS Outcome_Percentage_Within_Channel

FROM Customer_Interactions

GROUP BY
    Interaction_Channel,
    Interaction_Outcome

ORDER BY
    Interaction_Channel,
    Total_Interactions DESC;
    
    -- ============================================================
-- QUERY 05: CUSTOMER INTERACTIONS BY YEAR
-- ============================================================

SELECT
    YEAR(Interaction_Date) AS Interaction_Year,

    COUNT(*) AS Total_Interactions,

    COUNT(DISTINCT Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Customer_Interactions),
        2
    ) AS Interaction_Percentage

FROM Customer_Interactions

GROUP BY YEAR(Interaction_Date)

ORDER BY Interaction_Year;

-- ============================================================
-- QUERY 06: YEAR-OVER-YEAR CUSTOMER INTERACTION GROWTH
-- ============================================================

WITH Annual_Interactions AS (

    SELECT
        YEAR(Interaction_Date) AS Interaction_Year,
        COUNT(*) AS Total_Interactions

    FROM Customer_Interactions

    GROUP BY YEAR(Interaction_Date)
),

Yearly_Growth AS (

    SELECT
        Interaction_Year,
        Total_Interactions,

        LAG(Total_Interactions) OVER (
            ORDER BY Interaction_Year
        ) AS Previous_Year_Interactions

    FROM Annual_Interactions
)

SELECT
    Interaction_Year,
    Total_Interactions,
    Previous_Year_Interactions,

    ROUND(
        (
            Total_Interactions - Previous_Year_Interactions
        ) * 100.0 /
        NULLIF(Previous_Year_Interactions, 0),
        2
    ) AS YoY_Growth_Percentage

FROM Yearly_Growth

ORDER BY Interaction_Year;

-- ============================================================
-- QUERY 07: CUSTOMER INTERACTIONS BY MONTH
-- ============================================================

SELECT
    YEAR(Interaction_Date) AS Interaction_Year,

    MONTH(Interaction_Date) AS Interaction_Month,

    MONTHNAME(Interaction_Date) AS Month_Name,

    COUNT(*) AS Total_Interactions

FROM Customer_Interactions

GROUP BY
    YEAR(Interaction_Date),
    MONTH(Interaction_Date),
    MONTHNAME(Interaction_Date)

ORDER BY
    Interaction_Year,
    Interaction_Month;
    
    -- ============================================================
-- QUERY 08: CUSTOMER INTERACTIONS BY DAY OF WEEK
-- ============================================================

SELECT
    DAYNAME(Interaction_Date) AS Day_Name,

    COUNT(*) AS Total_Interactions,

    COUNT(DISTINCT Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Customer_Interactions),
        2
    ) AS Interaction_Percentage

FROM Customer_Interactions

GROUP BY
    DAYOFWEEK(Interaction_Date),
    DAYNAME(Interaction_Date)

ORDER BY DAYOFWEEK(Interaction_Date);

-- ============================================================
-- QUERY 09: INTERACTION OUTCOMES BY YEAR
-- ============================================================

SELECT
    YEAR(Interaction_Date) AS Interaction_Year,

    Interaction_Outcome,

    COUNT(*) AS Total_Interactions,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY YEAR(Interaction_Date)
        ),
        2
    ) AS Outcome_Percentage_Within_Year

FROM Customer_Interactions

GROUP BY
    YEAR(Interaction_Date),
    Interaction_Outcome

ORDER BY
    Interaction_Year,
    Total_Interactions DESC;
    
    -- ============================================================
-- QUERY 10: INTERACTION OUTCOMES BY INTERACTION TYPE
-- ============================================================

SELECT
    Interaction_Type,

    Interaction_Outcome,

    COUNT(*) AS Total_Interactions,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY Interaction_Type
        ),
        2
    ) AS Outcome_Percentage_Within_Type

FROM Customer_Interactions

GROUP BY
    Interaction_Type,
    Interaction_Outcome

ORDER BY
    Interaction_Type,
    Total_Interactions DESC;
    
    -- ============================================================
-- QUERY 11: CUSTOMER INTERACTIONS BY CUSTOMER STATUS
-- ============================================================

SELECT
    c.Customer_Status,

    COUNT(ci.Interaction_ID) AS Total_Interactions,

    COUNT(DISTINCT ci.Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(ci.Interaction_ID) * 1.0 /
        COUNT(DISTINCT ci.Customer_ID),
        2
    ) AS Avg_Interactions_Per_Customer,

    ROUND(
        COUNT(ci.Interaction_ID) * 100.0 /
        (SELECT COUNT(*) FROM Customer_Interactions),
        2
    ) AS Interaction_Percentage

FROM Customer_Interactions ci

JOIN Customers c
    ON ci.Customer_ID = c.Customer_ID

GROUP BY c.Customer_Status

ORDER BY Total_Interactions DESC;

-- ============================================================
-- QUERY 12: CUSTOMER INTERACTIONS BY CUSTOMER TYPE
-- ============================================================

SELECT
    c.Customer_Type,

    COUNT(ci.Interaction_ID) AS Total_Interactions,

    COUNT(DISTINCT ci.Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(ci.Interaction_ID) * 1.0 /
        COUNT(DISTINCT ci.Customer_ID),
        2
    ) AS Avg_Interactions_Per_Customer,

    ROUND(
        COUNT(ci.Interaction_ID) * 100.0 /
        (SELECT COUNT(*) FROM Customer_Interactions),
        2
    ) AS Interaction_Percentage

FROM Customer_Interactions ci

JOIN Customers c
    ON ci.Customer_ID = c.Customer_ID

GROUP BY c.Customer_Type

ORDER BY Total_Interactions DESC;

-- ============================================================
-- QUERY 13: CUSTOMER INTERACTIONS BY REGION
-- ============================================================

SELECT
    c.Region,

    COUNT(ci.Interaction_ID) AS Total_Interactions,

    COUNT(DISTINCT ci.Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(ci.Interaction_ID) * 1.0 /
        COUNT(DISTINCT ci.Customer_ID),
        2
    ) AS Avg_Interactions_Per_Customer,

    ROUND(
        COUNT(ci.Interaction_ID) * 100.0 /
        (SELECT COUNT(*) FROM Customer_Interactions),
        2
    ) AS Interaction_Percentage

FROM Customer_Interactions ci

JOIN Customers c
    ON ci.Customer_ID = c.Customer_ID

GROUP BY c.Region

ORDER BY Total_Interactions DESC;

-- ============================================================
-- QUERY 14: CUSTOMER INTERACTIONS BY INDUSTRY
-- ============================================================

SELECT
    c.Industry,

    COUNT(ci.Interaction_ID) AS Total_Interactions,

    COUNT(DISTINCT ci.Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(ci.Interaction_ID) * 1.0 /
        COUNT(DISTINCT ci.Customer_ID),
        2
    ) AS Avg_Interactions_Per_Customer,

    ROUND(
        COUNT(ci.Interaction_ID) * 100.0 /
        (SELECT COUNT(*) FROM Customer_Interactions),
        2
    ) AS Interaction_Percentage

FROM Customer_Interactions ci

JOIN Customers c
    ON ci.Customer_ID = c.Customer_ID

GROUP BY c.Industry

ORDER BY Total_Interactions DESC;

-- ============================================================
-- QUERY 15: INTERACTION WORKLOAD BY RESPONSIBLE EMPLOYEE
-- ============================================================

SELECT
    Responsible_Employee,

    COUNT(*) AS Total_Interactions,

    COUNT(DISTINCT Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(*) * 1.0 /
        COUNT(DISTINCT Customer_ID),
        2
    ) AS Avg_Interactions_Per_Customer,

    COUNT(DISTINCT Interaction_Type) AS Interaction_Types_Handled

FROM Customer_Interactions

GROUP BY Responsible_Employee

ORDER BY Total_Interactions DESC;

-- ============================================================
-- QUERY 16: FOLLOW-UP SCHEDULING STATUS
-- ============================================================

SELECT
    CASE
        WHEN Next_Follow_Up_Date IS NULL
            THEN 'No Follow-up Scheduled'
        ELSE 'Follow-up Scheduled'
    END AS Follow_Up_Status,

    COUNT(*) AS Total_Interactions,

    COUNT(DISTINCT Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Customer_Interactions),
        2
    ) AS Interaction_Percentage

FROM Customer_Interactions

GROUP BY
    CASE
        WHEN Next_Follow_Up_Date IS NULL
            THEN 'No Follow-up Scheduled'
        ELSE 'Follow-up Scheduled'
    END

ORDER BY Total_Interactions DESC;

-- ============================================================
-- QUERY 17: FOLLOW-UP SCHEDULING BY INTERACTION OUTCOME
-- ============================================================

SELECT
    Interaction_Outcome,

    COUNT(*) AS Total_Interactions,

    SUM(
        CASE
            WHEN Next_Follow_Up_Date IS NOT NULL
                THEN 1
            ELSE 0
        END
    ) AS Scheduled_Follow_Ups,

    SUM(
        CASE
            WHEN Next_Follow_Up_Date IS NULL
                THEN 1
            ELSE 0
        END
    ) AS Missing_Follow_Ups,

    ROUND(
        SUM(
            CASE
                WHEN Next_Follow_Up_Date IS NOT NULL
                    THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Scheduling_Percentage

FROM Customer_Interactions

GROUP BY Interaction_Outcome

ORDER BY Total_Interactions DESC;

-- ============================================================
-- QUERY 18: FOLLOW-UP SCHEDULING BY INTERACTION TYPE
-- ============================================================

SELECT
    Interaction_Type,

    COUNT(*) AS Total_Interactions,

    SUM(
        CASE
            WHEN Next_Follow_Up_Date IS NOT NULL
                THEN 1
            ELSE 0
        END
    ) AS Scheduled_Follow_Ups,

    SUM(
        CASE
            WHEN Next_Follow_Up_Date IS NULL
                THEN 1
            ELSE 0
        END
    ) AS Missing_Follow_Ups,

    ROUND(
        SUM(
            CASE
                WHEN Next_Follow_Up_Date IS NOT NULL
                    THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Scheduling_Percentage

FROM Customer_Interactions

GROUP BY Interaction_Type



ORDER BY Scheduled_Follow_Ups DESC;


-- ============================================================
-- QUERY 19: FOLLOW-UP DATE TIMING ANALYSIS
-- ============================================================

SELECT
    CASE
        WHEN DATEDIFF(
            Next_Follow_Up_Date,
            Interaction_Date
        ) = 0 THEN 'Same Day'

        WHEN DATEDIFF(
            Next_Follow_Up_Date,
            Interaction_Date
        ) BETWEEN 1 AND 7 THEN '1-7 Days'

        WHEN DATEDIFF(
            Next_Follow_Up_Date,
            Interaction_Date
        ) BETWEEN 8 AND 14 THEN '8-14 Days'

        WHEN DATEDIFF(
            Next_Follow_Up_Date,
            Interaction_Date
        ) BETWEEN 15 AND 30 THEN '15-30 Days'

        ELSE 'Above 30 Days'
    END AS Follow_Up_Time_Band,

    COUNT(*) AS Total_Follow_Ups,

    ROUND(
        AVG(
            DATEDIFF(
                Next_Follow_Up_Date,
                Interaction_Date
            )
        ),
        2
    ) AS Avg_Days_Until_Follow_Up,

    MIN(
        DATEDIFF(
            Next_Follow_Up_Date,
            Interaction_Date
        )
    ) AS Minimum_Days,

    MAX(
        DATEDIFF(
            Next_Follow_Up_Date,
            Interaction_Date
        )
    ) AS Maximum_Days

FROM Customer_Interactions

WHERE Next_Follow_Up_Date IS NOT NULL

GROUP BY Follow_Up_Time_Band

ORDER BY
    CASE Follow_Up_Time_Band
        WHEN 'Same Day' THEN 1
        WHEN '1-7 Days' THEN 2
        WHEN '8-14 Days' THEN 3
        WHEN '15-30 Days' THEN 4
        ELSE 5
    END;
    
    
    -- ============================================================
-- QUERY 20: FOLLOW-UP DATE CHRONOLOGY VALIDATION
-- ============================================================

SELECT
    COUNT(*) AS Total_Scheduled_Follow_Ups,

    SUM(
        CASE
            WHEN Next_Follow_Up_Date < Interaction_Date
                THEN 1
            ELSE 0
        END
    ) AS Follow_Up_Before_Interaction,

    SUM(
        CASE
            WHEN Next_Follow_Up_Date = Interaction_Date
                THEN 1
            ELSE 0
        END
    ) AS Same_Day_Follow_Ups,

    SUM(
        CASE
            WHEN Next_Follow_Up_Date > Interaction_Date
                THEN 1
            ELSE 0
        END
    ) AS Follow_Up_After_Interaction

FROM Customer_Interactions

WHERE Next_Follow_Up_Date IS NOT NULL;

-- ============================================================
-- QUERY 21: INTERACTION DATE RANGE AND DATA COVERAGE
-- ============================================================

SELECT
    MIN(Interaction_Date) AS Earliest_Interaction_Date,

    MAX(Interaction_Date) AS Latest_Interaction_Date,

    COUNT(*) AS Total_Interactions,

    COUNT(DISTINCT YEAR(Interaction_Date)) AS Years_Covered,

    COUNT(
        DISTINCT DATE_FORMAT(Interaction_Date, '%Y-%m')
    ) AS Months_Covered

FROM Customer_Interactions;

-- ============================================================
-- QUERY 22: CUSTOMER REFERENCE VALIDATION
-- ============================================================

SELECT
    COUNT(*) AS Total_Interactions,

    COUNT(c.Customer_ID) AS Matched_Customer_Records,

    SUM(
        CASE
            WHEN c.Customer_ID IS NULL
                THEN 1
            ELSE 0
        END
    ) AS Unmatched_Customer_References

FROM Customer_Interactions ci

LEFT JOIN Customers c
    ON ci.Customer_ID = c.Customer_ID;