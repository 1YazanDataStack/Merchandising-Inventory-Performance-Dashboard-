/****** Object:  Table [dbo].[DimDate]    Script Date: 12/16/2026 7:52:08 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[DimDate](
	[Date_key] [int] NOT NULL,
	[Date] [date] NOT NULL,
	[Day] [int] NOT NULL,
	[Nameday] [nvarchar](30) NOT NULL,
	[Month] [int] NOT NULL,
	[MonthName] [nvarchar](30) NOT NULL,
	[Year] [int] NOT NULL,
	[week] [int] NOT NULL,
	[Quarter] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Date_key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO


