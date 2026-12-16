SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[DimStore](
	[Store_key] [int] IDENTITY(1,1) NOT NULL,
	[Store_id] [nvarchar](50) NULL,
	[Store_Name] [nvarchar](50) NULL,
	[Emirate] [nvarchar](50) NULL,
	[Store_Tier] [nvarchar](50) NULL,
	[Sqm_Size] [smallint] NOT NULL,
 CONSTRAINT [PK_dimStore] PRIMARY KEY CLUSTERED 
(
	[Store_key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
