
USE GlobalElectronics;
GO

/* =========================================================
   1. OVERALL SALES SUMMARY
   ========================================================= */

SELECT
    COUNT(*) AS TotalSalesLines,
    COUNT(DISTINCT [Order Number]) AS TotalOrders,
    COUNT(DISTINCT CustomerKey) AS UniqueCustomers,
    COUNT(DISTINCT ProductKey) AS ProductsSold,
    SUM(Quantity) AS TotalUnitsSold,
    MIN([Order Date]) AS FirstOrderDate,
    MAX([Order Date]) AS LastOrderDate
FROM dbo.Sales;


/* =========================================================
   2. ANNUAL SALES PERFORMANCE
   ========================================================= */

SELECT
    YEAR([Order Date]) AS SalesYear,
    COUNT(DISTINCT [Order Number]) AS TotalOrders,
    COUNT(*) AS TotalSalesLines,
    SUM(Quantity) AS TotalUnitsSold
FROM dbo.Sales
GROUP BY YEAR([Order Date])
ORDER BY SalesYear;


/* =========================================================
   3. SALES BY CURRENCY
   ========================================================= */

SELECT
    [Currency Code],
    COUNT(DISTINCT [Order Number]) AS TotalOrders,
    COUNT(*) AS TotalSalesLines,
    SUM(Quantity) AS TotalUnitsSold
FROM dbo.Sales
GROUP BY [Currency Code]
ORDER BY TotalUnitsSold DESC;


/* =========================================================
   4. PHYSICAL VS ONLINE SALES
   StoreKey 0 represents online sales.
   ========================================================= */

SELECT
    CASE
        WHEN StoreKey = 0 THEN 'Online'
        ELSE 'Physical Store'
    END AS SalesChannel,
    COUNT(DISTINCT [Order Number]) AS TotalOrders,
    COUNT(*) AS TotalSalesLines,
    SUM(Quantity) AS TotalUnitsSold
FROM dbo.Sales
GROUP BY
    CASE
        WHEN StoreKey = 0 THEN 'Online'
        ELSE 'Physical Store'
    END
ORDER BY TotalUnitsSold DESC;


/* =========================================================
   5. MONTHLY SALES: 2019 VS 2020
   ========================================================= */

SELECT
    YEAR([Order Date]) AS SalesYear,
    MONTH([Order Date]) AS SalesMonth,
    COUNT(DISTINCT [Order Number]) AS TotalOrders,
    SUM(Quantity) AS TotalUnits,
    COUNT(*) AS TotalSalesLines
FROM dbo.Sales
WHERE [Order Date] >= '2019-01-01'
  AND [Order Date] < '2021-01-01'
GROUP BY
    YEAR([Order Date]),
    MONTH([Order Date])
ORDER BY
    SalesYear,
    SalesMonth;


/* =========================================================
   6. MONTHLY SALES BY CHANNEL: 2019 VS 2020
   ========================================================= */

SELECT
    YEAR([Order Date]) AS SalesYear,
    MONTH([Order Date]) AS SalesMonth,
    CASE
        WHEN StoreKey = 0 THEN 'Online'
        ELSE 'Physical Store'
    END AS SalesChannel,
    COUNT(DISTINCT [Order Number]) AS TotalOrders,
    SUM(Quantity) AS TotalUnits
FROM dbo.Sales
WHERE [Order Date] >= '2019-01-01'
  AND [Order Date] < '2021-01-01'
GROUP BY
    YEAR([Order Date]),
    MONTH([Order Date]),
    CASE
        WHEN StoreKey = 0 THEN 'Online'
        ELSE 'Physical Store'
    END
ORDER BY
    SalesYear,
    SalesMonth,
    SalesChannel;


/* =========================================================
   7. MONTHLY SALES COVERAGE
   Compares active sales days with calendar days.
   ========================================================= */

SELECT
    YEAR([Order Date]) AS SalesYear,
    MONTH([Order Date]) AS SalesMonth,
    DAY(EOMONTH(MIN([Order Date]))) AS CalendarDays,
    COUNT(DISTINCT [Order Date]) AS ActiveSalesDays,
    COUNT(DISTINCT [Order Number]) AS TotalOrders,
    SUM(Quantity) AS TotalUnits,
    COUNT(DISTINCT CASE
        WHEN StoreKey <> 0 THEN StoreKey
    END) AS ActivePhysicalStores,
    COUNT(DISTINCT CASE
        WHEN StoreKey = 0 THEN [Order Number]
    END) AS OnlineOrders
FROM dbo.Sales
WHERE [Order Date] >= '2019-01-01'
  AND [Order Date] < '2021-01-01'
GROUP BY
    YEAR([Order Date]),
    MONTH([Order Date])
ORDER BY
    SalesYear,
    SalesMonth;
