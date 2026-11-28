/*****************************************************************************************************************
NAME:    EC_IT143_W5.2_My_Community_MyFC_cr.sql
PURPOSE: Answer four analytical questions for the MyFC My Communities dataset.

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/28/2026  Carlos Ruiz   1. Created four documented SQL answers for IT 143 assignment 5.2.

RUNTIME:
To be measured when executed in SQL Server Management Studio (SSMS).

NOTES:
This script uses the official IT 143 script header. Each question includes its original author.
Run this script against the restored course database named MyFC_Community.
******************************************************************************************************************/

USE MyFC_Community;
GO

/*
Q1: Which team has the highest total monthly salary, and what is the total amount paid to its players?
Original author: Uwase Fildause Nuzula

A1: Use the latest available as_of_date to avoid adding multiple historical snapshots for the same players. Join player records to team codes and total the latest recorded mtd_salary by team.
*/
;WITH latest_date AS
(
    SELECT MAX(as_of_date) AS max_as_of_date
    FROM dbo.tblPlayerFact
)
SELECT
    t.t_code AS team_code,
    SUM(CAST(f.mtd_salary AS DECIMAL(18,2))) AS total_monthly_salary,
    ld.max_as_of_date AS salary_as_of_date
FROM dbo.tblPlayerFact AS f
INNER JOIN dbo.tblPlayerDim AS p
    ON f.pl_id = p.pl_id
INNER JOIN dbo.tblTeamDim AS t
    ON p.t_id = t.t_id
CROSS JOIN latest_date AS ld
WHERE f.as_of_date = ld.max_as_of_date
GROUP BY t.t_code, ld.max_as_of_date
ORDER BY total_monthly_salary DESC;
GO

/*
Q2: Which players have the highest recorded month-to-date salaries, and which teams and positions do they belong to?
Original author: Carlos Ruiz

A2: Join the player fact table to the player, team, and position dimensions. Show each player's salary from the latest available reporting date, ordered from highest to lowest.
*/
;WITH latest_date AS
(
    SELECT MAX(as_of_date) AS max_as_of_date
    FROM dbo.tblPlayerFact
)
SELECT
    p.pl_id,
    p.pl_name,
    t.t_code AS team_code,
    pos.p_name AS position_name,
    f.mtd_salary,
    f.as_of_date
FROM dbo.tblPlayerFact AS f
INNER JOIN latest_date AS ld
    ON f.as_of_date = ld.max_as_of_date
INNER JOIN dbo.tblPlayerDim AS p
    ON f.pl_id = p.pl_id
LEFT JOIN dbo.tblTeamDim AS t
    ON p.t_id = t.t_id
LEFT JOIN dbo.tblPositionDim AS pos
    ON p.p_id = pos.p_id
ORDER BY f.mtd_salary DESC;
GO

/*
Q3: How many players are assigned to each position, and which position has the largest roster?
Original author: Carlos Ruiz

A3: Join the player dimension to the position dimension and count distinct player IDs for each position.
*/
SELECT
    pos.p_name AS position_name,
    COUNT(DISTINCT p.pl_id) AS player_count
FROM dbo.tblPlayerDim AS p
INNER JOIN dbo.tblPositionDim AS pos
    ON p.p_id = pos.p_id
GROUP BY pos.p_name
ORDER BY player_count DESC, position_name;
GO

/*
Q4: How does the recorded month-to-date salary for each player vary across the available reporting dates?
Original author: Carlos Ruiz

A4: Display each player's salary record by reporting date so changes over time can be compared. Results are ordered by player and date.
*/
SELECT
    p.pl_id,
    p.pl_name,
    f.as_of_date,
    f.mtd_salary
FROM dbo.tblPlayerFact AS f
INNER JOIN dbo.tblPlayerDim AS p
    ON f.pl_id = p.pl_id
ORDER BY p.pl_name, f.as_of_date;
GO
