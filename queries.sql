-- PROJECT: Data Analysis with SQL
-- Author: Stela Dimitrova
-- =========================================

-- 1. Select all data from the main table
-- Description: Retrieve all records from the dataset
SELECT *
FROM Orders;

-- 2. Filter data based on a condition
-- Description: Extract specific rows using WHERE clause
SELECT OrderID 
FROM Orders
WHERE Status = "Pending";

-- 3. Join two tables
-- Description: Combine data from multiple tables using JOIN
SELECT c.Name, s.total
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID=o.CustomerID

-- 4. Group data and calculate aggregates
-- Description: Summarize data using GROUP BY and aggregate functions
SELECT 
    Country,
    COUNT(*) AS count_records,
    SUM(total) AS total_sum,
    AVG(total) AS average_total
FROM Orders
GROUP BY Country;

-- 5. Filter grouped data
-- Description: Apply conditions on aggregated data using HAVING
SELECT Country, COUNT(*)
FROM Orders
GROUP BY Country
HAVING COUNT(*) > 5;

-- 6. Sort results
-- Description: Order the results by a specific column
SELECT Country
FROM Orders
ORDER BY Country ASC

-- 7. Limit results
-- Description: Return only a limited number of rows
SELECT Total
FROM Orders
ORDER BY Total DESC
Limit 5

-- 8. Pattern matching
-- Description: Search for specific patterns using LIKE
SELECT Email
FROM Customers
WHERE Email Like '%gmail.com'

-- 9. Handle NULL values
-- Description: Check for missing values
SELECT *
FROM Orders
WHERE total IS NOT NULL;

-- 10. Range filtering
-- Description: Filter values within a range
SELECT Total
FROM Orders
WHERE Total BETWEEN 1 AND 100