CREATE TABLE [dbo].[DatabaseAuditLog] (
    [AuditLogID] INT            IDENTITY (1, 1) NOT NULL,
    [ActionName] NVARCHAR (100) NULL,
    [TableName]  NVARCHAR (100) NULL,
    [ChangedBy]  [sysname]      DEFAULT (suser_sname()) NOT NULL,
    [ChangedAt]  DATETIME2 (7)  DEFAULT (sysdatetime()) NULL,
    PRIMARY KEY CLUSTERED ([AuditLogID] ASC)
);

