--GROUP BY 
--Q1. Display the number of products for each color.  
SELECT Color,count(*)
FROM SalesLT.Product
GROUP BY Color
--Q2. Display the average list price of products for each color.  
SELECT Color,AVG(listprice) AS avg_price
FROM SalesLT.ProducT
GROUP BY Color
--Q3. Display the minimum and maximum list price for each ProductCategoryI
SELECT ProductCategoryID,MAX(listprice) AS max_price,MIN(listprice)AS min_price
FROM SalesLT.Product
GROUP BY ProductCategoryID
--Q4. Display the number of products in each ProductCategoryID. 
SELECT ProductCategoryID,COUNT(*) AS 'NUM of prouduct'
FROM SalesLT.Product
GROUP BY ProductCategoryID
--Q5. Display the number of sales orders for each CustomerID. 
SELECT CustomerID,COUNT(*) AS 'NUM of sales order '
FROM SalesLT.SalesOrderHeader
GROUP BY CustomerID
--Q6. Display the total value of orders for each CustomerID.
SELECT CustomerID,SUM([TotalDue]) AS 'total value of order '
FROM SalesLT.SalesOrderHeader
GROUP BY CustomerID
---2. HAVING 
--Q7. Display the colors that have more than 10 products. 
SELECT Color,COUNT(*) AS 'COUNT COLOR'
FROM SalesLT.Product
GROUP BY Color
HAVING COUNT(*)>10
--Q8. Display the ProductCategoryID values that have more than 5 products.
SELECT ProductCategoryID,COUNT(*) AS 'ProductCategoryID values'
FROM SalesLT.Product
GROUP BY ProductCategoryID
HAVING COUNT(*)>5
--Q9. Display the colors whose average product list price is greater than 500.
SELECT Color,AVG(listprice) AS 'average prouduct'
FROM SalesLT.Product
GROUP BY Color
HAVING AVG(listprice)>500
--Q10. Display the customers who have placed more than one sales order. 
SELECT CustomerID,COUNT(*)
FROM SalesLT.SalesOrderHeader
GROUP BY CustomerID
HAVING COUNT(*)>1
--Q11. Display the customers whose total order value is greater than 10,000.
SELECT CustomerID,SUM(TotalDue)AS 'total order value'
FROM SalesLT.SalesOrderHeader
GROUP BY CustomerID
HAVING SUM(TotalDue)>10000
--Q12. Use WHERE to include only products with ListPrice greater than 100, then display only colors that have more 
SELECT Color,COUNT(*) AS NumberOfProducts
FROM SalesLT.Product
WHERE ListPrice>100
GROUP BY Color
HAVING COUNT(*)>5
--3. INNER JOIN 
--Q13. Display each customer's first name, last name, SalesOrderID, and OrderDate.
SELECT c.FirstName, c.LastName, soh.SalesOrderID, soh.OrderDate
FROM SalesLT.Customer AS c
INNER JOIN SalesLT.SalesOrderHeader AS soh
    ON c.CustomerID = soh.CustomerID;
--Q14. Display each product name with the ordered quantity and unit price from SalesOrderDetail.
SELECT p.Name AS ProductName, sod.OrderQty, sod.UnitPrice
FROM SalesLT.Product AS p
INNER JOIN SalesLT.SalesOrderDetail AS sod
    ON p.ProductID = sod.ProductID;
--Q15. Display each product name with its product category name. 
SELECT s.Name AS 'product name',p.Name AS 'category name'
FROM SalesLT.Product AS S
INNER JOIN SalesLT.ProductCategory AS P
    ON s.ProductCategoryID=p.ProductCategoryID
--Q16. Display each sales order with the city and country of its shipping address. 
SELECT S.SalesOrderID,d.City,d.CountryRegion
FROM SalesLT.SalesOrderHeader AS S 
INNER JOIN SalesLT.Address AS d
ON s.ShipToAddressID=d.AddressID
--Q17. Display SalesOrderID, product name, ordered quantity, and unit price by joining SalesOrderDetail with 
--Product.
SELECT sod.SalesOrderID, p.Name AS ProductName, sod.OrderQty, sod.UnitPrice
FROM SalesLT.SalesOrderDetail AS sod
INNER JOIN SalesLT.Product AS p
    ON sod.ProductID = p.ProductID;
--4. LEFT JOIN 
--Q18. Display all customers and their SalesOrderID values, including customers who have never placed an order.
SELECT c.CustomerID, c.FirstName, c.LastName, soh.SalesOrderID
FROM SalesLT.Customer AS c
LEFT JOIN SalesLT.SalesOrderHeader AS soh
    ON c.CustomerID = soh.CustomerID;
--Q19. Display all product categories and the products that belong to them, including categories with no products. 
SELECT pc.Name AS CategoryName, p.Name AS ProductName
FROM SalesLT.ProductCategory AS pc
LEFT JOIN SalesLT.Product AS p
    ON pc.ProductCategoryID = p.ProductCategoryID;
--Q20. Display all products and any matching SalesOrderDetail rows, including products that have never been
--ordered.
SELECT p.ProductID, p.Name AS ProductName, sod.SalesOrderID, sod.OrderQty
FROM SalesLT.Product AS p
LEFT JOIN SalesLT.SalesOrderDetail AS sod
    ON p.ProductID = sod.ProductID;

--Q21. Display all addresses and any matching CustomerAddress rows, including addresses that are not assigned to 
--a customer. 
SELECT a.AddressID, a.City, ca.CustomerID, ca.AddressType
FROM SalesLT.Address AS a
LEFT JOIN SalesLT.CustomerAddress AS ca
    ON a.AddressID = ca.AddressID;
--Q22. Using LEFT JOIN, display only customers who have never placed a sales order.
SELECT c.CustomerID, c.FirstName, c.LastName
FROM SalesLT.Customer AS c
LEFT JOIN SalesLT.SalesOrderHeader AS soh
    ON c.CustomerID = soh.CustomerID
WHERE soh.SalesOrderID IS NULL;
--5. RIGHT JOIN 
--Q23. Using RIGHT JOIN, display all customers and any matching SalesOrderID values.
SELECT c.CustomerID, c.FirstName, c.LastName, soh.SalesOrderID
FROM SalesLT.SalesOrderHeader AS soh
RIGHT JOIN SalesLT.Customer AS c
    ON soh.CustomerID = c.CustomerID;
--Q24. Using RIGHT JOIN, display all product categories and any matching products.   
SELECT pc.Name AS CategoryName, p.Name AS ProductName
FROM SalesLT.Product AS p
RIGHT JOIN SalesLT.ProductCategory AS pc
    ON p.ProductCategoryID = pc.ProductCategoryID;
--Q25. Using RIGHT JOIN, display all products and any matching SalesOrderDetail rows.
SELECT p.ProductID, p.Name AS ProductName, sod.SalesOrderID, sod.OrderQty
FROM SalesLT.SalesOrderDetail AS sod
RIGHT JOIN SalesLT.Product AS p
    ON sod.ProductID = p.ProductID;
--Q26. Using RIGHT JOIN, display all addresses and any matching CustomerAddress rows.
SELECT a.AddressID, a.City, ca.CustomerID, ca.AddressType
FROM SalesLT.CustomerAddress AS ca
RIGHT JOIN SalesLT.Address AS a
    ON ca.AddressID = a.AddressID;
--6. FULL OUTER JOIN 
--Q27. Use FULL OUTER JOIN to display customers and sales orders, keeping unmatched rows from both tables. 
SELECT c.CustomerID, c.FirstName, c.LastName, soh.SalesOrderID
FROM SalesLT.Customer AS c
FULL OUTER JOIN SalesLT.SalesOrderHeader AS soh
    ON c.CustomerID = soh.CustomerID;
--Q28. Use FULL OUTER JOIN to display product categories and products, keeping unmatched rows from both 
--tables.
SELECT pc.ProductCategoryID, pc.Name AS CategoryName,
       p.ProductID, p.Name AS ProductName
FROM SalesLT.ProductCategory AS pc
FULL OUTER JOIN SalesLT.Product AS p
    ON pc.ProductCategoryID = p.ProductCategoryID;
--Q29. Use FULL OUTER JOIN to display products and SalesOrderDetail rows, keeping unmatched rows from both 
--tables. 
SELECT p.ProductID, p.Name AS ProductName,
       sod.SalesOrderID, sod.OrderQty
FROM SalesLT.Product AS p
FULL OUTER JOIN SalesLT.SalesOrderDetail AS sod
    ON p.ProductID = sod.ProductID;
--Q30. Using a FULL OUTER JOIN between Customer and SalesOrderHeader, display only rows that do not have a 
--match on one side.
SELECT c.CustomerID, c.FirstName, c.LastName, soh.SalesOrderID
FROM SalesLT.Customer AS c
FULL OUTER JOIN SalesLT.SalesOrderHeader AS soh
    ON c.CustomerID = soh.CustomerID
WHERE c.CustomerID IS NULL
   OR soh.SalesOrderID IS NULL;
--Q31. Display products whose ListPrice is greater than the average ListPrice of all products.   
SELECT ProductID,Name,ListPrice
FROM SalesLT.Product
WHERE ListPrice>(SELECT AVG(ListPrice) FROM SalesLT.Product)
--Q32. Display the product or products that have the highest ListPrice.  
SELECT ProductID,Name,ListPrice
FROM SalesLT.Product
WHERE ListPrice IN(SELECT MAX(ListPrice)FROM SalesLT.Product)
--Q33. Using a subquery with IN, display customers who have placed at least one sales order. 
SELECT CustomerID,FirstName,LastName
FROM SalesLT.Customer
WHERE CustomerID IN (SELECT CustomerID FROM SalesLT.SalesOrderHeader)
--Q34. Using a subquery with NOT EXISTS, display customers who have never placed a sales order.
SELECT C.CustomerID,C.FirstName,C.LastName
FROM SalesLT.Customer AS C
WHERE  NOT EXISTS(SELECT 1 CustomerID 
FROM SalesLT.SalesOrderHeader AS soh
WHERE C.CustomerID=soh.CustomerID )
--Q35. Display products that belong to a product category whose name contains the word 'Bikes'. Use a subquery in 
--WHERE.
SELECT ProductID, Name, ProductCategoryID
FROM SalesLT.Product
WHERE ProductCategoryID IN (SELECT ProductCategoryID
FROM SalesLT.ProductCategory
WHERE Name LIKE '%Bikes%'
);
--Q36. Display sales orders whose TotalDue is greater than the average TotalDue of all sales orders.
SELECT SalesOrderID, CustomerID, TotalDue
FROM SalesLT.SalesOrderHeader
WHERE TotalDue > (SELECT AVG(TotalDue)
FROM SalesLT.SalesOrderHeader
);
--8. SUBQUERY IN FROM 
--Q37. Create a subquery in FROM that calculates total order value for each CustomerID, then display its result.  
SELECT CustomerTotals.CustomerID, CustomerTotals.TotalOrderValue
FROM (
    SELECT CustomerID, SUM(TotalDue) AS TotalOrderValue
    FROM SalesLT.SalesOrderHeader
    GROUP BY CustomerID
) AS CustomerTotals;
--Q38. Using a subquery in FROM, display customers whose total order value is greater than 10,000.   
SELECT total.CustomerID,total.totalorder
FROM (SELECT CustomerID,SUM(TotalDue) AS totalorder
FROM SalesLT.SalesOrderHeader
GROUP BY CustomerID) AS total
WHERE total.totalorder> 10000;
--Q39. Create a subquery in FROM that calculates the average ListPrice for each ProductCategoryID, then display 
--categories whose average price is greater than 500.
SELECT CategoryPrices.ProductCategoryID, CategoryPrices.AveragePrice
FROM (
    SELECT ProductCategoryID, AVG(ListPrice) AS AveragePrice
    FROM SalesLT.Product
    GROUP BY ProductCategoryID
) AS CategoryPrices
WHERE CategoryPrices.AveragePrice > 500;
--Q40. Create a subquery in FROM that counts products for each color, then display the result ordered from the 
--largest count to the smallest.
SELECT ProductCounts.Color, ProductCounts.NumberOfProducts
FROM (
    SELECT Color, COUNT(*) AS NumberOfProducts
    FROM SalesLT.Product
    GROUP BY Color
) AS ProductCounts
ORDER BY ProductCounts.NumberOfProducts DESC
--9. FINAL MIXED PRACTICE 
--Q41. Display each product category name and the number of products in that category.  
SELECT pc.Name AS CategoryName, COUNT(p.ProductID) AS NumberOfProducts
FROM SalesLT.ProductCategory AS pc
LEFT JOIN SalesLT.Product AS p
 ON pc.ProductCategoryID = p.ProductCategoryID
GROUP BY pc.ProductCategoryID, pc.Name;
--Q42. Display product category names that contain more than 10 products.
SELECT pc.Name AS CategoryName, COUNT(p.ProductID) AS NumberOfProducts
FROM SalesLT.ProductCategory AS pc
INNER JOIN SalesLT.Product AS p
    ON pc.ProductCategoryID = p.ProductCategoryID
GROUP BY pc.ProductCategoryID, pc.Name
HAVING COUNT(p.ProductID) > 10;
--Q43. Display each customer's name and the number of sales orders they have placed, including customers with 
--zero orders.
SELECT c.CustomerID, c.FirstName, c.LastName,
       COUNT(soh.SalesOrderID) AS NumberOfOrders
FROM SalesLT.Customer AS c
LEFT JOIN SalesLT.SalesOrderHeader AS soh
    ON c.CustomerID = soh.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName;
--Q44. Display customers who have placed more than one sales order, showing their name and order count. 
SELECT c.CustomerID, c.FirstName, c.LastName,COUNT(soh.SalesOrderID) AS NumberOfOrders
FROM SalesLT.Customer AS c
INNER JOIN SalesLT.SalesOrderHeader AS soh
    ON c.CustomerID = soh.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
HAVING COUNT(soh.SalesOrderID) > 1;
--Q45. Display each customer and their total sales amount, but only for customers whose total sales amount is 
--greater than 10,000.
SELECT c.CustomerID, c.FirstName, c.LastName,SUM(soh.TotalDue) AS TotalSales
FROM SalesLT.Customer AS c
INNER JOIN SalesLT.SalesOrderHeader AS soh
    ON c.CustomerID = soh.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
HAVING SUM(soh.TotalDue) > 10000;
