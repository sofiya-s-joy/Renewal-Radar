DESCRIBE Renewal_Records;

-- ============================================================
-- RENEWAL RADAR
-- 07_RENEWAL_ANALYSIS.SQL
-- ============================================================

-- ============================================================
-- QUERY 01: RENEWAL OUTCOME DISTRIBUTION
-- ============================================================

SELECT
    Renewal_Outcome,

    COUNT(*) AS Total_Renewals,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Renewal_Records),
        2
    ) AS Renewal_Percentage

FROM Renewal_Records

GROUP BY Renewal_Outcome

ORDER BY Total_Renewals DESC;

-- ============================================================
-- QUERY 02: RENEWAL OUTCOMES BY YEAR
-- ============================================================

SELECT
    YEAR(Renewal_Due_Date) AS Renewal_Year,

    Renewal_Outcome,

    COUNT(*) AS Total_Renewals,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY YEAR(Renewal_Due_Date)
        ),
        2
    ) AS Outcome_Percentage

FROM Renewal_Records

GROUP BY
    YEAR(Renewal_Due_Date),
    Renewal_Outcome

ORDER BY
    Renewal_Year,
    Total_Renewals DESC;
    
    -- ============================================================
-- QUERY 03: RENEWAL OUTCOMES BY SUBSCRIPTION PLAN
-- ============================================================

SELECT
    s.Subscription_Plan,

    r.Renewal_Outcome,

    COUNT(*) AS Total_Renewals,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY s.Subscription_Plan
        ),
        2
    ) AS Outcome_Percentage

FROM Renewal_Records r

JOIN Subscriptions s
    ON r.Subscription_ID = s.Subscription_ID

GROUP BY
    s.Subscription_Plan,
    r.Renewal_Outcome

ORDER BY
    s.Subscription_Plan,
    Total_Renewals DESC;
    
    -- ============================================================
-- QUERY 04: RENEWAL OUTCOMES BY BILLING FREQUENCY
-- ============================================================

SELECT
    s.Billing_Frequency,

    r.Renewal_Outcome,

    COUNT(*) AS Total_Renewals,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY s.Billing_Frequency
        ),
        2
    ) AS Outcome_Percentage

FROM Renewal_Records r

JOIN Subscriptions s
    ON r.Subscription_ID = s.Subscription_ID

GROUP BY
    s.Billing_Frequency,
    r.Renewal_Outcome

ORDER BY
    s.Billing_Frequency,
    Total_Renewals DESC;
    
    -- ============================================================
-- QUERY 05: RENEWAL OUTCOMES BY CUSTOMER INDUSTRY
-- ============================================================

SELECT
    c.Industry,

    r.Renewal_Outcome,

    COUNT(*) AS Total_Renewals,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY c.Industry
        ),
        2
    ) AS Outcome_Percentage

FROM Renewal_Records r

JOIN Customers c
    ON r.Customer_ID = c.Customer_ID

GROUP BY
    c.Industry,
    r.Renewal_Outcome

ORDER BY
    c.Industry,
    Total_Renewals DESC;
    
    -- ============================================================
-- QUERY 06: RENEWAL OUTCOMES BY CUSTOMER REGION
-- ============================================================

SELECT
    c.Region,

    r.Renewal_Outcome,

    COUNT(*) AS Total_Renewals,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY c.Region
        ),
        2
    ) AS Outcome_Percentage

FROM Renewal_Records r

JOIN Customers c
    ON r.Customer_ID = c.Customer_ID

GROUP BY
    c.Region,
    r.Renewal_Outcome

ORDER BY
    c.Region,
    Total_Renewals DESC;
    
    -- ============================================================
-- QUERY 07: RENEWAL ARR BY OUTCOME
-- ============================================================

SELECT 
    Renewal_Outcome,
    COUNT(*) AS Total_Renewals,
    SUM(Renewal_ARR) AS Total_Renewal_ARR,
    ROUND(AVG(Renewal_ARR), 2) AS Average_Renewal_ARR,
    ROUND(SUM(Renewal_ARR) * 100.0 / (SELECT 
                    SUM(Renewal_ARR)
                FROM
                    Renewal_Records),
            2) AS ARR_Percentage
FROM
    Renewal_Records
GROUP BY Renewal_Outcome
ORDER BY Total_Renewal_ARR DESC;

-- ============================================================
-- QUERY 08: RENEWAL ARR BY SUBSCRIPTION PLAN
-- ============================================================

SELECT
    s.Subscription_Plan,

    r.Renewal_Outcome,

    COUNT(*) AS Total_Renewals,

    SUM(r.Renewal_ARR) AS Total_Renewal_ARR,

    ROUND(
        SUM(r.Renewal_ARR) * 100.0 /
        SUM(SUM(r.Renewal_ARR)) OVER (
            PARTITION BY s.Subscription_Plan
        ),
        2
    ) AS ARR_Percentage_Within_Plan

FROM Renewal_Records r

JOIN Subscriptions s
    ON r.Subscription_ID = s.Subscription_ID

GROUP BY
    s.Subscription_Plan,
    r.Renewal_Outcome

ORDER BY
    s.Subscription_Plan,
    Total_Renewal_ARR DESC;
    -- ============================================================
-- QUERY 09: RENEWAL ARR BY INDUSTRY
-- ============================================================

SELECT
    c.Industry,

    r.Renewal_Outcome,

    COUNT(*) AS Total_Renewals,

    SUM(r.Renewal_ARR) AS Total_Renewal_ARR,

    ROUND(
        SUM(r.Renewal_ARR) * 100.0 /
        SUM(SUM(r.Renewal_ARR)) OVER (
            PARTITION BY c.Industry
        ),
        2
    ) AS ARR_Percentage_Within_Industry

FROM Renewal_Records r

JOIN Customers c
    ON r.Customer_ID = c.Customer_ID

GROUP BY
    c.Industry,
    r.Renewal_Outcome

ORDER BY
    c.Industry,
    Total_Renewal_ARR DESC;
    
    -- ============================================================
-- QUERY 10: RENEWAL ARR BY CUSTOMER REGION
-- ============================================================

SELECT
    c.Customer_Region,

    r.Renewal_Outcome,

    COUNT(*) AS Total_Renewals,

    SUM(r.Renewal_ARR) AS Total_Renewal_ARR,

    ROUND(
        SUM(r.Renewal_ARR) * 100.0 /
        SUM(SUM(r.Renewal_ARR)) OVER (
            PARTITION BY c.Customer_Region
        ),
        2
    ) AS ARR_Percentage_Within_Region

FROM Renewal_Records r

JOIN Customers c
    ON r.Customer_ID = c.Customer_ID

GROUP BY
    c.Customer_Region,
    r.Renewal_Outcome

ORDER BY
    c.Customer_Region,
    Total_Renewal_ARR DESC;
    
    DESCRIBE Customers;
    
    -- ============================================================
-- QUERY 10: RENEWAL ARR BY CUSTOMER REGION
-- ============================================================

SELECT
    c.Region,

    r.Renewal_Outcome,

    COUNT(*) AS Total_Renewals,

    SUM(r.Renewal_ARR) AS Total_Renewal_ARR,

    ROUND(
        SUM(r.Renewal_ARR) * 100.0 /
        SUM(SUM(r.Renewal_ARR)) OVER (
            PARTITION BY c.Region
        ),
        2
    ) AS ARR_Percentage_Within_Region

FROM Renewal_Records r

JOIN Customers c
    ON r.Customer_ID = c.Customer_ID

GROUP BY
    c.Region,
    r.Renewal_Outcome

ORDER BY
    c.Region,
    Total_Renewal_ARR DESC;
    
    -- ============================================================
-- QUERY 11: NON-RENEWAL REASON ANALYSIS
-- ============================================================

SELECT
    Non_Renewal_Reason,

    COUNT(*) AS Total_Non_Renewals,

    SUM(Renewal_ARR) AS Total_Non_Renewed_ARR,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM Renewal_Records
         WHERE Renewal_Outcome = 'Not Renewed'),
        2
    ) AS Non_Renewal_Percentage,

    ROUND(
        SUM(Renewal_ARR) * 100.0 /
        (SELECT SUM(Renewal_ARR)
         FROM Renewal_Records
         WHERE Renewal_Outcome = 'Not Renewed'),
        2
    ) AS ARR_Percentage

FROM Renewal_Records

WHERE Renewal_Outcome = 'Not Renewed'

GROUP BY Non_Renewal_Reason

ORDER BY Total_Non_Renewals DESC;

-- ============================================================
-- QUERY 12: RENEWAL DECISION TIME ANALYSIS
-- ============================================================

SELECT
    Renewal_Outcome,

    COUNT(*) AS Total_Decided_Renewals,

    ROUND(
        AVG(
            DATEDIFF(
                Renewal_Decision_Date,
                Renewal_Due_Date
            )
        ),
        2
    ) AS Average_Decision_Days,

    MIN(
        DATEDIFF(
            Renewal_Decision_Date,
            Renewal_Due_Date
        )
    ) AS Minimum_Decision_Days,

    MAX(
        DATEDIFF(
            Renewal_Decision_Date,
            Renewal_Due_Date
        )
    ) AS Maximum_Decision_Days

FROM Renewal_Records

WHERE Renewal_Decision_Date IS NOT NULL

GROUP BY Renewal_Outcome

ORDER BY Renewal_Outcome;

-- ============================================================
-- QUERY 13: RENEWAL DECISION TIMING CATEGORIES
-- ============================================================

SELECT
    CASE
        WHEN DATEDIFF(
            Renewal_Decision_Date,
            Renewal_Due_Date
        ) < 0 THEN 'Before Due Date'

        WHEN DATEDIFF(
            Renewal_Decision_Date,
            Renewal_Due_Date
        ) = 0 THEN 'On Due Date'

        ELSE 'After Due Date'
    END AS Decision_Timing,

    COUNT(*) AS Total_Renewals,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM Renewal_Records
         WHERE Renewal_Decision_Date IS NOT NULL),
        2
    ) AS Decision_Percentage

FROM Renewal_Records

WHERE Renewal_Decision_Date IS NOT NULL

GROUP BY Decision_Timing

ORDER BY
    CASE Decision_Timing
        WHEN 'Before Due Date' THEN 1
        WHEN 'On Due Date' THEN 2
        WHEN 'After Due Date' THEN 3
    END;

-- ============================================================
-- QUERY 14: PENDING RENEWAL PIPELINE BY DUE-DATE STATUS
-- ============================================================

SELECT
    CASE
        WHEN Renewal_Due_Date < CURRENT_DATE()
            THEN 'Overdue'

        WHEN Renewal_Due_Date = CURRENT_DATE()
            THEN 'Due Today'

        ELSE 'Upcoming'
    END AS Renewal_Due_Status,

    COUNT(*) AS Total_Pending_Renewals,

    SUM(Renewal_ARR) AS Pending_Renewal_ARR,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM Renewal_Records
         WHERE Renewal_Outcome = 'Pending'),
        2
    ) AS Renewal_Percentage,

    ROUND(
        SUM(Renewal_ARR) * 100.0 /
        (SELECT SUM(Renewal_ARR)
         FROM Renewal_Records
         WHERE Renewal_Outcome = 'Pending'),
        2
    ) AS ARR_Percentage

FROM Renewal_Records

WHERE Renewal_Outcome = 'Pending'

GROUP BY Renewal_Due_Status

ORDER BY
    CASE Renewal_Due_Status
        WHEN 'Overdue' THEN 1
        WHEN 'Due Today' THEN 2
        WHEN 'Upcoming' THEN 3
    END;
    
    -- ============================================================
-- QUERY 15: RENEWAL DUE-DATE DISTRIBUTION BY YEAR
-- ============================================================

SELECT
    YEAR(Renewal_Due_Date) AS Renewal_Year,

    COUNT(*) AS Total_Renewals,

    SUM(Renewal_ARR) AS Total_Renewal_ARR,

    SUM(
        CASE
            WHEN Renewal_Outcome = 'Renewed' THEN 1
            ELSE 0
        END
    ) AS Renewed_Count,

    SUM(
        CASE
            WHEN Renewal_Outcome = 'Pending' THEN 1
            ELSE 0
        END
    ) AS Pending_Count,

    SUM(
        CASE
            WHEN Renewal_Outcome = 'Not Renewed' THEN 1
            ELSE 0
        END
    ) AS Not_Renewed_Count

FROM Renewal_Records

GROUP BY YEAR(Renewal_Due_Date)

ORDER BY Renewal_Year;

-- ============================================================
-- QUERY 16: RENEWAL DUE-DATE RANGE AND DATA COVERAGE
-- ============================================================

SELECT
    COUNT(*) AS Total_Renewal_Records,

    MIN(Renewal_Due_Date) AS Earliest_Renewal_Due_Date,

    MAX(Renewal_Due_Date) AS Latest_Renewal_Due_Date,

    COUNT(DISTINCT YEAR(Renewal_Due_Date)) AS Total_Years_Covered,

    COUNT(
        DISTINCT DATE_FORMAT(
            Renewal_Due_Date,
            '%Y-%m'
        )
    ) AS Total_Months_Covered,

    SUM(
        CASE
            WHEN Renewal_Due_Date > CURRENT_DATE()
            THEN 1
            ELSE 0
        END
    ) AS Future_Due_Date_Records

FROM Renewal_Records;

-- ============================================================
-- QUERY 17: RENEWAL DECISION DATE DATA QUALITY
-- ============================================================

SELECT
    Renewal_Outcome,

    COUNT(*) AS Total_Renewals,

    SUM(
        CASE
            WHEN Renewal_Decision_Date IS NOT NULL
            THEN 1
            ELSE 0
        END
    ) AS Records_With_Decision_Date,

    SUM(
        CASE
            WHEN Renewal_Decision_Date IS NULL
            THEN 1
            ELSE 0
        END
    ) AS Records_Without_Decision_Date,

    SUM(
        CASE
            WHEN Renewal_Outcome IN ('Renewed', 'Not Renewed')
                 AND Renewal_Decision_Date IS NULL
            THEN 1
            ELSE 0
        END
    ) AS Completed_Without_Decision_Date,

    SUM(
        CASE
            WHEN Renewal_Outcome = 'Pending'
                 AND Renewal_Decision_Date IS NOT NULL
            THEN 1
            ELSE 0
        END
    ) AS Pending_With_Decision_Date

FROM Renewal_Records

GROUP BY Renewal_Outcome

ORDER BY Renewal_Outcome;

-- ============================================================
-- QUERY 18: RENEWAL CUSTOMER AND SUBSCRIPTION REFERENCE VALIDATION
-- ============================================================

SELECT
    COUNT(*) AS Total_Renewal_Records,

    COUNT(c.Customer_ID) AS Matched_Customer_Records,

    COUNT(s.Subscription_ID) AS Matched_Subscription_Records,

    SUM(
        CASE
            WHEN c.Customer_ID IS NULL
            THEN 1
            ELSE 0
        END
    ) AS Unmatched_Customer_Records,

    SUM(
        CASE
            WHEN s.Subscription_ID IS NULL
            THEN 1
            ELSE 0
        END
    ) AS Unmatched_Subscription_Records

FROM Renewal_Records r

LEFT JOIN Customers c
    ON r.Customer_ID = c.Customer_ID

LEFT JOIN Subscriptions s
    ON r.Subscription_ID = s.Subscription_ID;
    
    -- ============================================================
-- QUERY 19: RENEWAL CUSTOMER-SUBSCRIPTION OWNERSHIP VALIDATION
-- ============================================================

SELECT
    COUNT(*) AS Total_Renewal_Records,

    SUM(
        CASE
            WHEN r.Customer_ID = s.Customer_ID
            THEN 1
            ELSE 0
        END
    ) AS Matching_Ownership_Records,

    SUM(
        CASE
            WHEN r.Customer_ID <> s.Customer_ID
            THEN 1
            ELSE 0
        END
    ) AS Mismatched_Ownership_Records

FROM Renewal_Records r

JOIN Subscriptions s
    ON r.Subscription_ID = s.Subscription_ID;