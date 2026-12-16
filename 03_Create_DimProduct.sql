/****** Object:  Table [dbo].[DimProduct]    Script Date: 12/16/2026 7:53:30 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[DimProduct](
	[Product_Key] [int] IDENTITY(1,1) NOT NULL,
	[SKU_Id] [nvarchar](50) NULL,
	[Product_Name] [nvarchar](50) NULL,
	[Category] [nvarchar](50) NULL,
	[Sup_Category] [nvarchar](50) NULL,
	[Color] [nvarchar](50) NULL,
	[Season] [nvarchar](50) NULL,
PRIMARY KEY CLUSTERED 
(
	[Product_Key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

;