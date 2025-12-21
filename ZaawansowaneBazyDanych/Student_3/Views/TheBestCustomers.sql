CREATE VIEW Student_3.TheBestCustomers AS
SELECT TOP 10
	c.CustomerID,
	c.FirstName,
	c.LastName,
	SUM(soh.TotalDue) AS OrdersValueSum,
	AVG(soh.TotalDue) AS AvgOrderValue
FROM [234643].Customer AS c
INNER JOIN SalesLT.SalesOrderHeader 
AS soh
ON c.CustomerID = soh.CustomerID
GROUP BY 
	c.customerID,
	c.FirstName,
	c.LastName
ORDER BY
	OrdersValueSum DESC,
	AvgOrderValue DESC;