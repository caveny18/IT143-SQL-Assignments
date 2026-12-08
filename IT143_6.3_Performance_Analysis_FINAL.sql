/*
IT143 - Week 6.3: Performance Analysis
Database: AdventureWorks2022
Your Turn: two queries and their recommended nonclustered indexes.
*/

USE AdventureWorks2022;
GO

/* QUERY 1: Sales.SalesOrderDetail
   Filter: CarrierTrackingNumber
   Initial plan showed a Clustered Index Scan and a missing-index recommendation.
*/
SELECT *
FROM Sales.SalesOrderDetail
WHERE CarrierTrackingNumber = '000A-434D-BC';
GO

IF NOT EXISTS
(
    SELECT 1 FROM sys.indexes
    WHERE object_id = OBJECT_ID(N'Sales.SalesOrderDetail')
      AND name = N'IX_SalesOrderDetail_CarrierTrackingNumber'
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_SalesOrderDetail_CarrierTrackingNumber
    ON Sales.SalesOrderDetail (CarrierTrackingNumber);
END;
GO

/* Run again to compare the Actual Execution Plan. */
SELECT *
FROM Sales.SalesOrderDetail
WHERE CarrierTrackingNumber = '000A-434D-BC';
GO


/* QUERY 2: Sales.SalesOrderHeader
   Filter: PurchaseOrderNumber
   Initial plan showed a Clustered Index Scan and a missing-index recommendation.
   SQL Server estimated a 99.3143% improvement.
*/
SELECT *
FROM Sales.SalesOrderHeader
WHERE PurchaseOrderNumber = 'P0522145787';
GO

IF NOT EXISTS
(
    SELECT 1 FROM sys.indexes
    WHERE object_id = OBJECT_ID(N'Sales.SalesOrderHeader')
      AND name = N'IX_SalesOrderHeader_PurchaseOrderNumber'
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_SalesOrderHeader_PurchaseOrderNumber
    ON Sales.SalesOrderHeader (PurchaseOrderNumber);
END;
GO

/* Run again to compare the Actual Execution Plan. */
SELECT *
FROM Sales.SalesOrderHeader
WHERE PurchaseOrderNumber = 'P0522145787';
GO


/* Verify both indexes. */
SELECT
    OBJECT_SCHEMA_NAME(i.object_id) AS SchemaName,
    OBJECT_NAME(i.object_id) AS TableName,
    i.name AS IndexName,
    i.type_desc AS IndexType
FROM sys.indexes AS i
WHERE
    (i.object_id = OBJECT_ID(N'Sales.SalesOrderDetail')
     AND i.name = N'IX_SalesOrderDetail_CarrierTrackingNumber')
 OR (i.object_id = OBJECT_ID(N'Sales.SalesOrderHeader')
     AND i.name = N'IX_SalesOrderHeader_PurchaseOrderNumber');
GO
