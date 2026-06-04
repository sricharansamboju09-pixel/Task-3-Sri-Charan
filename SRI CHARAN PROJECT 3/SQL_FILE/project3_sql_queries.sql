CREATE DATABASE PROJECT3_SQL;

USE PROJECT3_SQL;

CREATE TABLE orders (
    OrderID VARCHAR(20),
    Date DATE,
    CustomerID VARCHAR(20),
    Product VARCHAR(50),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    ShippingAddress VARCHAR(100),
    PaymentMethod VARCHAR(50),
    OrderStatus VARCHAR(50),
    TrackingNumber VARCHAR(50),
    ItemsInCart INT,
    CouponCode VARCHAR(50),
    ReferralSource VARCHAR(50),
    TotalPrice DECIMAL(10,2)
);


TRUNCATE ORDERS;
 SELECT * FROM ORDERS;
 SELECT COUNT(*) FROM orders;
  DROP  TABLE ORDERS;

DROP TABLE orders-data;
CREATE TABLE orders (
    OrderID VARCHAR(20),
    Date DATE,
    CustomerID VARCHAR(20),
    Product VARCHAR(50),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    ShippingAddress VARCHAR(100),
    PaymentMethod VARCHAR(50),
    OrderStatus VARCHAR(50),
    TrackingNumber VARCHAR(50),
    ItemsInCart INT,
    CouponCode VARCHAR(50),
    ReferralSource VARCHAR(50),
    TotalPrice DECIMAL(10,2)
);

SELECT COUNT(*) FROM ORDERS-data;

select database();

USE Project3_SQL;
 show tables;

SELECT COUNT(*) FROM orders;
drop table orders;

RENAME TABLE `orders-data` TO orders;

show tables;

SELECT Product, TotalPrice
FROM orders;

select distinct
product
from orders;
SELECT *
FROM orders
WHERE OrderStatus='Delivered';
select * from orders where orderstatus= 'delieverd';

SELECT *
FROM orders
WHERE totalprice > 1000;

select distinct paymentmethod from orders
where paymentmethod= 'credit card';

SELECT *
FROM orders
WHERE OrderStatus='Delivered'
AND TotalPrice > 1000;

SELECT PRODUCT,
COUNT(*) AS TOTALORDERS
FROM ORDERS
GROUP BY PRODUCT;

SELECT PaymentMethod,
COUNT(*) AS TotalPayments
FROM orders
GROUP BY PaymentMethod;

SELECT OrderStatus,
COUNT(*) AS StatusCount
FROM orders
GROUP BY OrderStatus;

SELECT Product,
COUNT(*) AS TotalOrders
FROM orders
GROUP BY Product
ORDER BY TotalOrders DESC;

SELECT Product,
SUM(TotalPrice) AS Revenue
FROM orders
GROUP BY Product;

SELECT PaymentMethod,
SUM(TotalPrice) AS TotalRevenue
FROM orders
GROUP BY PaymentMethod;

SELECT OrderStatus,
SUM(TotalPrice) AS Revenue
FROM orders
GROUP BY OrderStatus;

SELECT Product,
SUM(TotalPrice) AS Revenue
FROM orders
GROUP BY Product
ORDER BY Revenue DESC;

SELECT Product,
AVG(TotalPrice) AS AvgOrderValue
FROM orders
GROUP BY Product; 

SELECT PaymentMethod,
AVG(TotalPrice) AS AvgRevenue
FROM orders
GROUP BY PaymentMethod; 

SELECT Product,
AVG(Quantity) AS AvgQuantity
FROM orders
GROUP BY Product;

SELECT Product,
AVG(TotalPrice) AS AvgRevenue
FROM orders
GROUP BY Product
ORDER BY AvgRevenue DESC;