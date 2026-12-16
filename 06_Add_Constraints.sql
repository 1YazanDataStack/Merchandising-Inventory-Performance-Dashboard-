Alter Table FactInventory_Sales 
Add constraint Fk_FactInventory_Sales_DimStore 
Foreign key (Store_Key) references DimStore(Store_key ) 
--------
Alter Table FactInventory_Sales 
Add constraint Fk_FactInventory_Sales_DimProduct 
Foreign key (Product_Key) references DimProduct ( Product_key) 
---------
Alter Table FactInventory_Sales 
Add Constraint Fk_FactInventory_Sales_DimDate 
Foreign key (Date_key) references DimDate(Date_key) 