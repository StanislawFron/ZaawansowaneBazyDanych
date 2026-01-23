CREATE TABLE [SalesLT].[ProductSuppliers] (
    [SupplierID]     INT             IDENTITY (1, 1) NOT NULL,
    [ProductID]      INT             NULL,
    [SupplierName]   NVARCHAR (100)  NULL,
    [ProductionCost] DECIMAL (12, 2) NULL,
    PRIMARY KEY CLUSTERED ([SupplierID] ASC),
    FOREIGN KEY ([ProductID]) REFERENCES [SalesLT].[Product] ([ProductID])
);

