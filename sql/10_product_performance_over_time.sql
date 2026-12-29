USE GlobalElectronics;
GO

/* =========================================================
   PRODUCT PERFORMANCE OVER TIME

   Business Questions:
   1. How did each product category perform annually?
   2. Which categories contributed most to estimated
      gross profit?
   3. Which categories experienced the largest changes
      in units and estimated gross profit?

   Estimated Sales Value:
       Quantity * Unit Price USD

   Estimated Gross Profit:
       Quantity * (Unit Price USD - Unit Cost USD)

   These are estimates based on listed prices and costs.
   They are not verified transaction-level financial results.

   2021 is a partial year and should not be compared
   directly with full-year results.
   ========================================================= */

WITH CategoryYear AS (
    SELECT
        YEAR(s.[Order Date]) AS SalesYear,
        p.Category,

        COUNT(DISTINCT s.[Order Number]) AS CategoryOrders,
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

    GROUP BY
        YEAR(s.[Order Date]),
        p.Category
),
CategoryMetrics AS (
    SELECT
        SalesYear,
        Category,
        CategoryOrders,
        TotalUnits,
        EstimatedSalesValue,
        EstimatedGrossProfit,

        CAST(
            EstimatedGrossProfit * 100.0
            / NULLIF(EstimatedSalesValue, 0)
            AS DECIMAL(6,2)
        ) AS EstimatedGrossMarginPct,

        CAST(
            EstimatedGrossProfit * 100.0
            / NULLIF(
                SUM(EstimatedGrossProfit)
                    OVER (PARTITION BY SalesYear),
                0
            )
            AS DECIMAL(6,2)
        ) AS AnnualGrossProfitSharePct,

        LAG(TotalUnits) OVER (
            PARTITION BY Category
            ORDER BY SalesYear
        ) AS PreviousYearUnits,

        LAG(EstimatedGrossProfit) OVER (
            PARTITION BY Category
            ORDER BY SalesYear
        ) AS PreviousYearGrossProfit

    FROM CategoryYear
)
SELECT
    SalesYear,
    Category,
    CategoryOrders,
    TotalUnits,

    EstimatedSalesValue,
    EstimatedGrossProfit,
    EstimatedGrossMarginPct,
    AnnualGrossProfitSharePct,

    PreviousYearUnits,

    CAST(
        (TotalUnits - PreviousYearUnits) * 100.0
        / NULLIF(PreviousYearUnits, 0)
        AS DECIMAL(8,2)
    ) AS UnitsYoYChangePct,

    CAST(
        (EstimatedGrossProfit - PreviousYearGrossProfit) * 100.0
        / NULLIF(PreviousYearGrossProfit, 0)
        AS DECIMAL(8,2)
    ) AS GrossProfitYoYChangePct

FROM CategoryMetrics
ORDER BY
    SalesYear,
    EstimatedGrossProfit DESC;