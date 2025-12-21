CREATE FUNCTION Student_3.AreOrderPricesHigherThanValue
(
	@ListPrice MONEY
)
RETURNS TABLE
AS
RETURN
(
	SELECT 
	SalesOrderID, 
	TotalDue,
	CASE WHEN TotalDue > @ListPrice THEN 1 ELSE 0 END AS IsPriceHigher
	FROM SalesLT.SalesOrderHeader
);