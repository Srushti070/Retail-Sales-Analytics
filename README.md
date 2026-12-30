# Global Electronics Retail Sales & Profitability Analysis

![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-Analytics-7549B8)
![Excel](https://img.shields.io/badge/Excel-217346?logo=microsoftexcel&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?logo=git&logoColor=white)

An end-to-end data analytics project transforming **62,884 retail sales records** into actionable business insights using MySQL, SQL, Power BI and DAX.

The project evaluates estimated profitability, product performance, customer purchasing behaviour, geographical markets, store productivity and sales channels through a validated database and an interactive five-page Power BI report.

![Executive Overview](screenshots/executive_overview.png)

## Key Business Results

| KPI | Result |
|---|---:|
| Estimated Revenue | $55.76M |
| Estimated Gross Profit | $32.66M |
| Gross Profit Margin | 58.58% |
| Total Orders | 26,326 |
| Units Sold | 197,757 |
| Purchasing Customers | 11,887 |
| Average Order Value | $2,117.89 |
| Repeat Customer Rate | 61.18% |
| Active Sales Outlets | 58 |
| Average Online Delivery Time | 4.52 days |

## Dataset

**Source:** [Maven Analytics — Global Electronics Retailer](https://mavenanalytics.io/data-playground)

| Table | Records |
|---|---:|
| Sales | 62,884 |
| Customers | 15,266 |
| Products | 2,517 |
| Stores | 67 |
| Exchange Rates | 11,215 |

**Period:** January 2016 – February 2021 (through 20 February) · **Markets:** 8 countries · **Categories:** 8 · **Brands:** 11

The dataset represents a fictitious retailer. Master records include customers, products and stores without recorded transactions.

**Dataset License:** Public Domain (Maven Analytics)

**Power BI Report:** [Download PBIX](powerbi/Global_Retail_Sales_Analytics.pbix)

## Project Architecture

```mermaid
flowchart LR
    A["Raw CSVs"] --> B["MySQL Staging"]
    B --> C["Cleaning & Validation"]
    C --> D["SQL Analysis"]
    C --> E["Power BI Model"]
    E --> F["DAX KPIs"]
    F --> G["Interactive Report"]
    D --> H["Business Insights"]
    G --> H
```

## Technical Implementation

- **Data preparation:** Imported five CSV tables into MySQL, converted data types, handled expected missing values and validated primary and foreign keys.
- **SQL analysis:** Developed 10 modular SQL scripts, nine core KPI queries and 49 exploratory queries using joins, CTEs, window functions, aggregations and date functions.
- **Database modelling:** Created a relational schema with composite keys and four foreign key constraints; preserved all 62,884 sales records with zero unmatched references.
- **Power BI integration:** Connected directly to MySQL, prepared data with Power Query and built a dimensional model with a sales fact table, customer, product, store, date and exchange-rate dimensions.
- **DAX and reporting:** Created dynamic measures, time intelligence, Top-N filters, synchronised year slicers and custom page navigation. Excluded partial-year 2021 from selected historical comparisons.

### SQL Example — Revenue Calculation

```sql
SELECT ROUND(SUM(s.quantity * p.unit_price_usd), 2) AS total_revenue_usd
FROM clean_sales AS s
JOIN clean_products AS p
    ON s.product_key = p.product_key;
```

### DAX Example — Gross Profit and Margin

```dax
Gross Profit = [Total Revenue] - [Total Cost]

Profit Margin % = DIVIDE([Gross Profit], [Total Revenue], 0)
```

[SQL Scripts](sql/) · [Database ERD](database_model/retail_analytics_erd.png) · [Business KPI Results](documentation/business_kpi_results.md) · [Detailed EDA](documentation/eda_results.md)

## Dashboard

| Page | Analytical Focus |
|---|---|
| Executive Overview | Revenue, gross profit, orders and performance trends |
| Sales Analysis | Monthly trends, seasonality and year-over-year growth |
| Product Analysis | Top products, brands, category margins and sales volume |
| Customer Analysis | Purchasing behaviour, demographics and repeat customers |
| Store Analysis | Store performance, online vs physical sales and store size |

### Sales Analysis

![Sales Analysis](screenshots/sales_analysis.png)

### Product Analysis

![Product Analysis](screenshots/product_analysis.png)

### Customer Analysis

![Customer Analysis](screenshots/customer_analysis.png)

### Store Analysis

![Store Analysis](screenshots/store_analysis.png)

## Business Insights & Recommendations

| Key Finding | Recommended Action |
|---|---|
| Revenue peaked at $18.26M in 2019 and declined 49.11% in 2020. | Investigate the decline by product, market and channel. |
| Computers generated $19.30M, or 34.62% of revenue. | Prioritise high-contribution products and inventory availability. |
| 61.18% of purchasing customers placed multiple orders. | Test loyalty campaigns and strategies to convert one-time buyers. |
| The US accounted for 53.58% of total revenue. | Evaluate growth opportunities in other markets. |
| Physical stores contributed 79.55% of revenue; online contributed 20.45%. | Assess digital-channel expansion and fulfillment costs. |
| Nine physical stores recorded no sales. | Investigate missing transactions and benchmark store performance. |
| 91.54% of online orders arrived within seven days. | Review the 472 orders that took longer. |

These recommendations are analytical proposals, not measured outcomes.

## Technical Challenges & Solutions

| Challenge | Resolution |
|---|---|
| MySQL CSV import restrictions | Enabled LOCAL INFILE on the trusted local connection and configured CSV encoding and delimiters. |
| SQL KPI query syntax error | Corrected the incomplete JOIN in the gross profit margin calculation. |
| Foreign key compatibility | Aligned currency-code data types and validated composite date-currency keys before applying constraints. |
| Power BI MySQL connectivity | Installed Connector/NET, resolved duplicate .NET provider registrations and verified database authentication. |
| DAX sorting and partial-year comparisons | Corrected chronological and age-group sorting; excluded incomplete 2021 data from selected historical comparisons. |
| Dashboard filtering and visual overlap | Configured Top-N filters, adjusted visual interactions and corrected visual layouts. |

## Repository Structure

```text
Retail-Sales-Analytics/
├── database_model/     # ERD & MySQL Workbench model
├── documentation/      # KPI results & detailed EDA
├── powerbi/            # Power BI report
├── screenshots/        # Five dashboard previews
├── sql/                # 10 SQL scripts
├── .gitignore
└── README.md
```

## Data Limitations

Revenue and gross profit are estimated using product list prices, unit costs and quantities. Transaction-level discounts, returns and operating expenses are unavailable. The customer ranking visual groups by name rather than unique customer key, and 2021 contains only partial-year data.

## Author

**Srushti Titarmare**  

[GitHub](https://github.com/Srushti070) 
**Dataset credit:** Maven Analytics — Global Electronics Retailer.
