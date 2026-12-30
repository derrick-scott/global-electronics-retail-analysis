# Global Electronics Retail Analysis
 
A business intelligence and analytics project examining sales performance, product profitability, customer purchasing, geography, physical store activity, and online delivery performance for a global electronics retailer.
 
![SQL Server](https://img.shields.io/badge/SQL%20Server-2025-red)
![Python](https://img.shields.io/badge/Python-3.12-blue)
![Pandas](https://img.shields.io/badge/Pandas-Data%20Analysis-green)
![Power BI](https://img.shields.io/badge/Power%20BI-Reporting-yellow)
 
**[Portfolio](https://derrick-scott.github.io/) · [LinkedIn](https://www.linkedin.com/in/derrick-scott-980109236/) · [GitHub](https://github.com/derrick-scott)**
 
**[Documentation Guide](documentation/README.md) · [Data Dictionary](documentation/data_dictionary.md) · [Methodology](documentation/methodology.md) · [Findings](documentation/findings.md)**
 
---
 
## Overview
 
This project analyzes a global electronics retailer's sales and operational data using SQL Server, Python, and Power BI.
 
I structured the work as an end-to-end analytical workflow rather than a standalone dashboard exercise. SQL Server provides the relational data model, data-quality checks, and business analysis. Python independently profiles and validates the data, reproduces selected metrics, and produces visualizations and summary CSV files. Power BI brings the results together in a four-page interactive report designed around business questions.
 
The analysis covers January 1, 2016 through February 20, 2021: 62,884 sales order lines, 26,326 distinct orders, 11,887 customers, and 2,492 products sold.
 
The intended audience includes business and BI analysts, operations leaders, and decision-makers evaluating sales trends, product contribution, customer activity, and online fulfillment.
 
## Business Questions
 
**How has the retailer performed across sales, products, customers, and operations, and where do the data reveal meaningful changes or concentrations?**
 
- How did sales volume change over time and across channels?
- Which categories and subcategories contribute the most estimated sales value and gross profit?
- How did category performance change between 2019 and 2020?
- How often do customers purchase, and how concentrated is estimated customer value?
- Which countries and continents account for the most recorded customer activity?
- How did physical store activity change over time?
- How long do online orders take to be delivered, and how has that changed?
 
## Why This Matters
 
Sales totals alone do not explain how a business is performing. This analysis helps stakeholders:
 
- Identify periods of growth and contraction in recorded sales.
- Compare categories by volume, estimated gross profit, and margin.
- Understand purchasing frequency and customer value concentration.
- Compare geographic contribution without confusing volume with margin.
- Evaluate online delivery duration and its trend.
- Distinguish observed patterns from causes the dataset cannot establish.
 
## Analytical Workflow

```mermaid
%%{init: {
  "theme": "base",
  "themeVariables": {
    "fontFamily": "-apple-system, BlinkMacSystemFont, Segoe UI, Helvetica, Arial, sans-serif",
    "fontSize": "14px",
    "lineColor": "#6E7781",
    "primaryTextColor": "#FFFFFF"
  },
  "flowchart": {
    "nodeSpacing": 35,
    "rankSpacing": 45,
    "curve": "basis",
    "padding": 14,
    "htmlLabels": false
  }
}}%%

flowchart TB

    subgraph Ingestion["1. Data Ingestion & Modeling"]
        direction TB
        A(["Source CSV files"]):::io
        B["SQL staging tables (stg)"]:::process
        C["Typed relational tables (dbo)"]:::process
        A --> B --> C
    end

    subgraph Workstreams["2. Analysis & Reporting Tracks"]
        direction TB
        D{"SQL data-quality checks"}:::analysis
        E["SQL business analysis"]:::analysis
        F["Python validation & EDA"]:::analysis
        G(["Summary CSV exports"]):::io
        H["Power BI data model"]:::process
        I(["Four-page Power BI report"]):::io

        D --> E
        F --> G
        H --> I
    end

    C --> D
    C --> F
    C --> H

    J(["Findings and documentation"]):::output

    D --> J
    E --> J
    F --> J
    G --> J
    I --> J

    subgraph Legend["Legend"]
        direction LR
        L1(["Input / Export"]):::legendIO
        L2["Data Processing"]:::legendProcess
        L3{"Analysis / Quality Gate"}:::legendAnalysis
        L4(["Final Deliverable"]):::legendOutput
        L1 ~~~ L2 ~~~ L3 ~~~ L4
    end

    J ~~~ Legend

    %% Node Styles (Balanced mid-tones for GitHub Light & Dark Mode)
    classDef io fill:#475569,stroke:#94A3B8,color:#FFFFFF,stroke-width:1.5px,font-weight:500
    classDef process fill:#0F766E,stroke:#2DD4BF,color:#FFFFFF,stroke-width:1.5px,font-weight:500
    classDef analysis fill:#4338CA,stroke:#818CF8,color:#FFFFFF,stroke-width:1.5px,font-weight:500
    classDef output fill:#B45309,stroke:#FBBF24,color:#FFFFFF,stroke-width:2px,font-weight:600

    %% Legend Styles
    classDef legendIO fill:#475569,stroke:#94A3B8,color:#FFFFFF,font-size:11px,stroke-width:1px
    classDef legendProcess fill:#0F766E,stroke:#2DD4BF,color:#FFFFFF,font-size:11px,stroke-width:1px
    classDef legendAnalysis fill:#4338CA,stroke:#818CF8,color:#FFFFFF,font-size:11px,stroke-width:1px
    classDef legendOutput fill:#B45309,stroke:#FBBF24,color:#FFFFFF,font-size:11px,stroke-width:1px

    %% Subgraph Container Styles (Transparent fill keeps GitHub titles readable in both modes)
    style Ingestion fill:transparent,stroke:#6E7781,stroke-width:1.5px,stroke-dasharray: 4 4
    style Workstreams fill:transparent,stroke:#6E7781,stroke-width:1.5px,stroke-dasharray: 4 4
    style Legend fill:transparent,stroke:#6E7781,stroke-width:1px,font-size:11px
```

Gray nodes represent inputs and outputs, green nodes represent processing stages, and purple nodes represent analysis or validation gates. Rounded nodes mark inputs and outputs, rectangles mark processing or analysis stages, and the diamond marks the SQL data-quality gate. The compact legend uses smaller labels to keep attention on the workflow. Arrows show the direction of data and work: Python produces the summary CSV exports, while Power BI imports the typed `dbo` tables directly from SQL Server. The [editable Mermaid source](documentation/analytical_workflow.mmd) is kept alongside this README diagram; no separate workflow PNG is maintained.
 
## Features
 
- SQL Server staging and typed relational layers.
- Composite Sales key at the order-line grain, with foreign keys to customers, products, stores, and exchange rates.
- Data-quality checks for keys, referential integrity, dates, numeric values, and row counts.
- Sales analysis by year, month, currency, and channel.
- Physical store activity using active stores, store-days, and units per store-day.
- Product profitability by category and subcategory.
- Purchasing-frequency segments, new and returning customers, and value deciles.
- Geographic customer and estimated financial contribution analysis.
- Order-level online delivery performance.
- Python profiling, validation, visualizations, and CSV exports.
- Four-page Power BI report with synchronized year filtering.
 
## Power BI Report
 
### Page 1: Executive Overview
 
Headline sales, order, customer, and estimated financial measures.
 
![Executive Overview](images/executive_overview.png)
 
### Page 2: Product Performance
 
Category and subcategory units, estimated sales value, gross profit, and margin.
 
![Product Performance](images/product_performance.png)
 
### Page 3: Customer & Geographic Analysis
 
Customer purchasing activity and contribution by geography.
 
![Customer and Geographic Analysis](images/customer_geographic_analysis.png)
 
### Page 4: Store & Delivery Operations
 
Physical store activity and online delivery performance.
 
![Store and Delivery Operations](images/store_delivery_operations.png)
 
## Python Chart Gallery

The notebook exports five interactive Plotly charts as HTML files in `figures/`. Open the [chart gallery](figures/index.html) locally after running the notebook, or open an individual chart:

| Chart | HTML artifact |
|---|---|
| Annual units sold | [`annual_units_sold.html`](figures/annual_units_sold.html) |
| Units sold by sales channel | [`units_sold_by_channel.html`](figures/units_sold_by_channel.html) |
| Estimated gross profit by category | [`estimated_gross_profit_by_category.html`](figures/estimated_gross_profit_by_category.html) |
| Monthly unit sales | [`monthly_unit_sales.html`](figures/monthly_unit_sales.html) |
| Online delivery-time distribution | [`online_delivery_time_distribution.html`](figures/online_delivery_time_distribution.html) |

GitHub does not embed interactive HTML files inside a README. The notebook still displays its charts inline; the HTML gallery is intended for local viewing or static-site hosting (for example, GitHub Pages). The README uses selected Power BI screenshots rather than duplicating every notebook chart as a PNG.

## Key Findings
 
### Sales Performance
 
- 2019 was the strongest complete year: 68,440 units across 9,083 orders.
- Units increased approximately 53.8% from 2018 to 2019 and declined approximately 49.6% from 2019 to 2020.
- Physical stores accounted for approximately 79.1% of units over the full period.
- Online units also declined in 2020 and did not offset the fall in physical-store sales.
 
### Store Activity
 
- Recorded physical store activity contracted substantially during parts of 2020.
- November physical store-days declined from 475 in 2019 to 104 in 2020.
- Units per physical store-day declined from 9.67 to 7.82 over the same comparison.
 
### Product Profitability
 
- Computers generated the largest estimated gross profit, approximately $11.28 million.
- Cameras and camcorders had the highest category estimated margin (60.12%); Games and Toys the lowest (54.73%).
- Estimated gross profit declined approximately 49.1% from 2019 to 2020, with declines in all eight categories.
- Computers had the largest absolute decline and Home Appliances the largest percentage decline.
 
### Customers and Geography
 
- Approximately 61.18% of customers placed more than one order.
- The top 10% of customers generated 35.98% of estimated sales value, and the top 20% generated 55.35%.
- North America accounted for approximately 57.9% of customers and 62.3% of units.
 
### Online Delivery
 
- Across 5,580 online orders, average delivery was 4.52 calendar days, median 4, and 90th percentile 7.
- Average delivery declined from 7.17 days in 2016 to 4.03 days in 2020.
 
Full results are in [findings.md](documentation/findings.md).
 
## Financial and Analytical Caveats
 
- Financial figures are estimates from product list prices and costs in USD. Discounts and returns are not accounted for.
- Estimated sales value is not confirmed realized revenue, and estimated gross profit is not accounting profit.
- 2021 covers only January 1 through February 20 and is not a complete year.
- Physical store activity means a store recorded at least one sale. It does not prove the store was open or closed.
- Delivery metrics apply to online orders only and are measured in calendar days.
- Returning customer share is not a customer retention rate.
- The data does not establish why sales declined.
 
## Project Structure
 
```text
global-electronics-retail-analysis/
├── documentation/
│   ├── README.md
│   ├── analytical_workflow.mmd
│   ├── data_dictionary.md
│   ├── findings.md
│   └── methodology.md
├── images/
│   ├── executive_overview.png
│   ├── product_performance.png
│   ├── customer_geographic_analysis.png
│   └── store_delivery_operations.png
├── figures/                         # generated by the Python notebook
│   ├── index.html                    # local chart gallery
│   ├── annual_units_sold.html
│   ├── units_sold_by_channel.html
│   ├── estimated_gross_profit_by_category.html
│   ├── monthly_unit_sales.html
│   ├── online_delivery_time_distribution.html
│   └── plotly.min.js                 # shared Plotly runtime
├── outputs/
│   ├── annual_performance.csv
│   ├── category_performance.csv
│   ├── channel_performance.csv
│   ├── delivery_summary.csv
│   └── monthly_performance.csv
├── python/
│   └── data_analysis.ipynb
├── sql/
│   ├── 00_create_tables.sql
│   ├── 01_load_staging.sql
│   ├── 02_load_staging_to_dbo.sql
│   ├── 03_data_quality_checks.sql
│   ├── 04_sales_performance.sql
│   ├── 05_store_performance.sql
│   ├── 06_product_profitability.sql
│   ├── 07_profitability_drivers.sql
│   ├── 08_customer_analysis.sql
│   ├── 09_geographic_analysis.sql
│   ├── 10_delivery_performance.sql
│   └── 11_product_performance_over_time.sql
├── Global Electronics Retail Analysis.pbix
├── README.md
└── requirements.txt
```
 
The source CSV files and local SQL Server database are not included.
 
## Analysis Documentation
 
- [Data Dictionary](documentation/data_dictionary.md): exact source field descriptions, with separate analytical notes.
- [Findings](documentation/findings.md): results and observations.
- [Methodology](documentation/methodology.md): preparation, validation, calculations, and limitations.
- [Documentation Guide](documentation/README.md): documentation conventions.
 
## Data and Analysis Artifacts
 
| Artifact | Purpose |
|---|---|
| SQL scripts | Database setup, data loading, validation, and business analysis |
| Jupyter notebook | Python profiling, validation, analysis, and visualizations |
| CSV outputs | Reusable summary datasets |
| Interactive chart gallery | Five Plotly charts exported as HTML, plus a local gallery page |
| Power BI report | Interactive business reporting |
| Documentation | Definitions, methodology, findings, and limitations |
 
## Technologies Used
 
**Data management and analysis:** Microsoft SQL Server 2025 Express, SQL Server Management Studio, SQL, Python 3.12, Pandas, NumPy, SQLAlchemy, pyodbc
 
**Visualization and reporting:** Microsoft Power BI Desktop, Matplotlib, Plotly, Jupyter Notebook, nbformat
 
## Getting Started
 
### Prerequisites
 
- Microsoft SQL Server (developed with SQL Server 2025 Express) and SQL Server Management Studio.
- Microsoft ODBC Driver 18 for SQL Server.
- Python 3.12 or compatible, with Jupyter Notebook.
- Power BI Desktop.
- The original source CSV files.
 
### Reproducing the analysis
 
1. Clone the repository and install dependencies:
 
   ```bash
   git clone https://github.com/derrick-scott/global-electronics-retail-analysis.git
   cd global-electronics-retail-analysis
   pip install -r requirements.txt
   ```
 
2. Obtain the source CSV files, which are not included.
3. Create an empty `GlobalElectronics` database in SQL Server, then run `sql/00_create_tables.sql` to create the schemas, tables, and keys.
4. In `sql/01_load_staging.sql`, replace `C:\path\to\data\` with your CSV folder, then run it to load the `stg` tables. It clears existing staging data first.
5. Run `sql/02_load_staging_to_dbo.sql` to load the typed `dbo` tables, then run scripts `03` through `11` in numerical order.
6. Open `python/data_analysis.ipynb`, update the connection settings if needed, and run all cells from the repository root or the `python/` directory. The notebook writes five summary CSV files to `outputs/` and five interactive Plotly HTML charts plus `index.html` and the shared Plotly runtime to `figures/`.
7. Open `Global Electronics Retail Analysis.pbix` and update the SQL Server connection if needed.
 
## Project Deliverables
 
- SQL Server database design with staging and typed analytical tables.
- Three SQL setup and load scripts, plus nine covering data quality and business analysis.
- Python notebook with validation, metrics, visualizations, and exports.
- Five summary CSV files.
- Five interactive Plotly HTML charts and a local chart gallery.
- Four-page Power BI report.
- Data dictionary, methodology, findings, and workflow diagram.
 
## Origin
 
This is an independent portfolio analysis of a global electronics retail dataset, designed to demonstrate an end-to-end workflow across relational data preparation, SQL analysis, Python validation, and Power BI reporting.
 
## Certificate
 
**IBM Data Analyst Professional Certificate**
 
[View Certificate](https://coursera.org/share/7ff1b11bbe1327c2e8d815bbcdf52150)

---

## Author

**Derrick Scott**

[Portfolio](https://derrick-scott.github.io/)\
| [LinkedIn](https://www.linkedin.com/in/derrick-scott-980109236/)\
| [GitHub](https://github.com/derrick-scott)
