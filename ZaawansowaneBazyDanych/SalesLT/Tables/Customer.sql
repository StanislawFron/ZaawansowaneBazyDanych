CREATE TABLE [SalesLT].[Customer] (
    [CustomerID]   INT                     IDENTITY (1, 1) NOT NULL,
    [NameStyle]    [dbo].[NameStyle]       NOT NULL,
    [Title]        NVARCHAR (8)            NULL,
    [FirstName]    [dbo].[Name]            NOT NULL,
    [MiddleName]   [dbo].[Name]            NULL,
    [LastName]     [s3_surname].[LastName] NOT NULL,
    [Suffix]       NVARCHAR (10)           NULL,
    [CompanyName]  NVARCHAR (128)          NULL,
    [SalesPerson]  NVARCHAR (256)          NULL,
    [EmailAddress] NVARCHAR (50)           NULL,
    [Phone]        [dbo].[Phone]           NULL,
    [PasswordHash] VARCHAR (128)           NOT NULL,
    [PasswordSalt] VARCHAR (10)            NOT NULL,
    [rowguid]      UNIQUEIDENTIFIER        NOT NULL,
    [ModifiedDate] DATETIME                NOT NULL,
    [SysStartTime] DATETIME2 (7)           NOT NULL,
    [SysEndTime]   DATETIME2 (7)           NOT NULL,
    CONSTRAINT [PK_Customer_CustomerID] PRIMARY KEY CLUSTERED ([CustomerID] ASC),
    CONSTRAINT [AK_Customer_rowguid] UNIQUE NONCLUSTERED ([rowguid] ASC)
);


GO
CREATE TRIGGER SalesLT.trgCustomer_InsteadOfDelete
ON SalesLT.Customer
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO SalesLT.DeletedCustomersLog (CustomerID)
    SELECT d.CustomerID
    FROM deleted d
    WHERE EXISTS (
        SELECT 1 
        FROM SalesLT.SalesOrderHeader h 
        WHERE h.CustomerID = d.CustomerID
    )

    DELETE c
    FROM SalesLT.Customer c
    INNER JOIN deleted d on c.CustomerID = d.CustomerID
    WHERE NOT EXISTS (
        SELECT 1
        FROM SalesLT.SalesOrderHeader h
        WHERE h.CustomerID = d.CustomerID
    );
END;