:ON ERROR EXIT
USE QA_Sales_Demo;
GO
IF DB_NAME() <> N'QA_Sales_Demo' THROW 50001, 'Demo database required', 1;
SELECT 'DB-006' AS TestID, CASE WHEN EXISTS (SELECT o.OrderID FROM dbo.Orders o LEFT JOIN dbo.OrderItems i ON o.OrderID=i.OrderID GROUP BY o.OrderID,o.TotalAmount HAVING o.TotalAmount<>COALESCE(SUM(i.Quantity*i.UnitPrice),0)) THEN 'FAIL' ELSE 'PASS' END AS Result;
SELECT 'DB-007' AS TestID, CASE WHEN EXISTS (SELECT o.OrderID FROM dbo.Orders o LEFT JOIN dbo.Payments p ON o.OrderID=p.OrderID GROUP BY o.OrderID,o.TotalAmount HAVING COALESCE(SUM(p.Amount),0)>o.TotalAmount) THEN 'FAIL' ELSE 'PASS' END AS Result;
SELECT 'DB-008' AS TestID, CASE WHEN (SELECT SUM(Amount) FROM dbo.Payments WHERE OrderID=1)=250 THEN 'PASS' ELSE 'FAIL' END AS Result;
SELECT 'DB-009' AS TestID, CASE WHEN (SELECT TotalAmount FROM dbo.Orders WHERE OrderID=2)-(SELECT SUM(Amount) FROM dbo.Payments WHERE OrderID=2)=60 THEN 'PASS' ELSE 'FAIL' END AS Result;
SELECT o.OrderID,o.TotalAmount,COALESCE(SUM(p.Amount),0) AS PaidAmount,o.TotalAmount-COALESCE(SUM(p.Amount),0) AS Outstanding FROM dbo.Orders o LEFT JOIN dbo.Payments p ON o.OrderID=p.OrderID GROUP BY o.OrderID,o.TotalAmount ORDER BY o.OrderID;
