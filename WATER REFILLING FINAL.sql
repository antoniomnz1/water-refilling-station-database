--TABLE 1: Customer
CREATE TABLE Customer (
Customer_id INT PRIMARY KEY,
First_name VARCHAR(40) NOT NULL,
Last_name VARCHAR(40) NOT NULL,
Address VARCHAR(100) NOT NULL
);
--TABLE 2: Contact
CREATE TABLE Contact (
Contact_id INT PRIMARY KEY,
Customer_id INT NOT NULL,
Contact_type VARCHAR(30) NOT NULL,
Contact_value VARCHAR(100) NOT NULL,
CONSTRAINT fk_contact_customer
FOREIGN KEY (Customer_id) REFERENCES Customer (Customer_id) ON UPDATE
CASCADE ON DELETE RESTRICT
);
--TABLE 3: Employee
CREATE TABLE Employee (
Employee_id INT PRIMARY KEY,
First_name VARCHAR(30) NOT NULL,
Last_name VARCHAR(30) NOT NULL,
Role VARCHAR(30) NOT NULL,
Hire_date DATE NOT NULL,
Base_salary DECIMAL(10,2) NOT NULL,
CONSTRAINT chk_employee_role
CHECK (Role IN ('Cashier', 'Refiller', 'Delivery Rider'))
);
--TABLE 4:Water_Product
CREATE TABLE Water_Product (
Product_id INT PRIMARY KEY,
Container_type VARCHAR(50) NOT NULL,
Capacity VARCHAR(50) NOT NULL,
Status VARCHAR(50) NOT NULL,
Base_price DECIMAL(10,2) NOT NULL,
CONSTRAINT chk_container_status
CHECK (Status IN ('Good Condition', 'Damaged', 'Phased Out'))
);
--TABLE 5: Orders
CREATE TABLE Orders (
Order_id INT PRIMARY KEY,
Customer_id INT NOT NULL,
Employee_id INT NOT NULL,
Product_id INT NOT NULL,
Order_date DATE NOT NULL,
Total_amount DECIMAL(10,2) NOT NULL,
CONSTRAINT fk_order_customer
FOREIGN KEY (Customer_id) REFERENCES Customer (Customer_id)
ON UPDATE CASCADE ON DELETE RESTRICT,
CONSTRAINT fk_employee
FOREIGN KEY (Employee_id) REFERENCES Employee (Employee_id)
ON UPDATE CASCADE ON DELETE RESTRICT,
CONSTRAINT fk_water_product
FOREIGN KEY (Product_id) REFERENCES Water_Product (Product_id)
ON UPDATE CASCADE ON DELETE RESTRICT
);
--TABLE 6: Payment
CREATE TABLE Payment (
Payment_id INT PRIMARY KEY,
Order_id INT NOT NULL,
Amount_paid DECIMAL(10,2) NOT NULL,
Payment_date DATE NOT NULL,
Payment_method VARCHAR(30) NOT NULL,
Payment_status VARCHAR(30) NOT NULL,
CONSTRAINT fk_orders
FOREIGN KEY (Order_id) REFERENCES Orders (Order_id) ON UPDATE CASCADE
ON DELETE RESTRICT,
CONSTRAINT chk_payment_method
CHECK (Payment_method IN ('Cash', 'E-wallet', 'Bank Transfer')),
CONSTRAINT chk_payment_status
CHECK (Payment_status IN ('Fully Paid', 'Not Paid', 'Partially Paid'))
);
--TABLE 7: Vehicle
CREATE TABLE Vehicle (
Vehicle_id INT PRIMARY KEY,
Plate_number VARCHAR(30) NOT NULL UNIQUE,
Vehicle_type VARCHAR(30) NOT NULL,
Load_capacity VARCHAR(30) NOT NULL,
Status VARCHAR(30) NOT NULL,
CONSTRAINT chk_vehicle_vehicle_type
CHECK (Vehicle_type IN ('Tricycle', 'Multicab', 'Closed Van')),
CONSTRAINT chk_vehicle_status
CHECK (Status IN ('Available', 'Not Available', 'Under Maintenance'))
);
--TABLE 8: Delivery_Schedule
CREATE TABLE Delivery_Schedule (
Schedule_id INT PRIMARY KEY,
Employee_id INT NOT NULL,
Order_id INT NOT NULL,
Vehicle_id INT NOT NULL,
Delivery_date DATE NOT NULL,
Status VARCHAR(30) NOT NULL,
CONSTRAINT fk_employee
FOREIGN KEY (Employee_id) REFERENCES Employee (Employee_id) ON UPDATE
CASCADE ON DELETE RESTRICT,
CONSTRAINT fk_orders
FOREIGN KEY (Order_id) REFERENCES Orders (Order_id) ON UPDATE CASCADE
ON DELETE RESTRICT,
CONSTRAINT fk_vehicle
FOREIGN KEY (Vehicle_id) REFERENCES Vehicle (Vehicle_id) ON UPDATE
CASCADE ON DELETE RESTRICT,
CONSTRAINT chk_delivery_schedule_status
CHECK (Status IN ('Delivered', 'For Delivery', 'Failed'))
);

INSERT INTO Customer VALUES
(1, 'Juan', 'DelaCruz', 'Libertad Butuan'),
(2, 'Rigor', 'Dimaguiba', 'Maon Butuan'),
(3, 'Pedro', 'Penduko', 'Agao Butuan'),
(4, 'Ana', 'Belle', 'Bading Butuan'),
(5, 'Tanggol', 'Montenegro', 'Ampayon Butuan'),
(6, 'Joshua', 'Garcia', 'Pangabugan Butuan'),
(7, 'Vice', 'Ganda', 'Bading Butuan'),
(8, 'Pok', 'Wang', 'GoldenRibbon Butuan'),
(9, 'David', 'Dimaguiba', 'Maon Butuan'),
(10, 'Bato', 'Delarosa', 'Pangabugan Butuan'),
(11, 'Enteng', 'Kabisote', 'Ampayon Butuan'),
(12, 'Pedro', 'Penduko', 'Libertad Butuan'),
(13, 'Cardo', 'Dalisay', 'Golden Ribbon Butuan'),
(14, 'Juan', 'Tamad', 'Maon Butuan'),
(15, 'Annaliza', 'Mendoza', 'Agao Butuan'),
(16, 'Agimat', 'Dela Cruz', 'Pangabugan Butuan'),
(17, 'Darna', 'Valentina', 'Ampayon Butuan'),
(18, 'Totoy', 'Bibo', 'Bading Butuan'),
(19, 'Andres', 'De Saya', 'Libertad Butuan'),
(20, 'Boy', 'Pickup', 'Maon Butuan'),
(21, 'Pepito', 'Manaloto', 'Golden Ribbon Butuan'),
(22, 'Isko', 'Moreno', 'Ampayon Butuan'),
(23, 'Dolphy', 'Quizon', 'Pangabugan Butuan'),
(24, 'Babalu', 'Santos', 'Agao Butuan'),
(25, 'Redford', 'White', 'Bading Butuan'),
(26, 'Coco', 'Martin', 'Libertad Butuan'),
(27, 'Vice', 'Ganda', 'Maon Butuan'),
(28, 'Vic', 'Sotto', 'Golden Ribbon Butuan'),
(29, 'AiAi', 'Delas Alas', 'Ampayon Butuan'),
(30, 'Bong', 'Revilla', 'Pangabugan Butuan'),
(31, 'Fernando', 'Poe', 'Libertad Butuan'),
(32, 'Ramon', 'Revilla', 'Agao Butuan'),
(33, 'Robin', 'Padilla', 'Bading Butuan'),
(34, 'Lito', 'Lapid', 'Maon Butuan'),
(35, 'Maricel', 'Soriano', 'Golden Ribbon Butuan'),
(36, 'Nora', 'Aunor', 'Ampayon Butuan'),
(37, 'Vilma', 'Santos', 'Pangabugan Butuan'),
(38, 'Christopher', 'De Leon', 'Libertad Butuan'),
(39, 'Eddie', 'Garcia', 'Agao Butuan'),
(40, 'Susan', 'Roces', 'Maon Butuan');
INSERT INTO Contact VALUES
(1, 1, 'Phone Number', '09123456789'),
(2, 2, 'Facebook', 'Rigor.Dimaguiba'),
(3, 3, 'Email', 'pedro@gmail.com'),
(4, 4, 'Phone Number', '09111111111'),
(5, 5, 'Email', 'tanggol@gmail.com'),
(6, 6, 'Facebook', 'joshua.garcia'),
(7, 7, 'Phone Number', '09222222222'),
(8, 8, 'Email', 'pok@yahoo.com'),
(9, 9, 'Facebook', 'david.dimaguiba'),
(10, 10, 'Phone Number', '09333333333'),
(11, 11, 'Facebook', 'enting.kabisote'),
(12, 12, 'Phone Number', '09123456012'),
(13, 13, 'Email', 'cardo@gmail.com'),
(14, 14, 'Facebook', 'juan.tamad'),
(15, 15, 'Phone Number', '09123456015'),
(16, 16, 'Email', 'agimat@yahoo.com'),
(17, 17, 'Facebook', 'darna.valentina'),
(18, 18, 'Phone Number', '09123456018'),
(19, 19, 'Email', 'andresdesaya@gmail.com'),
(20, 20, 'Facebook', 'boy.pickup'),
(21, 21, 'Phone Number', '09123456021'),
(22, 22, 'Email', 'isko.moreno@gmail.com'),
(23, 23, 'Facebook', 'dolphy.quizonn'),
(24, 24, 'Phone Number', '09123456024'),
(25, 25, 'Email', 'redfordwhite@yahoo.com'),
(26, 26, 'Facebook', 'coco.martin'),
(27, 27, 'Phone Number', '09123456027'),
(28, 28, 'Email', 'vicsotto@gmail.com'),
(29, 29, 'Facebook', 'aiai.delasalas'),
(30, 30, 'Phone Number', '09123456030'),
(31, 31, 'Email', 'fpj@gmail.com'),
(32, 32, 'Facebook', 'ramon.revilla'),
(33, 33, 'Phone Number', '09123456033'),
(34, 34, 'Email', 'litolapid@yahoo.com'),
(35, 35, 'Facebook', 'maricel.soriano'),
(36, 36, 'Phone Number', '09123456036'),
(37, 37, 'Email', 'vilmasantos@gmail.com'),
(38, 38, 'Facebook', 'christopher.deleon'),
(39, 39, 'Phone Number', '09123456039'),
(40, 40, 'Email', 'susanroces@gmail.com');
INSERT INTO Employee VALUES
(1, 'Jef', 'Abing', 'Cashier', '2024-01-10', 15000.00),
(2, 'Joey', 'Guzman', 'Refiller', '2024-02-15', 14000.00),
(3, 'Kent', 'Mejo', 'Delivery Rider', '2024-03-01', 16000.00),
(4, 'Chris', 'Montero', 'Cashier', '2024-01-20', 15000.00),
(5, 'Clark', 'Rosales', 'Refiller', '2024-02-05', 14500.00),
(6, 'Anton', 'Munoz', 'Delivery Rider', '2024-03-18', 16000.00),
(7, 'Charles', 'Beneros', 'Cashier', '2024-04-01', 15000.00),
(8, 'Alexander', 'Mahumot', 'Refiller', '2024-04-10', 14500.00),
(9, 'Sean', 'Edgard', 'Delivery Rider', '2024-05-01', 16500.00),
(10, 'Lebron', 'James', 'Cashier', '2024-05-15', 15000.00);
INSERT INTO Water_Product VALUES
(1, 'Round Container', '5 Gallons', 'Good Condition', 35.00),
(2, 'Slim Container', '5 Gallons', 'Good Condition', 40.00),
(3, 'Bottle', '1 Liter', 'Damaged', 15.00),
(4, 'Bottle', '500 mL', 'Good Condition', 10.00),
(5, 'Round Container', '3 Gallons', 'Good Condition', 30.00),
(6, 'Slim Container', '3 Gallons', 'Good Condition', 32.00),
(7, 'Bottle', '350 mL', 'Phased Out', 8.00),
(8, 'Round Container', '6 Gallons', 'Good Condition', 45.00),
(9, 'Slim Container', '6 Gallons', 'Damaged', 42.00),
(10, 'Bottle', '2 Liters', 'Good Condition', 20.00);
INSERT INTO Vehicle VALUES
(1, 'ABC123', 'Tricycle', '10 Gallons', 'Available'),
(2, 'DEF456', 'Multicab', '50 Gallons', 'Under Maintenance'),
(3, 'GHI789', 'Closed Van', '100 Gallons', 'Available'),
(4, 'JKL111', 'Tricycle', '12 Gallons', 'Available'),
(5, 'MNO222', 'Multicab', '60 Gallons', 'Not Available'),
(6, 'PQR333', 'Closed Van', '120 Gallons', 'Available'),
(7, 'STU444', 'Tricycle', '15 Gallons', 'Available'),
(8, 'VWX555', 'Multicab', '55 Gallons', 'Under Maintenance'),
(9, 'YZZ666', 'Closed Van', '130 Gallons', 'Available'),
(10, 'AAA777', 'Tricycle', '10 Gallons', 'Available');
INSERT INTO Orders VALUES
(1, 1, 1, 1, '2026-05-18', 35.00),
(2, 2, 1, 2, '2026-05-18', 40.00),
(3, 3, 4, 3, '2026-05-19', 15.00),
(4, 4, 4, 4, '2026-05-19', 10.00),
(5, 5, 7, 5, '2026-05-20', 30.00),
(6, 6, 7, 6, '2026-05-20', 32.00),
(7, 7, 10, 7, '2026-05-21', 8.00),
(8, 8, 10, 8, '2026-05-21', 45.00),
(9, 9, 1, 9, '2026-05-22', 42.00),
(10, 10, 4, 10, '2026-05-22', 20.00),
(11, 11, 1, 1, '2026-05-24', 35.00),
(12, 12, 4, 2, '2026-05-24', 40.00),
(13, 13, 7, 3, '2026-05-24', 15.00),
(14, 14, 10, 4, '2026-05-25', 10.00),
(15, 15, 1, 5, '2026-05-25', 30.00),
(16, 16, 4, 6, '2026-05-25', 32.00),
(17, 17, 7, 7, '2026-05-26', 8.00),
(18, 18, 10, 8, '2026-05-26', 45.00),
(19, 19, 1, 9, '2026-05-26', 42.00),
(20, 20, 4, 10, '2026-05-27', 20.00),
(21, 21, 7, 1, '2026-05-27', 35.00),
(22, 22, 10, 2, '2026-05-27', 40.00),
(23, 23, 1, 3, '2026-05-28', 15.00),
(24, 24, 4, 4, '2026-05-28', 10.00),
(25, 25, 7, 5, '2026-05-28', 30.00),
(26, 26, 10, 6, '2026-05-29', 32.00),
(27, 27, 1, 7, '2026-05-29', 8.00),
(28, 28, 4, 8, '2026-05-29', 45.00),
(29, 29, 7, 9, '2026-05-30', 42.00),
(30, 30, 10, 10, '2026-05-30', 20.00),
(31, 31, 1, 1, '2026-05-30', 35.00),
(32, 32, 4, 2, '2026-05-31', 40.00),
(33, 33, 7, 3, '2026-05-31', 15.00),
(34, 34, 10, 4, '2026-05-31', 10.00),
(35, 35, 1, 5, '2026-06-01', 30.00),
(36, 36, 4, 6, '2026-06-01', 32.00),
(37, 37, 7, 7, '2026-06-01', 8.00),
(38, 38, 10, 8, '2026-06-02', 45.00),
(39, 39, 1, 9, '2026-06-02', 42.00),
(40, 40, 4, 10, '2026-06-02', 20.00);
INSERT INTO Payment VALUES
(1, 1, 35.00, '2026-05-18', 'Cash', 'Fully Paid'),
(2, 2, 20.00, '2026-05-18', 'E-wallet', 'Partially Paid'),
(3, 3, 0.00, '2026-05-19', 'Cash', 'Not Paid'),
(4, 4, 10.00, '2026-05-19', 'Cash', 'Fully Paid'),
(5, 5, 15.00, '2026-05-20', 'Bank Transfer', 'Partially Paid'),
(6, 6, 32.00, '2026-05-20', 'E-wallet', 'Fully Paid'),
(7, 7, 0.00, '2026-05-21', 'Cash', 'Not Paid'),
(8, 8, 45.00, '2026-05-21', 'Cash', 'Fully Paid'),
(9, 9, 20.00, '2026-05-22', 'Bank Transfer', 'Partially Paid'),
(10, 10, 20.00, '2026-05-22', 'E-wallet', 'Fully Paid'),
(11, 11, 35.00, '2026-05-24', 'Cash', 'Fully Paid'),
(12, 12, 20.00, '2026-05-24', 'E-wallet', 'Partially Paid'),
(13, 13, 0.00, '2026-05-24', 'Cash', 'Not Paid'),
(14, 14, 10.00, '2026-05-25', 'Cash', 'Fully Paid'),
(15, 15, 15.00, '2026-05-25', 'Bank Transfer', 'Partially Paid'),
(16, 16, 32.00, '2026-05-25', 'E-wallet', 'Fully Paid'),
(17, 17, 0.00, '2026-05-26', 'Cash', 'Not Paid'),
(18, 18, 45.00, '2026-05-26', 'Cash', 'Fully Paid'),
(19, 19, 20.00, '2026-05-26', 'Bank Transfer', 'Partially Paid'),
(20, 20, 20.00, '2026-05-27', 'E-wallet', 'Fully Paid'),
(21, 21, 35.00, '2026-05-27', 'Cash', 'Fully Paid'),
(22, 22, 40.00, '2026-05-27', 'E-wallet', 'Fully Paid'),
(23, 23, 0.00, '2026-05-28', 'Cash', 'Not Paid'),
(24, 24, 10.00, '2026-05-28', 'Cash', 'Fully Paid'),
(25, 25, 15.00, '2026-05-28', 'Bank Transfer', 'Partially Paid'),
(26, 26, 32.00, '2026-05-29', 'E-wallet', 'Fully Paid'),
(27, 27, 0.00, '2026-05-29', 'Cash', 'Not Paid'),
(28, 28, 45.00, '2026-05-29', 'Cash', 'Fully Paid'),
(29, 29, 20.00, '2026-05-30', 'Bank Transfer', 'Partially Paid'),
(30, 30, 20.00, '2026-05-30', 'E-wallet', 'Fully Paid'),
(31, 31, 35.00, '2026-05-30', 'Cash', 'Fully Paid'),
(32, 32, 40.00, '2026-05-31', 'E-wallet', 'Fully Paid'),
(33, 33, 0.00, '2026-05-31', 'Cash', 'Not Paid'),
(34, 34, 10.00, '2026-05-31', 'Cash', 'Fully Paid'),
(35, 35, 15.00, '2026-06-01', 'Bank Transfer', 'Partially Paid'),
(36, 36, 32.00, '2026-06-01', 'E-wallet', 'Fully Paid'),
(37, 37, 0.00, '2026-06-01', 'Cash', 'Not Paid'),
(38, 38, 45.00, '2026-06-02', 'Cash', 'Fully Paid'),
(39, 39, 20.00, '2026-06-02', 'Bank Transfer', 'Partially Paid'),
(40, 40, 20.00, '2026-06-02', 'E-wallet', 'Fully Paid');
INSERT INTO Delivery_Schedule VALUES
(1, 3, 1, 1, '2026-05-18', 'Delivered'),
(2, 3, 2, 3, '2026-05-19', 'For Delivery'),
(3, 6, 3, 1, '2026-05-20', 'Failed'),
(4, 6, 4, 4, '2026-05-20', 'Delivered'),
(5, 9, 5, 6, '2026-05-21', 'For Delivery'),
(6, 9, 6, 9, '2026-05-21', 'Delivered'),
(7, 3, 7, 10, '2026-05-22', 'Failed'),
(8, 6, 8, 3, '2026-05-22', 'Delivered'),
(9, 9, 9, 6, '2026-05-23', 'For Delivery'),
(10, 3, 10, 1, '2026-05-23', 'Delivered'),
(11, 3, 11, 1, '2026-05-24', 'Delivered'),
(12, 6, 12, 3, '2026-05-24', 'For Delivery'),
(13, 9, 13, 4, '2026-05-24', 'Failed'),
(14, 3, 14, 6, '2026-05-25', 'Delivered'),
(15, 6, 15, 9, '2026-05-25', 'For Delivery'),
(16, 9, 16, 10, '2026-05-25', 'Delivered'),
(17, 3, 17, 1, '2026-05-26', 'Failed'),
(18, 6, 18, 3, '2026-05-26', 'Delivered'),
(19, 9, 19, 4, '2026-05-26', 'For Delivery'),
(20, 3, 20, 6, '2026-05-27', 'Delivered'),
(21, 6, 21, 9, '2026-05-27', 'Delivered'),
(22, 9, 22, 10, '2026-05-27', 'For Delivery'),
(23, 3, 23, 1, '2026-05-28', 'Failed'),
(24, 6, 24, 3, '2026-05-28', 'Delivered'),
(25, 9, 25, 4, '2026-05-28', 'For Delivery'),
(26, 3, 26, 6, '2026-05-29', 'Delivered'),
(27, 6, 27, 9, '2026-05-29', 'Failed'),
(28, 9, 28, 10, '2026-05-29', 'Delivered'),
(29, 3, 29, 1, '2026-05-30', 'For Delivery'),
(30, 6, 30, 3, '2026-05-30', 'Delivered'),
(31, 9, 31, 4, '2026-05-30', 'Delivered'),
(32, 3, 32, 6, '2026-05-31', 'For Delivery'),
(33, 6, 33, 9, '2026-05-31', 'Failed'),
(34, 9, 34, 10, '2026-05-31', 'Delivered'),
(35, 3, 35, 1, '2026-06-01', 'For Delivery'),
(36, 6, 36, 3, '2026-06-01', 'Delivered'),
(37, 9, 37, 4, '2026-06-01', 'Failed'),
(38, 3, 38, 6, '2026-06-02', 'Delivered'),
(39, 6, 39, 9, '2026-06-02', 'For Delivery'),
(40, 9, 40, 10, '2026-06-02', 'Delivered');

SELECT * FROM Customer;
-- Display data from all employees
SELECT * FROM Employee;
-- Show customers living in Maon Butuan
SELECT *
FROM Customer
WHERE Address = 'Maon Butuan';
-- Sort employees by salary (highest to lowest)
SELECT *
FROM Employee
ORDER BY Base_salary DESC;
-- Show customer names with their contact information
SELECT Customer.First_name,
Customer.Last_name,
Contact.Contact_type,
Contact.Contact_value
FROM Customer
JOIN Contact
ON Customer.Customer_id = Contact.Customer_id;
SELECT Customer.First_name,
Customer.Last_name,
Payment.Amount_paid,
Payment.Payment_status
FROM Payment
JOIN Orders
ON Payment.Order_id = Orders.Order_id
JOIN Customer
ON Orders.Customer_id = Customer.Customer_id;

SELECT e.First_name, e.Last_name
FROM Employee e
WHERE Hire_date < '2025-01-01';

SELECT v.Plate_number,
 v.Vehicle_type,
 v.Status,
 d.Status
FROM Vehicle v
INNER JOIN Delivery_Schedule d
ON v.Vehicle_id = d.Vehicle_id
WHERE v.Status = 'Available'
AND d.Status = 'For Delivery'
AND d.Delivery_date = '2026-05-21';


SELECT c.Customer_id, c.First_name, c.Last_name,
COUNT (o.Order_id)
AS Total_Orders
FROM Customer c
INNER JOIN Orders o
ON c.Customer_id = o.Customer_id
GROUP BY c.Customer_id , c.First_name, c.Last_name
HAVING COUNT(o.Order_id) = 2;

SELECT e.First_name, e.Last_name, v.Plate_number,
COUNT(d.Schedule_id) AS Total_Successful_Deliveries
FROM Employee e
INNER JOIN Delivery_Schedule d
ON e.Employee_id = d.Employee_id
INNER JOIN Vehicle v
ON d.Vehicle_id = v.Vehicle_id
WHERE d.Status = 'Delivered'
GROUP BY e.First_name, e.Last_name, v.Plate_number;

SELECT First_name, Last_name, Base_salary
FROM Employee
WHERE Base_salary < (SELECT AVG(Base_salary) FROM Employee);

SELECT c.Customer_id, c.First_name, c.Last_name,
COUNT(o.Order_id) AS Total_order,
SUM(p.Amount_paid) AS Total_paid
FROM Customer c
INNER JOIN Orders o ON c.Customer_id = o.Customer_id
INNER JOIN Payment p ON o.Order_id = p.Order_id
GROUP BY c.Customer_id, c.First_name, c.Last_name;