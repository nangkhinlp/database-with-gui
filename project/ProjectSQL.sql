create database bookstoredb;
use bookstoredb;

ALTER TABLE db_supplier     ADD PRIMARY KEY (SupplierID);
ALTER TABLE db_subject      ADD PRIMARY KEY (SubjectID);
ALTER TABLE db_shipper      ADD PRIMARY KEY (ShipperID);
ALTER TABLE db_customer     ADD PRIMARY KEY (CustomerID);
ALTER TABLE db_employee     ADD PRIMARY KEY (EmployeeID);
ALTER TABLE db_book         ADD PRIMARY KEY (BookID);
ALTER TABLE db_order        ADD PRIMARY KEY (OrderID);

ALTER TABLE db_book
    ADD CONSTRAINT FK_db_book_supplier
    FOREIGN KEY (SupplierID) REFERENCES db_supplier (SupplierID);
 
ALTER TABLE db_book
    ADD CONSTRAINT FK_db_book_subject
    FOREIGN KEY (SubjectID) REFERENCES db_subject (SubjectID);
 
ALTER TABLE db_order
    ADD CONSTRAINT FK_db_order_customer
    FOREIGN KEY (CustomerID) REFERENCES db_customer (CustomerID);
 
ALTER TABLE db_order
    ADD CONSTRAINT FK_db_order_employee
    FOREIGN KEY (EmployeeID) REFERENCES db_employee (EmployeeID);
    
-- ALTER TABLE db_shipper MODIFY ShipperID INT NOT NULL;
-- ALTER TABLE db_order   MODIFY ShipperID INT NULL;
ALTER TABLE db_order
    ADD CONSTRAINT FK_db_order_shipper
    FOREIGN KEY (ShipperID) REFERENCES db_shipper (ShipperID);
 
ALTER TABLE db_order_detail
    ADD CONSTRAINT FK_db_order_detail_book
    FOREIGN KEY (BookID) REFERENCES db_book (BookID);
 
ALTER TABLE db_order_detail
    ADD CONSTRAINT FK_db_order_detail_order
    FOREIGN KEY (OrderID) REFERENCES db_order (OrderID);
    
SELECT CategoryName
FROM db_subject su
LEFT JOIN db_book b ON su.SubjectID = b.SubjectID
LEFT JOIN db_supplier sp ON b.SupplierID = sp.SupplierID
WHERE sp.CompanyName = "supplier2";

SELECT Title, UnitPrice AS Price
FROM db_book
WHERE SupplierID = 3
ORDER BY UnitPrice DESC
LIMIT 1;

SELECT DISTINCT b.Title
FROM db_customer c
JOIN db_order o ON o.CustomerID = c.CustomerID
JOIN db_order_detail od ON od.OrderID = o.OrderID
JOIN db_book b ON b.BookID = od.BookID
WHERE c.LastName = 'lastname1' AND c.FirstName = 'firstname1';

SELECT Title, Quantity AS Stock
FROM db_book
WHERE Quantity > 10;

SELECT SUM(od.Quantity * b.UnitPrice) AS total_price
FROM db_book b
LEFT JOIN db_order_detail od ON od.BookID = b.BookID
LEFT JOIN db_order o ON od.OrderID = o.OrderID
LEFT JOIN db_customer c ON o.CustomerID = c.CustomerID
WHERE c.LastName = 'Lastname1' AND c.FirstName = 'Firstname1';

SELECT CONCAT(c.LastName, c.FirstName) AS Name
FROM db_book b
LEFT JOIN db_order_detail od ON od.BookID = b.BookID
LEFT JOIN db_order o ON od.OrderID = o.OrderID
LEFT JOIN db_customer c ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.LastName, c.FirstName
HAVING SUM(od.Quantity * b.UnitPrice) < 80 ;

SELECT Title AS Name
FROM db_book
WHERE SupplierID = 2;

SELECT CONCAT(c.LastName, c.FirstName) AS Name, SUM(od.Quantity * b.UnitPrice) AS total_price
FROM db_book b
LEFT JOIN db_order_detail od ON od.BookID = b.BookID
LEFT JOIN db_order o ON od.OrderID = o.OrderID
LEFT JOIN db_customer c ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.LastName, c.FirstName
ORDER BY total_price DESC ;

SELECT DISTINCT b.Title, sh.ShpperName AS Shipper
FROM db_order o
JOIN db_shipper sh      ON sh.ShipperID = o.ShipperID
JOIN db_order_detail od ON od.OrderID = o.OrderID
JOIN db_book b          ON b.BookID = od.BookID
WHERE STR_TO_DATE(o.ShippedDate, '%m/%d/%Y') = '2016-08-04';

SELECT b.Title
FROM db_customer c
JOIN db_order o         ON o.CustomerID = c.CustomerID
JOIN db_order_detail od ON od.OrderID = o.OrderID
JOIN db_book b          ON b.BookID = od.BookID
WHERE (c.LastName = 'lastname1' AND c.FirstName = 'firstname1')
   OR (c.LastName = 'lastname4' AND c.FirstName = 'firstname4')
GROUP BY b.BookID, b.Title
HAVING COUNT(DISTINCT c.CustomerID) = 2;

SELECT DISTINCT b.Title
FROM db_employee e
JOIN db_order o         ON o.EmployeeID = e.EmployeeID
JOIN db_order_detail od ON od.OrderID = o.OrderID
JOIN db_book b          ON b.BookID = od.BookID
WHERE e.LastName = 'lastname6' AND e.FirstName = 'firstname6';

SELECT b.Title, SUM(od.Quantity) AS TotalQuantity
FROM db_order_detail od
JOIN db_book b ON b.BookID = od.BookID
GROUP BY b.BookID, b.Title
ORDER BY TotalQuantity ASC;

SELECT CONCAT(c.LastName, ' ', c.FirstName) AS Name
FROM db_customer c
JOIN db_order o         ON o.CustomerID = c.CustomerID
JOIN db_order_detail od ON od.OrderID = o.OrderID
GROUP BY c.CustomerID, c.LastName, c.FirstName
HAVING SUM(od.Quantity) >= 2;

SELECT DISTINCT CONCAT(c.LastName, ' ', c.FirstName) AS Name, b.Title
FROM db_customer c
JOIN db_order o         ON o.CustomerID = c.CustomerID
JOIN db_order_detail od ON od.OrderID = o.OrderID
JOIN db_book b          ON b.BookID = od.BookID
JOIN db_subject su      ON su.SubjectID = b.SubjectID
WHERE su.CategoryName IN ('category3', 'category4');

SELECT DISTINCT CONCAT(c.LastName, ' ', c.FirstName) AS Name
FROM db_customer c
JOIN db_order o         ON o.CustomerID = c.CustomerID
JOIN db_order_detail od ON od.OrderID = o.OrderID
JOIN db_book b          ON b.BookID = od.BookID
WHERE b.Author = 'author1';

SELECT CONCAT(e.LastName, ' ', e.FirstName) AS Name,
       IFNULL(SUM(od.Quantity * b.UnitPrice), 0) AS TotalSale
FROM db_employee e
LEFT JOIN db_order o         ON o.EmployeeID = e.EmployeeID
LEFT JOIN db_order_detail od ON od.OrderID = o.OrderID
LEFT JOIN db_book b          ON b.BookID = od.BookID
GROUP BY e.EmployeeID, e.LastName, e.FirstName;

SELECT b.Title, SUM(od.Quantity) AS Quantity
FROM db_order o
JOIN db_order_detail od ON od.OrderID = o.OrderID
JOIN db_book b          ON b.BookID = od.BookID
WHERE STR_TO_DATE(o.OrderDate, '%m/%d/%Y') < '2016-08-04'
  AND (o.ShippedDate IS NULL
       OR o.ShippedDate = ''
       OR STR_TO_DATE(o.ShippedDate, '%m/%d/%Y') >= '2016-08-04')
GROUP BY b.BookID, b.Title;

SELECT CONCAT(c.LastName, ' ', c.FirstName) AS Name,
       SUM(od.Quantity) AS TotalQuantity
FROM db_customer c
JOIN db_order o         ON o.CustomerID = c.CustomerID
JOIN db_order_detail od ON od.OrderID = o.OrderID
GROUP BY c.CustomerID, c.LastName, c.FirstName
HAVING SUM(od.Quantity) > 1
ORDER BY TotalQuantity DESC;

SELECT CONCAT(c.LastName, ' ', c.FirstName) AS Name, c.Phone
FROM db_customer c
JOIN db_order o         ON o.CustomerID = c.CustomerID
JOIN db_order_detail od ON od.OrderID = o.OrderID
GROUP BY c.CustomerID, c.LastName, c.FirstName, c.Phone
HAVING SUM(od.Quantity) > 3;