/*
Project: IT143 - Assignment 6.2
Student: Carlos Ruiz
Section: Fun with Functions - Last Name
Step 7
Database: EC_IT143_DA
*/
USE EC_IT143_DA;
GO
WITH NameComparison AS
(
    SELECT CustomerID,
        CASE WHEN CHARINDEX(' ', LTRIM(RTRIM(ContactName))) = 0
             THEN LTRIM(RTRIM(ContactName))
             ELSE RIGHT(LTRIM(RTRIM(ContactName)),
                        CHARINDEX(' ', REVERSE(LTRIM(RTRIM(ContactName)))) - 1)
        END AS AdHocLastName,
        dbo.ufn_GetLastName(ContactName) AS UDF_LastName
    FROM dbo.t_w3_schools_customers
)
SELECT *
FROM NameComparison
WHERE ISNULL(AdHocLastName, N'') <> ISNULL(UDF_LastName, N'');
GO
-- Expected result: zero rows when the function matches the ad hoc query.
