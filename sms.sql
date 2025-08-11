CREATE DATABASE sms;
Use sms;

-- Create tables in the database

--Customer
CREATE TABLE Customer (
    customer_id INT IDENTITY(1,1) PRIMARY KEY,
    customer_name VARCHAR(255) NOT NULL
);

--Employee
CREATE TABLE Employee (
    employee_id INT IDENTITY(1,1) PRIMARY KEY,
    employee_name VARCHAR(255) NOT NULL,
    salary DECIMAL(10, 2) NOT NULL,
    supervisor_id INT,
    FOREIGN KEY (supervisor_id) REFERENCES Employee(employee_id)
);

--Product
CREATE TABLE Product (
    product_id INT IDENTITY(1,1) PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    list_price DECIMAL(10, 2) NOT NULL
);

--Orders
CREATE TABLE Orders (
    order_id INT IDENTITY(1,1) PRIMARY KEY,
    order_date DATETIME NOT NULL,
    customer_id INT NOT NULL,
    employee_id INT NOT NULL,
    total DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id)
);

--LineItem
CREATE TABLE LineItem (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

-- Customer
INSERT INTO Customer (customer_name) VALUES
('Lê Nguyên Sinh'),
('Phạm Quang Hợp'),
('Phạm Hồng Khôi'),
('Đỗ Thành An'),
('Nguyễn Văn Hải');

-- Employee
INSERT INTO Employee (employee_name, salary, supervisor_id) VALUES
('Trần Quốc Toản', 2000.00, NULL),
('Ngô Văn Cường', 1800.00, 1),
('Hoàng Thị Minh', 1700.00, 1),
('Vũ Văn Nam', 1600.00, 2),
('Phạm Thu Hà', 1500.00, 3);

-- Product
INSERT INTO Product (product_name, list_price) VALUES
('Laptop Dell XPS 13', 1500.00),
('iPhone 15 Pro Max', 1200.00),
('Samsung Galaxy S23', 1000.00),
('Logitech MX Master 3S Mouse', 99.99),
('Sony WH-1000XM5 Headphones', 349.99);

-- Orders
INSERT INTO Orders (order_date, customer_id, employee_id, total) VALUES
('2025-08-01 10:30:00', 1, 1, 0),
('2025-08-02 14:20:00', 2, 2, 0),
('2025-08-03 09:15:00', 3, 3, 0),
('2025-08-04 16:45:00', 4, 4, 0),
('2025-08-05 11:10:00', 5, 5, 0);

-- LineItem
INSERT INTO LineItem (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 1500.00),
(1, 4, 1, 99.99),
(2, 2, 1, 1200.00),
(3, 3, 2, 950.00),
(4, 5, 1, 349.99);

--Test
SELECT * FROM Customer;
SELECT * FROM Employee;
SELECT * FROM Product;
SELECT * FROM Orders;
SELECT * FROM LineItem;


--1: List all customers...
SELECT DISTINCT c.customer_id, c.customer_name
FROM Customer c
JOIN Orders o ON c.customer_id = o.customer_id;

--2: List all orders...
SELECT order_id, order_date, customer_id, employee_id, total
FROM Orders
WHERE customer_id = 1;

--3: List all line items...
SELECT order_id, product_id, quantity, price
FROM LineItem
WHERE order_id = 1;

--4: Compute order total (quantity * price)
GO
CREATE FUNCTION dbo.fn_GetOrderTotal (@OrderID INT)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @Total DECIMAL(10,2);
    SELECT @Total = SUM(quantity * price)
    FROM LineItem
    WHERE order_id = @OrderID;

    RETURN ISNULL(@Total, 0);
END;
GO

SELECT dbo.fn_GetOrderTotal(1) AS Total;

--5: Add a customer into the database,...
GO
CREATE PROCEDURE dbo.AddCustomer
    @CustomerName VARCHAR(255)
AS
BEGIN
    INSERT INTO Customer (customer_name)
    VALUES (@CustomerName);
END;
GO

EXEC dbo.AddCustomer 'Nguyen Van Chung';
select * from Customer;

--6: Delete a customer from the database,...
GO
CREATE PROCEDURE dbo.DeleteCustomer
    @CustomerID INT
AS
BEGIN
    DELETE FROM LineItem
    WHERE order_id IN (SELECT order_id FROM Orders WHERE customer_id = @CustomerID);

    DELETE FROM Orders
    WHERE customer_id = @CustomerID;

    DELETE FROM Customer
    WHERE customer_id = @CustomerID;
END;
GO

EXEC dbo.DeleteCustomer 6;
select * from Customer;

--7: Update a customer in the database,...
GO
CREATE PROCEDURE dbo.UpdateCustomer
    @CustomerID INT,
    @CustomerName VARCHAR(255)
AS
BEGIN
    UPDATE Customer
    SET customer_name = @CustomerName
    WHERE customer_id = @CustomerID;
END;
GO

EXEC dbo.UpdateCustomer 2, 'Phạm Quang Hợp Jr.';
select * from Customer;

--8: Create an order into the database.
GO
CREATE PROCEDURE dbo.CreateOrder
    @OrderDate DATETIME,
    @CustomerID INT,
    @EmployeeID INT
AS
BEGIN
    INSERT INTO Orders (order_date, customer_id, employee_id, total)
    VALUES (@OrderDate, @CustomerID, @EmployeeID, 0);
    SELECT SCOPE_IDENTITY() AS NewOrderID;
END;
GO

EXEC dbo.CreateOrder '2025-08-06 15:45:00', 1, 2;

--9: Create a LineItem into the database.
GO
CREATE PROCEDURE dbo.AddLineItem
    @OrderID INT,
    @ProductID INT,
    @Quantity INT,
    @Price DECIMAL(10,2)
AS
BEGIN
    INSERT INTO LineItem (order_id, product_id, quantity, price)
    VALUES (@OrderID, @ProductID, @Quantity, @Price);
END;
GO

EXEC dbo.AddLineItem 6, 1, 2, 1500.00;
select * from LineItem;

--10: Update an order total into the database.
GO
CREATE PROCEDURE dbo.UpdateOrderTotal
    @OrderID INT
AS
BEGIN
    UPDATE Orders
    SET total = (SELECT SUM(quantity * price)
                 FROM LineItem
                 WHERE order_id = @OrderID)
    WHERE order_id = @OrderID;
END;
GO

EXEC dbo.UpdateOrderTotal 6;
select * from Orders;

