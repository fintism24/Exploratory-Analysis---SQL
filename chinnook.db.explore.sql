-- How much does each customer spend?

SELECT cu.CustomerId, cu.FirstName, cu.LastName, ROUND(SUM(i.Total), 2) AS Total_Spent
FROM Customer cu
INNER JOIN Invoice i ON cu.CustomerId = i.CustomerId
GROUP BY cu.CustomerId, cu.FirstName, cu.LastName;

-- What are the top 10 highest spending customers

SELECT cu.CustomerId, cu.FirstName, cu.LastName, ROUND(SUM(i.Total), 2) AS Total_Spent
FROM Customer cu
INNER JOIN Invoice i ON cu.CustomerId = i.CustomerId
GROUP BY cu.CustomerId, cu.FirstName, cu.LastName
ORDER BY Total_Spent DESC
LIMIT 10;

-- How many customers do we have per country

SELECT cu.CustomerId, SUM(i.InvoiceId) AS Invoice_Sum, cu.Country
FROM Customer cu
INNER JOIN Invoice i ON cu.CustomerId = i.CustomerId
GROUP BY cu.CustomerId, i.InvoiceId
ORDER BY Invoice_Sum DESC;

-- How many invoices were generated

SELECT COUNT(i.InvoiceId) AS Total_Invoices
FROM Invoice i;

-- How many invoice were generated in each year

SELECT *
FROM Invoice
WHERE InvoiceDate LIKE '%2009-%';

SELECT *
FROM Invoice
WHERE InvoiceDate LIKE '%2010-%';

SELECT *
FROM Invoice
WHERE InvoiceDate LIKE '%2011-%';

SELECT *
FROM Invoice
WHERE InvoiceDate LIKE '%2012-%';

SELECT *
FROM Invoice
WHERE InvoiceDate LIKE '%2013-%';

-- How many employees are employed?
SELECT COUNT(EmployeeId) AS Total_Employees
FROM Employee;

-- How many invoices did Jane Peacock generate?

SELECT COUNT(*) AS Jane_Invoice_Count
FROM Invoice
WHERE CustomerId = 2;

-- How many invoice did Margaret Park generate?

SELECT COUNT(*) AS Margaret_Invoice_Count
FROM Invoice
WHERE CustomerId = 3;

-- How many invoice did Steven Johnson generate?

SELECT COUNT(*) AS Steven_Invoice_Count
FROM Invoice
WHERE CustomerId = 4;

-- Which cities generated the most revenue per year?

SELECT BillingCity, ROUND(SUM(Total), 2) AS Total_Revenue
FROM Invoice
WHERE InvoiceDate LIKE '%2009-%'
GROUP BY BillingCity
ORDER BY Total_Revenue DESC;

SELECT BillingCity, ROUND(SUM(Total), 2) AS Total_Revenue
FROM Invoice
WHERE InvoiceDate LIKE '%2010-%'
GROUP BY BillingCity
ORDER BY Total_Revenue DESC;

SELECT BillingCity, ROUND(SUM(Total), 2) AS Total_Revenue
FROM Invoice
WHERE InvoiceDate LIKE '%2011-%'
GROUP BY BillingCity
ORDER BY Total_Revenue DESC;

SELECT BillingCity, ROUND(SUM(Total), 2) AS Total_Revenue
FROM Invoice
WHERE InvoiceDate LIKE '%2012-%'
GROUP BY BillingCity
ORDER BY Total_Revenue DESC;

SELECT BillingCity, ROUND(SUM(Total), 2) AS Total_Revenue
FROM Invoice
WHERE InvoiceDate LIKE '%2013-%'
GROUP BY BillingCity
ORDER BY Total_Revenue DESC;

-- Checking for NULL values accross the tables

SELECT COUNT(*) AS Null_Value_Count
FROM Album
WHERE COALESCE(AlbumId, Title, ArtistId) IS NULL;

SELECT COUNT(*) AS Null_Value_Count
FROM Artist
WHERE COALESCE(ArtistId, 'Name') IS NULL;

SELECT COUNT(*) AS Null_Value_Count
FROM Customer
WHERE COALESCE(CustomerId, FirstName, LastName, Company, Address, City, State, Country, PostalCode, Phone, Email, SupportRepId) IS NULL;

SELECT COUNT(*) AS Null_Value_Count
FROM Employee
WHERE COALESCE(EmployeeId, LastName, FirstName, Title, ReportsTo, BirthDate, HireDate, Address, City, State, Country, PostalCode, Phone, Fax, Email) IS NULL;

SELECT COUNT(*) AS Null_Value_Count
FROM Genre
WHERE COALESCE(GenreId, 'Name') IS NULL;

SELECT COUNT(*) AS Null_Value_Count
FROM Invoice
WHERE COALESCE(InvoiceId, CustomerId, InvoiceDate, BillingAddress, BillingCity, BillingState, BillingCountry, BillingPostalCode, Total) IS NULL;

SELECT COUNT(*) AS Null_Value_Count
FROM InvoiceLine
WHERE COALESCE(InvoiceLineId, InvoiceId, TrackId, UnitPrice, Quantity) IS NULL;

SELECT COUNT(*) AS Null_Value_Count
FROM MediaType
WHERE COALESCE(MediaTypeId, 'Name') IS NULL;

SELECT COUNT(*) AS Null_Value_Count
FROM PlayList
WHERE COALESCE(PlayListId, 'Name') IS NULL;

SELECT COUNT(*) AS Null_Value_Count
FROM PlayListTrack
WHERE COALESCE(PlayListId, TrackId) IS NULL;

SELECT COUNT(*) AS Null_Value_Count
FROM Track
WHERE COALESCE(TrackId, 'Name', AlbumId, MediaTypeId, GenreId, Composer, Milliseconds, Bytes, UnitPrice) IS NULL;