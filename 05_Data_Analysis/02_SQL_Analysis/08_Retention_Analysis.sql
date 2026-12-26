DESCRIBE Retention_Actions;

-- ============================================================
-- QUERY 01: RETENTION ACTION STATUS DISTRIBUTION
-- ============================================================

SELECT
    Action_Status,

    COUNT(*) AS Total_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Retention_Actions),
        2
    ) AS Action_Percentage

FROM Retention_Actions

GROUP BY Action_Status

ORDER BY Total_Actions DESC;

-- ============================================================
-- QUERY 02: RETENTION ACTIONS BY PRIORITY
-- ============================================================

SELECT
    Action_Priority,

    COUNT(*) AS Total_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Retention_Actions),
        2
    ) AS Action_Percentage

FROM Retention_Actions

GROUP BY Action_Priority

ORDER BY
    CASE Action_Priority
        WHEN 'Critical' THEN 1
        WHEN 'High' THEN 2
        WHEN 'Medium' THEN 3
        WHEN 'Low' THEN 4
        ELSE 5
    END;
    
    -- ============================================================
-- QUERY 03: RETENTION ACTION STATUS BY PRIORITY
-- ============================================================

SELECT
    Action_Priority,

    Action_Status,

    COUNT(*) AS Total_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY Action_Priority
        ),
        2
    ) AS Status_Percentage_Within_Priority

FROM Retention_Actions

GROUP BY
    Action_Priority,
    Action_Status

ORDER BY
    CASE Action_Priority
        WHEN 'Critical' THEN 1
        WHEN 'High' THEN 2
        WHEN 'Medium' THEN 3
        WHEN 'Low' THEN 4
        ELSE 5
    END,
    Total_Actions DESC;
    
    -- ============================================================
-- QUERY 04: RETENTION ACTIONS BY CUSTOMER CONCERN
-- ============================================================

SELECT
    Identified_Customer_Concern,

    COUNT(*) AS Total_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Retention_Actions),
        2
    ) AS Action_Percentage

FROM Retention_Actions

GROUP BY Identified_Customer_Concern

ORDER BY Total_Actions DESC;

-- ============================================================
-- QUERY 05: RETENTION ACTIONS BY RECOMMENDED ACTION
-- ============================================================

SELECT
    Recommended_Action,

    COUNT(*) AS Total_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Retention_Actions),
        2
    ) AS Action_Percentage

FROM Retention_Actions

GROUP BY Recommended_Action

ORDER BY Total_Actions DESC;

-- ============================================================
-- QUERY 06: RETENTION ACTIONS BY DEPARTMENT
-- ============================================================

SELECT
    Department,

    COUNT(*) AS Total_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Retention_Actions),
        2
    ) AS Action_Percentage,

    COUNT(DISTINCT Assigned_Owner) AS Unique_Assigned_Owners

FROM Retention_Actions

GROUP BY Department

ORDER BY Total_Actions DESC;

-- ============================================================
-- QUERY 07: RETENTION ACTIONS BY ASSIGNED OWNER
-- ============================================================

SELECT
    Department,

    Assigned_Owner,

    COUNT(*) AS Total_Actions,

    COUNT(
        CASE
            WHEN Action_Status = 'Completed' THEN 1
        END
    ) AS Completed_Actions,

    COUNT(
        CASE
            WHEN Action_Status = 'In Progress' THEN 1
        END
    ) AS In_Progress_Actions,

    COUNT(
        CASE
            WHEN Action_Status = 'Planned' THEN 1
        END
    ) AS Planned_Actions

FROM Retention_Actions

GROUP BY
    Department,
    Assigned_Owner

ORDER BY
    Department,
    Total_Actions DESC;
    
    -- ============================================================
-- QUERY 08: VERIFY RETENTION ACTION STATUS COUNTS
-- ============================================================

SELECT
    Action_Status,

    COUNT(*) AS Total_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Retention_Actions),
        2
    ) AS Action_Percentage

FROM Retention_Actions

GROUP BY Action_Status

ORDER BY Total_Actions DESC;

-- ============================================================
-- QUERY 09: VERIFY OWNER-LEVEL STATUS BREAKDOWN
-- ============================================================

SELECT
    Department,
    Assigned_Owner,

    COUNT(*) AS Total_Actions,

    SUM(CASE WHEN Action_Status = 'Completed' THEN 1 ELSE 0 END)
        AS Completed_Actions,

    SUM(CASE WHEN Action_Status = 'In Progress' THEN 1 ELSE 0 END)
        AS In_Progress_Actions,

    SUM(CASE WHEN Action_Status = 'Planned' THEN 1 ELSE 0 END)
        AS Planned_Actions,

    SUM(CASE WHEN Action_Status = 'Cancelled' THEN 1 ELSE 0 END)
        AS Cancelled_Actions

FROM Retention_Actions

GROUP BY
    Department,
    Assigned_Owner

ORDER BY
    Department,
    Assigned_Owner;
    
    -- ============================================================
-- QUERY 10: RETENTION ACTION DUE-DATE STATUS
-- ============================================================

SELECT
    CASE
        WHEN Action_Status = 'Completed'
            THEN 'Completed'

        WHEN Action_Status = 'Cancelled'
            THEN 'Cancelled'

        WHEN Action_Due_Date < CURRENT_DATE()
            THEN 'Overdue - Open'

        WHEN Action_Due_Date = CURRENT_DATE()
            THEN 'Due Today - Open'

        ELSE 'Upcoming - Open'
    END AS Due_Date_Status,

    COUNT(*) AS Total_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Retention_Actions),
        2
    ) AS Action_Percentage

FROM Retention_Actions

GROUP BY Due_Date_Status

ORDER BY Total_Actions DESC;

-- ============================================================
-- QUERY 11: OVERDUE ACTIONS BY PRIORITY
-- ============================================================

SELECT
    Action_Priority,

    COUNT(*) AS Overdue_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM Retention_Actions
         WHERE Action_Status IN ('Planned', 'In Progress')
           AND Action_Due_Date < CURRENT_DATE()),
        2
    ) AS Percentage_Of_Overdue_Actions

FROM Retention_Actions

WHERE Action_Status IN ('Planned', 'In Progress')
  AND Action_Due_Date < CURRENT_DATE()

GROUP BY Action_Priority

ORDER BY Overdue_Actions DESC;

-- ============================================================
-- QUERY 12: OVERDUE RATE WITHIN EACH PRIORITY
-- ============================================================

SELECT
    Action_Priority,

    COUNT(*) AS Total_Actions,

    SUM(
        CASE
            WHEN Action_Status IN ('Planned', 'In Progress')
             AND Action_Due_Date < CURRENT_DATE()
            THEN 1
            ELSE 0
        END
    ) AS Overdue_Actions,

    ROUND(
        SUM(
            CASE
                WHEN Action_Status IN ('Planned', 'In Progress')
                 AND Action_Due_Date < CURRENT_DATE()
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Overdue_Rate_Percentage

FROM Retention_Actions

GROUP BY Action_Priority

ORDER BY Overdue_Rate_Percentage DESC;

-- ============================================================
-- QUERY 13: OVERDUE ACTIONS BY DEPARTMENT
-- ============================================================

SELECT
    Department,

    COUNT(*) AS Total_Department_Actions,

    SUM(
        CASE
            WHEN Action_Status IN ('Planned', 'In Progress')
             AND Action_Due_Date < CURRENT_DATE()
            THEN 1
            ELSE 0
        END
    ) AS Overdue_Actions,

    ROUND(
        SUM(
            CASE
                WHEN Action_Status IN ('Planned', 'In Progress')
                 AND Action_Due_Date < CURRENT_DATE()
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Department_Overdue_Rate

FROM Retention_Actions

GROUP BY Department

ORDER BY Department_Overdue_Rate DESC;

-- ============================================================
-- QUERY 14: OVERDUE ACTIONS BY ASSIGNED OWNER
-- ============================================================

SELECT
    Department,

    Assigned_Owner,

    COUNT(*) AS Total_Actions,

    SUM(
        CASE
            WHEN Action_Status IN ('Planned', 'In Progress')
             AND Action_Due_Date < CURRENT_DATE()
            THEN 1
            ELSE 0
        END
    ) AS Overdue_Actions,

    ROUND(
        SUM(
            CASE
                WHEN Action_Status IN ('Planned', 'In Progress')
                 AND Action_Due_Date < CURRENT_DATE()
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Overdue_Rate

FROM Retention_Actions

GROUP BY
    Department,
    Assigned_Owner

ORDER BY
    Department,
    Overdue_Actions DESC;
    
    -- ============================================================
-- QUERY 15: OVERDUE ACTIONS BY AGING CATEGORY
-- ============================================================

SELECT
    CASE
        WHEN DATEDIFF(CURRENT_DATE(), Action_Due_Date) BETWEEN 1 AND 30
            THEN '1-30 Days'

        WHEN DATEDIFF(CURRENT_DATE(), Action_Due_Date) BETWEEN 31 AND 60
            THEN '31-60 Days'

        WHEN DATEDIFF(CURRENT_DATE(), Action_Due_Date) BETWEEN 61 AND 90
            THEN '61-90 Days'

        ELSE 'Above 90 Days'
    END AS Overdue_Aging_Category,

    COUNT(*) AS Overdue_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM Retention_Actions
         WHERE Action_Status IN ('Planned', 'In Progress')
           AND Action_Due_Date < CURRENT_DATE()),
        2
    ) AS Percentage_Of_Overdue_Backlog

FROM Retention_Actions

WHERE Action_Status IN ('Planned', 'In Progress')
  AND Action_Due_Date < CURRENT_DATE()

GROUP BY Overdue_Aging_Category

ORDER BY
    CASE Overdue_Aging_Category
        WHEN '1-30 Days' THEN 1
        WHEN '31-60 Days' THEN 2
        WHEN '61-90 Days' THEN 3
        ELSE 4
    END;
    
    -- ============================================================
-- QUERY 16: OVERDUE AGING BY PRIORITY
-- ============================================================

SELECT
    Action_Priority,

    COUNT(*) AS Total_Overdue_Actions,

    ROUND(
        AVG(DATEDIFF(CURRENT_DATE(), Action_Due_Date)),
        2
    ) AS Average_Overdue_Days,

    MIN(
        DATEDIFF(CURRENT_DATE(), Action_Due_Date)
    ) AS Minimum_Overdue_Days,

    MAX(
        DATEDIFF(CURRENT_DATE(), Action_Due_Date)
    ) AS Maximum_Overdue_Days,

    SUM(
        CASE
            WHEN DATEDIFF(CURRENT_DATE(), Action_Due_Date) > 90
            THEN 1
            ELSE 0
        END
    ) AS Over_90_Days_Actions

FROM Retention_Actions

WHERE Action_Status IN ('Planned', 'In Progress')
  AND Action_Due_Date < CURRENT_DATE()

GROUP BY Action_Priority

ORDER BY Average_Overdue_Days DESC;

-- ============================================================
-- QUERY 17: RETENTION ACTION COMPLETION TIMING
-- ============================================================

SELECT
    CASE
        WHEN Completion_Date < Action_Due_Date
            THEN 'Completed Early'

        WHEN Completion_Date = Action_Due_Date
            THEN 'Completed On Due Date'

        WHEN Completion_Date > Action_Due_Date
            THEN 'Completed Late'

        ELSE 'Missing Completion Date'
    END AS Completion_Timing,

    COUNT(*) AS Total_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM Retention_Actions
         WHERE Action_Status = 'Completed'),
        2
    ) AS Percentage_Of_Completed_Actions

FROM Retention_Actions

WHERE Action_Status = 'Completed'

GROUP BY Completion_Timing

ORDER BY Total_Actions DESC;

-- ============================================================
-- QUERY 18: AVERAGE COMPLETION DELAY BY PRIORITY
-- ============================================================

SELECT
    Action_Priority,

    COUNT(*) AS Completed_Actions,

    ROUND(
        AVG(DATEDIFF(Completion_Date, Action_Due_Date)),
        2
    ) AS Average_Delay_Days,

    MIN(
        DATEDIFF(Completion_Date, Action_Due_Date)
    ) AS Minimum_Delay_Days,

    MAX(
        DATEDIFF(Completion_Date, Action_Due_Date)
    ) AS Maximum_Delay_Days

FROM Retention_Actions

WHERE Action_Status = 'Completed'
  AND Completion_Date IS NOT NULL

GROUP BY Action_Priority

ORDER BY Average_Delay_Days DESC;

-- ============================================================
-- QUERY 19: RETENTION ACTIONS BY ACTION OUTCOME
-- ============================================================

SELECT
    Action_Outcome,

    COUNT(*) AS Total_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM Retention_Actions
         WHERE Action_Status = 'Completed'),
        2
    ) AS Percentage_Of_Completed_Actions

FROM Retention_Actions

WHERE Action_Status = 'Completed'

GROUP BY Action_Outcome

ORDER BY Total_Actions DESC;

-- ============================================================
-- QUERY 20: RETENTION ACTION OUTCOME BY DEPARTMENT
-- ============================================================

SELECT
    Department,

    Action_Outcome,

    COUNT(*) AS Total_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY Department),
        2
    ) AS Department_Outcome_Percentage

FROM Retention_Actions

WHERE Action_Status = 'Completed'

GROUP BY
    Department,
    Action_Outcome

ORDER BY
    Department,
    Total_Actions DESC;
    
    -- ============================================================
-- QUERY 21: RETENTION ACTIONS BY SUBSCRIPTION LINKAGE
-- ============================================================

SELECT
    CASE
        WHEN Subscription_ID IS NOT NULL
            THEN 'Subscription Linked'
        ELSE 'Customer Level Only'
    END AS Action_Linkage,

    COUNT(*) AS Total_Actions,

    COUNT(DISTINCT Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Retention_Actions),
        2
    ) AS Action_Percentage

FROM Retention_Actions

GROUP BY Action_Linkage

ORDER BY Total_Actions DESC;

-- ============================================================
-- QUERY 22: RETENTION ACTIONS BY SUBSCRIPTION PLAN
-- ============================================================

SELECT
    s.Subscription_Plan,

    COUNT(*) AS Total_Actions,

    COUNT(DISTINCT r.Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM Retention_Actions
         WHERE Subscription_ID IS NOT NULL),
        2
    ) AS Action_Percentage

FROM Retention_Actions r

INNER JOIN Subscriptions s
    ON r.Subscription_ID = s.Subscription_ID

GROUP BY s.Subscription_Plan

ORDER BY Total_Actions DESC;

-- ============================================================
-- QUERY 23: RETENTION ACTIONS BY SUBSCRIPTION PLAN AND PRIORITY
-- ============================================================

SELECT
    s.Subscription_Plan,

    r.Action_Priority,

    COUNT(*) AS Total_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY s.Subscription_Plan),
        2
    ) AS Plan_Priority_Percentage

FROM Retention_Actions r

INNER JOIN Subscriptions s
    ON r.Subscription_ID = s.Subscription_ID

GROUP BY
    s.Subscription_Plan,
    r.Action_Priority

ORDER BY
    s.Subscription_Plan,
    Total_Actions DESC;
    
    -- ============================================================
-- QUERY 24: RETENTION ACTIONS BY CUSTOMER TYPE
-- ============================================================

SELECT
    c.Customer_Type,

    COUNT(*) AS Total_Actions,

    COUNT(DISTINCT r.Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Retention_Actions),
        2
    ) AS Action_Percentage

FROM Retention_Actions r

INNER JOIN Customers c
    ON r.Customer_ID = c.Customer_ID

GROUP BY c.Customer_Type

ORDER BY Total_Actions DESC;

-- ============================================================
-- QUERY 25: RETENTION ACTIONS BY CUSTOMER STATUS
-- ============================================================

SELECT
    c.Customer_Status,

    COUNT(*) AS Total_Actions,

    COUNT(DISTINCT r.Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Retention_Actions),
        2
    ) AS Action_Percentage

FROM Retention_Actions r

INNER JOIN Customers c
    ON r.Customer_ID = c.Customer_ID

GROUP BY c.Customer_Status

ORDER BY Total_Actions DESC;

-- ============================================================
-- QUERY 26: RETENTION ACTIONS BY CUSTOMER REGION
-- ============================================================

SELECT
    c.Region,

    COUNT(*) AS Total_Actions,

    COUNT(DISTINCT r.Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Retention_Actions),
        2
    ) AS Action_Percentage

FROM Retention_Actions r

INNER JOIN Customers c
    ON r.Customer_ID = c.Customer_ID

GROUP BY c.Region

ORDER BY Total_Actions DESC;

-- ============================================================
-- QUERY 27: RETENTION ACTIONS BY CUSTOMER INDUSTRY
-- ============================================================

SELECT
    c.Industry,

    COUNT(*) AS Total_Actions,

    COUNT(DISTINCT r.Customer_ID) AS Unique_Customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Retention_Actions),
        2
    ) AS Action_Percentage

FROM Retention_Actions r

INNER JOIN Customers c
    ON r.Customer_ID = c.Customer_ID

GROUP BY c.Industry

ORDER BY Total_Actions DESC;

-- ============================================================
-- QUERY 28: RETENTION ACTION STATUS BY CUSTOMER TYPE
-- ============================================================

SELECT
    c.Customer_Type,

    r.Action_Status,

    COUNT(*) AS Total_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY c.Customer_Type),
        2
    ) AS Status_Percentage

FROM Retention_Actions r

INNER JOIN Customers c
    ON r.Customer_ID = c.Customer_ID

GROUP BY
    c.Customer_Type,
    r.Action_Status

ORDER BY
    c.Customer_Type,
    Total_Actions DESC;
    
    -- ============================================================
-- QUERY 29: RETENTION ACTION STATUS BY CUSTOMER STATUS
-- ============================================================

SELECT
    c.Customer_Status,

    r.Action_Status,

    COUNT(*) AS Total_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY c.Customer_Status),
        2
    ) AS Status_Percentage

FROM Retention_Actions r

INNER JOIN Customers c
    ON r.Customer_ID = c.Customer_ID

GROUP BY
    c.Customer_Status,
    r.Action_Status

ORDER BY
    c.Customer_Status,
    Total_Actions DESC;
    
    -- ============================================================
-- QUERY 30: RETENTION ACTION STATUS BY DEPARTMENT
-- ============================================================

SELECT
    Department,

    Action_Status,

    COUNT(*) AS Total_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY Department),
        2
    ) AS Status_Percentage

FROM Retention_Actions

GROUP BY
    Department,
    Action_Status

ORDER BY
    Department,
    Total_Actions DESC;
    
    -- ============================================================
-- QUERY 31: RETENTION ACTION COMPLETION DATE DATA QUALITY
-- ============================================================

SELECT
    Action_Status,

    COUNT(*) AS Total_Actions,

    SUM(
        CASE
            WHEN Completion_Date IS NOT NULL THEN 1
            ELSE 0
        END
    ) AS Actions_With_Completion_Date,

    SUM(
        CASE
            WHEN Completion_Date IS NULL THEN 1
            ELSE 0
        END
    ) AS Actions_Without_Completion_Date,

    SUM(
        CASE
            WHEN Action_Status = 'Completed'
                 AND Completion_Date IS NULL
            THEN 1

            WHEN Action_Status <> 'Completed'
                 AND Completion_Date IS NOT NULL
            THEN 1

            ELSE 0
        END
    ) AS Data_Quality_Mismatches

FROM Retention_Actions

GROUP BY Action_Status

ORDER BY Action_Status;

-- ============================================================
-- QUERY 32: RETENTION ACTION OUTCOME DATA QUALITY
-- ============================================================

SELECT
    Action_Status,

    COUNT(*) AS Total_Actions,

    SUM(
        CASE
            WHEN Action_Outcome IS NOT NULL THEN 1
            ELSE 0
        END
    ) AS Actions_With_Outcome,

    SUM(
        CASE
            WHEN Action_Outcome IS NULL THEN 1
            ELSE 0
        END
    ) AS Actions_Without_Outcome,

    SUM(
        CASE
            WHEN Action_Status = 'Completed'
                 AND Action_Outcome IS NULL
            THEN 1

            WHEN Action_Status <> 'Completed'
                 AND Action_Outcome IS NOT NULL
            THEN 1

            ELSE 0
        END
    ) AS Data_Quality_Mismatches

FROM Retention_Actions

GROUP BY Action_Status

ORDER BY Action_Status;

-- ============================================================
-- QUERY 33: ACTION OUTCOMES FOR CANCELLED ACTIONS
-- ============================================================

SELECT
    Action_Outcome,

    COUNT(*) AS Total_Actions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM Retention_Actions
         WHERE Action_Status = 'Cancelled'),
        2
    ) AS Percentage

FROM Retention_Actions

WHERE Action_Status = 'Cancelled'

GROUP BY Action_Outcome

ORDER BY Total_Actions DESC;

-- ============================================================
-- QUERY 34: RETENTION ACTION SUBSCRIPTION REFERENCE VALIDATION
-- ============================================================

SELECT
    COUNT(*) AS Total_Actions,

    SUM(
        CASE
            WHEN r.Subscription_ID IS NOT NULL THEN 1
            ELSE 0
        END
    ) AS Subscription_Linked_Actions,

    SUM(
        CASE
            WHEN r.Subscription_ID IS NULL THEN 1
            ELSE 0
        END
    ) AS Customer_Level_Actions,

    SUM(
        CASE
            WHEN r.Subscription_ID IS NOT NULL
                 AND s.Subscription_ID IS NOT NULL
            THEN 1
            ELSE 0
        END
    ) AS Valid_Subscription_References,

    SUM(
        CASE
            WHEN r.Subscription_ID IS NOT NULL
                 AND s.Subscription_ID IS NULL
            THEN 1
            ELSE 0
        END
    ) AS Invalid_Subscription_References

FROM Retention_Actions r

LEFT JOIN Subscriptions s
    ON r.Subscription_ID = s.Subscription_ID;
    
    -- ============================================================
-- QUERY 35: RETENTION ACTION CUSTOMER-SUBSCRIPTION OWNERSHIP
-- ============================================================

SELECT
    COUNT(*) AS Subscription_Linked_Actions,

    SUM(
        CASE
            WHEN r.Customer_ID = s.Customer_ID THEN 1
            ELSE 0
        END
    ) AS Matching_Ownership_Records,

    SUM(
        CASE
            WHEN r.Customer_ID <> s.Customer_ID THEN 1
            ELSE 0
        END
    ) AS Ownership_Mismatches

FROM Retention_Actions r

INNER JOIN Subscriptions s
    ON r.Subscription_ID = s.Subscription_ID;
    
    -- ============================================================
-- QUERY 36: RETENTION ACTION CUSTOMER REFERENCE VALIDATION
-- ============================================================

SELECT
    COUNT(*) AS Total_Actions,

    COUNT(DISTINCT r.Customer_ID) AS Unique_Customers_Referenced,

    SUM(
        CASE
            WHEN c.Customer_ID IS NOT NULL THEN 1
            ELSE 0
        END
    ) AS Valid_Customer_References,

    SUM(
        CASE
            WHEN c.Customer_ID IS NULL THEN 1
            ELSE 0
        END
    ) AS Invalid_Customer_References

FROM Retention_Actions r

LEFT JOIN Customers c
    ON r.Customer_ID = c.Customer_ID;