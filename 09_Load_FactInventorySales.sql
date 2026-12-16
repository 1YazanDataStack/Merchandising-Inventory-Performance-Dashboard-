insert into FactInventory_Sales
(Transaction_Id,Store_key,Product_key,Date_Key ,Opening_Stock,
Received_Units,Unit_Sold,Closing_Stock,In_Transit_Units,Discount_Pct)
select 
R.Transaction_Id,
Dis.Store_key,
Dip.Product_key,
Did.Date_Key,
R.Opening_Stock,
R.Received_Units,
R.Units_Sold,
R.Closing_Stock,
R.In_Transit_Units,
R.Discount_Pct
from productmanger.dbo.Raw_Merchandising_Dataset_For_Practice as R
left join M.dbo.DimStore as Dis on Dis.Store_id = R.Store_ID 
left join M.dbo.DimProduct as Dip on Dip.SKU_Id = R.SKU_ID 
left join M.dbo.DimDate as Did on Did.[Date] = R.Week_Start_Date 
