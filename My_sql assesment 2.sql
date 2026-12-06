USE ecomm;
SHOW TABLES;
SELECT * FROM customer_churn;
SELECT COUNT(*) AS TotalCustomers
FROM customer_churn;
DESC customer_churn;
SHOW COLUMNS FROM customer_churn;
SELECT GROUP_CONCAT(COLUMN_NAME SEPARATOR ', ')
AS ColumnNames
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'ecomm'
AND TABLE_NAME = 'customer_churn';
SELECT
SUM(Tenure IS NULL) AS MissingTenure,
SUM(WarehouseToHome IS NULL) AS MissingWarehouseToHome,
SUM(CityTier IS NULL) AS MissingCityTier
FROM customer_churn;
SELECT ROUND(AVG(WarehouseToHome))
INTO @avg_warehouse
FROM customer_churn;
UPDATE customer_churn
SET WarehouseToHome = @avg_warehouse
WHERE WarehouseToHome IS NULL;
SELECT COUNT(*) AS MissingValues
FROM customer_churn
WHERE WarehouseToHome IS NULL;
SET SQL_SAFE_UPDATES = 0;
UPDATE customer_churn
SET WarehouseToHome = @avg_warehouse
WHERE WarehouseToHome IS NULL;
SELECT COUNT(*) AS MissingValues
FROM customer_churn
WHERE WarehouseToHome IS NULL;
SET SQL_SAFE_UPDATES = 1;
SHOW COLUMNS FROM customer_churn LIKE '%App%';
SELECT ROUND(AVG(HoursSpentOnApp))
INTO @avg_hours
FROM customer_churn;
SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET HoursSpentOnApp = @avg_hours
WHERE HoursSpentOnApp IS NULL;

SET SQL_SAFE_UPDATES = 1;

SELECT COUNT(*) AS MissingValues
FROM customer_churn
WHERE HoursSpentOnApp IS NULL;

SELECT ROUND(AVG(OrderAmountHikeFromlastYear))
INTO @avg_orderhike
FROM customer_churn;
SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET OrderAmountHikeFromlastYear = @avg_orderhike
WHERE OrderAmountHikeFromlastYear IS NULL;

SET SQL_SAFE_UPDATES = 1;
SELECT COUNT(*) AS MissingValues
FROM customer_churn
WHERE OrderAmountHikeFromlastYear IS NULL;
SELECT ROUND(AVG(DaySinceLastOrder))
INTO @avg_days
FROM customer_churn;
SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET DaySinceLastOrder = @avg_days
WHERE DaySinceLastOrder IS NULL;

SET SQL_SAFE_UPDATES = 1;
SELECT COUNT(*) AS MissingValues
FROM customer_churn
WHERE DaySinceLastOrder IS NULL;
SELECT Tenure INTO @mode_tenure
FROM customer_churn
WHERE Tenure IS NOT NULL
GROUP BY Tenure
ORDER BY COUNT(*) DESC, Tenure ASC
LIMIT 1;
SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET Tenure = @mode_tenure
WHERE Tenure IS NULL;

SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET Tenure = @mode_tenure
WHERE Tenure IS NULL;

SET SQL_SAFE_UPDATES = 1;
SELECT COUNT(*) AS MissingValues
FROM customer_churn
WHERE Tenure IS NULL;
SELECT COUNT(*) AS MissingValues
FROM customer_churn
WHERE Tenure IS NULL;
SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET CouponUsed = @mode_coupon
WHERE CouponUsed IS NULL;

SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET CouponUsed = @mode_coupon
WHERE CouponUsed IS NULL;

SET SQL_SAFE_UPDATES = 1;
SELECT COUNT(*) AS MissingValues
FROM customer_churn
WHERE CouponUsed IS NULL;
SELECT OrderCount INTO @mode_order
FROM customer_churn
WHERE OrderCount IS NOT NULL
GROUP BY OrderCount
ORDER BY COUNT(*) DESC, OrderCount ASC
LIMIT 1;
SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET OrderCount = @mode_order
WHERE OrderCount IS NULL;

SET SQL_SAFE_UPDATES = 1;
SELECT COUNT(*) AS MissingValues
FROM customer_churn
WHERE OrderCount IS NULL;
SELECT * FROM customer_churn
WHERE WarehouseToHome > 100;
SET SQL_SAFE_UPDATES = 0;

DELETE FROM customer_churn
WHERE WarehouseToHome > 100;

SET SQL_SAFE_UPDATES = 1;
SELECT COUNT(*) AS Outliers
FROM customer_churn
WHERE WarehouseToHome > 100;
SELECT DISTINCT PreferredLoginDevice
FROM customer_churn;
SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET PreferredLoginDevice = 'Mobile Phone'
WHERE PreferredLoginDevice = 'Phone';

SET SQL_SAFE_UPDATES = 1;
SELECT DISTINCT PreferredLoginDevice
FROM customer_churn;
SHOW COLUMNS FROM customer_churn LIKE '%OrderCat%';
SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET PreferredOrderCat = 'Mobile Phone'
WHERE PreferredOrderCat = 'Mobile';

SET SQL_SAFE_UPDATES = 1;
SELECT DISTINCT PreferredOrderCat
FROM customer_churn;
SELECT DISTINCT PreferredPaymentMode
FROM customer_churn;
SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET PreferredPaymentMode = 'Cash on Delivery'
WHERE PreferredPaymentMode = 'COD';

UPDATE customer_churn
SET PreferredPaymentMode = 'Credit Card'
WHERE PreferredPaymentMode = 'CC';

SET SQL_SAFE_UPDATES = 1;
SELECT DISTINCT PreferredPaymentMode
FROM customer_churn;
SHOW COLUMNS FROM customer_churn;
SELECT PreferredOrderCat, HoursSpentOnApp
FROM customer_churn
LIMIT 5;
SHOW COLUMNS FROM customer_churn
LIKE 'ComplaintReceived';
SELECT ComplaintReceived, COUNT(*) AS TotalCustomers
FROM customer_churn
GROUP BY ComplaintReceived;
SHOW COLUMNS FROM customer_churn
LIKE 'ChurnStatus';
SELECT ChurnStatus, COUNT(*) AS TotalCustomers
FROM customer_churn
GROUP BY ChurnStatus;
SHOW COLUMNS FROM customer_churn
WHERE Field IN ('Churn', 'Complain');
-- Q1: Count of Churned and Active Customers

SELECT ChurnStatus, COUNT(*) AS TotalCustomers
FROM customer_churn
GROUP BY ChurnStatus;
-- Q2: Average Tenure and Total Cashback

-- Q3: Percentage of Churned Customers Who Complained

SELECT
ROUND(
    SUM(CASE WHEN ComplaintReceived = 'Yes'
    THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
) AS ComplaintPercentage
FROM customer_churn
WHERE ChurnStatus = 'Churned';
-- Q4: City Tier with Highest Churned Customers

SELECT CityTier, COUNT(*) AS TotalCustomers
FROM customer_churn
WHERE ChurnStatus = 'Churned'
AND PreferredOrderCat = 'Laptop & Accessory'
GROUP BY CityTier
ORDER BY TotalCustomers DESC
LIMIT 1;
-- Q5: Most Preferred Payment Mode

SELECT PreferredPaymentMode,
COUNT(*) AS TotalCustomers
FROM customer_churn
WHERE ChurnStatus = 'Active'
GROUP BY PreferredPaymentMode
ORDER BY TotalCustomers DESC
LIMIT 1;
-- Q6: Total Order Amount Hike

SELECT SUM(OrderAmountHikeFromlastYear) AS TotalOrderAmountHike
FROM customer_churn
WHERE MaritalStatus = 'Single'
AND PreferredOrderCat = 'Mobile Phone';
-- Q7: Average Number of Registered Devices

SELECT ROUND(AVG(NumberOfDeviceRegistered), 2)
AS AverageDevices
FROM customer_churn
WHERE PreferredPaymentMode = 'UPI';
-- Q8: City Tier with Highest Number of Customers

SELECT CityTier, COUNT(*) AS TotalCustomers
FROM customer_churn
GROUP BY CityTier
ORDER BY TotalCustomers DESC
LIMIT 1;
-- Q9: Gender with Highest Coupon Usage

SELECT Gender, SUM(CouponUsed) AS TotalCoupons
FROM customer_churn
GROUP BY Gender
ORDER BY TotalCoupons DESC
LIMIT 1;
-- Q10: Customer Count and Maximum App Hours

SELECT PreferredOrderCat,
COUNT(*) AS TotalCustomers,
MAX(HoursSpentOnApp) AS MaximumHours
FROM customer_churn
GROUP BY PreferredOrderCat;
-- Q11: Total Orders with Maximum Satisfaction Score

SELECT SUM(OrderCount) AS TotalOrders
FROM customer_churn
WHERE PreferredPaymentMode = 'Credit Card'
AND SatisfactionScore = (
    SELECT MAX(SatisfactionScore)
    FROM customer_churn
);
-- Q12: Average Satisfaction Score of Complained Customers

SELECT ROUND(AVG(SatisfactionScore), 2)
AS AverageSatisfactionScore
FROM customer_churn
WHERE ComplaintReceived = 'Yes';
-- Q13: Preferred Order Categories with More Than 5 Coupons

SELECT DISTINCT PreferredOrderCat
FROM customer_churn
WHERE CouponUsed > 5;
-- Q14: Top 3 Categories with Highest Average Cashback

SELECT PreferredOrderCat,
ROUND(AVG(CashbackAmount), 2) AS AverageCashback
FROM customer_churn
GROUP BY PreferredOrderCat
ORDER BY AverageCashback DESC
LIMIT 3;
-- Q15: Preferred Payment Modes Based on Tenure and Orders

SELECT PreferredPaymentMode,
ROUND(AVG(Tenure)) AS AverageTenure,
SUM(OrderCount) AS TotalOrders
FROM customer_churn
GROUP BY PreferredPaymentMode
HAVING ROUND(AVG(Tenure)) = 10
AND SUM(OrderCount) > 500;
-- Q16: Distance Category and Churn Status

SELECT
CASE
    WHEN WarehouseToHome <= 5 THEN 'Very Close Distance'
    WHEN WarehouseToHome <= 10 THEN 'Close Distance'
    WHEN WarehouseToHome <= 15 THEN 'Moderate Distance'
    ELSE 'Far Distance'
END AS DistanceCategory,
ChurnStatus,
COUNT(*) AS TotalCustomers
FROM customer_churn
GROUP BY DistanceCategory, ChurnStatus;
-- Q17: Married Customers with Above Average Orders

SELECT CustomerID, MaritalStatus, CityTier,
PreferredOrderCat, OrderCount
FROM customer_churn
WHERE MaritalStatus = 'Married'
AND CityTier = 1
AND OrderCount > (
    SELECT AVG(OrderCount)
    FROM customer_churn
);
-- Q18(a): Create Customer Returns Table

CREATE TABLE IF NOT EXISTS customer_returns (
    ReturnID INT PRIMARY KEY,
    CustomerID INT,
    ReturnDate DATE,
    RefundAmount INT
);