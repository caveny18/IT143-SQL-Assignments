/*
Project: IT143 - Assignment 6.2
Student: Carlos Ruiz
Section: Fun with Triggers
By Trigger - Step 5
Database: EC_IT143_DA
*/
USE EC_IT143_DA;
GO
-- Test with a no-op update to customer 1.
UPDATE dbo.t_w3_schools_customers
SET ContactName = ContactName
WHERE CustomerID = 1;
GO
SELECT CustomerID, ContactName, LastModifiedDate, LastModifiedBy
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 1;
GO
