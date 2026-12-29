
USE GlobalElectronics;
GO

/* =========================================================
   1. MONTHLY PHYSICAL STORE ACTIVITY
   ========================================================= */

SELECT
    YEAR([Order Date]) AS SalesYear,
    MONTH([Order Date]) AS SalesMonth,

    COUNT(DISTINCT [Order Date]) AS ActiveSalesDays,

    COUNT(DISTINCT StoreKey) AS ActivePhysicalStores,

    COUNT(DISTINCT CONCAT(
        StoreKey,
        '|',
        CONVERT(VARCHAR(10), [Order Date], 120)
    )) AS PhysicalStoreDays,

    SUM(Quantity) AS TotalPhysicalUnits

FROM dbo.Sales

WHERE StoreKey <> 0
  AND [Order Date] >= '2019-01-01'
  AND [Order Date] < '2021-01-01'

GROUP BY
    YEAR([Order Date]),
    MONTH([Order Date])

ORDER BY
    SalesYear,
    SalesMonth;


/* =========================================================
   2. PHYSICAL VS ONLINE PRODUCTIVITY
   ========================================================= */

WITH MonthlyChannelSales AS (
    SELECT
        YEAR([Order Date]) AS SalesYear,
        MONTH([Order Date]) AS SalesMonth,

        COUNT(DISTINCT [Order Date]) AS ActiveSalesDays,

        COUNT(DISTINCT CASE
            WHEN StoreKey <> 0 THEN StoreKey
        END) AS ActivePhysicalStores,

        COUNT(DISTINCT CASE
            WHEN StoreKey <> 0 THEN CONCAT(
                StoreKey,
                '|',
                CONVERT(VARCHAR(10), [Order Date], 120)
            )
        END) AS PhysicalStoreDays,

        SUM(CASE
            WHEN StoreKey <> 0 THEN Quantity
            ELSE 0
        END) AS PhysicalUnits,

        SUM(CASE
            WHEN StoreKey = 0 THEN Quantity
            ELSE 0
        END) AS OnlineUnits

    FROM dbo.Sales

    WHERE [Order Date] >= '2019-01-01'
      AND [Order Date] < '2021-01-01'

    GROUP BY
        YEAR([Order Date]),
        MONTH([Order Date])
)

SELECT
    SalesYear,
    SalesMonth,
    ActiveSalesDays,
    ActivePhysicalStores,
    PhysicalStoreDays,
    PhysicalUnits,

    CAST(
        PhysicalUnits * 1.0
        / NULLIF(PhysicalStoreDays, 0)
        AS DECIMAL(10,2)
    ) AS UnitsPerPhysicalStoreDay,

    OnlineUnits,

    CAST(
        OnlineUnits * 1.0
        / NULLIF(ActiveSalesDays, 0)
        AS DECIMAL(10,2)
    ) AS OnlineUnitsPerActiveDay

FROM MonthlyChannelSales

ORDER BY
    SalesYear,
    SalesMonth;


/* =========================================================
   3. ELIGIBLE VS ACTIVE PHYSICAL STORES
   Eligible means the store had opened by the end
   of the month being analyzed.
   ========================================================= */

WITH MonthlySales AS (
    SELECT
        DATEFROMPARTS(
            YEAR(s.[Order Date]),
            MONTH(s.[Order Date]),
            1
        ) AS SalesMonth,

        COUNT(DISTINCT s.StoreKey) AS ActivePhysicalStores,

        COUNT(DISTINCT CONCAT(
            s.StoreKey,
            '|',
            CONVERT(VARCHAR(10), s.[Order Date], 120)
        )) AS PhysicalStoreDays,

        SUM(s.Quantity) AS TotalPhysicalUnits

    FROM dbo.Sales s

    WHERE s.StoreKey <> 0
      AND s.[Order Date] >= '2019-01-01'
      AND s.[Order Date] < '2021-01-01'

    GROUP BY
        DATEFROMPARTS(
            YEAR(s.[Order Date]),
            MONTH(s.[Order Date]),
            1
        )
)

SELECT
    YEAR(ms.SalesMonth) AS SalesYear,
    MONTH(ms.SalesMonth) AS SalesMonth,

    COUNT(st.StoreKey) AS EligiblePhysicalStores,

    ms.ActivePhysicalStores,
    ms.PhysicalStoreDays,
    ms.TotalPhysicalUnits,

    CAST(
        ms.ActivePhysicalStores * 100.0
        / NULLIF(COUNT(st.StoreKey), 0)
        AS DECIMAL(5,2)
    ) AS ActiveStorePercentage

FROM MonthlySales ms

JOIN dbo.Stores st
    ON st.StoreKey <> 0
   AND st.[Open Date] < DATEADD(
        MONTH,
        1,
        ms.SalesMonth
   )

GROUP BY
    ms.SalesMonth,
    ms.ActivePhysicalStores,
    ms.PhysicalStoreDays,
    ms.TotalPhysicalUnits

ORDER BY
    ms.SalesMonth;
