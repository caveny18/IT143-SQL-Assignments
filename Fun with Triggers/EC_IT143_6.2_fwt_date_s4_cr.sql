/*
Project: IT143 - Assignment 6.2
Student: Carlos Ruiz
Section: Fun with Triggers
Date Trigger - Step 4
Database: EC_IT143_DA
*/
USE EC_IT143_DA;
GO
CREATE OR ALTER TRIGGER dbo.trg_Customers_LastModifiedDate
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF UPDATE(CustomerName) OR UPDATE(ContactName) OR UPDATE(Address)
       OR UPDATE(City) OR UPDATE(Country)
    BEGIN
        UPDATE C
        SET LastModifiedDate = SYSDATETIME()
        FROM dbo.t_w3_schools_customers AS C
        INNER JOIN inserted AS I ON C.CustomerID = I.CustomerID;
    END;
END;
GO
