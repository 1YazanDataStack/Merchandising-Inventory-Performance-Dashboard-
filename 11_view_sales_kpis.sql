SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW
[dbo].[Vm_Sales_KPI] 
AS 
SELECT 
DATE_KEY,
Store_key,
Product_key,
ROUND(AVG(CAST(UNIT_SOLD AS Decimal(18,2))),2) AS AVG_Sold ,
SUM(UNIT_SOLD) AS Total_Sold ,
COUNT(Transaction_ID) AS Total_Trasnaction ,
ROUND(SUM(CAST(Discount_Pct AS decimal(18,2))) ,2) AS Total_Discount
From FactInventory_Sales
group by DATE_KEY,
Store_key,
Product_key
GO


