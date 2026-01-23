CREATE   TRIGGER trg_AlterDropCreate
ON DATABASE
FOR CREATE_TABLE, ALTER_TABLE, DROP_TABLE
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @EventData XML = EVENTDATA();

	INSERT INTO dbo.DatabaseAuditLog (ActionName, TableName)
    VALUES (
        @EventData.value('(/EVENT_INSTANCE/EventType)[1]', 'NVARCHAR(200)'),
        @EventData.value('(/EVENT_INSTANCE/ObjectName)[1]', 'NVARCHAR(200)')
    );
END