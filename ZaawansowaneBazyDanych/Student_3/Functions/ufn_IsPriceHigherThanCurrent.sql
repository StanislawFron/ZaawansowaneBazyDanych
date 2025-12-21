CREATE FUNCTION Student_3.ufn_IsPriceHigherThanCurrent
(
	@json NVARCHAR(MAX)
)
RETURNS BIT
AS
BEGIN
	DECLARE @ProductId INT;
	DECLARE @DocumentListPrice MONEY;
	DECLARE @ActualListPrice MONEY;

	SET @ProductId = JSON_VALUE(@json, '$.ProductID');
	SET @DocumentListPrice = JSON_VALUE(@json, '$.ListPrice');
	SET @ActualListPrice = (
		SELECT ListPrice
		FROM SalesLT.Product
		WHERE ProductID = @ProductId
	);

	IF(@DocumentListPrice > @ActualListPrice)
		RETURN 1;

	IF(@DocumentListPrice < @ActualListPrice)
		RETURN 0;

	RETURN 0
END;