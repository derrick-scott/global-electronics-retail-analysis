# Findings

**[Project README](../README.md) · [Documentation Guide](README.md) · [Data Dictionary](data_dictionary.md) · [Methodology](methodology.md) · [Findings](findings.md)**

 
## Project: Global Electronics Retail Analysis
 
This document records the findings from the SQL, Python, and Power BI analysis. Financial metrics are estimates based on product list prices and costs in USD. Discounts and returns are not accounted for, so they are not confirmed realized revenue or accounting profit.
 
## 1. Dataset Overview
 
- 62,884 sales order lines.
- 26,326 distinct orders.
- 11,887 unique customers.
- 2,492 products sold.
- 197,757 units sold.
- Sales dates from January 1, 2016 through February 20, 2021.
 
The average order contained approximately 7.51 units and 2.39 order lines.
 
## 2. Sales Performance Over Time
 
Annual sales activity increased from 2016 through 2019.
 
| Year | Orders | Order Lines | Units Sold |
|---|---:|---:|---:|
| 2016 | 2,865 | 6,905 | 21,761 |
| 2017 | 3,280 | 7,942 | 24,798 |
| 2018 | 5,965 | 14,188 | 44,498 |
| 2019 | 9,083 | 21,611 | 68,440 |
| 2020 | 4,635 | 11,026 | 34,463 |
| 2021* | 498 | 1,212 | 3,797 |
 
*\*2021 covers January 1 through February 20 only and is not comparable with complete calendar years.*
 
### Key observations
 
- 2019 was the strongest complete year, with 68,440 units sold.
- Unit volume increased approximately 53.8% from 2018 to 2019.
- Unit volume declined approximately 49.6% from 2019 to 2020.
- The dataset does not establish the cause of the decline.
 
## 3. Sales Channel Performance
 
| Channel | Orders | Order Lines | Units Sold |
|---|---:|---:|---:|
| Physical Store | 20,746 | 49,719 | 156,446 |
| Online | 5,580 | 13,165 | 41,311 |
 
Physical stores accounted for approximately 79.1% of units sold and online orders for approximately 20.9%.
 
### 2019 versus 2020
 
| Channel | 2019 Units | 2020 Units | Approx. Change |
|---|---:|---:|---:|
| Physical Store | 53,635 | 26,745 | -50.1% |
| Online | 14,805 | 7,718 | -47.9% |
 
Online sales did not offset the decline in physical-store sales. Online's share of total units increased only slightly, from approximately 21.6% in 2019 to 22.4% in 2020.
 
## 4. Store Activity
 
Monthly analysis showed a substantial reduction in recorded physical-store activity during parts of 2020. For example, comparing November 2019 with November 2020:
 
- Physical stores recording sales declined from 53 to 40.
- Physical store-days declined from 475 to 104.
- Physical units sold declined from 4,595 to 813.
- Units per physical store-day declined from 9.67 to 7.82.
 
The reduction in store-days indicates that stores were recording sales on fewer days, and the lower units per store-day indicates that sales per recorded active store-day also declined.
 
The dataset does not contain store closing dates or verified operating schedules. These results describe recorded sales activity and do not prove that any store was open or closed.
 
### Recurring monthly pattern
 
April recorded the fewest units of any month in every complete year from 2016 through 2020. April 2019 and April 2020 each had only seven active sales days. The available data does not establish the explanation, and an April drop on its own should not be read as specific to 2020.
 
The years differ in what followed. In 2019, monthly units returned to between approximately 5,300 and 6,400 from May through November. In 2020, they fell from 3,256 in May to 1,044 in November.
 
## 5. Product Performance and Estimated Profitability
 
- Estimated sales value = Quantity × Unit Price USD
- Estimated gross profit = Quantity × (Unit Price USD − Unit Cost USD)
- Estimated gross margin = Estimated gross profit ÷ Estimated sales value
 
These figures assume sales at list prices and do not account for discounts, returns, promotions, or operating expenses.
 
### Category performance
 
| Category | Units Sold | Estimated Sales Value | Estimated Gross Profit | Estimated Margin |
|---|---:|---:|---:|---:|
| Computers | 44,151 | $19,301,595.46 | $11,277,447.90 | 58.43% |
| Home Appliances | 18,401 | $10,795,478.59 | $6,296,338.85 | 58.32% |
| Cameras and camcorders | 17,609 | $6,520,168.02 | $3,919,800.99 | 60.12% |
| TV and Video | 11,236 | $5,928,982.69 | $3,536,694.39 | 59.65% |
| Cell phones | 31,477 | $6,183,791.22 | $3,498,626.54 | 56.58% |
| Music, Movies and Audio Books | 28,802 | $3,131,006.44 | $1,909,259.17 | 60.98% |
| Audio | 23,490 | $3,169,627.74 | $1,827,851.77 | 57.67% |
| Games and Toys | 22,591 | $724,829.43 | $396,668.77 | 54.73% |
 
### Key observations
 
- Computers generated the largest estimated gross profit, approximately $11.28 million.
- Home Appliances ranked second, with approximately $6.30 million.
- Cameras and camcorders had the highest estimated category margin, 60.12%.
- Games and Toys had the lowest estimated category margin, 54.73%, and the smallest estimated gross profit.
- Category profit contribution generally tracked sales contribution closely.
 
### Subcategory observations
 
- Desktops generated the highest estimated gross profit among subcategories, approximately $5.63 million.
- Televisions ranked second, approximately $2.63 million.
- Movie DVDs had the highest unit volume, 28,802 units, but generated less estimated gross profit than Desktops.
- Monitors had the highest estimated subcategory margin, 62.58%, narrowly ahead of Projectors & Screens at 62.57%.
- Washers & Dryers had the highest estimated gross profit per unit, approximately $1,014.85, but sold only 1,180 units.
 
High unit volume, high profit per unit, and high total estimated gross profit are different measures of product performance.
 
### Annual category performance: 2019 versus 2020
 
| Category | 2019 Estimated Gross Profit | 2020 Estimated Gross Profit | YoY Change |
|---|---:|---:|---:|
| Computers | $4,064,921.55 | $2,152,289.39 | -47.05% |
| Home Appliances | $1,575,568.74 | $642,257.86 | -59.24% |
| Cameras and camcorders | $1,353,582.33 | $728,723.98 | -46.16% |
| Cell phones | $1,309,147.45 | $709,099.78 | -45.83% |
| TV and Video | $1,004,200.20 | $523,013.88 | -47.92% |
| Music, Movies and Audio Books | $614,745.91 | $346,177.78 | -43.69% |
| Audio | $613,294.34 | $261,402.67 | -57.38% |
| Games and Toys | $162,278.38 | $84,494.81 | -47.93% |
 
### Key observations
 
- Total estimated gross profit declined from $10.70 million in 2019 to $5.45 million in 2020, approximately 49.1%.
- Estimated gross profit declined in every category.
- Computers had the largest absolute decline, approximately $1.91 million.
- Home Appliances had the largest percentage decline, 59.24%.
- Music, Movies and Audio Books had the smallest percentage decline, 43.69%.
- Computers' share of annual estimated gross profit rose from 38.00% to 39.51% despite the lower total, because several other categories contracted more sharply.
 
The decline was broad across the portfolio. The available data does not establish the cause. 2021 is excluded because it covers only January 1 through February 20.
 
## 6. Customer Purchasing Frequency
 
Order lines were aggregated to the customer level, counting distinct orders per customer.
 
| Purchase Frequency | Customers | Customer Share | Orders | Units Purchased |
|---|---:|---:|---:|---:|
| 1 order | 4,615 | 38.82% | 4,615 | 35,104 |
| 2 orders | 3,410 | 28.69% | 6,820 | 50,848 |
| 3–5 orders | 3,505 | 29.49% | 12,466 | 93,646 |
| 6–10 orders | 354 | 2.98% | 2,388 | 17,876 |
| 11+ orders | 3 | 0.03% | 37 | 283 |
 
### Key observations
 
- Approximately 61.18% of customers placed more than one order.
- One-time purchasers were the largest individual segment, 38.82%.
- Customers with 3–5 orders represented 29.49% of customers and 93,646 units.
- Only 3.00% of customers placed six or more orders.
- Only three customers placed 11 or more orders.
 
The customer base was primarily composed of occasional purchasers.
 
## 7. New and Returning Customer Activity
 
Customers were classified by whether they had a recorded purchase in an earlier year.
 
| Year | Active Customers | New Customers | Returning Customers | Returning Customer Share |
|---|---:|---:|---:|---:|
| 2016 | 2,561 | 2,561 | 0 | 0.00% |
| 2017 | 2,907 | 2,376 | 531 | 18.27% |
| 2018 | 4,765 | 3,104 | 1,661 | 34.86% |
| 2019 | 6,497 | 2,832 | 3,665 | 56.41% |
| 2020 | 3,868 | 947 | 2,921 | 75.52% |
| 2021* | 489 | 67 | 422 | 86.30% |
 
*\*2021 covers January 1 through February 20 only.*
 
### Key observations
 
- Returning customers were an increasing share of annual active customers from 2017 through 2021.
- They became the majority in 2019, and their share rose to 75.52% in 2020.
- New customers declined from 2,832 in 2019 to 947 in 2020, approximately 66.6%.
 
Returning customer share is not a customer retention rate, and it does not by itself establish improved loyalty. It is affected by changes in new-customer acquisition and the size of the existing customer base. Because 2016 is the first year in the dataset, "new" means first observed purchase, not necessarily first-ever purchase.
 
## 8. Geographic Customer Performance
 
| Continent | Customers | Orders | Units Purchased | Orders per Customer | Units per Customer |
|---|---:|---:|---:|---:|---:|
| North America | 6,885 | 16,502 | 123,200 | 2.40 | 17.89 |
| Europe | 4,222 | 8,642 | 65,348 | 2.05 | 15.48 |
| Australia | 780 | 1,182 | 9,209 | 1.52 | 11.81 |
 
### Key observations
 
- North America accounted for approximately 57.9% of customers and 62.3% of units.
- Europe accounted for approximately 35.5% of customers and 33.0% of units.
- Australia accounted for approximately 6.6% of customers and 4.7% of units.
- North American customers purchased approximately 51.5% more units per customer than Australian customers.
 
These are cumulative measures across the dataset period. They are not adjusted for customer tenure and should not be read as annual purchasing rates or loyalty measures.
 
## 9. Country-Level Customer Performance
 
| Country | Continent | Customers | Orders | Units Purchased | Orders per Customer | Units per Customer |
|---|---|---:|---:|---:|---:|---:|
| United States | North America | 5,706 | 14,221 | 106,407 | 2.49 | 18.65 |
| United Kingdom | Europe | 1,570 | 3,421 | 25,298 | 2.18 | 16.11 |
| Germany | Europe | 1,150 | 2,440 | 18,943 | 2.12 | 16.47 |
| Canada | North America | 1,179 | 2,281 | 16,793 | 1.93 | 14.24 |
| Australia | Australia | 780 | 1,182 | 9,209 | 1.52 | 11.81 |
| Italy | Europe | 530 | 1,101 | 8,470 | 2.08 | 15.98 |
| Netherlands | Europe | 534 | 976 | 7,252 | 1.83 | 13.58 |
| France | Europe | 438 | 704 | 5,385 | 1.61 | 12.29 |
 
### Key observations
 
- The United States was the largest market: approximately 48.0% of customers, 54.0% of orders, and 53.8% of units.
- The United Kingdom ranked second in units, followed by Germany.
- Germany had slightly higher units per customer than the United Kingdom despite fewer customers and units.
- Canada had more customers than Germany but fewer orders and units.
- Italy recorded 15.98 units per customer, close to the United Kingdom and Germany.
- Australia had the lowest units per customer of the eight countries, 11.81.
- France had the lowest units per customer among European countries, 12.29.
 
These measures describe activity within the dataset. They do not establish market penetration, market share, or the causes of geographic differences.
 
## 10. Customer Value Concentration
 
Customers were ranked by estimated sales value and divided into ten approximately equal groups with SQL Server's `NTILE(10)`.
 
| Metric | Top 10% | Bottom 90% |
|---|---:|---:|
| Customers | 1,189 | 10,698 |
| Orders | 4,678 | 21,648 |
| Units Purchased | 45,588 | 152,169 |
| Estimated Sales Value | $20,061,098.38 | $35,694,381.21 |
| Estimated Gross Profit | $12,169,048.72 | $20,493,639.66 |
| Sales Value Share | 35.98% | 64.02% |
| Gross Profit Share | 37.26% | 62.74% |
 
## 11. Customer Value Distribution
 
Decile 1 holds the highest-value customers and Decile 10 the lowest.
 
| Customer Decile | Customers | Estimated Sales Value | Sales Value Share | Cumulative Share |
|---:|---:|---:|---:|---:|
| 1 | 1,189 | $20,061,098.38 | 35.98% | 35.98% |
| 2 | 1,189 | $10,798,774.50 | 19.37% | 55.35% |
| 3 | 1,189 | $7,649,198.66 | 13.72% | 69.07% |
| 4 | 1,189 | $5,623,267.58 | 10.09% | 79.15% |
| 5 | 1,189 | $4,170,539.26 | 7.48% | 86.63% |
| 6 | 1,189 | $3,051,005.51 | 5.47% | 92.11% |
| 7 | 1,189 | $2,140,656.39 | 3.84% | 95.94% |
| 8 | 1,188 | $1,350,284.83 | 2.42% | 98.37% |
| 9 | 1,188 | $712,846.24 | 1.28% | 99.65% |
| 10 | 1,188 | $197,808.24 | 0.35% | 100.00% |
 
### Key observations
 
- The top 10% of customers generated 35.98% of estimated sales value.
- The top 20% generated 55.35%, the top 30% 69.07%, and the top 50% 86.63%.
- The lowest-value 50% collectively generated 13.37%.
- The highest-value decile generated approximately 101.4 times the estimated sales value of the lowest-value decile.
 
This concentration may make customer retention worth investigating, but it does not by itself establish customer profitability, retention risk, or the effectiveness of loyalty initiatives. `NTILE(10)` may separate customers with tied values across deciles.
 
### Top-decile comparison
 
- The top 10% generated 35.98% of estimated sales value and 37.26% of estimated gross profit, a difference of 1.28 percentage points.
- The top 10% averaged approximately $16,872 in estimated sales value per customer, compared with approximately $3,337 for the remaining 90%.
- The top group averaged approximately 3.93 orders per customer, compared with approximately 2.02.
- The bottom 90% still generated the majority of estimated sales value and gross profit.
 
## 12. Geographic Sales Value and Estimated Profitability
 
| Country | Customers | Orders | Units | Estimated Sales Value | Estimated Gross Profit | Estimated Margin |
|---|---:|---:|---:|---:|---:|---:|
| United States | 5,706 | 14,221 | 106,407 | $29,871,631.17 | $17,490,924.05 | 58.55% |
| United Kingdom | 1,570 | 3,421 | 25,298 | $7,084,088.12 | $4,133,800.81 | 58.35% |
| Germany | 1,150 | 2,440 | 18,943 | $5,414,149.80 | $3,185,916.46 | 58.84% |
| Canada | 1,179 | 2,281 | 16,793 | $4,724,334.63 | $2,755,738.22 | 58.33% |
| Australia | 780 | 1,182 | 9,209 | $2,708,137.61 | $1,597,300.18 | 58.98% |
| Italy | 530 | 1,101 | 8,470 | $2,475,645.77 | $1,450,851.09 | 58.60% |
| Netherlands | 534 | 976 | 7,252 | $1,962,154.27 | $1,154,644.08 | 58.85% |
| France | 438 | 704 | 5,385 | $1,515,338.22 | $893,513.49 | 58.96% |
 
### Key observations
 
- The United States generated approximately 53.58% of estimated sales value and 53.55% of estimated gross profit.
- US estimated gross profit was more than four times that of the United Kingdom, the second-largest country.
- The United Kingdom and Germany were the largest European markets by estimated gross profit.
- Estimated margins were consistent across countries: Australia highest at 58.98%, Canada lowest at 58.33%, a spread of 0.65 percentage points.
 
Differences in estimated gross profit appear to be driven primarily by sales volume rather than by estimated product margins. These results do not establish actual market profitability, because they exclude discounts, returns, operating expenses, taxes, and other country-specific costs.
 
## 13. Online Delivery Performance
 
Delivery dates were present for all 13,165 online order lines and absent for all 49,719 physical-store order lines, so delivery analysis covers online orders only. Order-level checks found no inconsistent order dates, inconsistent delivery dates, or delivery dates preceding order dates.
 
Across 5,580 online orders, average delivery time was 4.52 calendar days, with a median of 4 days and a 90th percentile of 7 days.
 
### Year-over-year findings
 
- Average delivery time declined from 7.17 days in 2016 to 4.03 days in 2020, approximately 43.8%.
- The 90th percentile declined from 11 days in 2016 to 6 days in 2019 and remained at 6 days in 2020.
- Improvement was strongest between 2016 and 2018, followed by more gradual improvement.
- Average delivery time was relatively stable between 2019 (4.10 days) and 2020 (4.03 days).
 
### Geographic findings
 
- Average delivery times ranged from 4.35 days in Germany and the Netherlands to 4.68 days in Italy.
- Canada and the United Kingdom had 90th percentiles of 8 days, compared with 7 days for most other countries.
 
### Monthly delivery patterns
 
Average delivery times were relatively high and variable throughout 2016, declined during 2017 and 2018, and stabilized between approximately 3.5 and 4.3 days throughout 2019 and 2020. The monthly median was consistently 4 days during 2019 and 2020, and the 90th percentile generally remained between 6 and 7 days. Months with few orders should be interpreted cautiously.
 
### Interpretation and limitations
 
The dataset does not explain what caused the improvement. Delivery duration is measured in calendar days, not business days. The 2021 results cover only 138 orders from January 1 through February 20 and should not be compared with full-year results.

---

## Author

**Derrick Scott**

[Portfolio](https://derrick-scott.github.io/)\
| [LinkedIn](https://www.linkedin.com/in/derrick-scott-980109236/)\
| [GitHub](https://github.com/derrick-scott)
