USE GlobalElectronics;
GO

/* =========================================================
   CUSTOMER ANALYSIS

   Examines:
   1. Customer purchasing frequency
   2. New vs returning customers by year
   3. Customer value concentration

   Customer counts are based on observed sales activity.
   The dataset's first observed year is not necessarily
   each customer's actual first purchase.
   ========================================================= */


/* =========================================================
   1. CUSTOMER PURCHASING FREQUENCY

   Groups customers by their number of distinct orders.
   ========================================================= */

WITH CustomerOrders AS (
    SELECT
        CustomerKey,
        COUNT(DISTINCT [Order Number]) AS TotalOrders,
        SUM(Quantity) AS TotalUnits
    FROM dbo.Sales
    GROUP BY CustomerKey
),
CustomerSegments AS (
    SELECT
        CustomerKey,
        TotalOrders,
        TotalUnits,
        CASE
            WHEN TotalOrders = 1 THEN '1 order'
            WHEN TotalOrders = 2 THEN '2 orders'
            WHEN TotalOrders BETWEEN 3 AND 5 THEN '3-5 orders'
            WHEN TotalOrders BETWEEN 6 AND 10 THEN '6-10 orders'
            ELSE '11+ orders'
        END AS PurchaseFrequencySegment
    FROM CustomerOrders
)
SELECT
    PurchaseFrequencySegment,
    COUNT(*) AS CustomerCount,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()
        AS DECIMAL(6,2)
    ) AS CustomerSharePct,
    SUM(TotalOrders) AS TotalOrders,
    SUM(TotalUnits) AS TotalUnitsPurchased
FROM CustomerSegments
GROUP BY PurchaseFrequencySegment
ORDER BY
    CASE PurchaseFrequencySegment
        WHEN '1 order' THEN 1
        WHEN '2 orders' THEN 2
        WHEN '3-5 orders' THEN 3
        WHEN '6-10 orders' THEN 4
        ELSE 5
    END;


/* =========================================================
   2. NEW VS RETURNING CUSTOMERS BY YEAR

   New customer:
       First observed purchase occurred in that year.

   Returning customer:
       First observed purchase occurred before that year.

   This is not a formal customer retention rate.
   ========================================================= */

WITH FirstPurchase AS (
    SELECT
        CustomerKey,
        MIN(YEAR([Order Date])) AS FirstPurchaseYear
    FROM dbo.Sales
    GROUP BY CustomerKey
),
YearlyCustomerActivity AS (
    SELECT
        YEAR(s.[Order Date]) AS SalesYear,
        s.CustomerKey,
        COUNT(DISTINCT s.[Order Number]) AS TotalOrders,
        SUM(s.Quantity) AS TotalUnits,
        fp.FirstPurchaseYear
    FROM dbo.Sales AS s
    INNER JOIN FirstPurchase AS fp
        ON s.CustomerKey = fp.CustomerKey
    GROUP BY
        YEAR(s.[Order Date]),
        s.CustomerKey,
        fp.FirstPurchaseYear
)
SELECT
    SalesYear,
    COUNT(*) AS ActiveCustomers,

    SUM(CASE
        WHEN FirstPurchaseYear = SalesYear THEN 1
        ELSE 0
    END) AS NewCustomers,

    SUM(CASE
        WHEN FirstPurchaseYear < SalesYear THEN 1
        ELSE 0
    END) AS ReturningCustomers,

    CAST(
        SUM(CASE
            WHEN FirstPurchaseYear < SalesYear THEN 1.0
            ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(6,2)
    ) AS ReturningCustomerSharePct,

    SUM(TotalOrders) AS TotalOrders,
    SUM(TotalUnits) AS TotalUnits

FROM YearlyCustomerActivity
GROUP BY SalesYear
ORDER BY SalesYear;


/* =========================================================
   3. CUSTOMER VALUE CONCENTRATION

   Ranks customers by estimated sales value.

   Estimated Sales Value:
       Quantity * listed Unit Price USD

   Estimated Gross Profit:
       Quantity * (listed Unit Price USD - Unit Cost USD)

   NTILE(10) divides customers into ten approximately
   equal-sized groups, ranked from highest to lowest
   estimated sales value.

   Financial values are estimates, not verified revenue
   or realized gross profit.
   ========================================================= */

WITH CustomerValue AS (
    SELECT
        s.CustomerKey,

        COUNT(DISTINCT s.[Order Number]) AS TotalOrders,
        SUM(s.Quantity) AS TotalUnits,

        SUM(
            s.Quantity * p.[Unit Price USD]
        ) AS EstimatedSalesValue,

        SUM(
            s.Quantity *
            (p.[Unit Price USD] - p.[Unit Cost USD])
        ) AS EstimatedGrossProfit

    FROM dbo.Sales AS s
    INNER JOIN dbo.Products AS p
        ON s.ProductKey = p.ProductKey
    GROUP BY s.CustomerKey
),
CustomerDeciles AS (
    SELECT
        *,
        NTILE(10) OVER (
            ORDER BY EstimatedSalesValue DESC, CustomerKey
        ) AS CustomerDecile
    FROM CustomerValue
),
ConcentrationGroups AS (
    SELECT
        CASE
            WHEN CustomerDecile = 1 THEN 'Top 10%'
            ELSE 'Bottom 90%'
        END AS CustomerGroup,

        COUNT(*) AS CustomerCount,
        SUM(TotalOrders) AS TotalOrders,
        SUM(TotalUnits) AS TotalUnits,
        SUM(EstimatedSalesValue) AS EstimatedSalesValue,
        SUM(EstimatedGrossProfit) AS EstimatedGrossProfit

    FROM CustomerDeciles
    GROUP BY
        CASE
            WHEN CustomerDecile = 1 THEN 'Top 10%'
            ELSE 'Bottom 90%'
        END
)
SELECT
    CustomerGroup,
    CustomerCount,
    TotalOrders,
    TotalUnits,
    EstimatedSalesValue,
    EstimatedGrossProfit,

    CAST(
        EstimatedSalesValue * 100.0
        / SUM(EstimatedSalesValue) OVER ()
        AS DECIMAL(6,2)
    ) AS SalesSharePct,

    CAST(
        EstimatedGrossProfit * 100.0
        / SUM(EstimatedGrossProfit) OVER ()
        AS DECIMAL(6,2)
    ) AS GrossProfitSharePct

FROM ConcentrationGroups
ORDER BY
    CASE CustomerGroup
        WHEN 'Top 10%' THEN 1
        ELSE 2
    END;


/* =========================================================
   4. CUSTOMER VALUE DISTRIBUTION BY DECILE

   Decile 1 represents the highest-value 10% of customers.
   Decile 10 represents the lowest-value 10%.

   Cumulative share shows how much of total estimated
   sales value is accounted for by successive deciles.
   ========================================================= */

WITH CustomerValue AS (
    SELECT
        s.CustomerKey,
        SUM(
            s.Quantity * p.[Unit Price USD]
        ) AS EstimatedSalesValue
    FROM dbo.Sales AS s
    INNER JOIN dbo.Products AS p
        ON s.ProductKey = p.ProductKey
    GROUP BY s.CustomerKey
),
CustomerDeciles AS (
    SELECT
        CustomerKey,
        EstimatedSalesValue,
        NTILE(10) OVER (
            ORDER BY EstimatedSalesValue DESC, CustomerKey
        ) AS CustomerDecile
    FROM CustomerValue
),
DecileSummary AS (
    SELECT
        CustomerDecile,
        COUNT(*) AS CustomerCount,
        SUM(EstimatedSalesValue) AS EstimatedSalesValue
    FROM CustomerDeciles
    GROUP BY CustomerDecile
)
SELECT
    CustomerDecile,
    CustomerCount,
    EstimatedSalesValue,

    CAST(
        EstimatedSalesValue * 100.0
        / SUM(EstimatedSalesValue) OVER ()
        AS DECIMAL(6,2)
    ) AS SalesSharePct,

    CAST(
        SUM(EstimatedSalesValue) OVER (
            ORDER BY CustomerDecile
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) * 100.0
        / SUM(EstimatedSalesValue) OVER ()
        AS DECIMAL(6,2)
    ) AS CumulativeSalesSharePct

FROM DecileSummary
ORDER BY CustomerDecile;