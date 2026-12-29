USE GlobalElectronics;
GO

/* =========================================================
   PROFITABILITY DRIVERS BY SUBCATEGORY

   Examines whether estimated gross profit is driven by:
   - Unit volume
   - Average listed selling price
   - Average listed unit cost
   - Estimated gross profit per unit
   - Estimated gross margin

   Weighted averages are calculated using units sold.
   ========================================================= */

SELECT
    p.Category,
    p.Subcategory,

    SUM(s.Quantity) AS TotalUnits,

    -- Weighted average listed selling price
    CAST(
        SUM(s.Quantity * p.[Unit Price USD])
        / NULLIF(SUM(s.Quantity) * 1.0, 0)
        AS DECIMAL(18,2)
    ) AS AvgListedUnitPrice,

    -- Weighted average listed unit cost
    CAST(
        SUM(s.Quantity * p.[Unit Cost USD])
        / NULLIF(SUM(s.Quantity) * 1.0, 0)
        AS DECIMAL(18,2)
    ) AS AvgListedUnitCost,

    -- Estimated gross profit per unit
    CAST(
        SUM(
            s.Quantity *
            (p.[Unit Price USD] - p.[Unit Cost USD])
        )
        / NULLIF(SUM(s.Quantity) * 1.0, 0)
        AS DECIMAL(18,2)
    ) AS EstimatedProfitPerUnit,

    -- Total estimated sales value
    SUM(
        s.Quantity * p.[Unit Price USD]
    ) AS EstimatedSalesValue,

    -- Total estimated gross profit
    SUM(
        s.Quantity *
        (p.[Unit Price USD] - p.[Unit Cost USD])
    ) AS EstimatedGrossProfit,

    -- Estimated gross margin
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

FROM dbo.Sales s

INNER JOIN dbo.Products p
    ON s.ProductKey = p.ProductKey

GROUP BY
    p.Category,
    p.Subcategory

ORDER BY
    EstimatedGrossProfit DESC;