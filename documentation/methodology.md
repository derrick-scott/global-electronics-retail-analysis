# Methodology

**[Project README](../README.md) · [Documentation Guide](README.md) · [Data Dictionary](data_dictionary.md) · [Methodology](methodology.md) · [Findings](findings.md)**

 
## Project: Global Electronics Retail Analysis
 
This document explains the data preparation, validation, analytical methods, and reporting workflow. Each metric has a defined grain, calculation, and limitation.
 
The project-level workflow is shown in the [main README](../README.md#analytical-workflow); its editable Mermaid source is [`analytical_workflow.mmd`](analytical_workflow.mmd).
 
## 1. Project Objective
 
To analyze a global electronics retailer's sales and operational data for patterns in sales performance, product profitability, customer purchasing, geography, physical store activity, and online delivery performance.
 
Microsoft SQL Server provides storage, relational modeling, validation, and structured analysis. Python provides independent validation, exploratory analysis, and visualizations. Power BI provides interactive reporting.
 
## 2. Dataset Overview
 
| Table | Analytical role | Grain |
|---|---|---|
| Customers | Customer attributes and geography | One row per customer |
| Products | Attributes, categories, list prices, costs | One row per product |
| Sales | Transaction activity | One row per order line |
| Stores | Store and channel attributes | One row per store or channel record |
| Exchange_Rates | Daily currency reference values | One row per date and currency |
| Data_Dictionary | Source field descriptions | One row per table-field pair |
 
Sales contains 62,884 order lines and 26,326 distinct orders, from January 1, 2016 through February 20, 2021. See the [data dictionary](data_dictionary.md) for field descriptions.
 
## 3. Data Preparation and Relational Modeling
 
`sql/00_create_tables.sql` creates the schemas, tables, and keys. `sql/01_load_staging.sql` bulk-inserts the source CSV files into staging, and `sql/02_load_staging_to_dbo.sql` trims, converts, and loads them into the typed tables inside a transaction. A staging schema (`stg`) retains the imported data as text. Typed analytical tables are in the `dbo` schema.
 
Column types include `INT` for identifiers and quantities, `DATE` for dates, `DECIMAL` for monetary values and exchange rates, `NVARCHAR` for text, and `CHAR(3)` for currency codes.
 
Primary keys:
 
- `Customers`: `CustomerKey`
- `Products`: `ProductKey`
- `Stores`: `StoreKey`
- `Exchange_Rates`: (`Date`, `Currency`)
- `Sales`: (`Order Number`, `Line Item`), composite because an order can contain several lines
 
Foreign keys connect Sales to Customers, Products, Stores, and Exchange_Rates (on order date and currency code). `StoreKey = 0` identifies the Online channel and is not a physical store.
 
## 4. Data Quality and Validation
 
SQL validation covered:
 
- Staging and typed-table row count comparison.
- Primary-key uniqueness and required key fields.
- Foreign-key matches, including Sales to Exchange_Rates by date and currency.
- Data-type conversions.
 
The recorded checks returned no duplicate candidate keys, missing required keys, unmatched foreign keys, or failed conversions.
 
`sql/02_load_staging_to_dbo.sql` reports staging and typed-table row counts. `sql/03_data_quality_checks.sql` contains typed-table row counts and key, referential, date, and numeric checks. It also counts non-blank staging values that fail conversion in each nullable date and numeric column (delivery date, birthday, unit cost, unit price, subcategory key, category key, square meters, and open date). All eight returned zero. Required columns are `NOT NULL`, so a failed conversion there would stop the load.
 
The Python notebook retrieves Sales, Products, Customers, and Stores from SQL Server and independently checks data types, missing values, duplicate keys, numeric and date validity, merge cardinality, and join completeness. Many-to-one merge validation prevents unintended row multiplication.
 
## 5. Analytical Methods
 
### Sales performance
 
Sales are summarized by distinct orders, order lines, units, year, month, currency, and channel. Order counts use distinct `Order Number` values.
 
### Physical store activity
 
A physical store is active in a period when it records at least one sale. Measures include active stores, physical store-days, units per store-day, and stores eligible by opening date. This measures recorded sales activity. It does not prove that a store was open or closed. The recurring March-to-April drop is reported as an observed pattern with no assigned cause.
 
### Product profitability
 
- Estimated sales value = `Quantity × Unit Price USD`
- Estimated gross profit = `Quantity × (Unit Price USD − Unit Cost USD)`
- Estimated gross margin = `Estimated Gross Profit ÷ Estimated Sales Value`
 
These estimates use list prices and costs already denominated in USD, so no exchange rate is applied. They do not account for discounts, returns, promotions, taxes, shipping, or operating expenses, and are not realized revenue or accounting profit. Annual category analysis compares years; 2021 is partial and is not compared with complete years.
 
### Customer purchasing behavior
 
Order lines are aggregated by `CustomerKey`. Frequency bands are 1, 2, 3–5, 6–10, and 11+ orders. A customer is new in the year of their earliest observed purchase and returning in later years with purchases. Returning customer share describes the mix of annual active customers. It is not a retention rate.
 
### Customer value concentration
 
Customers are ranked by estimated sales value and split with `NTILE(10)`. The analysis compares the top 10% with the rest and reports share by decile. These results do not by themselves establish customer profitability or retention risk.
 
### Geographic analysis
 
Metrics by customer country and continent include customers, orders, units, orders and units per customer, and estimated sales value, gross profit, and margin. Per-customer measures are cumulative and not adjusted for tenure.
 
### Online delivery performance
 
Online order lines are aggregated to one record per `Order Number`. Checks confirmed consistent order and delivery dates within each order, no deliveries before the order date, and no same-day deliveries. Duration is measured in calendar days, summarized by average, median, 90th percentile, minimum, and maximum, with comparisons by year, month, and country. Physical-store purchases have no delivery dates and are excluded.
 
## 6. Python Workflow
 
The notebook `python/data_analysis.ipynb` connects to the `GlobalElectronics` database through SQLAlchemy and `pyodbc` and:
 
1. Loads libraries and connects to SQL Server.
2. Retrieves the analytical tables and inspects dimensions and types.
3. Profiles missing values, duplicate keys, and date and numeric validity.
4. Joins Sales to products, customers, and stores with merge validation.
5. Derives estimated financial measures, year, month, and channel.
6. Reproduces selected overall, annual, channel, category, and monthly metrics.
7. Builds an order-level online delivery dataset.
8. Creates five Plotly charts and exports each as an HTML file to `figures/`.
9. Builds `figures/index.html`, a local gallery page that embeds the exported charts.
10. Exports the five summary CSV files to `outputs/`.
 
Python complements the SQL analysis and does not duplicate all of it.
 
## 7. Power BI Model and Reporting
 
`Global Electronics Retail Analysis.pbix` imports `Sales`, `Products`, `Customers`, and `Stores` directly from the typed SQL Server tables, not from the CSV exports.
 
Products, Customers, and Stores have one-to-many relationships to Sales. A DateTable filters Sales by order date. A derived `Online Orders` table holds one row per online order with dates, duration, and customer country. A `KPI Measures` table stores report measures.
 
The four pages are:
 
- Executive Overview
- Product Performance
- Customer & Geographic Analysis
- Store & Delivery Operations
 
A synchronized Year slicer filters the pages. Report totals were checked against the SQL and Python analysis, including 2019 and 2020 sales and delivery metrics. Report notes disclose the estimates and the partial 2021 period.
 
## 8. Outputs and Reproducibility
 
`outputs/` contains `annual_performance.csv`, `category_performance.csv`, `channel_performance.csv`, `monthly_performance.csv`, and `delivery_summary.csv`.

`figures/` contains five interactive Plotly HTML charts: `annual_units_sold.html`, `units_sold_by_channel.html`, `estimated_gross_profit_by_category.html`, `monthly_unit_sales.html`, and `online_delivery_time_distribution.html`. The notebook also generates `index.html` as a local gallery and one shared `plotly.min.js` runtime file so the Plotly library is not duplicated inside every chart. Open `figures/index.html` in a browser to view the gallery locally. GitHub README pages do not embed these interactive HTML files; they can be hosted as a static site with GitHub Pages if browser-based sharing is desired.

The project links to the HTML gallery rather than creating PNG copies of every notebook chart. The README already contains selected Power BI screenshots; additional static chart images can be added later if a specific chart materially strengthens the portfolio overview.
 
Reproduction requires the source CSV files, a SQL Server database with the `stg` and `dbo` schemas, the packages in `requirements.txt`, Jupyter Notebook, ODBC Driver 18 for SQL Server, and Power BI Desktop. Table-creation and load scripts are in `sql/`; the source CSV files are not included.
 
## 9. Tools
 
- Microsoft SQL Server 2025 Express and SQL Server Management Studio
- Python 3.12, Pandas, NumPy, Matplotlib, Plotly, SQLAlchemy, pyodbc, nbformat
- Jupyter Notebook
- Microsoft Power BI Desktop
- ODBC Driver 18 for SQL Server
 
## 10. Limitations
 
- Sales has no actual selling prices, discounts, returns, or realized revenue.
- Estimated sales value and gross profit are based on list prices and costs.
- 2021 data covers only January 1 through February 20.
- Store activity is inferred from recorded sales; there are no closing dates or operating schedules.
- The data does not establish the causes of sales or store-activity changes.
- Delivery dates exist only for online orders, and durations are calendar days.
- Returning customer share is not a retention rate.
- Customer activity measures are cumulative and not tenure-adjusted.
- Results should not be generalized to the wider electronics market.

---

## Author

**Derrick Scott**

[Portfolio](https://derrick-scott.github.io/)\
| [LinkedIn](https://www.linkedin.com/in/derrick-scott-980109236/)\
| [GitHub](https://github.com/derrick-scott)
