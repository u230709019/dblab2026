-- INSERT

-- Q1. Insert a new category called 'Electronics'.
INSERT INTO Categories (CategoryName)
VALUES ('Electronics');


-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.
INSERT INTO Suppliers (SupplierName, Country)
VALUES ('Tech Supplies', 'Germany');


-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.
INSERT INTO Orders (CustomerID, EmployeeID)
VALUES (
    (SELECT CustomerID
     FROM Customers
     WHERE CustomerName = 'Alfreds Futterkiste'),
    1
);


-- UPDATE

-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.
UPDATE Customers
SET Country = 'Sweden'
WHERE CustomerName = 'Around the Horn';


-- Q5. Increase the price of all products in the Dairy Products category by 100%.
UPDATE Products
SET Price = Price * 2
WHERE CategoryID = (
    SELECT CategoryID
    FROM Categories
    WHERE CategoryName = 'Dairy Products'
);


-- DELETE

-- Q6. Delete the category 'Electronics'.
DELETE FROM Categories
WHERE CategoryName = 'Electronics';


-- Q7. Delete orders for CustomerID = 69.
DELETE FROM Orders
WHERE CustomerID = 69;