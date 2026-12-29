:ON ERROR EXIT
USE QA_Sales_Demo;
GO
IF DB_NAME() <> N'QA_Sales_Demo' THROW 50001, 'Demo database required', 1;
IF (SELECT COUNT(*) FROM dbo.Inventory)<>2 THROW 51010,'DB-010 inventory count',1;
IF EXISTS(SELECT 1 FROM dbo.Products p LEFT JOIN dbo.Inventory i ON p.ProductID=i.ProductID WHERE i.ProductID IS NULL) THROW 51011,'DB-011 missing inventory',1;
IF EXISTS(SELECT 1 FROM dbo.Inventory WHERE StockQuantity<0) THROW 51012,'DB-012 negative stock',1;
DECLARE @result TABLE(OrderID int, Outstanding decimal(38,2));
INSERT @result EXEC dbo.GetOutstanding 2;
IF NOT EXISTS(SELECT 1 FROM @result WHERE OrderID=2 AND Outstanding=60) THROW 51013,'DB-013 outstanding procedure',1;
DELETE FROM @result;
INSERT @result EXEC dbo.GetOutstanding 999;
IF EXISTS(SELECT 1 FROM @result) THROW 51014,'DB-014 unknown order',1;
PRINT 'DB-010 through DB-014 PASS';
