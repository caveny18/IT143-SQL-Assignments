/*
Project: IT143 - Assignment 6.2
Student: Carlos Ruiz
Section: Fun with Functions - Last Name
Step 3
Database: EC_IT143_DA
*/
USE EC_IT143_DA;
GO
SELECT CustomerID, ContactName,
    CASE WHEN CHARINDEX(' ', LTRIM(RTRIM(ContactName))) = 0
         THEN LTRIM(RTRIM(ContactName))
         ELSE RIGHT(LTRIM(RTRIM(ContactName)),
                    CHARINDEX(' ', REVERSE(LTRIM(RTRIM(ContactName)))) - 1)
    END AS LastName
FROM dbo.t_w3_schools_customers
ORDER BY CustomerID;
GO
