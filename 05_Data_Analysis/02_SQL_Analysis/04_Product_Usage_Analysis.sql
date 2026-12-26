-- ============================================================
-- RENEWAL RADAR
-- SQL BUSINESS ANALYSIS
-- SECTION 4: PRODUCT USAGE ANALYSIS
-- QUERY 1: PRODUCT USAGE TREND DISTRIBUTION
-- ============================================================

USE Renewal_Radar;

SELECT
    Usage_Trend,
    COUNT(*) AS Usage_Record_Count,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Product_Usage),
        2
    ) AS Usage_Percentage

FROM Product_Usage
GROUP BY Usage_Trend
ORDER BY Usage_Record_Count DESC;

-- ============================================================
-- QUERY 2: AVERAGE USAGE METRICS BY USAGE TREND
-- ============================================================

SELECT
    Usage_Trend,

    COUNT(*) AS Usage_Record_Count,

    ROUND(AVG(Login_Frequency), 2)
        AS Average_Login_Frequency,

    ROUND(AVG(Active_Users), 2)
        AS Average_Active_Users,

    ROUND(AVG(Feature_Usage), 2)
        AS Average_Feature_Usage

FROM Product_Usage

GROUP BY Usage_Trend

ORDER BY Average_Login_Frequency DESC;

-- ============================================================
-- QUERY 3: PRODUCT USAGE TREND BY INDUSTRY
-- ============================================================

SELECT
    c.Industry,

    COUNT(*) AS Total_Usage_Records,

    SUM(
        CASE
            WHEN p.Usage_Trend = 'Increasing' THEN 1
            ELSE 0
        END
    ) AS Increasing_Records,

    SUM(
        CASE
            WHEN p.Usage_Trend = 'Stable' THEN 1
            ELSE 0
        END
    ) AS Stable_Records,

    SUM(
        CASE
            WHEN p.Usage_Trend = 'Declining' THEN 1
            ELSE 0
        END
    ) AS Declining_Records,

    ROUND(
        SUM(
            CASE
                WHEN p.Usage_Trend = 'Declining' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Declining_Usage_Percentage

FROM Product_Usage p

INNER JOIN Customers c
    ON p.Customer_ID = c.Customer_ID

GROUP BY c.Industry

ORDER BY Declining_Usage_Percentage DESC;

-- ============================================================
-- QUERY 4: PRODUCT USAGE TREND BY SUBSCRIPTION PLAN
-- ============================================================

SELECT
    s.Subscription_Plan,

    COUNT(*) AS Total_Usage_Records,

    COUNT(DISTINCT p.Subscription_ID)
        AS Subscriptions_Represented,

    SUM(
        CASE
            WHEN p.Usage_Trend = 'Increasing' THEN 1
            ELSE 0
        END
    ) AS Increasing_Records,

    SUM(
        CASE
            WHEN p.Usage_Trend = 'Stable' THEN 1
            ELSE 0
        END
    ) AS Stable_Records,

    SUM(
        CASE
            WHEN p.Usage_Trend = 'Declining' THEN 1
            ELSE 0
        END
    ) AS Declining_Records,

    ROUND(
        SUM(
            CASE
                WHEN p.Usage_Trend = 'Declining' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Declining_Usage_Percentage

FROM Product_Usage p

INNER JOIN Subscriptions s
    ON p.Subscription_ID = s.Subscription_ID
   AND p.Customer_ID = s.Customer_ID

GROUP BY s.Subscription_Plan

ORDER BY Declining_Usage_Percentage DESC;

-- ============================================================
-- QUERY 5: PRODUCT USAGE TREND BY CUSTOMER STATUS
-- ============================================================

SELECT
    c.Customer_Status,

    COUNT(*) AS Total_Usage_Records,

    SUM(
        CASE
            WHEN p.Usage_Trend = 'Increasing' THEN 1
            ELSE 0
        END
    ) AS Increasing_Records,

    SUM(
        CASE
            WHEN p.Usage_Trend = 'Stable' THEN 1
            ELSE 0
        END
    ) AS Stable_Records,

    SUM(
        CASE
            WHEN p.Usage_Trend = 'Declining' THEN 1
            ELSE 0
        END
    ) AS Declining_Records,

    ROUND(
        SUM(
            CASE
                WHEN p.Usage_Trend = 'Declining' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Declining_Usage_Percentage,

    ROUND(AVG(p.Login_Frequency), 2)
        AS Average_Login_Frequency,

    ROUND(AVG(p.Active_Users), 2)
        AS Average_Active_Users

FROM Customers c

INNER JOIN Product_Usage p
    ON c.Customer_ID = p.Customer_ID

GROUP BY c.Customer_Status

ORDER BY Declining_Usage_Percentage DESC;

-- ============================================================
-- QUERY 6: PRODUCT USAGE TREND BY SUBSCRIPTION STATUS
-- ============================================================

SELECT
    s.Subscription_Status,

    COUNT(*) AS Total_Usage_Records,

    COUNT(DISTINCT p.Subscription_ID)
        AS Subscriptions_Represented,

    SUM(
        CASE
            WHEN p.Usage_Trend = 'Increasing' THEN 1
            ELSE 0
        END
    ) AS Increasing_Records,

    SUM(
        CASE
            WHEN p.Usage_Trend = 'Stable' THEN 1
            ELSE 0
        END
    ) AS Stable_Records,

    SUM(
        CASE
            WHEN p.Usage_Trend = 'Declining' THEN 1
            ELSE 0
        END
    ) AS Declining_Records,

    ROUND(
        SUM(
            CASE
                WHEN p.Usage_Trend = 'Declining' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Declining_Usage_Percentage,

    ROUND(AVG(p.Login_Frequency), 2)
        AS Average_Login_Frequency,

    ROUND(AVG(p.Active_Users), 2)
        AS Average_Active_Users

FROM Product_Usage p

INNER JOIN Subscriptions s
    ON p.Subscription_ID = s.Subscription_ID
   AND p.Customer_ID = s.Customer_ID

GROUP BY s.Subscription_Status

ORDER BY Declining_Usage_Percentage DESC;

-- ============================================================
-- QUERY 7: MONTHLY PRODUCT USAGE TRENDS
-- ============================================================

SELECT
    YEAR(Reporting_Period) AS Reporting_Year,

    MONTH(Reporting_Period) AS Month_Number,

    MONTHNAME(Reporting_Period) AS Reporting_Month,

    COUNT(*) AS Usage_Record_Count,

    ROUND(AVG(Login_Frequency), 2)
        AS Average_Login_Frequency,

    ROUND(AVG(Active_Users), 2)
        AS Average_Active_Users,

    ROUND(AVG(Feature_Usage), 2)
        AS Average_Feature_Usage,

    SUM(
        CASE
            WHEN Usage_Trend = 'Declining' THEN 1
            ELSE 0
        END
    ) AS Declining_Records

FROM Product_Usage

GROUP BY
    YEAR(Reporting_Period),
    MONTH(Reporting_Period),
    MONTHNAME(Reporting_Period)

ORDER BY
    Reporting_Year,
    Month_Number;
    
    -- ============================================================
-- QUERY 8: LOWEST CUSTOMER ENGAGEMENT ANALYSIS
-- ============================================================

SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.Customer_Status,
    c.Industry,

    COUNT(p.Usage_Record_ID) AS Total_Usage_Records,

    ROUND(AVG(p.Login_Frequency), 2)
        AS Average_Login_Frequency,

    ROUND(AVG(p.Active_Users), 2)
        AS Average_Active_Users,

    ROUND(AVG(p.Feature_Usage), 2)
        AS Average_Feature_Usage,

    SUM(
        CASE
            WHEN p.Usage_Trend = 'Declining' THEN 1
            ELSE 0
        END
    ) AS Declining_Usage_Records

FROM Customers c

INNER JOIN Product_Usage p
    ON c.Customer_ID = p.Customer_ID

GROUP BY
    c.Customer_ID,
    c.Customer_Name,
    c.Customer_Status,
    c.Industry

ORDER BY
    Average_Login_Frequency ASC,
    Average_Feature_Usage ASC

LIMIT 10;

-- ============================================================
-- QUERY 9: INVESTIGATION OF ZERO-USAGE CUSTOMER RECORDS
-- ============================================================

SELECT
    Customer_ID,
    Subscription_ID,
    Reporting_Period,
    Login_Frequency,
    Active_Users,
    Feature_Usage,
    Usage_Trend,
    Last_Activity_Date

FROM Product_Usage

WHERE Customer_ID IN ('CUST0162', 'CUST0140')

ORDER BY
    Customer_ID,
    Reporting_Period;
    
    -- ============================================================
-- QUERY 10: ZERO-USAGE RECORDS BY USAGE TREND
-- ============================================================

SELECT
    Usage_Trend,

    COUNT(*) AS Zero_Usage_Record_Count,

    COUNT(DISTINCT Customer_ID)
        AS Customers_Affected,

    COUNT(DISTINCT Subscription_ID)
        AS Subscriptions_Affected

FROM Product_Usage

WHERE Login_Frequency = 0
  AND Active_Users = 0
  AND Feature_Usage = 0

GROUP BY Usage_Trend

ORDER BY Zero_Usage_Record_Count DESC;

-- ============================================================
-- QUERY 11: ZERO USAGE AND LAST ACTIVITY DATE VALIDATION
-- ============================================================

SELECT
    Usage_Trend,

    COUNT(*) AS Total_Records,

    SUM(
        CASE
            WHEN Login_Frequency = 0
             AND Active_Users = 0
             AND Feature_Usage = 0
            THEN 1
            ELSE 0
        END
    ) AS Zero_Usage_Records,

    SUM(
        CASE
            WHEN Last_Activity_Date IS NULL
            THEN 1
            ELSE 0
        END
    ) AS Missing_Last_Activity_Date,

    SUM(
        CASE
            WHEN Login_Frequency = 0
             AND Active_Users = 0
             AND Feature_Usage = 0
             AND Last_Activity_Date IS NULL
            THEN 1
            ELSE 0
        END
    ) AS Zero_Usage_With_Missing_Date

FROM Product_Usage

GROUP BY Usage_Trend

ORDER BY Usage_Trend;

-- ============================================================
-- QUERY 12: USAGE TREND CONSISTENCY BY SUBSCRIPTION
-- ============================================================

WITH Subscription_Trend_Check AS (
    SELECT
        Subscription_ID,

        COUNT(*) AS Usage_Record_Count,

        COUNT(DISTINCT Usage_Trend)
            AS Distinct_Usage_Trends,

        GROUP_CONCAT(
            DISTINCT Usage_Trend
            ORDER BY Usage_Trend
            SEPARATOR ', '
        ) AS Observed_Usage_Trends

    FROM Product_Usage

    GROUP BY Subscription_ID
)

SELECT
    Distinct_Usage_Trends,

    COUNT(*) AS Subscription_Count,

    SUM(Usage_Record_Count) AS Total_Usage_Records

FROM Subscription_Trend_Check

GROUP BY Distinct_Usage_Trends

ORDER BY Distinct_Usage_Trends;

-- ============================================================
-- QUERY 13: SUBSCRIPTION-LEVEL USAGE TREND DISTRIBUTION
-- ============================================================

SELECT
    Usage_Trend,

    COUNT(DISTINCT Subscription_ID)
        AS Subscription_Count,

    COUNT(*) AS Total_Usage_Records,

    ROUND(
        COUNT(DISTINCT Subscription_ID) * 100.0 /
        (SELECT COUNT(DISTINCT Subscription_ID)
         FROM Product_Usage),
        2
    ) AS Subscription_Percentage

FROM Product_Usage

GROUP BY Usage_Trend

ORDER BY Subscription_Count DESC;

-- ============================================================
-- QUERY 14: SUBSCRIPTION-LEVEL ZERO-USAGE ANALYSIS
-- ============================================================

WITH Subscription_Engagement AS (
    SELECT
        Subscription_ID,

        COUNT(*) AS Reporting_Months,

        SUM(
            CASE
                WHEN Login_Frequency = 0
                 AND Active_Users = 0
                 AND Feature_Usage = 0
                THEN 1
                ELSE 0
            END
        ) AS Zero_Usage_Months

    FROM Product_Usage
    GROUP BY Subscription_ID
)

SELECT
    CASE
        WHEN Reporting_Months = 12
         AND Zero_Usage_Months = 12
        THEN 'Zero Usage in All 12 Months'

        WHEN Zero_Usage_Months BETWEEN 1 AND 11
        THEN 'Intermittent Zero Usage'

        WHEN Reporting_Months = 12
         AND Zero_Usage_Months = 0
        THEN 'Usage Recorded in All 12 Months'

        ELSE 'Incomplete Reporting'
    END AS Engagement_Category,

    COUNT(*) AS Subscription_Count,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(DISTINCT Subscription_ID)
         FROM Product_Usage),
        2
    ) AS Subscription_Percentage

FROM Subscription_Engagement

GROUP BY Engagement_Category

ORDER BY Subscription_Count DESC;

-- ============================================================
-- QUERY 15: ENGAGEMENT CATEGORY BY USAGE TREND
-- ============================================================

WITH Subscription_Engagement AS (
    SELECT
        Subscription_ID,
        MAX(Usage_Trend) AS Usage_Trend,

        COUNT(*) AS Reporting_Months,

        SUM(
            CASE
                WHEN Login_Frequency = 0
                 AND Active_Users = 0
                 AND Feature_Usage = 0
                THEN 1
                ELSE 0
            END
        ) AS Zero_Usage_Months

    FROM Product_Usage
    GROUP BY Subscription_ID
),

Engagement_Categories AS (
    SELECT
        Subscription_ID,
        Usage_Trend,

        CASE
            WHEN Zero_Usage_Months = 12
                THEN 'Zero Usage in All 12 Months'

            WHEN Zero_Usage_Months BETWEEN 1 AND 11
                THEN 'Intermittent Zero Usage'

            WHEN Zero_Usage_Months = 0
                THEN 'Usage Recorded in All 12 Months'

            ELSE 'Incomplete Reporting'
        END AS Engagement_Category

    FROM Subscription_Engagement
)

SELECT
    Usage_Trend,
    Engagement_Category,

    COUNT(*) AS Subscription_Count,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY Usage_Trend
        ),
        2
    ) AS Percentage_Within_Usage_Trend

FROM Engagement_Categories

GROUP BY
    Usage_Trend,
    Engagement_Category

ORDER BY
    Usage_Trend,
    Subscription_Count DESC;
    
    -- ============================================================
-- QUERY 16: FEATURE ADOPTION ANALYSIS
-- ============================================================

WITH Feature_Records AS (

    SELECT
        'Analytics' AS Feature_Name,
        Usage_Record_ID,
        Subscription_ID
    FROM Product_Usage
    WHERE FIND_IN_SET(
        'Analytics',
        REPLACE(TRIM(Feature_Adoption_Indicators), ', ', ',')
    ) > 0

    UNION ALL

    SELECT
        'Automation',
        Usage_Record_ID,
        Subscription_ID
    FROM Product_Usage
    WHERE FIND_IN_SET(
        'Automation',
        REPLACE(TRIM(Feature_Adoption_Indicators), ', ', ',')
    ) > 0

    UNION ALL

    SELECT
        'Collaboration',
        Usage_Record_ID,
        Subscription_ID
    FROM Product_Usage
    WHERE FIND_IN_SET(
        'Collaboration',
        REPLACE(TRIM(Feature_Adoption_Indicators), ', ', ',')
    ) > 0

    UNION ALL

    SELECT
        'Integrations',
        Usage_Record_ID,
        Subscription_ID
    FROM Product_Usage
    WHERE FIND_IN_SET(
        'Integrations',
        REPLACE(TRIM(Feature_Adoption_Indicators), ', ', ',')
    ) > 0

    UNION ALL

    SELECT
        'Reporting',
        Usage_Record_ID,
        Subscription_ID
    FROM Product_Usage
    WHERE FIND_IN_SET(
        'Reporting',
        REPLACE(TRIM(Feature_Adoption_Indicators), ', ', ',')
    ) > 0
)

SELECT
    Feature_Name,

    COUNT(*) AS Feature_Adoption_Records,

    COUNT(DISTINCT Subscription_ID)
        AS Subscriptions_Represented,

    ROUND(
        COUNT(*) * 100.0 /
        (
            SELECT COUNT(*)
            FROM Product_Usage
            WHERE NULLIF(
                TRIM(Feature_Adoption_Indicators), ''
            ) IS NOT NULL
        ),
        2
    ) AS Percentage_of_Populated_Records

FROM Feature_Records

GROUP BY Feature_Name

ORDER BY Feature_Adoption_Records DESC;

-- ============================================================
-- QUERY 17: FEATURE ADOPTION BY SUBSCRIPTION PLAN
-- ============================================================

WITH Feature_Records AS (

    SELECT
        Usage_Record_ID,
        Subscription_ID,
        'Analytics' AS Feature_Name
    FROM Product_Usage
    WHERE FIND_IN_SET(
        'Analytics',
        REPLACE(TRIM(Feature_Adoption_Indicators), ', ', ',')
    ) > 0

    UNION ALL

    SELECT
        Usage_Record_ID,
        Subscription_ID,
        'Automation'
    FROM Product_Usage
    WHERE FIND_IN_SET(
        'Automation',
        REPLACE(TRIM(Feature_Adoption_Indicators), ', ', ',')
    ) > 0

    UNION ALL

    SELECT
        Usage_Record_ID,
        Subscription_ID,
        'Collaboration'
    FROM Product_Usage
    WHERE FIND_IN_SET(
        'Collaboration',
        REPLACE(TRIM(Feature_Adoption_Indicators), ', ', ',')
    ) > 0

    UNION ALL

    SELECT
        Usage_Record_ID,
        Subscription_ID,
        'Integrations'
    FROM Product_Usage
    WHERE FIND_IN_SET(
        'Integrations',
        REPLACE(TRIM(Feature_Adoption_Indicators), ', ', ',')
    ) > 0

    UNION ALL

    SELECT
        Usage_Record_ID,
        Subscription_ID,
        'Reporting'
    FROM Product_Usage
    WHERE FIND_IN_SET(
        'Reporting',
        REPLACE(TRIM(Feature_Adoption_Indicators), ', ', ',')
    ) > 0
)

SELECT
    s.Subscription_Plan,
    f.Feature_Name,

    COUNT(*) AS Adoption_Records,

    COUNT(DISTINCT f.Subscription_ID)
        AS Subscriptions_Represented,

    ROUND(
        COUNT(*) * 100.0 /
        (
            SELECT COUNT(*)
            FROM Product_Usage p
            INNER JOIN Subscriptions sub
                ON p.Subscription_ID = sub.Subscription_ID
               AND p.Customer_ID = sub.Customer_ID
            WHERE sub.Subscription_Plan = s.Subscription_Plan
              AND NULLIF(
                  TRIM(p.Feature_Adoption_Indicators), ''
              ) IS NOT NULL
        ),
        2
    ) AS Adoption_Percentage

FROM Feature_Records f

INNER JOIN Subscriptions s
    ON f.Subscription_ID = s.Subscription_ID

GROUP BY
    s.Subscription_Plan,
    f.Feature_Name

ORDER BY
    s.Subscription_Plan,
    Adoption_Records DESC;
    
    -- ============================================================
-- QUERY 17: FEATURE ADOPTION BY SUBSCRIPTION PLAN
-- ============================================================

WITH Base_Usage AS (

    SELECT
        p.Usage_Record_ID,
        p.Subscription_ID,
        s.Subscription_Plan,
        p.Feature_Adoption_Indicators

    FROM Product_Usage p

    INNER JOIN Subscriptions s
        ON p.Subscription_ID = s.Subscription_ID
       AND p.Customer_ID = s.Customer_ID

    WHERE NULLIF(
        TRIM(p.Feature_Adoption_Indicators), ''
    ) IS NOT NULL
),

Feature_List AS (

    SELECT 'Analytics' AS Feature_Name
    UNION ALL
    SELECT 'Automation'
    UNION ALL
    SELECT 'Collaboration'
    UNION ALL
    SELECT 'Integrations'
    UNION ALL
    SELECT 'Reporting'
),

Plan_Record_Counts AS (

    SELECT
        Subscription_Plan,
        COUNT(*) AS Populated_Indicator_Records

    FROM Base_Usage

    GROUP BY Subscription_Plan
),

Feature_Records AS (

    SELECT
        b.Subscription_Plan,
        b.Subscription_ID,
        f.Feature_Name

    FROM Base_Usage b

    CROSS JOIN Feature_List f

    WHERE FIND_IN_SET(
        f.Feature_Name,
        REPLACE(TRIM(b.Feature_Adoption_Indicators), ', ', ',')
    ) > 0
),

Feature_Summary AS (

    SELECT
        Subscription_Plan,
        Feature_Name,

        COUNT(*) AS Adoption_Records,

        COUNT(DISTINCT Subscription_ID)
            AS Subscriptions_Represented

    FROM Feature_Records

    GROUP BY
        Subscription_Plan,
        Feature_Name
)

SELECT
    fs.Subscription_Plan,
    fs.Feature_Name,
    fs.Adoption_Records,
    fs.Subscriptions_Represented,

    ROUND(
        fs.Adoption_Records * 100.0 /
        prc.Populated_Indicator_Records,
        2
    ) AS Adoption_Percentage

FROM Feature_Summary fs

INNER JOIN Plan_Record_Counts prc
    ON fs.Subscription_Plan = prc.Subscription_Plan

ORDER BY
    fs.Subscription_Plan,
    fs.Adoption_Records DESC;
-- ============================================================
-- QUERY 18: FEATURE ADOPTION BY INDUSTRY
-- ============================================================

WITH Base_Usage AS (

    SELECT
        p.Usage_Record_ID,
        p.Subscription_ID,
        c.Industry,
        p.Feature_Adoption_Indicators

    FROM Product_Usage p

    INNER JOIN Subscriptions s
        ON p.Subscription_ID = s.Subscription_ID
       AND p.Customer_ID = s.Customer_ID

    INNER JOIN Customers c
        ON p.Customer_ID = c.Customer_ID

    WHERE NULLIF(
        TRIM(p.Feature_Adoption_Indicators), ''
    ) IS NOT NULL
),

Feature_List AS (

    SELECT 'Analytics' AS Feature_Name
    UNION ALL
    SELECT 'Automation'
    UNION ALL
    SELECT 'Collaboration'
    UNION ALL
    SELECT 'Integrations'
    UNION ALL
    SELECT 'Reporting'
),

Industry_Record_Counts AS (

    SELECT
        Industry,
        COUNT(*) AS Populated_Indicator_Records

    FROM Base_Usage

    GROUP BY Industry
),

Feature_Records AS (

    SELECT
        b.Industry,
        b.Subscription_ID,
        f.Feature_Name

    FROM Base_Usage b

    CROSS JOIN Feature_List f

    WHERE FIND_IN_SET(
        f.Feature_Name,
        REPLACE(TRIM(b.Feature_Adoption_Indicators), ', ', ',')
    ) > 0
),

Feature_Summary AS (

    SELECT
        Industry,
        Feature_Name,

        COUNT(*) AS Adoption_Records,

        COUNT(DISTINCT Subscription_ID)
            AS Subscriptions_Represented

    FROM Feature_Records

    GROUP BY
        Industry,
        Feature_Name
)

SELECT
    fs.Industry,
    fs.Feature_Name,
    fs.Adoption_Records,
    fs.Subscriptions_Represented,

    ROUND(
        fs.Adoption_Records * 100.0 /
        irc.Populated_Indicator_Records,
        2
    ) AS Adoption_Percentage

FROM Feature_Summary fs

INNER JOIN Industry_Record_Counts irc
    ON fs.Industry = irc.Industry

ORDER BY
    fs.Industry,
    fs.Adoption_Records DESC;
    
    -- ============================================================
-- QUERY 19: FEATURE ADOPTION BY CUSTOMER STATUS
-- ============================================================

WITH Base_Usage AS (

    SELECT
        p.Usage_Record_ID,
        p.Subscription_ID,
        c.Customer_Status,
        p.Feature_Adoption_Indicators

    FROM Product_Usage p

    INNER JOIN Subscriptions s
        ON p.Subscription_ID = s.Subscription_ID
       AND p.Customer_ID = s.Customer_ID

    INNER JOIN Customers c
        ON p.Customer_ID = c.Customer_ID

    WHERE NULLIF(
        TRIM(p.Feature_Adoption_Indicators), ''
    ) IS NOT NULL
),

Feature_List AS (

    SELECT 'Analytics' AS Feature_Name
    UNION ALL
    SELECT 'Automation'
    UNION ALL
    SELECT 'Collaboration'
    UNION ALL
    SELECT 'Integrations'
    UNION ALL
    SELECT 'Reporting'
),

Status_Record_Counts AS (

    SELECT
        Customer_Status,
        COUNT(*) AS Populated_Indicator_Records

    FROM Base_Usage

    GROUP BY Customer_Status
),

Feature_Records AS (

    SELECT
        b.Customer_Status,
        b.Subscription_ID,
        f.Feature_Name

    FROM Base_Usage b

    CROSS JOIN Feature_List f

    WHERE FIND_IN_SET(
        f.Feature_Name,
        REPLACE(TRIM(b.Feature_Adoption_Indicators), ', ', ',')
    ) > 0
),

Feature_Summary AS (

    SELECT
        Customer_Status,
        Feature_Name,

        COUNT(*) AS Adoption_Records,

        COUNT(DISTINCT Subscription_ID)
            AS Subscriptions_Represented

    FROM Feature_Records

    GROUP BY
        Customer_Status,
        Feature_Name
)

SELECT
    fs.Customer_Status,
    fs.Feature_Name,
    fs.Adoption_Records,
    fs.Subscriptions_Represented,

    ROUND(
        fs.Adoption_Records * 100.0 /
        src.Populated_Indicator_Records,
        2
    ) AS Adoption_Percentage

FROM Feature_Summary fs

INNER JOIN Status_Record_Counts src
    ON fs.Customer_Status = src.Customer_Status

ORDER BY
    fs.Customer_Status,
    fs.Adoption_Records DESC;
    
    -- ============================================================
-- QUERY 20: FEATURE ADOPTION BY SUBSCRIPTION STATUS
-- ============================================================

WITH Base_Usage AS (

    SELECT
        p.Usage_Record_ID,
        p.Subscription_ID,
        s.Subscription_Status,
        p.Feature_Adoption_Indicators

    FROM Product_Usage p

    INNER JOIN Subscriptions s
        ON p.Subscription_ID = s.Subscription_ID
       AND p.Customer_ID = s.Customer_ID

    WHERE NULLIF(
        TRIM(p.Feature_Adoption_Indicators), ''
    ) IS NOT NULL
),

Feature_List AS (

    SELECT 'Analytics' AS Feature_Name
    UNION ALL
    SELECT 'Automation'
    UNION ALL
    SELECT 'Collaboration'
    UNION ALL
    SELECT 'Integrations'
    UNION ALL
    SELECT 'Reporting'
),

Status_Record_Counts AS (

    SELECT
        Subscription_Status,
        COUNT(*) AS Populated_Indicator_Records

    FROM Base_Usage

    GROUP BY Subscription_Status
),

Feature_Records AS (

    SELECT
        b.Subscription_Status,
        b.Subscription_ID,
        f.Feature_Name

    FROM Base_Usage b

    CROSS JOIN Feature_List f

    WHERE FIND_IN_SET(
        f.Feature_Name,
        REPLACE(TRIM(b.Feature_Adoption_Indicators), ', ', ',')
    ) > 0
),

Feature_Summary AS (

    SELECT
        Subscription_Status,
        Feature_Name,

        COUNT(*) AS Adoption_Records,

        COUNT(DISTINCT Subscription_ID)
            AS Subscriptions_Represented

    FROM Feature_Records

    GROUP BY
        Subscription_Status,
        Feature_Name
)

SELECT
    fs.Subscription_Status,
    fs.Feature_Name,
    fs.Adoption_Records,
    fs.Subscriptions_Represented,

    ROUND(
        fs.Adoption_Records * 100.0 /
        src.Populated_Indicator_Records,
        2
    ) AS Adoption_Percentage

FROM Feature_Summary fs

INNER JOIN Status_Record_Counts src
    ON fs.Subscription_Status = src.Subscription_Status

ORDER BY
    fs.Subscription_Status,
    fs.Adoption_Records DESC;
