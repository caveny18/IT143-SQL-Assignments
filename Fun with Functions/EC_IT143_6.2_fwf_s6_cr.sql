/*
Project: IT143 - Assignment 6.2
Student: Carlos Ruiz
Section: Fun with Functions - First Name
Step 6
Database: EC_IT143_DA
*/
USE EC_IT143_DA;
GO
SELECT CustomerID, ContactName,
    CASE WHEN CHARINDEX(' ', LTRIM(RTRIM(ContactName))) = 0
         THEN LTRIM(RTRIM(ContactName))
         ELSE LEFT(LTRIM(RTRIM(ContactName)),
                   CHARINDEX(' ', LTRIM(RTRIM(ContactName))) - 1)
    END AS AdHocFirstName,
    dbo.ufn_GetFirstName(ContactName) AS UDF_FirstName
FROM dbo.t_w3_schools_customers
ORDER BY CustomerID;
GO
