# Sales Dashboard (Power BI, Week 1)

A simple sales dashboard built in Power BI Desktop using a financial sample dataset.

![Dashboard]("C:\Users\mahim\OneDrive\Pictures\Screenshots\Screenshot 2026-12-26 115149.png")

## What it shows
- **Total Revenue**
- **Sales by Region** (by country)
- **Top 5 Products by Profit**

## Key results

| Measure | Value |
|---|---|
| Total Revenue | 118.73M |
| Highest-selling country | United States of America (25.03M) |
| Most profitable product | Paseo (4.80M) |

## Steps followed
1. Imported the Excel data into Power BI.
2. Set the number columns to Decimal Number in Power Query.
3. Added a calculated column:
   ```
   Total = Sheet1[Units Sold] * Sheet1[Sale Price]
   ```
4. Created a measure:
   ```
   Total Revenue = SUM(Sheet1[Sales])
   ```
5. Built a card, a column chart and a bar chart with a Top 5 filter.
