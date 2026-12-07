/*
Project: IT143 - Assignment 6.2
Student: Carlos Ruiz
Section: Fun with Functions - First Name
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
             ELSE LEFT(LTRIM(RTRIM(ContactName)),
                       CHARINDEX(' ', LTRIM(RTRIM(ContactName))) - 1)
        END AS AdHocFirstName,
        dbo.ufn_GetFirstName(ContactName) AS UDF_FirstName
    FROM dbo.t_w3_schools_customers
)
SELECT *
FROM NameComparison
WHERE ISNULL(AdHocFirstName, N'') <> ISNULL(UDF_FirstName, N'');
GO
-- Expected result: zero rows when the function matches the ad hoc query.
