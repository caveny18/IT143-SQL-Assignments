/*
Project: IT143 - Assignment 6.2
Student: Carlos Ruiz
Section: Fun with Triggers
By Trigger - Step 3
Database: EC_IT143_DA
*/
USE EC_IT143_DA;
GO
IF COL_LENGTH('dbo.t_w3_schools_customers', 'LastModifiedBy') IS NULL
    ALTER TABLE dbo.t_w3_schools_customers ADD LastModifiedBy SYSNAME NULL;
GO
/*
Research:
https://learn.microsoft.com/en-us/sql/t-sql/functions/suser-name-transact-sql
https://learn.microsoft.com/en-us/sql/t-sql/statements/create-trigger-transact-sql
*/
