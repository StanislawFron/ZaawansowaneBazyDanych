CREATE TABLE [234643].[Customer] (
    [CustomerID]   INT                                         IDENTITY (1, 1) NOT NULL,
    [NameStyle]    [dbo].[NameStyle]                           NOT NULL,
    [Title]        NVARCHAR (8)                                NULL,
    [FirstName]    [dbo].[Name]                                NOT NULL,
    [MiddleName]   [dbo].[Name]                                NULL,
    [LastName]     [s3_surname].[LastName]                     NOT NULL,
    [Suffix]       NVARCHAR (10)                               NULL,
    [CompanyName]  NVARCHAR (128)                              NULL,
    [SalesPerson]  NVARCHAR (256)                              NULL,
    [EmailAddress] NVARCHAR (50)                               NULL,
    [Phone]        [dbo].[Phone]                               NULL,
    [PasswordHash] VARCHAR (128)                               NOT NULL,
    [PasswordSalt] VARCHAR (10)                                NOT NULL,
    [rowguid]      UNIQUEIDENTIFIER                            NOT NULL,
    [ModifiedDate] DATETIME                                    NOT NULL,
    [SysStartTime] DATETIME2 (7) GENERATED ALWAYS AS ROW START DEFAULT (sysdatetime()) NOT NULL,
    [SysEndTime]   DATETIME2 (7) GENERATED ALWAYS AS ROW END   DEFAULT (CONVERT([datetime2],'9999-12-31 23:59:59.9999999')) NOT NULL,
    CONSTRAINT [PK_Customer_CustomerID] PRIMARY KEY CLUSTERED ([CustomerID] ASC),
    CONSTRAINT [AK_Customer_rowguid] UNIQUE NONCLUSTERED ([rowguid] ASC),
    PERIOD FOR SYSTEM_TIME ([SysStartTime], [SysEndTime])
)
WITH (SYSTEM_VERSIONING = ON (HISTORY_TABLE=[234643].[CustomerHistory], DATA_CONSISTENCY_CHECK=ON));




GO
CREATE NONCLUSTERED INDEX [IX_Customer_EmailAddress]
    ON [234643].[Customer]([EmailAddress] ASC);

