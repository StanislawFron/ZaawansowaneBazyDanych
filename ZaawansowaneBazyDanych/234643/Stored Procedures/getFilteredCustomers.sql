CREATE   PROCEDURE [234643].getFilteredCustomers
    @CustomerId   INT = NULL,
    @FirstName    NVARCHAR(50) = NULL,
    @LastName     s3_surname.LastName = NULL,
    @EmailAddress NVARCHAR(50) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT *
    FROM [234643].Customer
    WHERE 
        (@CustomerId IS NULL OR CustomerID = @CustomerId)
        AND (@FirstName IS NULL OR FirstName = @FirstName)
        AND (@LastName IS NULL OR LastName = @LastName)
        AND (@EmailAddress IS NULL OR EmailAddress = @EmailAddress);
END;