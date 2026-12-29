
USE GlobalElectronics;
GO

/* =========================================================
   1. ROW COUNTS
   Compare final table counts against expected import counts.
   ========================================================= */

SELECT 'Customers' AS TableName, COUNT(*) AS RecordCount
FROM dbo.Customers
UNION ALL
SELECT 'Products', COUNT(*) FROM dbo.Products
UNION ALL
SELECT 'Sales', COUNT(*) FROM dbo.Sales
UNION ALL
SELECT 'Stores', COUNT(*) FROM dbo.Stores
UNION ALL
SELECT 'Exchange_Rates', COUNT(*) FROM dbo.Exchange_Rates
UNION ALL
SELECT 'Data_Dictionary', COUNT(*) FROM dbo.Data_Dictionary;


/* =========================================================
   2. PRIMARY KEY DUPLICATE CHECKS
   Each query should return zero rows.
   ========================================================= */

-- Customers
SELECT CustomerKey, COUNT(*) AS DuplicateCount
FROM dbo.Customers
GROUP BY CustomerKey
HAVING COUNT(*) > 1;

-- Products
SELECT ProductKey, COUNT(*) AS DuplicateCount
FROM dbo.Products
GROUP BY ProductKey
HAVING COUNT(*) > 1;

-- Stores
SELECT StoreKey, COUNT(*) AS DuplicateCount
FROM dbo.Stores
GROUP BY StoreKey
HAVING COUNT(*) > 1;

-- Sales composite key
SELECT [Order Number], [Line Item], COUNT(*) AS DuplicateCount
FROM dbo.Sales
GROUP BY [Order Number], [Line Item]
HAVING COUNT(*) > 1;

-- Exchange_Rates composite key
SELECT [Date], Currency, COUNT(*) AS DuplicateCount
FROM dbo.Exchange_Rates
GROUP BY [Date], Currency
HAVING COUNT(*) > 1;


/* =========================================================
   3. MISSING KEY CHECKS
   Each query should return zero rows.
   ========================================================= */

SELECT *
FROM dbo.Customers
WHERE CustomerKey IS NULL;

SELECT *
FROM dbo.Products
WHERE ProductKey IS NULL;

SELECT *
FROM dbo.Stores
WHERE StoreKey IS NULL;

SELECT *
FROM dbo.Sales
WHERE [Order Number] IS NULL
   OR [Line Item] IS NULL
   OR CustomerKey IS NULL
   OR ProductKey IS NULL
   OR StoreKey IS NULL;

SELECT *
FROM dbo.Exchange_Rates
WHERE [Date] IS NULL
   OR Currency IS NULL;


/* =========================================================
   4. FOREIGN KEY VALIDATION
   Each query should return zero rows.
   ========================================================= */

-- Sales to Customers
SELECT s.*
FROM dbo.Sales s
LEFT JOIN dbo.Customers c
    ON s.CustomerKey = c.CustomerKey
WHERE c.CustomerKey IS NULL;

-- Sales to Products
SELECT s.*
FROM dbo.Sales s
LEFT JOIN dbo.Products p
    ON s.ProductKey = p.ProductKey
WHERE p.ProductKey IS NULL;

-- Sales to Stores
SELECT s.*
FROM dbo.Sales s
LEFT JOIN dbo.Stores st
    ON s.StoreKey = st.StoreKey
WHERE st.StoreKey IS NULL;

-- Sales to Exchange Rates
SELECT s.*
FROM dbo.Sales s
LEFT JOIN dbo.Exchange_Rates er
    ON s.[Order Date] = er.[Date]
   AND s.[Currency Code] = er.Currency
WHERE er.[Date] IS NULL;


/* =========================================================
   5. BASIC DATE AND NUMERIC VALIDATION
   ========================================================= */

-- Sales date range
SELECT
    MIN([Order Date]) AS FirstOrderDate,
    MAX([Order Date]) AS LastOrderDate,
    MIN([Delivery Date]) AS FirstDeliveryDate,
    MAX([Delivery Date]) AS LastDeliveryDate
FROM dbo.Sales;

-- Invalid quantity values
SELECT *
FROM dbo.Sales
WHERE Quantity IS NULL
   OR Quantity <= 0;

-- Invalid product prices or costs
SELECT *
FROM dbo.Products
WHERE [Unit Cost USD] IS NULL
   OR [Unit Price USD] IS NULL
   OR [Unit Cost USD] < 0
   OR [Unit Price USD] < 0;

-- Delivery dates earlier than order dates
SELECT *
FROM dbo.Sales
WHERE [Delivery Date] IS NOT NULL
  AND [Delivery Date] < [Order Date];


/* =========================================================
   6. SALES CURRENCY COVERAGE
   ========================================================= */

SELECT
    [Currency Code],
    COUNT(*) AS SalesLines
FROM dbo.Sales
GROUP BY [Currency Code]
ORDER BY SalesLines DESC;


/* =========================================================
   7. TYPE CONVERSION CHECKS
   Non-blank staging values that fail conversion.
   Covers the nullable converted columns. Each should be 0.
   ========================================================= */
 
SELECT 'Delivery Date' AS ColumnName, COUNT(*) AS Failed
FROM stg.Sales
WHERE NULLIF(TRIM([Delivery Date]), '') IS NOT NULL
  AND TRY_CONVERT(date, TRIM([Delivery Date])) IS NULL
UNION ALL
SELECT 'Birthday' AS ColumnName, COUNT(*) AS Failed
FROM stg.Customers
WHERE NULLIF(TRIM(Birthday), '') IS NOT NULL
  AND TRY_CONVERT(date, TRIM(Birthday)) IS NULL
UNION ALL
SELECT 'Unit Cost USD' AS ColumnName, COUNT(*) AS Failed
FROM stg.Products
WHERE NULLIF(TRIM([Unit Cost USD]), '') IS NOT NULL
  AND TRY_CONVERT(decimal(18,2), REPLACE(REPLACE(TRIM([Unit Cost USD]), '$', ''), ',', '')) IS NULL
UNION ALL
SELECT 'Unit Price USD' AS ColumnName, COUNT(*) AS Failed
FROM stg.Products
WHERE NULLIF(TRIM([Unit Price USD]), '') IS NOT NULL
  AND TRY_CONVERT(decimal(18,2), REPLACE(REPLACE(TRIM([Unit Price USD]), '$', ''), ',', '')) IS NULL
UNION ALL
SELECT 'SubcategoryKey' AS ColumnName, COUNT(*) AS Failed
FROM stg.Products
WHERE NULLIF(TRIM(SubcategoryKey), '') IS NOT NULL
  AND TRY_CONVERT(int, TRIM(SubcategoryKey)) IS NULL
UNION ALL
SELECT 'CategoryKey' AS ColumnName, COUNT(*) AS Failed
FROM stg.Products
WHERE NULLIF(TRIM(CategoryKey), '') IS NOT NULL
  AND TRY_CONVERT(int, TRIM(CategoryKey)) IS NULL
UNION ALL
SELECT 'Square Meters' AS ColumnName, COUNT(*) AS Failed
FROM stg.Stores
WHERE NULLIF(TRIM([Square Meters]), '') IS NOT NULL
  AND TRY_CONVERT(int, TRIM([Square Meters])) IS NULL
UNION ALL
SELECT 'Open Date' AS ColumnName, COUNT(*) AS Failed
FROM stg.Stores
WHERE NULLIF(TRIM([Open Date]), '') IS NOT NULL
  AND TRY_CONVERT(date, TRIM([Open Date])) IS NULL;
 