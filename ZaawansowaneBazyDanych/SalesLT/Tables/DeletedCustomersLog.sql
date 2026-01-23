CREATE TABLE [SalesLT].[DeletedCustomersLog] (
    [CustomerID] INT           NULL,
    [DeletedAt]  DATETIME2 (7) DEFAULT (sysdatetime()) NULL
);

