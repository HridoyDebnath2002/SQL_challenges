:ON ERROR EXIT
USE QA_Sales_Demo;
GO
IF DB_NAME() <> N'QA_Sales_Demo' THROW 50001, 'Demo database required', 1;
CREATE TABLE dbo.Inventory(ProductID int PRIMARY KEY REFERENCES dbo.Products(ProductID), StockQuantity int NOT NULL CHECK(StockQuantity>=0));
INSERT dbo.Inventory VALUES (1,20),(2,10);
GO
CREATE PROCEDURE dbo.GetOutstanding @OrderID int
AS
BEGIN
 SET NOCOUNT ON;
 SELECT o.OrderID,o.TotalAmount-COALESCE(SUM(p.Amount),0) AS Outstanding
 FROM dbo.Orders o LEFT JOIN dbo.Payments p ON p.OrderID=o.OrderID
 WHERE o.OrderID=@OrderID GROUP BY o.OrderID,o.TotalAmount;
END;
GO
