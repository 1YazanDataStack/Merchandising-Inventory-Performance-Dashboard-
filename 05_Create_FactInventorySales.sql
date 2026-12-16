SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[FactInventory_Sales](
	[Transaction_Key] [int] IDENTITY(1,1) NOT NULL,
	[Transaction_Id] [nvarchar](50) NULL,
	[Store_key] [int] NOT NULL,
	[Product_key] [int] NOT NULL,
	[Date_Key] [int] NOT NULL,
	[Opening_Stock] [tinyint] NULL,
	[Received_Units] [tinyint] NULL,
	[Unit_Sold] [tinyint] NULL,
	[Closing_Stock] [tinyint] NULL,
	[In_Transit_Units] [tinyint] NULL,
	[Discount_Pct] [float] NULL,
PRIMARY KEY CLUSTERED 
(
	[Transaction_Key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[FactInventory_Sales]  WITH CHECK ADD  CONSTRAINT [Fk_FactInventory_Sales_DimDate] FOREIGN KEY([Date_Key])
REFERENCES [dbo].[DimDate] ([Date_key])
GO

ALTER TABLE [dbo].[FactInventory_Sales] CHECK CONSTRAINT [Fk_FactInventory_Sales_DimDate]
GO

ALTER TABLE [dbo].[FactInventory_Sales]  WITH CHECK ADD  CONSTRAINT [Fk_FactInventory_Sales_DimProduct] FOREIGN KEY([Product_key])
REFERENCES [dbo].[DimProduct] ([Product_Key])
GO

ALTER TABLE [dbo].[FactInventory_Sales] CHECK CONSTRAINT [Fk_FactInventory_Sales_DimProduct]
GO

ALTER TABLE [dbo].[FactInventory_Sales]  WITH CHECK ADD  CONSTRAINT [Fk_FactInventory_Sales_DimStore] FOREIGN KEY([Store_key])
REFERENCES [dbo].[DimStore] ([Store_key])
GO

ALTER TABLE [dbo].[FactInventory_Sales] CHECK CONSTRAINT [Fk_FactInventory_Sales_DimStore]
GO


