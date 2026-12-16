SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[VW_INVIN] AS 
select 
date_key,
store_key,
product_key,
SUM(COALESCE(Opening_Stock,0)) AS Opening_Stock ,
CAST(AVG(COALESCE(Discount_Pct,0)) AS DECIMAL(10,2))AS Discount_Pct ,
COUNT(COALESCE(Received_Units,0)) AS Received_Units,
SUM(COALESCE(Unit_Sold ,0)) AS Unit_Sold ,
SUM(COALESCE(Closing_Stock,0)) AS Closing_Stock ,
SUM(In_Transit_Units) AS In_Transit_Units,
CAST(
CAST(SUM(COALESCE(Unit_Sold ,0)) AS decimal(18,2)) / NULLIF(SUM(COALESCE(Opening_Stock,0))
+ SUM(COALESCE(Received_Units,0)),0) * 100 AS decimal(18,2)) AS STR_PCT
FROM FactInventory_Sales
group by date_key,
store_key,
product_key
GO
