# Merchandising & Inventory Performance Dashboard

End-to-end retail analytics project using *SQL Server, T-SQL and Power BI*, covering data profiling, star schema modeling, ETL and reporting.

![Dashboard Preview](dashboard_preview.png)

## Business Questions
- Which stores have the highest sell-through rate?
- Which cities, products and categories drive sales?
- Is replenishment aligned with seasonal demand?

## Key Insights
- *Dubai* drove ~49% of units sold
- *Footwear* was the top category (~4K units)
- *Marina Boulevard Mall* led sell-through at 35.73%
- *Bifold Continental Wallet* was the top product (791 units)

## Data Model
Star schema with FactInventory_Sales and three dimensions: DimDate, DimProduct, DimStore.

## Workflow
1. Profile the raw data
2. Create dimension and fact tables with constraints
3. Load data using T-SQL ETL scripts
4. Build SQL Views for inventory and sales KPIs
5. Visualize in Power BI with month, year, store and SKU slicers

## Tools
SQL Server · T-SQL · Power BI

## Author
*Yazan Shahin* · [GitHub](https://github.com/1YazanDataStack)
