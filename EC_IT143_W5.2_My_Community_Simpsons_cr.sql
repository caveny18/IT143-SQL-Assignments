/*****************************************************************************************************************
NAME:    EC_IT143_W5.2_My_Community_Simpsons_cr.sql
PURPOSE: Answer four analytical questions for the Simpsons My Communities dataset.

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/28/2026  Carlos Ruiz   1. Created four documented SQL answers for IT 143 assignment 5.2.

RUNTIME:
To be measured when executed in SQL Server Management Studio (SSMS).

NOTES:
This script uses the official IT 143 script header. Each question includes its original author.
Run this script against the restored course database named Simpsons_Community.
******************************************************************************************************************/

USE Simpsons_Community;
GO

/*
Q1: Looking at your Simpsons dataset, how does the total spending recorded in FBS_Viza_Costmos compare with the total spending in Planet_Express for each cardholder?
Original author: John Allotey

A1: Compare each cardholder's total debit transactions in FBS_Viza_Costmo with the transaction amount total in Planet_Express. The actual table name in the database is FBS_Viza_Costmo (without the final "s" used in the discussion post).
*/
;WITH fbs_spending AS
(
    SELECT
        UPPER(LTRIM(RTRIM(Member_Name))) AS cardholder_key,
        MAX(LTRIM(RTRIM(Member_Name))) AS cardholder,
        SUM(TRY_CONVERT(DECIMAL(18,2), Debit)) AS fbs_total_spending
    FROM dbo.FBS_Viza_Costmo
    GROUP BY UPPER(LTRIM(RTRIM(Member_Name)))
),
planet_spending AS
(
    SELECT
        UPPER(LTRIM(RTRIM(Card_Member))) AS cardholder_key,
        MAX(LTRIM(RTRIM(Card_Member))) AS cardholder,
        SUM(TRY_CONVERT(DECIMAL(18,2), Amount)) AS planet_express_total_spending
    FROM dbo.Planet_Express
    GROUP BY UPPER(LTRIM(RTRIM(Card_Member)))
)
SELECT
    COALESCE(f.cardholder, p.cardholder) AS cardholder,
    ISNULL(f.fbs_total_spending, 0) AS fbs_total_spending,
    ISNULL(p.planet_express_total_spending, 0) AS planet_express_total_spending,
    ISNULL(f.fbs_total_spending, 0) - ISNULL(p.planet_express_total_spending, 0) AS difference_fbs_minus_planet
FROM fbs_spending AS f
FULL OUTER JOIN planet_spending AS p
    ON f.cardholder_key = p.cardholder_key
ORDER BY cardholder;
GO

/*
Q2: Which transaction categories account for the greatest total spending across the available records?
Original author: Carlos Ruiz

A2: Sum the transaction Amount in Planet_Express for each Category and sort from highest to lowest spending.
*/
SELECT
    Category,
    SUM(TRY_CONVERT(DECIMAL(18,2), Amount)) AS total_spending
FROM dbo.Planet_Express
GROUP BY Category
ORDER BY total_spending DESC;
GO

/*
Q3: How does the total transaction amount change from month to month in the Planet_Express records?
Original author: Carlos Ruiz

A3: Group Planet_Express transactions by calendar year and month, then calculate the total Amount for each month.
*/
SELECT
    YEAR([Date]) AS transaction_year,
    MONTH([Date]) AS transaction_month,
    SUM(TRY_CONVERT(DECIMAL(18,2), Amount)) AS monthly_total_amount
FROM dbo.Planet_Express
GROUP BY YEAR([Date]), MONTH([Date])
ORDER BY transaction_year, transaction_month;
GO

/*
Q4: Which transaction descriptions are associated with the highest total amounts in the Planet_Express records?
Original author: Carlos Ruiz

A4: Group transactions by Description and Category to show the total Amount associated with each description/category combination.
*/
SELECT
    Description,
    Category,
    SUM(TRY_CONVERT(DECIMAL(18,2), Amount)) AS total_amount
FROM dbo.Planet_Express
GROUP BY Description, Category
ORDER BY total_amount DESC;
GO
