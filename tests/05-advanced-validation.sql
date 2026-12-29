:ON ERROR EXIT
USE QA_Sales_Demo;
GO
IF DB_NAME() <> N'QA_Sales_Demo' THROW 50001, 'Demo database required', 1;
IF (SELECT SUM(TotalAmount) FROM dbo.Orders)<>350 THROW 51021,'DB-021 sales total',1;
IF (SELECT SUM(Amount) FROM dbo.Payments)<>290 THROW 51022,'DB-022 collection total',1;
IF (SELECT SUM(TotalAmount) FROM dbo.Orders)-(SELECT SUM(Amount) FROM dbo.Payments)<>60 THROW 51023,'DB-023 outstanding total',1;
IF EXISTS(SELECT 1 FROM dbo.Orders o WHERE NOT EXISTS(SELECT 1 FROM dbo.OrderItems i WHERE i.OrderID=o.OrderID)) THROW 51024,'DB-024 empty order',1;
WITH CustomerSales AS (SELECT CustomerID,SUM(TotalAmount) AS Sales FROM dbo.Orders GROUP BY CustomerID)
SELECT CustomerID,Sales,DENSE_RANK() OVER(ORDER BY Sales DESC) AS SalesRank FROM CustomerSales;
PRINT 'DB-021 through DB-024 PASS';
