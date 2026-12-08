# E-Commerce Business Performance Analysis

End-to-end business performance analysis of 9,994 Superstore order lines (2014–2017) using Excel, SQL, Python and Power BI, covering sales, profit, discounting, regions and customers.

## Dataset profile
- Source: Sample – Superstore, a public sample dataset of US retail orders originally published by Tableau
- Rows after exact-duplicate removal: 9,994
- Original columns: 21
- Distinct orders: 5,009
- Distinct customers: 793
- Order date range: 2014-01-03 to 2017-12-30

## Tools
Excel, MySQL 8.0+, Python (Pandas, NumPy), Matplotlib, Seaborn and Power BI (DAX).

## Project structure
```
├── Dataset/
│   ├── Raw_Data/          Sample_Superstore.csv
│   └── Processed_Data/    Cleaned_Superstore.csv + summary CSVs
├── Python/                Ecommerce_Business_Analysis.ipynb
├── SQL/                   Database creation, data quality checks, 30 business queries
├── Excel/                 Data_Validation_and_Cleaning.xlsx
├── PowerBI/               Power BI report (.pbix), DAX measures and page screenshots
├── Documents/             Business requirements and insights report
├── Visuals/               Charts exported from the notebook
└── requirements.txt
```

## Power BI
**DAX measures** (`PowerBI/DAX_Measures.dax`): Total Sales, Total Profit, Total Orders, Total Customers, Units Sold, Average Order Value, Profit Margin, Average Discount, Average Shipping Days and Loss-Making Line Items.

**Report** (`PowerBI/Superstore_Sales_Dashboard.pbix`), built in Power BI Desktop on `Cleaned_Superstore.csv`:
1. **Executive Overview:** KPI cards, monthly sales and profit trend, sales by customer segment, and sales and profit by region and category, with Year and Region slicers
2. **Category and Product:** profit by sub-category, average discount vs profit margin by sub-category, and the products with the biggest losses
3. **Regional and Customer:** regional summary, sales by state, sales and profit by segment, average shipping days by ship mode, and top customers by sales

![Executive Overview](PowerBI/Screenshots/01_Executive_Overview.png)
![Category and Product](PowerBI/Screenshots/02_Category_and_Product.png)
![Regional and Customer](PowerBI/Screenshots/03_Regional_and_Customer.png)

**Key results (whole dataset)**
| Measure | Result |
|---|---|
| Total Sales | 2,297,200.86 |
| Total Profit | 286,397.02 |
| Total Orders | 5,009 |
| Total Customers | 793 |
| Average Order Value | 458.61 |
| Profit Margin | 12.47% |
| Average Discount | 15.62% |
| Loss-Making Line Items | 1,871 |

## Key insights and recommendations
| Finding | Evidence | Recommendation |
|---|---|---|
| Heavy discounts destroy profit | Lines discounted above 20% lost $135K in total; at 45–80% discount, total profit ÷ total sales is −77% | Cap standard discounts at 20% and require approval above that |
| Furniture barely breaks even | 2.5% margin vs 17% for Technology and Office Supplies; Tables (−$17.7K) and Bookcases (−$3.5K) lose money | Review pricing and discounting on Tables and Bookcases before promoting them |
| Central region lags | 7.9% margin vs 14.9% in the West | Investigate Central's discounting and product mix |
| A few states drive losses | Texas (−$25.7K, average discount 37%), Ohio (−$17.0K), Pennsylvania (−$15.6K) and Illinois (−$12.6K) | Set state-level discount limits and track profit, not just sales |
| Sales peak in the autumn | September, November and December are the three highest-sales months | Plan stock and staffing ahead of Q4 |
| Standard Class is slowest to ship | 5.0 days from order to shipment vs 2.2 days for First Class | Show realistic dispatch times at checkout |

## Important notes
- Each row is an order line. Count orders with distinct Order_ID, not row count.
- Negative profit is valid; do not delete it.
- Shipping_Days means order-to-ship duration, not delivery duration.
- Data is historical and not current market performance.
- Correlation does not prove causation.
