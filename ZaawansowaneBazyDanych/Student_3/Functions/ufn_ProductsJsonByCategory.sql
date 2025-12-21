CREATE FUNCTION Student_3.ufn_ProductsJsonByCategory
(
	@CategoryName NVARCHAR(50)
)
RETURNS NVARCHAR(MAX)
AS
BEGIN
	DECLARE @json NVARCHAR(MAX)
	SET @json = (
		SELECT 
			p.ProductID,
			p.Name as ProductName,
			pc.Name as CategoryName
		FROM SalesLT.Product as p
		LEFT JOIN SalesLT.ProductCategory AS pc
		ON p.ProductCategoryID = pc.ProductCategoryID
		WHERE pc.Name = @CategoryName
		FOR JSON PATH
	);
	RETURN @json;
END;