WITH DateCTE AS (
    SELECT CAST('2026-01-01' AS date) AS FullDate
    UNION ALL
    SELECT DATEADD(day, 1, FullDate)
    FROM DateCTE
    WHERE FullDate < '2026-12-31'
)
INSERT INTO DimDate (
    Date_key,
    [Date],
    [Day],
    Nameday,
    [Month],
    MonthName,
    [Year],
    [Week],
    [Quarter]
)
SELECT
    CAST(CONVERT(varchar(8), FullDate, 112) AS int) AS Date_key,
    FullDate AS [Date],
    DAY(FullDate) AS [Day],
    DATENAME(weekday, FullDate) AS Nameday,
    MONTH(FullDate) AS [Month],
    DATENAME(month, FullDate) AS MonthName,
    YEAR(FullDate) AS [Year],
    DATEPART(week, FullDate) AS [Week],
    DATEPART(quarter, FullDate) AS [Quarter]
FROM DateCTE
OPTION (MAXRECURSION 400);