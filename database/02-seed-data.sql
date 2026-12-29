:ON ERROR EXIT
USE QA_Sales_Demo;
GO
IF DB_NAME() <> N'QA_Sales_Demo' OR OBJECT_ID(N'dbo.Customers') IS NULL
BEGIN
    RAISERROR('Demo schema required.', 16, 1);
    RETURN;
END;
SET XACT_ABORT ON;
BEGIN TRANSACTION;
INSERT dbo.Customers VALUES (1,N'Demo Customer A',N'a@example.invalid'),(2,N'Demo Customer B',N'b@example.invalid');
INSERT dbo.Products VALUES (1,N'Demo Product A',100.00),(2,N'Demo Product B',50.00);
INSERT dbo.Orders VALUES (1,1,250.00),(2,2,100.00);
INSERT dbo.OrderItems VALUES (1,1,2,100.00),(1,2,1,50.00),(2,1,1,100.00);
INSERT dbo.Payments VALUES (1,1,150.00),(2,1,100.00),(3,2,40.00);
COMMIT;
