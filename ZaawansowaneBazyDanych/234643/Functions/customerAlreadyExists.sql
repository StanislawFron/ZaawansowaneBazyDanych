CREATE   FUNCTION [234643].customerAlreadyExists
(
    @FirstName NVARCHAR(50),
    @LastName  s3_surname.LastName
)
RETURNS BIT
AS
BEGIN
    DECLARE @Exists BIT = 0;

    IF EXISTS (SELECT 1 FROM [234643].Customer WHERE FirstName = @FirstName AND LastName = @LastName)
    BEGIN
        SET @Exists = 1;
    END

    RETURN @Exists;
END;