insert into DimStore
( Store_id ,Store_Name,Emirate,Store_Tier ,Sqm_Size) 
select 
Store_id ,
Store_Name ,
Emirate ,
Store_Tier ,
Sqm_Size 
from productmanger.dbo.Stores ;