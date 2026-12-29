USE GlobalElectronics;
GO

/* =========================================================
   GEOGRAPHIC ANALYSIS

   Examines:
   1. Customer activity by continent
   2. Customer activity by country
   3. Estimated sales value and gross profit by country

   Customer and sales measures are cumulative across the
   available dataset period, not annual or tenure-adjusted.
   ========================================================= */


/* =========================================================
   1. CUSTOMER PERFORMANCE BY CONTINENT
   ========================================================= */

SELECT
    c.Continent,

    COUNT(DISTINCT c.CustomerKey) AS TotalCustomers,
    COUNT(DISTINCT s.[Order Number]) AS TotalOrders,
    SUM(s.Quantity) AS TotalUnits,

    CAST(
        COUNT(DISTINCT s.[Order Number]) * 1.0
        / NULLIF(COUNT(DISTINCT c.CustomerKey), 0)
        AS DECIMAL(8,2)
    ) AS OrdersPerCustomer,

    CAST(
        SUM(s.Quantity) * 1.0
        / NULLIF(COUNT(DISTINCT c.CustomerKey), 0)
        AS DECIMAL(8,2)
    ) AS UnitsPerCustomer

FROM dbo.Customers AS c
INNER JOIN dbo.Sales AS s
    ON c.CustomerKey = s.CustomerKey

GROUP BY c.Continent
ORDER BY TotalUnits DESC;


/* =========================================================
   2. CUSTOMER PERFORMANCE BY COUNTRY
   ========================================================= */

SELECT
    c.Country,
    c.Continent,

    COUNT(DISTINCT c.CustomerKey) AS TotalCustomers,
    COUNT(DISTINCT s.[Order Number]) AS TotalOrders,
    SUM(s.Quantity) AS TotalUnits,

    CAST(
        COUNT(DISTINCT s.[Order Number]) * 1.0
        / NULLIF(COUNT(DISTINCT c.CustomerKey), 0)
        AS DECIMAL(8,2)
    ) AS OrdersPerCustomer,

    CAST(
        SUM(s.Quantity) * 1.0
        / NULLIF(COUNT(DISTINCT c.CustomerKey), 0)
        AS DECIMAL(8,2)
    ) AS UnitsPerCustomer

FROM dbo.Customers AS c
INNER JOIN dbo.Sales AS s
    ON c.CustomerKey = s.CustomerKey

GROUP BY
    c.Country,
    c.Continent

ORDER BY TotalUnits DESC;


/* =========================================================
   3. ESTIMATED SALES VALUE AND GROSS PROFIT BY COUNTRY

   Estimated Sales Value:
       Quantity * listed Unit Price USD

   Estimated Gross Profit:
       Quantity * (listed Unit Price USD - Unit Cost USD)

   Product prices and costs are already expressed in USD.
   No currency conversion is applied.

   These calculations assume listed prices and costs and
   do not account for discounts, returns, or other costs.
   ========================================================= */

SELECT
    c.Country,

    COUNT(DISTINCT c.CustomerKey) AS TotalCustomers,
    COUNT(DISTINCT s.[Order Number]) AS TotalOrders,
    SUM(s.Quantity) AS TotalUnits,

    SUM(
        s.Quantity * p.[Unit Price USD]
    ) AS EstimatedSalesValue,

    SUM(
        s.Quantity *
        (p.[Unit Price USD] - p.[Unit Cost USD])
    ) AS EstimatedGrossProfit,

    CAST(
        SUM(
            s.Quantity *
            (p.[Unit Price USD] - p.[Unit Cost USD])
        ) * 100.0
        / NULLIF(
            SUM(s.Quantity * p.[Unit Price USD]),
            0
        )
        AS DECIMAL(6,2)
    ) AS EstimatedGrossMarginPct

FROM dbo.Sales AS s
INNER JOIN dbo.Customers AS c
    ON s.CustomerKey = c.CustomerKey
INNER JOIN dbo.Products AS p
    ON s.ProductKey = p.ProductKey

GROUP BY c.Country
ORDER BY EstimatedSalesValue DESC;