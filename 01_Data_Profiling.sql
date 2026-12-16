Select Top 10
Transaction_Id ,
Store_key ,
Product_key ,
Date_key ,
Unit_Sold 
from FactInventory_Sales 
Order By Transaction_Id ;
---------
Select 
COUNT(*) as Total_Rows ,
COUNT(Distinct Transaction_id) as Uniq
From FactInventory_Sales
---------
Select 
Store_key,
Product_key ,
Date_key ,
Count(*) as Row_Count 
From FactInventory_Sales 
Group By Store_key,
Product_key ,
Date_key 
Having Count(*) > 1 ;
-----------
Select 
COUNT(*) AS Count_Row 
From productmanger.dbo.Raw_Merchandising_Dataset_For_Practice 
-----------
Select 
COUNT(*) As Org 
From FactInventory_Sales 