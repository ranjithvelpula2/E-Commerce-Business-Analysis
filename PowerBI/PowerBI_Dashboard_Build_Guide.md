# Power BI Dashboard Build Guide

The report is built in Power BI Desktop from `Dataset/Processed_Data/Cleaned_Superstore.csv`, using the measures in `DAX_Measures.dax`.

## Import
1. Open Power BI Desktop > Get Data > Text/CSV.
2. Select `Dataset/Processed_Data/Cleaned_Superstore.csv`.
3. Load and rename the table `Cleaned_Superstore`.
4. Create measures from `DAX_Measures.dax` using Modeling > New measure.

## Page 1 — Executive Overview
KPI cards: Total Sales, Total Profit, Total Orders, Total Customers, Average Order Value, Profit Margin.
Line chart: Order_Year_Month vs Total Sales. Bar chart: Category vs Total Sales.
Slicers: Order_Year, Region, Segment.

## Page 2 — Product Performance
Bar charts: Sub-Category vs Total Sales and Total Profit.
Table: Product_Name, Total Sales, Total Profit, Units Sold, Average Discount.
Slicers: Category and Region.

## Page 3 — Customer & Regional Insights
Bar chart: Region vs Total Sales and Total Profit.
Bar chart: Segment vs Total Sales.
Table: Customer_Name, Total Sales, Total Profit.
Slicers: State, City, Segment.

## Page 4 — Discount & Shipping
Scatter chart: Discount vs Profit; bubble size = Sales; legend = Category.
Bar chart: Ship_Mode vs Average Shipping Days.
Table: Ship_Mode, Total Orders, Total Sales, Average Shipping Days.

## Validation
Reconcile Total Sales, Total Profit, distinct Order_ID and distinct Customer_ID with SQL.
Format Sales and Profit as currency; Profit Margin and Average Discount as percentages.
Important: Shipping_Days is order-to-ship time, not delivery time.

## Expected results (full dataset, no filters)
| Measure | Expected value |
|---|---|
| Total Sales | 2,297,200.86 |
| Total Profit | 286,397.02 |
| Total Orders | 5,009 |
| Total Customers | 793 |
| Units Sold | 37,873 |
| Average Order Value | 458.61 |
| Profit Margin | 12.47% |
| Average Discount | 15.62% |
| Average Shipping Days | 3.96 |
| Loss-Making Line Items | 1,871 |

Sales by year: 2014 = 484,247 · 2015 = 470,533 · 2016 = 609,206 · 2017 = 733,215.
Set Order_Year to "Don't summarize" so it works as a slicer, and sort Order_Year_Month in ascending order for the trend line.
