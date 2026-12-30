# Data Dictionary

**[Project README](../README.md) · [Documentation Guide](README.md) · [Data Dictionary](data_dictionary.md) · [Methodology](methodology.md) · [Findings](findings.md)**

 
## Project: Global Electronics Retail Analysis
 
The field names and descriptions in [Source Field Descriptions](#source-field-descriptions) are reproduced exactly from the SQL Server table `dbo.Data_Dictionary` (37 records across five tables). Everything under [Analytical Notes](#analytical-notes) was written for this project and is not part of the source dictionary.
 
## Source Field Descriptions
 
### Sales
 
| Field | Description |
|---|---|
| Order Number | Unique ID for each order |
| Line Item | Identifies individual products purchased as part of an order |
| Order Date | Date the order was placed |
| Delivery Date | Date the order was delivered |
| CustomerKey | Unique key identifying which customer placed the order |
| StoreKey | Unique key identifying which store processed the order |
| ProductKey | Unique key identifying which product was purchased |
| Quantity | Number of items purchased |
| Currency Code | Currency used to process the order |
 
### Customers
 
| Field | Description |
|---|---|
| CustomerKey | Primary key to identify customers |
| Gender | Customer gender |
| Name | Customer full name |
| City | Customer city |
| State Code | Customer state (abbreviated) |
| State | Customer state (full) |
| Zip Code | Customer zip code |
| Country | Customer country |
| Continent | Customer continent |
| Birthday | Customer date of birth |
 
### Products
 
| Field | Description |
|---|---|
| ProductKey | Primary key to identify products |
| Product Name | Product name |
| Brand | Product brand |
| Color | Product color |
| Unit Cost USD | Cost to produce the product in USD |
| Unit Price USD | Product list price in USD |
| SubcategoryKey | Key to identify product subcategories |
| Subcategory | Product subcategory name |
| CategoryKey | Key to identify product categories |
| Category | Product category name |
 
### Stores
 
| Field | Description |
|---|---|
| StoreKey | Primary key to identify stores |
| Country | Store country |
| State | Store state |
| Square Meters | Store footprint in square meters |
| Open Date | Store open date |
 
### Exchange Rates
 
| Field | Description |
|---|---|
| Date | Date |
| Currency | Currency code |
| Exchange | Exchange rate compared to USD |
 
## Analytical Notes
 
*The notes below are project interpretation, not source-provided descriptions.*
 
### Table grain and keys
 
| Table | Grain | Primary key |
|---|---|---|
| `Sales` | One row per order line | (`Order Number`, `Line Item`) |
| `Customers` | One row per customer | `CustomerKey` |
| `Products` | One row per product | `ProductKey` |
| `Stores` | One row per store or sales-channel record | `StoreKey` |
| `Exchange_Rates` | One row per date and currency | (`Date`, `Currency`) |
 
The source table labeled "Exchange Rates" is named `Exchange_Rates` in SQL Server. The database also holds `Data_Dictionary` itself (columns `Table`, `Field`, `Description`).
 
### Relationships
 
- `Sales.CustomerKey` → `Customers.CustomerKey`
- `Sales.ProductKey` → `Products.ProductKey`
- `Sales.StoreKey` → `Stores.StoreKey`
- `Sales.[Order Date]` + `Sales.[Currency Code]` → `Exchange_Rates.Date` + `Exchange_Rates.Currency`
 
### Model notes
 
- `Sales` is a transaction-line fact table. `Customers`, `Products`, and `Stores` are dimension tables.
- In Power BI, a separate date table filters order dates and the online-order delivery analysis.
- The Power BI `Online Orders` table is derived, with one record per online order. It is not a source table.
 
### Interpretation caveats
 
- Order counts must use distinct `Order Number` values, because `Sales` rows are order lines.
- `StoreKey` 0 represents the Online channel, not a physical store.
- `Delivery Date` is populated only for online order lines in this dataset.
- Product costs and list prices are already in USD.
- `Sales` has no transaction revenue or discount field, and returns are not accounted for. Financial figures are estimates, not realized revenue or accounting profit.
- Customer names and other identifying fields should not appear in public analysis outputs.

---

## Author

**Derrick Scott**

[Portfolio](https://derrick-scott.github.io/)\
| [LinkedIn](https://www.linkedin.com/in/derrick-scott-980109236/)\
| [GitHub](https://github.com/derrick-scott)
