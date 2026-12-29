
USE GlobalElectronics;
GO

/* =========================================================
   PRODUCT PROFITABILITY BY CATEGORY AND SUBCATEGORY

   Estimated Sales Value:
       Quantity * Unit Price USD

   Estimated Gross Profit:
       Quantity * (Unit Price USD - Unit Cost USD)

   Estimated Gross Margin:
       Estimated Gross Profit / Estimated Sales Value * 100

   These are estimates based on listed prices and costs.
   They are not verified transaction-level financial results.
   ========================================================= */

SELECT
    p.Category,
    p.Subcategory,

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
        /
        NULLIF(
            SUM(s.Quantity * p.[Unit Price USD]),
            0
        )
        AS DECIMAL(6,2)
    ) AS EstimatedGrossMarginPct

FROM dbo.Sales s

INNER JOIN dbo.Products p
    ON s.ProductKey = p.ProductKey

GROUP BY
    p.Category,
    p.Subcategory

ORDER BY
    EstimatedGrossProfit DESC;
