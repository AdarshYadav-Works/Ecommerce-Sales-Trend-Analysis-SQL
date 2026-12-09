# E-Commerce Sales Trend Analysis | SQL Server & Excel

An end-to-end portfolio project analyzing 237,537 synthetic e-commerce order lines across 2023–2025. The workflow combines T-SQL, data quality checks, business performance analysis and an interactive Excel executive dashboard.

**Project deliverables:** 9 SQL scripts · 22 CSV result files · 11 SSMS execution screenshots · 8 dynamic KPIs · 6 dashboard charts · 10 Power Query data queries.

## Executive dashboard

![Recreated executive dashboard preview](06_Portfolio_Assets/01_Executive_Dashboard.png)

[Excel workbook](06_Portfolio_Assets/Ecommerce_Sales_Performance_Dashboard.xlsx) | [2023 view](06_Portfolio_Assets/02_Dashboard_2023.png) | [2024 view](06_Portfolio_Assets/03_Dashboard_2024.png) | [2025 view](06_Portfolio_Assets/04_Dashboard_2025.png)

The PNG images are recreated portfolio previews based on the workbook data and layout, not native Excel screenshots. The Year slicer filters the two monthly trend charts only; the eight KPI cards and the other four dashboard charts remain full-period summaries.

## Business objective

Measure monthly recorded sales value and distinct order volume, identify periods of growth and decline, compare product categories and profitability, and validate that aggregated results reconcile with the source. Separate completed-order activity from other order statuses to avoid treating recorded order value as realized net revenue.

## Dataset and tools

| Attribute | Details |
|---|---|
| Source | [Analytics Engineering – Ecommerce Sales & Returns Dataset](https://www.analyticsengineering.com/datasets/ecommerce-sales), flat sales-lines practice pack |
| File | `sales_lines.csv` |
| Grain | One row per order item |
| Period | 2023-01-01 to 2025-12-31 |
| Size | 237,537 records, 18 columns |
| Distinct entities | 100,000 orders; 19,868 customers; 1,200 products |
| Environment | Microsoft SQL Server, SSMS 22, Excel, Power Query (M) |
| Independent validation | Python reproduction of CSV analysis results |

The dataset is synthetic, not actual company performance. The internship brief lists PostgreSQL, MySQL and SQLite; this implementation uses equivalent Microsoft SQL Server (T-SQL) syntax. Values are presented in source monetary units because the exact downloaded flat CSV version's currency metadata was not verified.

## Methodology

1. Import the original CSV into SQL Server (`dbo.online_sales`).
2. Explore row counts, unique keys, date range and distinct entities.
3. Assess missing values, duplicate item IDs, invalid values and arithmetic consistency.
4. Create `dbo.vw_sales_analysis` with date dimensions and standardized monetary calculations.
5. Calculate business KPIs and monthly, quarterly and annual performance using `SUM`, `COUNT(DISTINCT)`, `GROUP BY` and `ORDER BY`.
6. Apply CTEs, `LAG`, `DENSE_RANK` and year-offset joins for growth, rankings and comparative analysis.
7. Analyze categories and products; reconcile monthly and overall recorded value; examine completed orders separately.
8. Import 10 result files into Excel via Power Query, configure a central `ResultsFolder` parameter, and build structured-reference KPIs, charts and a Year slicer.
9. Verify internal chart references, remove obsolete workbook links, and test refresh from an alternative folder.

## SQL scripts

| Script | Purpose |
|---|---|
| `01_Data_Exploration.sql` | Record counts, date coverage and distinct entities |
| `02_Data_Quality_Assessment.sql` | Null, duplicate, anomaly and revenue checks |
| `03_Data_Preparation.sql` | Reusable analytical view and monetary/date transformations |
| `04_Business_KPI_Analysis.sql` | KPIs and order status distribution |
| `05_Sales_Trend_Analysis.sql` | Monthly, quarterly and annual aggregation |
| `06_Advanced_Sales_Trend_Analysis.sql` | MoM, YoY, rankings and period-specific analysis |
| `07_Product_and_Category_Analysis.sql` | Products, categories and profitability |
| `08_Final_Data_Validation.sql` | Revenue and order-status reconciliation |
| `09_Completed_Order_Analysis.sql` | Completed-only KPIs and monthly trends |

## Key results

| KPI | All statuses | Completed only |
|---|---:|---:|
| Recorded order value | 60,483,519.62 | 54,033,377.13 |
| Distinct orders | 100,000 | 89,114 |
| Distinct customers | 19,868 | 19,766 |
| Distinct products | 1,200 | 1,200 |
| Units recorded | 328,166 | 293,094 |
| Total cost | 29,994,395.36 | 26,799,761.46 |
| Calculated gross profit | 30,489,124.26 | 27,233,615.67 |
| Average order value | 604.84 | 606.34 |
| Gross margin | 50.41% | 50.40% |

### Annual sales performance

| Year | Recorded value | Orders | YoY recorded value growth |
|---|---:|---:|---:|
| 2023 | 20,075,069.09 | 33,309 | — |
| 2024 | 20,180,872.29 | 33,229 | 0.53% |
| 2025 | 20,227,578.24 | 33,462 | 0.23% |

### Business findings and recommendations

| Finding | Recommended action |
|---|---|
| Recorded value grew just 0.76% from 2023 to 2025. | Investigate conversion, customer retention and basket size before setting growth targets. |
| March 2023 had the highest monthly value (1,812,881.13); February 2023 had the lowest (1,540,543.54). | Compare per-day sales and campaign calendars before inferring seasonality. |
| 10,886 orders (10.89%) were partially refunded, cancelled or refunded. | Track status drivers and reconcile payment/refund amounts with finance. |
| Apparel led revenue contribution (17.18%); electronics had the highest category margin (51.32%). | Evaluate assortment using both contribution and margin, not sales alone. |
| Monthly recorded value reconciles to overall recorded value (difference 0.00). | Retain automated reconciliation as a recurring control. |

## Dashboard features

- Eight formula-driven KPIs: recorded sales, orders, gross profit, margin, customers, products, average order value and units.
- Six executive charts: monthly recorded revenue, monthly orders, annual recorded revenue, category revenue, order status distribution and MoM revenue growth.
- Year slicer connected to the monthly trend data; clearing the slicer restores 36 months.
- Ten Power Query data queries, loaded to Excel tables, plus one connection-only text parameter (`ResultsFolder`).
- Ten documented business insights in the `Business_Insights` worksheet.
- Local chart data references and a successful alternative-folder refresh test in desktop Excel.

## Repository structure

```text
Ecommerce-Sales-Trend-Analysis-SQL/
├── 01_Dataset/               # Source attribution / license; raw CSV if permitted
├── 02_SQL_Scripts/           # 9 T-SQL scripts
├── 03_Analysis_Results/      # 19 primary CSV files
│   └── Supplementary_Validation/  # 3 additional CSV files
├── 04_Screenshots/           # 11 SSMS execution screenshots
├── 05_Documentation/         # Report, recruiter explanation, interview guide
├── 06_Portfolio_Assets/      # Excel workbook and 4 PNG previews
└── README.md
```

## Reproduce the SQL analysis

1. Obtain the same `sales_lines.csv` flat sales-lines practice file from the dataset publisher if the raw file is not included in the repository. Confirm the file has 237,537 rows and the original 18 columns.
2. In SSMS, create a database named `Ecommerce_Sales_Analysis` (e.g., `CREATE DATABASE Ecommerce_Sales_Analysis;`).
3. Import the CSV as `dbo.online_sales` using Tasks → Import Flat File. Verify column headers, identifier fields as text, `order_date` as a date, `quantity` as an integer and financial fields as numeric. Confirm the imported row count and check that identifiers retain their original values.
4. Run scripts 01–08 in numerical order. Script 03 creates the view used by scripts 04–09. Run script 09 for the completed-order subset.
5. Compare the result grids against the supplied CSVs. The CSV tables were independently reproduced from the raw file in Python; they are not direct SSMS exports. The SSMS screenshots document the local execution and show matching key results. The supplementary 30-check quality table contains additional independent checks beyond the core SQL scripts.

## Open and refresh the Excel dashboard

1. Download or clone the repository, retaining its folder structure. Extract it if downloaded as a ZIP.
2. Open `06_Portfolio_Assets/Ecommerce_Sales_Performance_Dashboard.xlsx` using desktop Excel. Saved charts and data are available without running SQL.
3. To refresh, open **Data → Queries & Connections**, right-click `ResultsFolder` and select **Edit** (or open **Power Query Editor → Home → Manage Parameters**).
4. Set the parameter's Current Value to the full local path of `03_Analysis_Results` (the directory directly containing the CSVs, without a trailing backslash). No other query paths need editing.
5. Select **Close & Load**, then **Data → Refresh All**. Confirm 10 loaded data queries, 145 total result rows and reconciliation difference 0.00.
6. Open `Executive_Dashboard`; test the 2023, 2024 and 2025 slicer selections, then clear the filter.

The saved `ResultsFolder` value may reference the author's computer. This is intentional configurability, not an automatically relative path. No SQL Server connection is needed to refresh the Excel workbook from the included result CSVs. Excel for the web and other spreadsheet applications may not support all Power Query or slicer functions.

## Validation and limitations

- 30 independent quality checks returned zero flagged records; tested conditions include missing fields, duplicate item IDs, invalid values and arithmetic consistency.
- Monthly, quarterly, annual, status and category revenue summaries reconcile to 60,483,519.62.
- Initial MoM and prior-year comparison values remain null where no baseline is available.
- Orders and customers can appear in multiple categories or periods; distinct counts must be recomputed rather than summed across groups.
- All-status `line_total` is recorded merchandise value, not realized net revenue. Completed-only totals are a subset, not an estimate of net receipts. The flat CSV does not contain actual refund/payment amounts.
- Calculated gross profit is based on line revenue minus line cost, not operating or net profit. Synthetic data cannot establish causal effects or industry benchmarks.
- Power Query portability was tested by changing the folder parameter on the author's computer; native Excel interactions on other systems have not been independently tested.

## Dataset attribution and reuse

- **Source:** [Analytics Engineering – Ecommerce Sales & Returns Dataset](https://www.analyticsengineering.com/datasets/ecommerce-sales)
- **License:** [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/)
- **Dataset type:** Synthetic educational data
- **Records:** 237,537 transaction lines
- **Reporting period:** January 2023 – December 2025

The license was verified using the original README supplied with the downloaded dataset. The original transaction records remain unchanged.

## Dataset extraction

The original dataset is compressed to comply with GitHub's browser upload size limit.

1. Download [sales_lines.zip](01_Dataset/sales_lines.zip).
2. Extract the archive to obtain `sales_lines.csv`.
3. Import the extracted CSV into SQL Server as `dbo.online_sales`.

The archive preserves all 237,537 transaction records.

Additional attribution details are available in [DATASET_ATTRIBUTION.md](01_Dataset/DATASET_ATTRIBUTION.md).
