CREATE DATABASE WareHouseRamy500;

CREATE TABLE Customer (
    customer_ID INT PRIMARY KEY,
    First_Name VARCHAR(50),
    Last_Name VARCHAR(50),
    Email_Address VARCHAR(100),
    Phone_Number VARCHAR(15),
    Billing_Address VARCHAR(200),
    Date_Joined DATE
);

CREATE TABLE Vehicles (
    vehicle_ID INT PRIMARY KEY,
    Type VARCHAR(50),
    Model VARCHAR(50),
    License_Plate VARCHAR(20),
    Status VARCHAR(50)
);

CREATE TABLE Forklift (
    vehicle_ID INT,
    Load_Capacity DECIMAL(10, 2),
    PRIMARY KEY (vehicle_ID),
    FOREIGN KEY (vehicle_ID) REFERENCES Vehicles(vehicle_ID)
);

CREATE TABLE DeliveryVan (
    vehicle_ID INT,
    Max_Payload DECIMAL(10, 2), 
    Delivery_Radius INT, 
    PRIMARY KEY (vehicle_ID),
    FOREIGN KEY (vehicle_ID) REFERENCES Vehicles(vehicle_ID)
);

CREATE TABLE Employee (
    employee_ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Role VARCHAR(50),
    Salary DECIMAL(10, 2),
    Hire_Date DATE
);

CREATE TABLE Order_Table (
    order_ID INT PRIMARY KEY,
    customer_ID INT,
    vehicle_ID INT,
    employee_ID INT,
    order_date DATE,
    order_status VARCHAR(50),
    order_cost DECIMAL(10, 2),
    FOREIGN KEY (customer_ID) REFERENCES Customer(customer_ID),
    FOREIGN KEY (vehicle_ID) REFERENCES Vehicles(vehicle_ID),
    FOREIGN KEY (employee_ID) REFERENCES Employee(employee_ID)
);

INSERT INTO Customer VALUES
(1, 'Ahmed', 'Ali', 'ahmed.ali@example.com', '01234567890', '123 Tahrir St, Cairo', '2023-01-15'),
(2, 'Mona', 'Hassan', 'mona.hassan@example.com', '01122334455', '456 Ramsis St, Giza', '2023-03-10'),
(3, 'Youssef', 'Mahmoud', 'youssef.m@example.com', '01098765432', '789 Nasr City, Cairo', '2023-04-05'),
(4, 'Salma', 'Khaled', 'salma.k@example.com', '01555555555', '321 Maadi, Cairo', '2023-06-20');

INSERT INTO Vehicles VALUES
(1, 'Forklift', 'Toyota Hilux', 'CAIRO123', 'Available'),
(2, 'Forklift', 'Mercedes Sprinter', 'GIZA456', 'In Use'),
(3, 'Delivery Van', 'Hyundai Elantra', 'NASR789', 'Available'),
(4, 'Delivery Van', 'Isuzu D-Max', 'MAADI101', 'Maintenance');

INSERT INTO Forklift VALUES
(1, 2500.00),
(2, 3000.00);

INSERT INTO DeliveryVan VALUES
(3, 1500.00, 50),
(4, 2000.00, 75);

INSERT INTO Employee VALUES
(1, 'Omar Abdelrahman', 'Driver', 8000.00, '2022-08-01'),
(2, 'Nada Ahmed', 'Manager', 15000.00, '2021-05-15'),
(3, 'Khaled Saad', 'Technician', 10000.00, '2023-03-20'),
(4, 'Hala Mostafa', 'Dispatcher', 9000.00, '2022-12-10');

INSERT INTO Order_Table VALUES
(1, 1, 1, 1, '2024-01-10', 'Shipped', 750.00),
(2, 2, 2, 3, '2024-01-12', 'Processing', 300.00),
(3, 3, 3, 4, '2024-01-15', 'Delivered', 1500.00),
(4, 4, 4, 2, '2024-01-18', 'Cancelled', 200.00);

SELECT * FROM Customer
WHERE Billing_Address LIKE '%Cairo%';

SELECT First_Name, Last_Name, Email_Address
FROM Customer
WHERE customer_ID IN (
    SELECT customer_ID
    FROM Order_Table
    WHERE order_status = 'Delivered'
);

SELECT o.order_ID, c.First_Name, c.Last_Name, o.order_date, o.order_status, o.order_cost
FROM Order_Table o
JOIN Customer c ON o.customer_ID = c.customer_ID;

SELECT First_Name, Last_Name
FROM Customer
WHERE customer_ID IN (SELECT customer_ID FROM Order_Table WHERE order_cost > 1000);

SELECT Type, COUNT(order_ID) AS TotalOrders
FROM Vehicles 
LEFT JOIN Order_Table ON Vehicles.vehicle_ID = Order_Table.vehicle_ID
GROUP BY Type;

SELECT Name, Role, Hire_Date FROM Employee WHERE Hire_Date < '2023-01-01';

SELECT Name, Role
FROM Employee E
WHERE E.employee_ID IN (
    SELECT F.vehicle_ID
    FROM Forklift F
    JOIN Vehicles V ON F.vehicle_ID = V.vehicle_ID
    WHERE V.Status = 'Available'
);
