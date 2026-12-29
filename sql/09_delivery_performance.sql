USE GlobalElectronics;
GO

/* =========================================================
   ONLINE DELIVERY PERFORMANCE

   Delivery dates are available for online orders only.

   Delivery Duration:
       DATEDIFF(DAY, Order Date, Delivery Date)

   This measures calendar days, not business days.
   ========================================================= */


/* =========================================================
   1. DELIVERY DATE COVERAGE BY SALES CHANNEL

   StoreKey 0 represents online sales.
   ========================================================= */

SELECT
    CASE
        WHEN st.StoreKey = 0 THEN 'Online'
        ELSE 'Physical Store'
    END AS SalesChannel,

    COUNT(*) AS TotalOrderLines,

    SUM(CASE
        WHEN s.[Delivery Date] IS NOT NULL THEN 1
        ELSE 0
    END) AS LinesWithDeliveryDate,

    SUM(CASE
        WHEN s.[Delivery Date] IS NULL THEN 1
        ELSE 0
    END) AS LinesWithoutDeliveryDate,

    CAST(
        SUM(CASE
            WHEN s.[Delivery Date] IS NOT NULL THEN 1.0
            ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(6,2)
    ) AS DeliveryDateCoveragePct,

    MIN(s.[Delivery Date]) AS FirstDeliveryDate,
    MAX(s.[Delivery Date]) AS LastDeliveryDate

FROM dbo.Sales AS s
INNER JOIN dbo.Stores AS st
    ON s.StoreKey = st.StoreKey

GROUP BY
    CASE
        WHEN st.StoreKey = 0 THEN 'Online'
        ELSE 'Physical Store'
    END;


/* =========================================================
   2. ORDER-LEVEL DELIVERY DATE VALIDATION

   Checks:
   - Consistent order dates within each order
   - Consistent delivery dates within each order
   - Deliveries before order dates
   - Same-day deliveries
   - Minimum and maximum delivery durations
   ========================================================= */

WITH OnlineOrders AS (
    SELECT
        s.[Order Number],

        MIN(s.[Order Date]) AS OrderDate,
        MAX(s.[Order Date]) AS MaxOrderDate,

        MIN(s.[Delivery Date]) AS DeliveryDate,
        MAX(s.[Delivery Date]) AS MaxDeliveryDate,

        COUNT(*) AS OrderLines

    FROM dbo.Sales AS s
    INNER JOIN dbo.Stores AS st
        ON s.StoreKey = st.StoreKey

    WHERE st.StoreKey = 0

    GROUP BY s.[Order Number]
)
SELECT
    COUNT(*) AS TotalOnlineOrders,

    SUM(CASE
        WHEN OrderDate <> MaxOrderDate THEN 1
        ELSE 0
    END) AS OrdersWithInconsistentOrderDates,

    SUM(CASE
        WHEN DeliveryDate <> MaxDeliveryDate THEN 1
        ELSE 0
    END) AS OrdersWithInconsistentDeliveryDates,

    SUM(CASE
        WHEN DeliveryDate < OrderDate THEN 1
        ELSE 0
    END) AS DeliveriesBeforeOrderDate,

    SUM(CASE
        WHEN DeliveryDate = OrderDate THEN 1
        ELSE 0
    END) AS SameDayDeliveries,

    MIN(DATEDIFF(DAY, OrderDate, DeliveryDate))
        AS MinimumDeliveryDays,

    MAX(DATEDIFF(DAY, OrderDate, DeliveryDate))
        AS MaximumDeliveryDays

FROM OnlineOrders;


/* =========================================================
   3. OVERALL AND COUNTRY DELIVERY PERFORMANCE

   Average, median, P90, minimum, and maximum delivery days.

   P90 means 90% of orders were delivered within this
   number of calendar days.
   ========================================================= */

WITH OnlineOrders AS (
    SELECT
        s.[Order Number],
        c.Country,

        MIN(s.[Order Date]) AS OrderDate,
        MIN(s.[Delivery Date]) AS DeliveryDate

    FROM dbo.Sales AS s
    INNER JOIN dbo.Stores AS st
        ON s.StoreKey = st.StoreKey
    INNER JOIN dbo.Customers AS c
        ON s.CustomerKey = c.CustomerKey

    WHERE st.StoreKey = 0

    GROUP BY
        s.[Order Number],
        c.Country
),
DeliveryDurations AS (
    SELECT
        [Order Number],
        Country,
        DATEDIFF(DAY, OrderDate, DeliveryDate) AS DeliveryDays
    FROM OnlineOrders
),
ScopedDurations AS (
    SELECT
        Country AS Scope,
        DeliveryDays
    FROM DeliveryDurations

    UNION ALL

    SELECT
        'All Countries' AS Scope,
        DeliveryDays
    FROM DeliveryDurations
),
SummaryStats AS (
    SELECT
        Scope,
        COUNT(*) AS TotalOrders,

        CAST(
            AVG(DeliveryDays * 1.0)
            AS DECIMAL(6,2)
        ) AS AverageDeliveryDays,

        MIN(DeliveryDays) AS MinimumDeliveryDays,
        MAX(DeliveryDays) AS MaximumDeliveryDays

    FROM ScopedDurations
    GROUP BY Scope
),
PercentileStats AS (
    SELECT DISTINCT
        Scope,

        PERCENTILE_CONT(0.50)
            WITHIN GROUP (ORDER BY DeliveryDays)
            OVER (PARTITION BY Scope) AS MedianDeliveryDays,

        PERCENTILE_CONT(0.90)
            WITHIN GROUP (ORDER BY DeliveryDays)
            OVER (PARTITION BY Scope) AS P90DeliveryDays

    FROM ScopedDurations
)
SELECT
    s.Scope,
    s.TotalOrders,
    s.AverageDeliveryDays,

    CAST(
        p.MedianDeliveryDays AS DECIMAL(6,2)
    ) AS MedianDeliveryDays,

    CAST(
        p.P90DeliveryDays AS DECIMAL(6,2)
    ) AS P90DeliveryDays,

    s.MinimumDeliveryDays,
    s.MaximumDeliveryDays

FROM SummaryStats AS s
INNER JOIN PercentileStats AS p
    ON s.Scope = p.Scope

ORDER BY
    CASE
        WHEN s.Scope = 'All Countries' THEN 0
        ELSE 1
    END,
    s.Scope;


/* =========================================================
   4. ANNUAL DELIVERY PERFORMANCE

   2021 is a partial year and should not be compared
   directly with full-year results.
   ========================================================= */

WITH OnlineOrders AS (
    SELECT
        s.[Order Number],
        MIN(s.[Order Date]) AS OrderDate,
        MIN(s.[Delivery Date]) AS DeliveryDate

    FROM dbo.Sales AS s
    INNER JOIN dbo.Stores AS st
        ON s.StoreKey = st.StoreKey

    WHERE st.StoreKey = 0

    GROUP BY s.[Order Number]
),
DeliveryDurations AS (
    SELECT
        YEAR(OrderDate) AS SalesYear,
        DATEDIFF(DAY, OrderDate, DeliveryDate) AS DeliveryDays
    FROM OnlineOrders
),
SummaryStats AS (
    SELECT
        SalesYear,
        COUNT(*) AS TotalOrders,

        CAST(
            AVG(DeliveryDays * 1.0)
            AS DECIMAL(6,2)
        ) AS AverageDeliveryDays,

        MIN(DeliveryDays) AS MinimumDeliveryDays,
        MAX(DeliveryDays) AS MaximumDeliveryDays

    FROM DeliveryDurations
    GROUP BY SalesYear
),
PercentileStats AS (
    SELECT DISTINCT
        SalesYear,

        PERCENTILE_CONT(0.50)
            WITHIN GROUP (ORDER BY DeliveryDays)
            OVER (PARTITION BY SalesYear) AS MedianDeliveryDays,

        PERCENTILE_CONT(0.90)
            WITHIN GROUP (ORDER BY DeliveryDays)
            OVER (PARTITION BY SalesYear) AS P90DeliveryDays

    FROM DeliveryDurations
)
SELECT
    s.SalesYear,
    s.TotalOrders,
    s.AverageDeliveryDays,

    CAST(
        p.MedianDeliveryDays AS DECIMAL(6,2)
    ) AS MedianDeliveryDays,

    CAST(
        p.P90DeliveryDays AS DECIMAL(6,2)
    ) AS P90DeliveryDays,

    s.MinimumDeliveryDays,
    s.MaximumDeliveryDays

FROM SummaryStats AS s
INNER JOIN PercentileStats AS p
    ON s.SalesYear = p.SalesYear

ORDER BY s.SalesYear;


/* =========================================================
   5. MONTHLY DELIVERY PERFORMANCE

   Examines whether delivery improvements were consistent
   across months or influenced by seasonal fluctuations.

   Months with few orders should be interpreted cautiously.
   ========================================================= */

WITH OnlineOrders AS (
    SELECT
        s.[Order Number],
        MIN(s.[Order Date]) AS OrderDate,
        MIN(s.[Delivery Date]) AS DeliveryDate

    FROM dbo.Sales AS s
    INNER JOIN dbo.Stores AS st
        ON s.StoreKey = st.StoreKey

    WHERE st.StoreKey = 0

    GROUP BY s.[Order Number]
),
DeliveryDurations AS (
    SELECT
        YEAR(OrderDate) AS SalesYear,
        MONTH(OrderDate) AS SalesMonth,

        DATEDIFF(DAY, OrderDate, DeliveryDate)
            AS DeliveryDays

    FROM OnlineOrders
),
MonthlyStats AS (
    SELECT
        SalesYear,
        SalesMonth,
        COUNT(*) AS TotalOrders,

        CAST(
            AVG(DeliveryDays * 1.0)
            AS DECIMAL(6,2)
        ) AS AverageDeliveryDays,

        MIN(DeliveryDays) AS MinimumDeliveryDays,
        MAX(DeliveryDays) AS MaximumDeliveryDays

    FROM DeliveryDurations
    GROUP BY
        SalesYear,
        SalesMonth
),
MonthlyPercentiles AS (
    SELECT DISTINCT
        SalesYear,
        SalesMonth,

        PERCENTILE_CONT(0.50)
            WITHIN GROUP (ORDER BY DeliveryDays)
            OVER (
                PARTITION BY SalesYear, SalesMonth
            ) AS MedianDeliveryDays,

        PERCENTILE_CONT(0.90)
            WITHIN GROUP (ORDER BY DeliveryDays)
            OVER (
                PARTITION BY SalesYear, SalesMonth
            ) AS P90DeliveryDays

    FROM DeliveryDurations
)
SELECT
    m.SalesYear,
    m.SalesMonth,
    m.TotalOrders,
    m.AverageDeliveryDays,

    CAST(
        p.MedianDeliveryDays AS DECIMAL(6,2)
    ) AS MedianDeliveryDays,

    CAST(
        p.P90DeliveryDays AS DECIMAL(6,2)
    ) AS P90DeliveryDays,

    m.MinimumDeliveryDays,
    m.MaximumDeliveryDays

FROM MonthlyStats AS m
INNER JOIN MonthlyPercentiles AS p
    ON m.SalesYear = p.SalesYear
    AND m.SalesMonth = p.SalesMonth

ORDER BY
    m.SalesYear,
    m.SalesMonth;