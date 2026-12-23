# Exploratory Data Analysis – Retail Sales Analytics

## Section 1: Sales Trend Analysis

### Dataset Overview

- Start Date: January 1, 2016
- End Date: February 20, 2021
- Monthly Periods: 62
- Quarterly Periods: 21

### Yearly Sales Performance

| Year | Orders | Units Sold | Revenue (USD) |
|---|---:|---:|---:|
| 2016 | 2,865 | 21,761 | 6,946,793.56 |
| 2017 | 3,280 | 24,798 | 7,421,422.27 |
| 2018 | 5,965 | 44,498 | 12,788,960.66 |
| 2019 | 9,083 | 68,440 | 18,264,382.48 |
| 2020 | 4,635 | 34,463 | 9,294,632.14 |
| 2021 | 498 | 3,797 | 1,039,288.48 |

### Key Business Findings

- Revenue increased consistently between 2016 and 2019.
- 2019 was the highest-performing year.
- Revenue declined by approximately 49.1% in 2020.
- December 2019 was the highest revenue-generating month, with $2,477,295.85 in revenue.
- Q4 consistently performed well between 2016 and 2018.
- December and February showed potential seasonal sales patterns.
- The 2021 dataset contains partial-year data and should not be directly compared with complete years.

### Business Recommendations

- Increase inventory planning before historically high-performing months.
- Investigate the factors contributing to the revenue decline in 2020.
- Evaluate seasonal marketing opportunities.
- Use equivalent time periods when comparing partial-year performance.

## Section 2: Product and Category Analysis

### Category-wise Sales Performance

| Category | Units Sold | Revenue (USD) | Gross Profit (USD) |
|---|---:|---:|---:|
| Computers | 44,151 | 19,301,595.46 | 11,277,447.90 |
| Home Appliances | 18,401 | 10,795,478.59 | 6,296,338.85 |
| Cameras and camcorders | 17,609 | 6,520,168.02 | 3,919,800.99 |
| Cell phones | 31,477 | 6,183,791.22 | 3,498,626.54 |
| TV and Video | 11,236 | 5,928,982.69 | 3,536,694.39 |
| Audio | 23,490 | 3,169,627.74 | 1,827,851.77 |
| Music, Movies and Audio Books | 28,802 | 3,131,006.44 | 1,909,259.17 |
| Games and Toys | 22,591 | 724,829.43 | 396,668.77 |

### Top 5 Subcategories by Revenue

| Subcategory | Revenue (USD) |
|---|---:|
| Desktops | 9,906,356.50 |
| Televisions | 4,308,719.19 |
| Projectors & Screens | 3,767,522.00 |
| Water Heaters | 3,547,822.50 |
| Camcorders | 3,357,990.00 |

### Top 5 Brands by Revenue

| Brand | Revenue (USD) |
|---|---:|
| Adventure Works | 11,849,909.32 |
| Contoso | 10,792,325.32 |
| Wide World Importers | 9,172,800.41 |
| Fabrikam | 6,807,893.52 |
| The Phone Company | 5,386,820.00 |

### Key Business Findings

- Computers were the highest revenue-generating category, contributing approximately 34.62% of total revenue.
- Computers and Home Appliances together contributed approximately 54% of total revenue.
- Desktops were the highest-performing product subcategory.
- WWI Desktop PC2.33 X2330 Black was the highest-performing individual product by revenue and units sold.
- Adventure Works generated the highest brand revenue.
- Contoso recorded the highest brand sales volume with 49,827 units sold.
- Music, Movies and Audio Books recorded the highest gross profit margin of 60.98%.
- Games and Toys recorded the lowest revenue and gross profit margin.
- A total of 25 products had no recorded sales during the analysis period.

### Business Recommendations

- Prioritize inventory availability for high-performing computer products.
- Evaluate promotional opportunities for high-margin categories.
- Investigate low-performing products and categories.
- Review products with no recorded sales before making inventory decisions.
- Balance revenue generation, sales volume and profitability when developing product strategies.

## Section 3: Customer Analysis

### Customer Base Overview

| Metric | Value |
|---|---:|
| Total Registered Customers | 15,266 |
| Purchasing Customers | 11,887 |
| Non-Purchasing Customers | 3,379 |
| Purchasing Customer Percentage | 77.86% |
| One-Time Customers | 4,615 |
| Repeat Customers | 7,272 |
| Repeat Customer Rate | 61.18% |

### Gender-wise Customer Performance

| Gender | Registered Customers | Purchasing Customers | Orders | Units Sold | Revenue (USD) |
|---|---:|---:|---:|---:|---:|
| Male | 7,748 | 6,029 | 13,356 | 100,063 | 28,334,854.60 |
| Female | 7,518 | 5,858 | 12,970 | 97,694 | 27,420,624.99 |

### Customer Age Group Analysis

| Age Group | Purchasing Customers | Orders | Revenue (USD) |
|---|---:|---:|---:|
| 65+ | 3,186 | 6,868 | 14,600,544.61 |
| 36-45 | 1,951 | 3,945 | 8,401,050.56 |
| 26-35 | 2,001 | 3,890 | 8,322,642.39 |
| 56-65 | 2,017 | 3,947 | 8,264,453.64 |
| 46-55 | 2,012 | 3,987 | 8,168,780.67 |
| 18-25 | 1,626 | 3,173 | 6,797,117.30 |
| Under 18 | 351 | 516 | 1,200,890.42 |

### Top 5 Customers by Revenue

| Customer Key | Total Orders | Revenue (USD) |
|---|---:|---:|
| 1702221 | 9 | 61,871.70 |
| 1884663 | 3 | 43,517.80 |
| 1969704 | 7 | 42,788.04 |
| 535496 | 3 | 41,521.53 |
| 551036 | 4 | 40,556.54 |

### Key Business Findings

- The business has 15,266 registered customers, of whom 11,887 have recorded purchases.
- Approximately 77.86% of registered customers made at least one purchase.
- The repeat customer rate is 61.18%, indicating substantial repeat purchasing activity during the observed period.
- Male and female customers contribute nearly equal shares of total revenue.
- Customers aged over 65 represent the highest revenue-generating age group.
- The highest-value customer generated $61,871.70 across nine orders.
- A total of 3,379 customers have no recorded purchases during the analysis period.

### Business Recommendations

- Develop loyalty programs to encourage repeat purchases.
- Design customer activation campaigns for non-purchasing customers.
- Evaluate personalized offers for high-value customers.
- Maintain balanced marketing strategies across gender segments.
- Investigate the purchasing preferences of high-revenue age groups.
- Develop follow-up campaigns to convert one-time customers into repeat customers.

### Methodological Notes

- Customer age is calculated at the time of purchase.
- Customers may appear in multiple age groups over the analysis period.
- Repeat purchasing is measured within the available dataset period.
- The SQL label 65+ represents customers older than 65 because age 65 is included in the 56-65 group.
- Customer names are omitted from this documentation to protect customer privacy.

## Section 4: Geographical Analysis

### Country-wise Customer Distribution and Sales Performance

| Country | Registered Customers | Purchasing Customers | Orders | Units Sold | Revenue (USD) | Gross Profit (USD) |
|---|---:|---:|---:|---:|---:|---:|
| United States | 6,828 | 5,706 | 14,221 | 106,407 | 29,871,631.17 | 17,490,924.05 |
| United Kingdom | 1,944 | 1,570 | 3,421 | 25,298 | 7,084,088.12 | 4,133,800.81 |
| Germany | 1,473 | 1,150 | 2,440 | 18,943 | 5,414,149.80 | 3,185,916.46 |
| Canada | 1,553 | 1,179 | 2,281 | 16,793 | 4,724,334.63 | 2,755,738.22 |
| Australia | 1,420 | 780 | 1,182 | 9,209 | 2,708,137.61 | 1,597,300.18 |
| Italy | 645 | 530 | 1,101 | 8,470 | 2,475,645.77 | 1,450,851.09 |
| Netherlands | 733 | 534 | 976 | 7,252 | 1,962,154.27 | 1,154,644.08 |
| France | 670 | 438 | 704 | 5,385 | 1,515,338.22 | 893,513.49 |

### Continent-wise Sales Performance

| Continent | Purchasing Customers | Orders | Units Sold | Revenue (USD) |
|---|---:|---:|---:|---:|
| North America | 6,885 | 16,502 | 123,200 | 34,595,965.80 |
| Europe | 4,222 | 8,642 | 65,348 | 18,451,376.18 |
| Australia | 780 | 1,182 | 9,209 | 2,708,137.61 |

### Top 10 States by Revenue

| Country | State | Orders | Revenue (USD) |
|---|---|---:|---:|
| United States | California | 1,513 | 3,064,223.96 |
| United States | Texas | 1,094 | 2,249,426.34 |
| Canada | Ontario | 934 | 1,981,527.44 |
| United States | New York | 845 | 1,673,227.60 |
| Germany | Freistaat Bayern | 696 | 1,564,040.10 |
| United States | Florida | 723 | 1,511,223.56 |
| United States | Pennsylvania | 635 | 1,352,265.55 |
| United States | Illinois | 627 | 1,303,487.39 |
| United States | Ohio | 545 | 1,188,987.94 |
| United States | Michigan | 582 | 1,163,945.07 |

### Top 10 Cities by Revenue

| Country | City | Orders | Revenue (USD) |
|---|---|---:|---:|
| Canada | Toronto | 301 | 600,637.87 |
| United States | New York | 240 | 492,392.45 |
| United States | Los Angeles | 238 | 467,985.07 |
| United States | Houston | 188 | 360,714.08 |
| United States | Philadelphia | 151 | 358,600.90 |
| United States | Chicago | 155 | 349,357.12 |
| United States | Dallas | 121 | 283,011.10 |
| Canada | Montreal | 141 | 266,844.98 |
| United States | Atlanta | 103 | 241,892.74 |
| Canada | Calgary | 111 | 217,302.95 |

### Country-wise Profit Margin and Revenue Contribution

| Country | Gross Profit Margin (%) | Revenue Contribution (%) |
|---|---:|---:|
| United States | 58.55 | 53.58 |
| United Kingdom | 58.35 | 12.71 |
| Germany | 58.84 | 9.71 |
| Canada | 58.33 | 8.47 |
| Australia | 58.98 | 4.86 |
| Italy | 58.60 | 4.44 |
| Netherlands | 58.85 | 3.52 |
| France | 58.96 | 2.72 |

### Key Business Findings

- The dataset covers eight countries across three geographical regions.
- The United States is the largest market, generating approximately $29.87 million and contributing 53.58% of total revenue.
- North America contributes approximately 62.05% of overall revenue.
- California is the highest revenue-generating state.
- Toronto is the highest revenue-generating city.
- Australia achieves the highest gross profit margin of 58.98%.
- France generates the lowest total revenue but achieves the second-highest gross profit margin.
- Gross profit margins remain relatively consistent across all countries.
- The business has significant revenue concentration in the United States.

### Business Recommendations

- Prioritize customer retention in high-revenue markets.
- Investigate growth opportunities in European and Australian markets.
- Evaluate customer acquisition strategies in lower-revenue countries.
- Investigate the product mix contributing to higher gross profit margins in Australia and France.
- Reduce geographical revenue concentration through market diversification.
- Develop region-specific marketing strategies based on purchasing behaviour.

### Methodological Notes

- Geographical analysis is based on customer location rather than store location.
- Revenue and gross profit are calculated using product prices and costs in USD.
- Revenue contribution percentages may not sum to exactly 100% due to rounding.
- Recommendations represent potential business opportunities requiring further investigation.

## Section 5: Store Performance Analysis

### Physical Store Overview

| Metric | Result |
|---|---:|
| Total Physical Stores | 66 |
| Stores with Recorded Sales | 57 |
| Stores without Recorded Sales | 9 |
| Stores with Recorded Sales (%) | 86.36% |
| Stores without Recorded Sales (%) | 13.64% |

### Country-wise Physical Store Performance

| Country | Stores | Orders | Units Sold | Revenue (USD) | Gross Profit (USD) |
|---|---:|---:|---:|---:|---:|
| United States | 24 | 11,153 | 83,638 | 23,764,425.86 | 13,922,159.05 |
| United Kingdom | 7 | 2,784 | 20,625 | 5,749,769.78 | 3,351,500.32 |
| Germany | 9 | 1,902 | 14,880 | 4,246,279.22 | 2,496,534.61 |
| Canada | 5 | 1,769 | 12,991 | 3,611,561.79 | 2,104,137.96 |
| Australia | 6 | 901 | 7,085 | 2,099,141.07 | 1,243,629.87 |
| Italy | 3 | 890 | 6,986 | 2,059,086.81 | 1,209,093.91 |
| Netherlands | 5 | 776 | 5,909 | 1,591,344.48 | 937,765.36 |
| France | 7 | 571 | 4,332 | 1,229,545.95 | 725,174.66 |

### Top 10 Physical Stores by Revenue

| Store Key | Country | State | Revenue (USD) |
|---:|---|---|---:|
| 55 | United States | Nevada | 1,417,885.41 |
| 50 | United States | Kansas | 1,394,738.06 |
| 54 | United States | Nebraska | 1,384,396.24 |
| 9 | Canada | Northwest Territories | 1,336,150.06 |
| 57 | United States | New Mexico | 1,325,611.89 |
| 45 | United States | Connecticut | 1,318,787.92 |
| 61 | United States | South Carolina | 1,305,684.43 |
| 59 | United States | Oregon | 1,302,272.44 |
| 64 | United States | Washington DC | 1,259,350.98 |
| 43 | United States | Alaska | 1,250,255.14 |

### Bottom 10 Physical Stores by Revenue

| Store Key | Country | State | Revenue (USD) |
|---:|---|---|---:|
| 25 | Germany | Mecklenburg-Vorpommern | 0.00 |
| 3 | Australia | South Australia | 0.00 |
| 58 | United States | North Dakota | 0.00 |
| 46 | United States | Delaware | 0.00 |
| 35 | Netherlands | Zeeland | 0.00 |
| 7 | Canada | New Brunswick | 0.00 |
| 60 | United States | Rhode Island | 0.00 |
| 52 | United States | Mississippi | 0.00 |
| 11 | Canada | Yukon | 0.00 |
| 2 | Australia | Northern Territory | 15,175.99 |

### Top 10 Stores by Revenue per Square Meter

| Store Key | State | Store Area (m²) | Revenue per m² (USD) |
|---:|---|---:|---:|
| 66 | Wyoming | 840 | 1,453.53 |
| 43 | Alaska | 1,190 | 1,050.63 |
| 47 | Hawaii | 1,120 | 1,009.59 |
| 56 | New Hampshire | 1,260 | 958.14 |
| 53 | Montana | 1,260 | 947.56 |
| 64 | Washington DC | 1,330 | 946.88 |
| 29 | Enna | 1,000 | 913.86 |
| 9 | Northwest Territories | 1,500 | 890.77 |
| 51 | Maine | 1,295 | 873.04 |
| 10 | Nunavut | 1,210 | 862.14 |

### Physical Stores Without Recorded Sales

| Store Key | Country | State |
|---:|---|---|
| 3 | Australia | South Australia |
| 7 | Canada | New Brunswick |
| 11 | Canada | Yukon |
| 25 | Germany | Mecklenburg-Vorpommern |
| 35 | Netherlands | Zeeland |
| 46 | United States | Delaware |
| 52 | United States | Mississippi |
| 58 | United States | North Dakota |
| 60 | United States | Rhode Island |

### Key Business Findings

- The business has 66 physical stores distributed across eight countries.
- A total of 57 stores have recorded sales, while nine stores have no recorded transactions.
- The United States has the largest physical store network, with 24 stores.
- Nevada is the highest revenue-generating physical store, with approximately $1.42 million in revenue.
- Nine of the ten highest revenue-generating physical stores are located in the United States.
- Wyoming generates the highest cumulative revenue per square meter at $1,453.53.
- France generates the lowest total physical store revenue among the eight countries.
- Northern Territory, Australia, generates the lowest positive physical store revenue.

### Business Recommendations

- Investigate the absence of recorded transactions for the nine stores.
- Evaluate the operational practices of high-performing stores.
- Investigate store size, product assortment and location characteristics.
- Review growth opportunities in lower-performing markets.
- Compare annualized revenue per square meter before making store expansion decisions.

### Methodological Notes

- The online sales channel (store_key = 0) is excluded from physical store analysis.
- Stores without recorded sales are not necessarily closed or inactive.
- Revenue per square meter represents cumulative revenue over the available dataset period.
- Store opening dates and operating durations should be considered when comparing performance.
- The documentation summarizes individual store performance using the visible top and bottom rankings rather than reproducing all store-level records.

## Section 6: Online vs Offline Sales Analysis

### Channel-wise Sales Performance

| Metric | Offline | Online |
|---|---:|---:|
| Total Orders | 20,746 | 5,580 |
| Purchasing Customers | 10,657 | 4,547 |
| Units Sold | 156,446 | 41,311 |
| Revenue (USD) | 44,351,154.96 | 11,404,324.63 |
| Gross Profit (USD) | 25,989,995.74 | 6,672,692.64 |
| Revenue Contribution | 79.55% | 20.45% |
| Average Order Value (USD) | 2,137.82 | 2,043.79 |
| Gross Profit Margin | 58.60% | 58.51% |

### Year-wise Channel Revenue

| Year | Offline Revenue (USD) | Online Revenue (USD) |
|---|---:|---:|
| 2016 | 5,777,477.70 | 1,169,315.86 |
| 2017 | 6,032,924.83 | 1,388,497.44 |
| 2018 | 10,206,673.53 | 2,582,287.13 |
| 2019 | 14,355,886.78 | 3,908,495.70 |
| 2020 | 7,224,681.24 | 2,069,950.90 |
| 2021 | 753,510.88 | 285,777.60 |

### Category-wise Channel Performance

| Category | Offline Revenue (USD) | Online Revenue (USD) |
|---|---:|---:|
| Audio | 2,504,411.25 | 665,216.49 |
| Cameras and Camcorders | 5,268,502.14 | 1,251,665.88 |
| Cell Phones | 4,813,388.49 | 1,370,402.73 |
| Computers | 15,216,637.22 | 4,084,958.24 |
| Games and Toys | 574,110.68 | 150,718.75 |
| Home Appliances | 8,680,897.45 | 2,114,581.14 |

### Country-wise Online Sales Performance

| Country | Customers | Orders | Units Sold | Revenue (USD) |
|---|---:|---:|---:|---:|
| United States | 2,409 | 3,068 | 22,769 | 6,107,205.31 |
| United Kingdom | 545 | 637 | 4,673 | 1,334,318.34 |
| Germany | 443 | 538 | 4,063 | 1,167,870.58 |
| Canada | 427 | 512 | 3,802 | 1,112,772.84 |
| Australia | 258 | 281 | 2,124 | 608,996.54 |
| Italy | 179 | 211 | 1,484 | 416,558.96 |
| Netherlands | 167 | 200 | 1,343 | 370,809.79 |
| France | 119 | 133 | 1,053 | 285,792.27 |

### Key Business Findings

- Offline sales dominate the business, contributing 79.55% of total revenue.
- Online sales contribute 20.45% of total revenue.
- Offline sales generate approximately 3.89 times the revenue of online sales.
- Offline average order value is $94.03 higher than online average order value.
- Both sales channels maintain similar gross profit margins, with a difference of only 0.09 percentage points.
- Both channels achieved their highest annual revenue in 2019.
- Computers are the highest revenue-generating product category across both sales channels.
- The United States is the largest online market, generating approximately $6.11 million.
- Both sales channels experienced a revenue decline in 2020 compared with 2019.

### Business Recommendations

- Strengthen the online sales channel through targeted digital marketing.
- Promote high-performing categories such as computers and home appliances online.
- Introduce product bundles and cross-selling strategies to increase online average order value.
- Prioritize digital expansion in established markets such as the United States and United Kingdom.
- Investigate the factors contributing to the revenue decline in 2020.
- Evaluate fulfillment, marketing and operating costs before comparing overall channel profitability.

### Methodological Notes

- Store key 0 represents the online sales channel.
- Other store keys represent physical store sales.
- Customers purchasing through both channels are counted separately within each channel.
- The dataset ends on February 20, 2021; therefore, 2021 is not directly comparable with complete calendar years.
- Gross profit excludes additional operating and fulfillment expenses.
- The category-wise table summarizes the six categories visible in the SQL result screenshots. The complete query returned eight categories across both channels.

## Section 7: Profitability and Delivery Analysis

### 7.1 Year-wise Profitability Analysis

| Year | Revenue (USD) | Cost (USD) | Gross Profit (USD) | Profit Margin |
|---|---:|---:|---:|---:|
| 2016 | 6,946,793.56 | 2,839,793.09 | 4,107,000.47 | 59.12% |
| 2017 | 7,421,422.27 | 3,084,358.21 | 4,337,064.06 | 58.44% |
| 2018 | 12,788,960.66 | 5,323,999.55 | 7,464,961.11 | 58.37% |
| 2019 | 18,264,382.48 | 7,566,643.58 | 10,697,738.90 | 58.57% |
| 2020 | 9,294,632.14 | 3,847,171.99 | 5,447,460.15 | 58.61% |
| 2021 | 1,039,288.48 | 430,824.79 | 608,463.69 | 58.55% |

### 7.2 Top 10 Products by Gross Profit

| Product Key | Product Name | Units Sold | Gross Profit (USD) |
|---|---|---:|---:|
| 444 | WWI Desktop PC2.33 X2330 Black | 550 | 337,986.00 |
| 416 | Adventure Works Desktop PC2.33 XD233 Silver | 481 | 311,663.95 |
| 428 | Adventure Works Desktop PC2.33 XD233 Brown | 479 | 310,368.05 |
| 422 | Adventure Works Desktop PC2.33 XD233 Black | 462 | 299,352.90 |
| 433 | Adventure Works Desktop PC2.33 XD233 White | 451 | 292,225.45 |
| 455 | WWI Desktop PC2.33 X2330 White | 462 | 283,908.24 |
| 450 | WWI Desktop PC2.33 X2330 Brown | 460 | 282,679.20 |
| 147 | Adventure Works 52-inch LCD HDTV X590 White | 136 | 263,727.12 |
| 146 | Adventure Works 52-inch LCD HDTV X590 Black | 129 | 250,152.93 |
| 438 | WWI Desktop PC2.33 X2330 Silver | 392 | 240,891.84 |

### 7.3 Bottom 10 Products by Gross Profit

| Product Key | Product Name | Units Sold | Gross Profit (USD) |
|---|---|---:|---:|
| 921 | SV USB Data Cable E600 Silver | 16 | 7.52 |
| 926 | SV USB Sync Charge Cable E700 Silver | 8 | 7.84 |
| 2445 | Litware 80mm Dual Ball Bearing Case Fan E1001... | 4 | 9.80 |
| 922 | SV USB Data Cable E600 Grey | 23 | 10.81 |
| 919 | SV USB Data Cable E600 Pink | 27 | 12.69 |
| 2431 | Litware 16-inch White Oscillating Stand Fan E701... | 1 | 14.26 |
| 2439 | Litware 120mm Blue LED Case Fan E901 Black | 3 | 14.70 |
| 920 | SV USB Data Cable E600 Black | 32 | 15.04 |
| 923 | SV USB Sync Charge Cable E700 Blue | 18 | 17.64 |
| 924 | SV USB Sync Charge Cable E700 Black | 19 | 18.62 |

### 7.4 Brand-wise Profitability

| Brand | Revenue (USD) | Gross Profit (USD) | Profit Margin |
|---|---:|---:|---:|
| Proseware | 3,212,628.02 | 1,935,287.10 | 60.24% |
| Fabrikam | 6,807,893.52 | 4,061,475.11 | 59.66% |
| A. Datum | 1,486,207.80 | 883,502.31 | 59.45% |
| Southridge Video | 2,578,595.93 | 1,522,876.84 | 59.06% |
| Contoso | 10,792,325.32 | 6,321,209.14 | 58.57% |
| Adventure Works | 11,849,909.32 | 6,937,318.88 | 58.54% |
| Wide World Importers | 9,172,800.41 | 5,367,028.30 | 58.51% |
| Litware | 2,659,498.78 | 1,553,765.19 | 58.42% |
| Northwind Traders | 1,126,069.54 | 649,413.31 | 57.67% |
| The Phone Company | 5,386,820.00 | 3,057,762.90 | 56.76% |
| Tailspin Toys | 682,730.95 | 373,049.30 | 54.64% |

### 7.5 Online Delivery Time Summary

| Metric | Value |
|---|---:|
| Delivered Orders | 5,580 |
| Minimum Delivery Time | 1 Day |
| Maximum Delivery Time | 17 Days |
| Average Delivery Time | 4.52 Days |

### 7.6 Country-wise Average Delivery Time

| Country | Delivered Orders | Average Delivery Days |
|---|---:|---:|
| Germany | 538 | 4.35 |
| Netherlands | 200 | 4.35 |
| Australia | 281 | 4.44 |
| United States | 3,068 | 4.52 |
| France | 133 | 4.53 |
| United Kingdom | 637 | 4.64 |
| Canada | 512 | 4.67 |
| Italy | 211 | 4.68 |

### 7.7 Year-wise Average Delivery Time

| Year | Delivered Orders | Average Delivery Days |
|---|---:|---:|
| 2016 | 476 | 7.17 |
| 2017 | 644 | 5.20 |
| 2018 | 1,245 | 4.36 |
| 2019 | 2,006 | 4.10 |
| 2020 | 1,071 | 4.03 |
| 2021 | 138 | 3.78 |

### 7.8 Delivery Time Distribution

| Delivery Category | Total Orders | Percentage |
|---|---:|---:|
| 0–3 Days | 1,913 | 34.28% |
| 4–5 Days | 2,100 | 37.63% |
| 6–7 Days | 1,095 | 19.62% |
| More than 7 Days | 472 | 8.46% |

### Key Business Findings

- The business achieved its highest annual gross profit in 2019, generating approximately $10.70 million.
- Annual gross profit margins remained relatively stable, ranging between 58.37% and 59.12%.
- Computers accounted for eight of the ten highest gross-profit-generating products.
- WWI Desktop PC2.33 X2330 Black was the highest gross-profit-generating product, contributing $337,986.
- Proseware achieved the highest brand-level gross profit margin of 60.24%.
- Adventure Works generated the highest absolute gross profit among brands.
- Tailspin Toys recorded the lowest brand-level gross profit margin of 54.64%.
- Average online delivery time was 4.52 days.
- Germany and the Netherlands recorded the lowest average delivery time of 4.35 days.
- Italy recorded the highest average delivery time of 4.68 days.
- Average delivery time decreased from 7.17 days in 2016 to 3.78 days in the available 2021 period.
- Approximately 91.54% of online orders were delivered within seven days.
- A total of 472 online orders required more than seven days for delivery.

### Business Recommendations

- Prioritize high-profit computer products in inventory and promotional strategies.
- Evaluate low-contribution products for bundling, pricing optimization and assortment rationalization.
- Investigate the profitability drivers of high-margin brands such as Proseware and Fabrikam.
- Review pricing and procurement strategies for lower-margin brands.
- Investigate delivery bottlenecks in Italy, Canada and the United Kingdom.
- Analyze the 472 orders requiring more than seven days to identify potential logistics improvements.
- Maintain continuous monitoring of delivery performance and gross profit margins.

### Methodological Notes

- Gross profit is calculated as revenue minus product cost.
- Gross profit does not represent net profit because operating expenses are excluded.
- Delivery analysis is performed at the online order level.
- Orders with missing delivery dates or negative order-level delivery durations are excluded.
- All 5,580 online orders qualified for the delivery analysis.
- Delivery categories are analytical groupings rather than contractual service-level targets.
- The bottom ten products represent products with recorded sales and exclude products without transactions.
- Two product names are abbreviated because the SQL result grid truncated their full names.
- Percentage totals may differ slightly from 100% due to rounding.
- The dataset ends on February 20, 2021; therefore, 2021 represents a partial calendar year.


## Executive Summary

The exploratory data analysis evaluated retail business performance from January 2016 to February 2021 using 49 SQL queries across seven analytical dimensions.

### Overall Business Performance

| Key Performance Indicator | Value |
|---|---:|
| Total Revenue | $55,755,479.59 |
| Total Gross Profit | $32,662,688.38 |
| Gross Profit Margin | 58.58% |
| Total Orders | 26,326 |
| Total Units Sold | 197,757 |
| Registered Customers | 15,266 |
| Purchasing Customers | 11,887 |
| Repeat Customers | 7,272 |
| Repeat Customer Rate | 61.18% |
| Physical Stores | 66 |
| Countries | 8 |
| Product Categories | 8 |
| Brands | 11 |
| Average Online Delivery Time | 4.52 Days |

### Strategic Business Insights

- **Sales Performance:** 2019 was the highest revenue-generating year, with approximately $18.26 million in sales.
- **Product Performance:** Computers were the leading product category, generating approximately $19.30 million in revenue.
- **Customer Behaviour:** 61.18% of purchasing customers placed multiple orders during the observation period.
- **Geographical Performance:** The United States was the largest customer market, contributing 53.58% of total revenue.
- **Store Performance:** The Nevada store generated the highest physical store revenue, while nine physical stores had no recorded sales.
- **Channel Performance:** Offline sales contributed 79.55% of total revenue, indicating an opportunity to investigate online channel expansion.
- **Profitability:** The business maintained an overall gross profit margin of approximately 58.58%.
- **Delivery Performance:** Average delivery time improved substantially throughout the observation period.

### Strategic Recommendations

1. Strengthen the digital sales channel and evaluate online growth opportunities.
2. Prioritize high-performing and high-margin product categories.
3. Develop customer retention and repeat-purchase strategies.
4. Reduce geographical revenue concentration by evaluating opportunities in other markets.
5. Investigate physical stores and products with no recorded transactions.
6. Optimize delivery operations and monitor extended delivery durations.
7. Develop an interactive Power BI dashboard for ongoing business performance monitoring.

### Conclusion

The SQL-based exploratory data analysis identified significant patterns in sales, customer behaviour, product profitability, geographical performance, store efficiency, sales channels and delivery operations.

These findings establish a foundation for developing an interactive business intelligence dashboard that supports data-driven decision-making.