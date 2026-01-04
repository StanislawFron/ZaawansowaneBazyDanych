
CREATE   PROCEDURE [234643].insertCustomer
    @FirstName        NVARCHAR(50),
    @LastName         s3_surname.LastName,
    @PasswordHash     VARCHAR(128),
    @PasswordSalt     VARCHAR(10)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF [234643].customerAlreadyExists(@FirstName, @LastName) = 1
        BEGIN
            THROW 50001, 'Customer already exists.', 1;
        END

        INSERT INTO [234643].Customer (
            NameStyle, 
            FirstName, 
            LastName, 
            PasswordHash, 
            PasswordSalt, 
            rowguid, 
            ModifiedDate
        )
        VALUES (
            0,                  
            @FirstName, 
            @LastName,
            @PasswordHash, 
            @PasswordSalt, 
            NEWID(),            
            GETDATE()           
        );
    END TRY
    BEGIN CATCH
        SELECT ERROR_MESSAGE() AS ErrorMessage;
    END CATCH;
END;