CREATE DATABASE IF NOT EXISTS MultiWarehouseDB;
USE MultiWarehouseDB;
SELECT DATABASE();

-- Select the database
USE MultiWarehouseDB;

-- 1. Create CATEGORY table
CREATE TABLE CATEGORY (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL,
    Description VARCHAR(255)
);

-- 2. Create WAREHOUSE table
CREATE TABLE WAREHOUSE (
    WarehouseID INT AUTO_INCREMENT PRIMARY KEY,
    WarehouseName VARCHAR(100) NOT NULL,
    Location VARCHAR(255) NOT NULL,
    Capacity INT NOT NULL CHECK (Capacity > 0)
);

-- 3. Create SUPPLIER table
CREATE TABLE SUPPLIER (
    SupplierID INT AUTO_INCREMENT PRIMARY KEY,
    SupplierName VARCHAR(150) NOT NULL,
    Email VARCHAR(150),
    Phone VARCHAR(20),
    Address VARCHAR(255)
);

-- 4. Create CUSTOMER table
CREATE TABLE CUSTOMER (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerName VARCHAR(150) NOT NULL,
    Email VARCHAR(150),
    Phone VARCHAR(20),
    Address VARCHAR(255)
);

-- 5. Create PRODUCT table
CREATE TABLE PRODUCT (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(150) NOT NULL,
    CategoryID INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    ReorderThreshold INT NOT NULL CHECK (ReorderThreshold >= 0),
    FOREIGN KEY (CategoryID) REFERENCES CATEGORY(CategoryID)
);

-- 6. Create INVENTORY table
CREATE TABLE INVENTORY (
    InventoryID INT AUTO_INCREMENT PRIMARY KEY,
    ProductID INT NOT NULL,
    WarehouseID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity >= 0),
    FOREIGN KEY (ProductID) REFERENCES PRODUCT(ProductID),
    FOREIGN KEY (WarehouseID) REFERENCES WAREHOUSE(WarehouseID),
    UNIQUE (ProductID, WarehouseID)
);

-- 7. Create PURCHASEORDER table
CREATE TABLE PURCHASEORDER (
    PurchaseOrderID INT AUTO_INCREMENT PRIMARY KEY,
    SupplierID INT NOT NULL,
    OrderDate DATE NOT NULL,
    Status VARCHAR(20) NOT NULL,
    FOREIGN KEY (SupplierID) REFERENCES SUPPLIER(SupplierID),
    CHECK (Status IN ('Pending', 'Ordered', 'Received', 'Cancelled'))
);

-- 8. Create CUSTOMERORDER table
CREATE TABLE CUSTOMERORDER (
    CustomerOrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    Status VARCHAR(20) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES CUSTOMER(CustomerID),
    CHECK (Status IN ('Pending', 'Processing', 'Completed', 'Cancelled'))
);

-- 9. Create PURCHASEORDERITEM table
CREATE TABLE PURCHASEORDERITEM (
    PurchaseOrderItemID INT AUTO_INCREMENT PRIMARY KEY,
    PurchaseOrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    FOREIGN KEY (PurchaseOrderID)
        REFERENCES PURCHASEORDER(PurchaseOrderID),
    FOREIGN KEY (ProductID)
        REFERENCES PRODUCT(ProductID)
);

-- 10. Create CUSTOMERORDERITEM table
CREATE TABLE CUSTOMERORDERITEM (
    CustomerOrderItemID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerOrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    FOREIGN KEY (CustomerOrderID)
        REFERENCES CUSTOMERORDER(CustomerOrderID),
    FOREIGN KEY (ProductID)
        REFERENCES PRODUCT(ProductID)
);

SHOW TABLES;

SELECT COUNT(*) AS TotalTables
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE()
AND TABLE_TYPE = 'BASE TABLE';

SELECT COUNT(*) AS TotalAttributes
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE();

SELECT CONSTRAINT_TYPE, COUNT(*) AS Total
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = DATABASE()
AND CONSTRAINT_TYPE IN ('PRIMARY KEY', 'FOREIGN KEY')
GROUP BY CONSTRAINT_TYPE;

USE MultiWarehouseDB;

INSERT INTO CATEGORY
(CategoryID, CategoryName, Description)
VALUES
(1, 'Electronics', 'Electronic devices and accessories'),
(2, 'Office Supplies', 'Office and stationery products'),
(3, 'Home Appliances', 'Household electrical appliances'),
(4, 'Furniture', 'Office and household furniture'),
(5, 'Industrial Supplies', 'Industrial tools and equipment');


SELECT * FROM CATEGORY;


-- Verify record count
SELECT COUNT(*) AS TotalCategories
FROM CATEGORY;

-- Insert 25 warehouse records
INSERT INTO WAREHOUSE
(WarehouseID, WarehouseName, Location, Capacity)
VALUES
(1, 'Dallas Distribution Center', 'Dallas, TX', 5000),
(2, 'Fort Worth Warehouse', 'Fort Worth, TX', 4200),
(3, 'Houston Distribution Center', 'Houston, TX', 6000),
(4, 'Austin Warehouse', 'Austin, TX', 3500),
(5, 'San Antonio Warehouse', 'San Antonio, TX', 4000),
(6, 'Denton Warehouse', 'Denton, TX', 2500),
(7, 'Plano Warehouse', 'Plano, TX', 2800),
(8, 'El Paso Warehouse', 'El Paso, TX', 3200),
(9, 'Phoenix Distribution Center', 'Phoenix, AZ', 4500),
(10, 'Denver Warehouse', 'Denver, CO', 3800),
(11, 'Atlanta Distribution Center', 'Atlanta, GA', 5500),
(12, 'Chicago Distribution Center', 'Chicago, IL', 6500),
(13, 'Miami Warehouse', 'Miami, FL', 4200),
(14, 'Orlando Warehouse', 'Orlando, FL', 3000),
(15, 'Seattle Warehouse', 'Seattle, WA', 4800),
(16, 'Portland Warehouse', 'Portland, OR', 3500),
(17, 'Los Angeles Distribution Center', 'Los Angeles, CA', 7500),
(18, 'San Diego Warehouse', 'San Diego, CA', 4000),
(19, 'Las Vegas Warehouse', 'Las Vegas, NV', 3200),
(20, 'Oklahoma City Warehouse', 'Oklahoma City, OK', 2800),
(21, 'Kansas City Warehouse', 'Kansas City, MO', 3600),
(22, 'Nashville Warehouse', 'Nashville, TN', 3300),
(23, 'Charlotte Warehouse', 'Charlotte, NC', 3700),
(24, 'Boston Warehouse', 'Boston, MA', 4500),
(25, 'New York Distribution Center', 'New York, NY', 7000);

SELECT * FROM WAREHOUSE;

-- Verify record count
SELECT COUNT(*) AS TotalWarehouses
FROM WAREHOUSE;

-- Insert 25 supplier records
INSERT INTO SUPPLIER
(SupplierID, SupplierName, Email, Phone, Address)
VALUES
(1, 'TechSource Wholesale', 'sales@techsource.example', '214-555-0101', 'Dallas, TX'),
(2, 'Global Electronics', 'sales@globalelectronics.example', '214-555-0102', 'Houston, TX'),
(3, 'Digital Supply Co', 'sales@digitalsupply.example', '214-555-0103', 'Austin, TX'),
(4, 'Prime Technology', 'sales@primetech.example', '214-555-0104', 'Seattle, WA'),
(5, 'Metro Electronics', 'sales@metroelectronics.example', '214-555-0105', 'Chicago, IL'),
(6, 'Office Essentials', 'sales@officeessentials.example', '214-555-0106', 'Dallas, TX'),
(7, 'Premier Stationery', 'sales@premierstationery.example', '214-555-0107', 'Boston, MA'),
(8, 'Business Supply Co', 'sales@businesssupply.example', '214-555-0108', 'Denver, CO'),
(9, 'PaperWorks Distribution', 'sales@paperworks.example', '214-555-0109', 'Atlanta, GA'),
(10, 'United Office Products', 'sales@unitedoffice.example', '214-555-0110', 'Miami, FL'),
(11, 'Home Appliance Direct', 'sales@homeappliance.example', '214-555-0111', 'Houston, TX'),
(12, 'Modern Home Supplies', 'sales@modernhome.example', '214-555-0112', 'Phoenix, AZ'),
(13, 'Elite Appliances', 'sales@eliteappliances.example', '214-555-0113', 'Orlando, FL'),
(14, 'National Appliance Co', 'sales@nationalappliance.example', '214-555-0114', 'Chicago, IL'),
(15, 'Smart Living Products', 'sales@smartliving.example', '214-555-0115', 'San Diego, CA'),
(16, 'Comfort Furniture', 'sales@comfortfurniture.example', '214-555-0116', 'Fort Worth, TX'),
(17, 'Modern Workspace', 'sales@modernworkspace.example', '214-555-0117', 'New York, NY'),
(18, 'Urban Furniture Co', 'sales@urbanfurniture.example', '214-555-0118', 'Portland, OR'),
(19, 'Classic Furniture Supply', 'sales@classicfurniture.example', '214-555-0119', 'Charlotte, NC'),
(20, 'Premium Interiors', 'sales@premiuminteriors.example', '214-555-0120', 'Los Angeles, CA'),
(21, 'Industrial Tool Supply', 'sales@industrialtool.example', '214-555-0121', 'Denton, TX'),
(22, 'Heavy Duty Equipment', 'sales@heavyduty.example', '214-555-0122', 'Detroit, MI'),
(23, 'Precision Tools Co', 'sales@precisiontools.example', '214-555-0123', 'Kansas City, MO'),
(24, 'American Safety Supply', 'sales@americansafety.example', '214-555-0124', 'Oklahoma City, OK'),
(25, 'National Industrial Products', 'sales@nationalindustrial.example', '214-555-0125', 'Nashville, TN');

SELECT * FROM SUPPLIER;

-- Verify record count
SELECT COUNT(*) AS TotalSuppliers
FROM SUPPLIER;

-- Insert 30 customer records
INSERT INTO CUSTOMER
(CustomerID, CustomerName, Email, Phone, Address)
VALUES
(1, 'Dallas Retail Group', 'orders@dallasretail.example', '469-555-0101', 'Dallas, TX'),
(2, 'Metro Business Solutions', 'orders@metrobusiness.example', '469-555-0102', 'Fort Worth, TX'),
(3, 'Houston Electronics Store', 'orders@houstonelectronics.example', '469-555-0103', 'Houston, TX'),
(4, 'Austin Office Solutions', 'orders@austinoffice.example', '469-555-0104', 'Austin, TX'),
(5, 'Denton Home Products', 'orders@dentonhome.example', '469-555-0105', 'Denton, TX'),
(6, 'Premier Retail Company', 'orders@premierretail.example', '469-555-0106', 'Plano, TX'),
(7, 'San Antonio Furniture', 'orders@safurniture.example', '469-555-0107', 'San Antonio, TX'),
(8, 'Western Industrial Supply', 'orders@westernindustrial.example', '469-555-0108', 'El Paso, TX'),
(9, 'Phoenix Retail Center', 'orders@phoenixretail.example', '469-555-0109', 'Phoenix, AZ'),
(10, 'Denver Business Group', 'orders@denverbusiness.example', '469-555-0110', 'Denver, CO'),
(11, 'Atlanta Office Mart', 'orders@atlantaoffice.example', '469-555-0111', 'Atlanta, GA'),
(12, 'Chicago Home Essentials', 'orders@chicagohome.example', '469-555-0112', 'Chicago, IL'),
(13, 'Miami Appliance Store', 'orders@miamiappliance.example', '469-555-0113', 'Miami, FL'),
(14, 'Orlando Retail Solutions', 'orders@orlandoretail.example', '469-555-0114', 'Orlando, FL'),
(15, 'Seattle Technology Store', 'orders@seattletech.example', '469-555-0115', 'Seattle, WA'),
(16, 'Portland Furniture Group', 'orders@portlandfurniture.example', '469-555-0116', 'Portland, OR'),
(17, 'Pacific Electronics', 'orders@pacificelectronics.example', '469-555-0117', 'Los Angeles, CA'),
(18, 'Coastal Home Supplies', 'orders@coastalhome.example', '469-555-0118', 'San Diego, CA'),
(19, 'Nevada Business Supplies', 'orders@nevadabusiness.example', '469-555-0119', 'Las Vegas, NV'),
(20, 'Oklahoma Retail Group', 'orders@oklahomaretail.example', '469-555-0120', 'Oklahoma City, OK'),
(21, 'Central Industrial Company', 'orders@centralindustrial.example', '469-555-0121', 'Kansas City, MO'),
(22, 'Nashville Office Products', 'orders@nashvilleoffice.example', '469-555-0122', 'Nashville, TN'),
(23, 'Charlotte Home Store', 'orders@charlottehome.example', '469-555-0123', 'Charlotte, NC'),
(24, 'Boston Business Center', 'orders@bostonbusiness.example', '469-555-0124', 'Boston, MA'),
(25, 'New York Retail Partners', 'orders@nyretail.example', '469-555-0125', 'New York, NY'),
(26, 'National Office Solutions', 'orders@nationaloffice.example', '469-555-0126', 'Dallas, TX'),
(27, 'Modern Living Retail', 'orders@modernliving.example', '469-555-0127', 'Houston, TX'),
(28, 'United Technology Group', 'orders@unitedtech.example', '469-555-0128', 'Austin, TX'),
(29, 'Prime Industrial Retail', 'orders@primeindustrial.example', '469-555-0129', 'Fort Worth, TX'),
(30, 'Elite Home and Office', 'orders@elitehome.example', '469-555-0130', 'Denton, TX');

SELECT * FROM CUSTOMER;

-- Verify record count
SELECT COUNT(*) AS TotalCustomers
FROM CUSTOMER;

-- Insert 50 product records
INSERT INTO PRODUCT
(ProductID, ProductName, CategoryID, UnitPrice, ReorderThreshold)
VALUES

-- Electronics
(1, 'Wireless Mouse', 1, 19.99, 50),
(2, 'Mechanical Keyboard', 1, 49.99, 30),
(3, 'USB Flash Drive 64GB', 1, 12.99, 60),
(4, 'External Hard Drive 1TB', 1, 59.99, 25),
(5, 'Bluetooth Speaker', 1, 39.99, 30),
(6, 'Wireless Headphones', 1, 69.99, 25),
(7, 'USB-C Charging Cable', 1, 9.99, 100),
(8, 'Computer Monitor 24 Inch', 1, 149.99, 20),
(9, 'HD Webcam', 1, 34.99, 30),
(10, 'Laptop Docking Station', 1, 89.99, 20),

-- Office Supplies
(11, 'A4 Printing Paper Pack', 2, 6.99, 100),
(12, 'Ballpoint Pen Pack', 2, 4.99, 80),
(13, 'Spiral Notebook', 2, 3.49, 75),
(14, 'Stapler', 2, 8.99, 40),
(15, 'File Folder Pack', 2, 5.99, 60),
(16, 'Whiteboard Marker Set', 2, 7.99, 50),
(17, 'Desk Organizer', 2, 14.99, 30),
(18, 'Printer Ink Cartridge', 2, 29.99, 40),
(19, 'Scientific Calculator', 2, 19.99, 25),
(20, 'Sticky Notes Pack', 2, 3.99, 80),

-- Home Appliances
(21, 'Microwave Oven', 3, 119.99, 15),
(22, 'Electric Kettle', 3, 24.99, 30),
(23, 'Air Fryer', 3, 89.99, 20),
(24, 'Coffee Maker', 3, 49.99, 25),
(25, 'Rice Cooker', 3, 39.99, 25),
(26, 'Electric Blender', 3, 44.99, 20),
(27, 'Vacuum Cleaner', 3, 129.99, 15),
(28, 'Toaster', 3, 29.99, 30),
(29, 'Portable Fan', 3, 34.99, 25),
(30, 'Electric Iron', 3, 24.99, 30),

-- Furniture
(31, 'Office Chair', 4, 129.99, 20),
(32, 'Computer Desk', 4, 179.99, 15),
(33, 'Bookshelf', 4, 89.99, 15),
(34, 'Filing Cabinet', 4, 119.99, 10),
(35, 'Conference Table', 4, 399.99, 5),
(36, 'Dining Chair', 4, 59.99, 25),
(37, 'Coffee Table', 4, 99.99, 15),
(38, 'Storage Cabinet', 4, 149.99, 10),
(39, 'Standing Desk', 4, 249.99, 10),
(40, 'Reception Chair', 4, 79.99, 20),

-- Industrial Supplies
(41, 'Safety Gloves Pack', 5, 14.99, 100),
(42, 'Safety Helmet', 5, 24.99, 50),
(43, 'Electric Drill', 5, 79.99, 20),
(44, 'Tool Kit', 5, 59.99, 25),
(45, 'Measuring Tape', 5, 9.99, 50),
(46, 'Industrial Wrench Set', 5, 39.99, 30),
(47, 'Safety Goggles', 5, 12.99, 60),
(48, 'Heavy Duty Ladder', 5, 149.99, 10),
(49, 'Industrial Storage Bin', 5, 19.99, 40),
(50, 'Digital Multimeter', 5, 49.99, 20);

SELECT * FROM PRODUCT;

-- Verify record count
SELECT COUNT(*) AS TotalProducts
FROM PRODUCT;

-- Insert 100 inventory records
INSERT INTO INVENTORY
(InventoryID, ProductID, WarehouseID, Quantity)
VALUES

-- Electronics
(1, 1, 1, 120),
(2, 1, 2, 80),
(3, 2, 3, 10),
(4, 2, 4, 8),
(5, 3, 5, 150),
(6, 3, 6, 100),
(7, 4, 7, 40),
(8, 4, 8, 35),
(9, 5, 9, 60),
(10, 5, 10, 45),
(11, 6, 11, 8),
(12, 6, 12, 5),
(13, 7, 13, 250),
(14, 7, 14, 180),
(15, 8, 15, 35),
(16, 8, 16, 25),
(17, 9, 17, 45),
(18, 9, 18, 30),
(19, 10, 19, 5),
(20, 10, 20, 7),

-- Office Supplies
(21, 11, 21, 300),
(22, 11, 22, 250),
(23, 12, 23, 200),
(24, 12, 24, 150),
(25, 13, 25, 120),
(26, 13, 1, 100),
(27, 14, 2, 15),
(28, 14, 3, 10),
(29, 15, 4, 90),
(30, 15, 5, 70),
(31, 16, 6, 80),
(32, 16, 7, 65),
(33, 17, 8, 50),
(34, 17, 9, 40),
(35, 18, 10, 12),
(36, 18, 11, 15),
(37, 19, 12, 45),
(38, 19, 13, 35),
(39, 20, 14, 180),
(40, 20, 15, 120),

-- Home Appliances
(41, 21, 16, 30),
(42, 21, 17, 25),
(43, 22, 18, 65),
(44, 22, 19, 45),
(45, 23, 20, 7),
(46, 23, 21, 5),
(47, 24, 22, 40),
(48, 24, 23, 35),
(49, 25, 24, 50),
(50, 25, 25, 30),
(51, 26, 1, 35),
(52, 26, 2, 25),
(53, 27, 3, 4),
(54, 27, 4, 6),
(55, 28, 5, 60),
(56, 28, 6, 40),
(57, 29, 7, 45),
(58, 29, 8, 35),
(59, 30, 9, 55),
(60, 30, 10, 40),

-- Furniture
(61, 31, 11, 35),
(62, 31, 12, 25),
(63, 32, 13, 20),
(64, 32, 14, 15),
(65, 33, 15, 25),
(66, 33, 16, 20),
(67, 34, 17, 3),
(68, 34, 18, 4),
(69, 35, 19, 10),
(70, 35, 20, 8),
(71, 36, 21, 70),
(72, 36, 22, 50),
(73, 37, 23, 25),
(74, 37, 24, 20),
(75, 38, 25, 18),
(76, 38, 1, 15),
(77, 39, 2, 2),
(78, 39, 3, 3),
(79, 40, 4, 40),
(80, 40, 5, 30),

-- Industrial Supplies
(81, 41, 6, 200),
(82, 41, 7, 150),
(83, 42, 8, 100),
(84, 42, 9, 80),
(85, 43, 10, 30),
(86, 43, 11, 25),
(87, 44, 12, 40),
(88, 44, 13, 35),
(89, 45, 14, 120),
(90, 45, 15, 90),
(91, 46, 16, 50),
(92, 46, 17, 40),
(93, 47, 18, 20),
(94, 47, 19, 15),
(95, 48, 20, 15),
(96, 48, 21, 12),
(97, 49, 22, 90),
(98, 49, 23, 70),
(99, 50, 24, 35),
(100, 50, 25, 25);


SELECT * FROM INVENTORY;
-- Verify record count
SELECT COUNT(*) AS TotalInventory
FROM INVENTORY;

-- Insert 30 purchase order records
INSERT INTO PURCHASEORDER
(PurchaseOrderID, SupplierID, OrderDate, Status)
VALUES
(1, 1, '2026-07-02', 'Received'),
(2, 2, '2026-07-05', 'Received'),
(3, 3, '2026-07-08', 'Received'),
(4, 4, '2026-07-12', 'Received'),
(5, 5, '2026-07-18', 'Cancelled'),

(6, 6, '2026-08-01', 'Received'),
(7, 7, '2026-08-04', 'Received'),
(8, 8, '2026-08-09', 'Received'),
(9, 9, '2026-08-15', 'Received'),
(10, 10, '2026-08-21', 'Received'),

(11, 11, '2026-09-02', 'Received'),
(12, 12, '2026-09-06', 'Received'),
(13, 13, '2026-09-10', 'Cancelled'),
(14, 14, '2026-09-15', 'Received'),
(15, 15, '2026-09-22', 'Received'),

(16, 16, '2026-10-01', 'Received'),
(17, 17, '2026-10-05', 'Received'),
(18, 18, '2026-10-10', 'Received'),
(19, 19, '2026-10-15', 'Ordered'),
(20, 20, '2026-10-22', 'Received'),

(21, 21, '2026-11-01', 'Received'),
(22, 22, '2026-11-03', 'Ordered'),
(23, 23, '2026-11-05', 'Received'),
(24, 24, '2026-11-08', 'Ordered'),
(25, 25, '2026-11-10', 'Pending'),

(26, 1, '2026-11-12', 'Received'),
(27, 6, '2026-11-15', 'Ordered'),
(28, 11, '2026-11-18', 'Pending'),
(29, 16, '2026-11-20', 'Ordered'),
(30, 21, '2026-11-24', 'Pending');


SELECT * FROM PURCHASEORDER;
-- Verify record count
SELECT COUNT(*) AS TotalPurchaseOrders
FROM PURCHASEORDER;

SELECT Status, COUNT(*) AS TotalOrders
FROM PURCHASEORDER
GROUP BY Status;

-- Insert 50 customer order records
INSERT INTO CUSTOMERORDER
(CustomerOrderID, CustomerID, OrderDate, Status)
VALUES

-- July orders
(1, 1, '2026-07-03', 'Completed'),
(2, 2, '2026-07-05', 'Completed'),
(3, 3, '2026-07-08', 'Completed'),
(4, 4, '2026-07-10', 'Completed'),
(5, 5, '2026-07-12', 'Completed'),
(6, 6, '2026-07-15', 'Cancelled'),
(7, 7, '2026-07-18', 'Completed'),
(8, 8, '2026-07-21', 'Completed'),
(9, 9, '2026-07-25', 'Completed'),
(10, 10, '2026-07-28', 'Completed'),

-- August orders
(11, 11, '2026-08-02', 'Completed'),
(12, 12, '2026-08-05', 'Completed'),
(13, 13, '2026-08-08', 'Completed'),
(14, 14, '2026-08-11', 'Completed'),
(15, 15, '2026-08-14', 'Cancelled'),
(16, 16, '2026-08-17', 'Completed'),
(17, 17, '2026-08-20', 'Completed'),
(18, 18, '2026-08-23', 'Completed'),
(19, 19, '2026-08-26', 'Completed'),
(20, 20, '2026-08-29', 'Completed'),

-- September orders
(21, 21, '2026-09-01', 'Completed'),
(22, 22, '2026-09-04', 'Completed'),
(23, 23, '2026-09-07', 'Completed'),
(24, 24, '2026-09-10', 'Completed'),
(25, 25, '2026-09-13', 'Completed'),
(26, 26, '2026-09-16', 'Cancelled'),
(27, 27, '2026-09-19', 'Completed'),
(28, 28, '2026-09-22', 'Completed'),
(29, 29, '2026-09-25', 'Completed'),
(30, 30, '2026-09-28', 'Completed'),

-- October orders
(31, 1, '2026-10-02', 'Completed'),
(32, 3, '2026-10-05', 'Completed'),
(33, 5, '2026-10-08', 'Completed'),
(34, 7, '2026-10-11', 'Completed'),
(35, 9, '2026-10-14', 'Cancelled'),
(36, 11, '2026-10-17', 'Completed'),
(37, 13, '2026-10-20', 'Completed'),
(38, 15, '2026-10-23', 'Completed'),
(39, 17, '2026-10-26', 'Completed'),
(40, 19, '2026-10-29', 'Completed'),

-- November orders
(41, 1, '2026-11-01', 'Completed'),
(42, 2, '2026-11-03', 'Completed'),
(43, 4, '2026-11-05', 'Completed'),
(44, 6, '2026-11-08', 'Completed'),
(45, 8, '2026-11-11', 'Processing'),
(46, 10, '2026-11-14', 'Processing'),
(47, 12, '2026-11-17', 'Pending'),
(48, 14, '2026-11-20', 'Processing'),
(49, 16, '2026-11-23', 'Pending'),
(50, 18, '2026-11-25', 'Pending');

SELECT * FROM CUSTOMERORDER;

-- Verify record count
SELECT COUNT(*) AS TotalCustomerOrders
FROM CUSTOMERORDER;

-- Insert 75 purchase order item records
INSERT INTO PURCHASEORDERITEM
(PurchaseOrderItemID, PurchaseOrderID, ProductID, Quantity, UnitPrice)
VALUES

-- Electronics purchase orders
(1, 1, 1, 150, 14.00),
(2, 1, 2, 80, 35.00),
(3, 1, 3, 200, 8.50),

(4, 2, 4, 100, 42.00),
(5, 2, 5, 120, 28.00),
(6, 2, 6, 90, 49.00),

(7, 3, 7, 300, 6.00),
(8, 3, 8, 50, 110.00),
(9, 3, 9, 100, 24.00),

(10, 4, 8, 60, 108.00),
(11, 4, 9, 80, 23.00),
(12, 4, 10, 70, 65.00),

(13, 5, 1, 100, 14.50),
(14, 5, 5, 80, 27.00),
(15, 5, 6, 60, 48.00),

-- Office supplies purchase orders
(16, 6, 11, 500, 4.50),
(17, 6, 12, 400, 3.00),
(18, 6, 13, 350, 2.00),

(19, 7, 14, 150, 6.00),
(20, 7, 15, 250, 4.00),
(21, 7, 16, 200, 5.00),

(22, 8, 17, 100, 10.00),
(23, 8, 18, 150, 21.00),
(24, 8, 19, 100, 14.00),

(25, 9, 11, 600, 4.25),
(26, 9, 13, 400, 2.10),
(27, 9, 20, 500, 2.50),

(28, 10, 12, 300, 3.20),
(29, 10, 15, 200, 4.10),
(30, 10, 18, 120, 20.50),

-- Home appliances purchase orders
(31, 11, 21, 60, 85.00),
(32, 11, 22, 120, 17.00),
(33, 11, 23, 80, 65.00),

(34, 12, 24, 100, 35.00),
(35, 12, 25, 100, 28.00),
(36, 12, 26, 80, 32.00),

(37, 13, 27, 50, 95.00),
(38, 13, 28, 100, 21.00),
(39, 13, 29, 100, 24.00),

(40, 14, 21, 70, 84.00),
(41, 14, 23, 60, 64.00),
(42, 14, 30, 120, 17.50),

(43, 15, 22, 150, 16.50),
(44, 15, 24, 90, 34.00),
(45, 15, 27, 40, 94.00),

-- Furniture purchase orders
(46, 16, 31, 80, 95.00),
(47, 16, 32, 50, 130.00),

(48, 17, 33, 60, 65.00),
(49, 17, 34, 40, 85.00),

(50, 18, 35, 20, 290.00),
(51, 18, 36, 100, 42.00),

(52, 19, 37, 50, 72.00),
(53, 19, 38, 40, 108.00),

(54, 20, 39, 35, 180.00),
(55, 20, 40, 70, 56.00),

-- Industrial supplies purchase orders
(56, 21, 41, 300, 10.00),
(57, 21, 42, 200, 17.00),

(58, 22, 43, 100, 58.00),
(59, 22, 44, 120, 43.00),

(60, 23, 45, 250, 6.50),
(61, 23, 46, 150, 28.00),

(62, 24, 47, 300, 8.50),
(63, 24, 48, 50, 110.00),

(64, 25, 49, 200, 14.00),
(65, 25, 50, 100, 35.00),

-- Additional purchase orders
(66, 26, 2, 100, 34.00),
(67, 26, 6, 120, 47.00),

(68, 27, 14, 150, 5.80),
(69, 27, 18, 200, 20.00),

(70, 28, 23, 100, 63.00),
(71, 28, 27, 60, 93.00),

(72, 29, 34, 50, 84.00),
(73, 29, 39, 40, 178.00),

(74, 30, 41, 400, 9.50),
(75, 30, 47, 250, 8.00);

SELECT * FROM PURCHASEORDERITEM;

-- Verify record count
SELECT COUNT(*) AS TotalPurchaseOrderItems
FROM PURCHASEORDERITEM;

-- Insert 125 customer order item records
INSERT INTO CUSTOMERORDERITEM
(CustomerOrderItemID, CustomerOrderID, ProductID, Quantity, UnitPrice)
VALUES

-- July customer orders
(1, 1, 1, 20, 19.99),
(2, 1, 2, 15, 49.99),
(3, 1, 3, 30, 12.99),

(4, 2, 11, 50, 6.99),
(5, 2, 12, 40, 4.99),
(6, 2, 13, 30, 3.49),

(7, 3, 4, 15, 59.99),
(8, 3, 5, 20, 39.99),
(9, 3, 6, 10, 69.99),

(10, 4, 14, 25, 8.99),
(11, 4, 15, 30, 5.99),
(12, 4, 16, 20, 7.99),

(13, 5, 21, 10, 119.99),
(14, 5, 22, 20, 24.99),
(15, 5, 23, 15, 89.99),

(16, 6, 7, 50, 9.99),
(17, 6, 8, 10, 149.99),
(18, 6, 9, 15, 34.99),

(19, 7, 31, 15, 129.99),
(20, 7, 32, 10, 179.99),
(21, 7, 33, 12, 89.99),

(22, 8, 41, 60, 14.99),
(23, 8, 42, 30, 24.99),
(24, 8, 43, 15, 79.99),

(25, 9, 10, 12, 89.99),
(26, 9, 17, 20, 14.99),
(27, 9, 18, 25, 29.99),

(28, 10, 19, 15, 19.99),
(29, 10, 20, 40, 3.99),
(30, 10, 34, 8, 119.99),

-- August customer orders
(31, 11, 11, 80, 6.99),
(32, 11, 12, 60, 4.99),
(33, 11, 15, 45, 5.99),

(34, 12, 24, 20, 49.99),
(35, 12, 25, 15, 39.99),
(36, 12, 26, 10, 44.99),

(37, 13, 27, 12, 129.99),
(38, 13, 28, 20, 29.99),
(39, 13, 29, 15, 34.99),

(40, 14, 30, 25, 24.99),
(41, 14, 21, 8, 119.99),
(42, 14, 22, 20, 24.99),

(43, 15, 1, 25, 19.99),
(44, 15, 8, 15, 149.99),
(45, 15, 10, 10, 89.99),

(46, 16, 35, 5, 399.99),
(47, 16, 36, 30, 59.99),
(48, 16, 37, 12, 99.99),

(49, 17, 2, 20, 49.99),
(50, 17, 5, 25, 39.99),
(51, 17, 6, 15, 69.99),

(52, 18, 23, 10, 89.99),
(53, 18, 24, 15, 49.99),
(54, 18, 25, 20, 39.99),

(55, 19, 16, 30, 7.99),
(56, 19, 17, 25, 14.99),
(57, 19, 18, 20, 29.99),

(58, 20, 38, 10, 149.99),
(59, 20, 39, 8, 249.99),
(60, 20, 40, 15, 79.99),

-- September customer orders
(61, 21, 44, 20, 59.99),
(62, 21, 45, 50, 9.99),
(63, 21, 46, 25, 39.99),

(64, 22, 11, 100, 6.99),
(65, 22, 13, 75, 3.49),
(66, 22, 20, 80, 3.99),

(67, 23, 26, 15, 44.99),
(68, 23, 27, 10, 129.99),
(69, 23, 28, 25, 29.99),

(70, 24, 31, 20, 129.99),
(71, 24, 32, 15, 179.99),
(72, 24, 34, 10, 119.99),

(73, 25, 47, 50, 12.99),
(74, 25, 48, 10, 149.99),
(75, 25, 49, 30, 19.99),

(76, 26, 12, 50, 4.99),
(77, 26, 14, 25, 8.99),

(78, 27, 29, 20, 34.99),
(79, 27, 30, 25, 24.99),

(80, 28, 7, 80, 9.99),
(81, 28, 9, 30, 34.99),

(82, 29, 41, 100, 14.99),
(83, 29, 50, 20, 49.99),

(84, 30, 33, 15, 89.99),
(85, 30, 38, 10, 149.99),

-- October customer orders
(86, 31, 1, 40, 19.99),
(87, 31, 2, 25, 49.99),

(88, 32, 4, 20, 59.99),
(89, 32, 6, 30, 69.99),

(90, 33, 21, 15, 119.99),
(91, 33, 23, 20, 89.99),

(92, 34, 31, 25, 129.99),
(93, 34, 39, 10, 249.99),

(94, 35, 5, 30, 39.99),
(95, 35, 8, 15, 149.99),

(96, 36, 11, 120, 6.99),
(97, 36, 18, 40, 29.99),

(98, 37, 24, 25, 49.99),
(99, 37, 27, 15, 129.99),

(100, 38, 3, 60, 12.99),
(101, 38, 10, 20, 89.99),

(102, 39, 7, 100, 9.99),
(103, 39, 9, 40, 34.99),

(104, 40, 17, 30, 14.99),
(105, 40, 19, 25, 19.99),

-- November customer orders
(106, 41, 1, 50, 19.99),
(107, 41, 8, 20, 149.99),

(108, 42, 32, 20, 179.99),
(109, 42, 40, 25, 79.99),

(110, 43, 12, 100, 4.99),
(111, 43, 16, 60, 7.99),

(112, 44, 22, 40, 24.99),
(113, 44, 25, 30, 39.99),

(114, 45, 42, 60, 24.99),
(115, 45, 43, 25, 79.99),

(116, 46, 35, 8, 399.99),
(117, 46, 36, 40, 59.99),

(118, 47, 26, 20, 44.99),
(119, 47, 28, 35, 29.99),

(120, 48, 44, 30, 59.99),
(121, 48, 46, 40, 39.99),

(122, 49, 37, 20, 99.99),
(123, 49, 39, 15, 249.99),

(124, 50, 29, 30, 34.99),
(125, 50, 30, 40, 24.99);


SELECT * FROM CUSTOMERORDERITEM;
-- Verify record count
SELECT COUNT(*) AS TotalCustomerOrderItems
FROM CUSTOMERORDERITEM;

-- Verify record counts across all tables
SELECT 'CATEGORY' AS TableName, COUNT(*) AS TotalRecords
FROM CATEGORY
UNION ALL
SELECT 'WAREHOUSE', COUNT(*) FROM WAREHOUSE
UNION ALL
SELECT 'SUPPLIER', COUNT(*) FROM SUPPLIER
UNION ALL
SELECT 'CUSTOMER', COUNT(*) FROM CUSTOMER
UNION ALL
SELECT 'PRODUCT', COUNT(*) FROM PRODUCT
UNION ALL
SELECT 'INVENTORY', COUNT(*) FROM INVENTORY
UNION ALL
SELECT 'PURCHASEORDER', COUNT(*) FROM PURCHASEORDER
UNION ALL
SELECT 'CUSTOMERORDER', COUNT(*) FROM CUSTOMERORDER
UNION ALL
SELECT 'PURCHASEORDERITEM', COUNT(*) FROM PURCHASEORDERITEM
UNION ALL
SELECT 'CUSTOMERORDERITEM', COUNT(*) FROM CUSTOMERORDERITEM;

-- Calculate total records in the database
SELECT
    (SELECT COUNT(*) FROM CATEGORY) +
    (SELECT COUNT(*) FROM WAREHOUSE) +
    (SELECT COUNT(*) FROM SUPPLIER) +
    (SELECT COUNT(*) FROM CUSTOMER) +
    (SELECT COUNT(*) FROM PRODUCT) +
    (SELECT COUNT(*) FROM INVENTORY) +
    (SELECT COUNT(*) FROM PURCHASEORDER) +
    (SELECT COUNT(*) FROM CUSTOMERORDER) +
    (SELECT COUNT(*) FROM PURCHASEORDERITEM) +
    (SELECT COUNT(*) FROM CUSTOMERORDERITEM)
    AS TotalDatabaseRecords;
    
SELECT ProductID, WarehouseID, COUNT(*) AS DuplicateCount
FROM INVENTORY
GROUP BY ProductID, WarehouseID
HAVING COUNT(*) > 1;

SELECT *
FROM INVENTORY
WHERE Quantity < 0 OR Quantity IS NULL;

SELECT PO.PurchaseOrderID
FROM PURCHASEORDER PO
LEFT JOIN PURCHASEORDERITEM POI
ON PO.PurchaseOrderID = POI.PurchaseOrderID
WHERE POI.PurchaseOrderItemID IS NULL;

SELECT CO.CustomerOrderID
FROM CUSTOMERORDER CO
LEFT JOIN CUSTOMERORDERITEM COI
ON CO.CustomerOrderID = COI.CustomerOrderID
WHERE COI.CustomerOrderItemID IS NULL;

SELECT *
FROM PURCHASEORDERITEM
WHERE Quantity <= 0 OR UnitPrice < 0
   OR Quantity IS NULL OR UnitPrice IS NULL;
   
SELECT *
FROM CUSTOMERORDERITEM
WHERE Quantity <= 0 OR UnitPrice < 0
   OR Quantity IS NULL OR UnitPrice IS NULL;
   
SHOW CREATE TABLE INVENTORY;

-- Check for invalid purchase order statuses
SELECT *
FROM PURCHASEORDER
WHERE Status NOT IN
('Pending', 'Ordered', 'Received', 'Cancelled')
OR Status IS NULL;

-- Check for invalid customer order statuses
SELECT *
FROM CUSTOMERORDER
WHERE Status NOT IN
('Pending', 'Processing', 'Completed', 'Cancelled')
OR Status IS NULL;
#Query 1: Low-Stock Product Identification
SELECT
    P.ProductID,
    P.ProductName,
    P.ReorderThreshold,
    COALESCE(SUM(I.Quantity), 0) AS TotalStock,
    P.ReorderThreshold - COALESCE(SUM(I.Quantity), 0)
        AS StockShortage
FROM PRODUCT P
LEFT JOIN INVENTORY I
    ON P.ProductID = I.ProductID
GROUP BY
    P.ProductID,
    P.ProductName,
    P.ReorderThreshold
HAVING
    COALESCE(SUM(I.Quantity), 0) < P.ReorderThreshold
ORDER BY StockShortage DESC, P.ProductID;

#Query 2: Inventory Value by Warehouse
SELECT
    W.WarehouseID,
    W.WarehouseName,
    COUNT(DISTINCT I.ProductID) AS TotalProducts,
    COALESCE(SUM(I.Quantity), 0) AS TotalUnits,
    COALESCE(SUM(I.Quantity * P.UnitPrice), 0)
        AS InventoryValue
FROM WAREHOUSE W
LEFT JOIN INVENTORY I
    ON W.WarehouseID = I.WarehouseID
LEFT JOIN PRODUCT P
    ON I.ProductID = P.ProductID
GROUP BY
    W.WarehouseID,
    W.WarehouseName
ORDER BY InventoryValue DESC;

#Query 3: Top Five Best-Selling Products
SELECT
    P.ProductID,
    P.ProductName,
    C.CategoryName,
    SUM(COI.Quantity) AS TotalUnitsSold,
    SUM(COI.Quantity * COI.UnitPrice) AS TotalSalesValue
FROM PRODUCT P
INNER JOIN CATEGORY C
    ON P.CategoryID = C.CategoryID
INNER JOIN CUSTOMERORDERITEM COI
    ON P.ProductID = COI.ProductID
INNER JOIN CUSTOMERORDER CO
    ON COI.CustomerOrderID = CO.CustomerOrderID
WHERE CO.Status = 'Completed'
GROUP BY
    P.ProductID,
    P.ProductName,
    C.CategoryName
ORDER BY TotalUnitsSold DESC, P.ProductID
LIMIT 5;

#Query 4: Supplier Purchase Order Analysis
SELECT
    S.SupplierID,
    S.SupplierName,
    COUNT(DISTINCT PO.PurchaseOrderID) AS TotalOrders,
    SUM(POI.Quantity) AS TotalUnitsPurchased,
    SUM(POI.Quantity * POI.UnitPrice) AS TotalPurchaseValue
FROM SUPPLIER S
INNER JOIN PURCHASEORDER PO
    ON S.SupplierID = PO.SupplierID
INNER JOIN PURCHASEORDERITEM POI
    ON PO.PurchaseOrderID = POI.PurchaseOrderID
WHERE PO.Status = 'Received'
GROUP BY
    S.SupplierID,
    S.SupplierName
ORDER BY TotalPurchaseValue DESC, S.SupplierID;





#Query 5: Monthly Customer Order Analysis
SELECT
    DATE_FORMAT(CO.OrderDate, '%Y-%m') AS OrderMonth,
    COUNT(DISTINCT CO.CustomerOrderID) AS TotalOrders,
    SUM(COI.Quantity) AS TotalUnitsOrdered,
    SUM(COI.Quantity * COI.UnitPrice) AS TotalOrderValue,
    ROUND(
        SUM(COI.Quantity * COI.UnitPrice) /
        COUNT(DISTINCT CO.CustomerOrderID), 2
    ) AS AverageOrderValue
FROM CUSTOMERORDER CO
INNER JOIN CUSTOMERORDERITEM COI
    ON CO.CustomerOrderID = COI.CustomerOrderID
WHERE CO.Status <> 'Cancelled'
GROUP BY DATE_FORMAT(CO.OrderDate, '%Y-%m')
ORDER BY OrderMonth;






#Query 6: Customer Order History
SELECT
    C.CustomerID,
    C.CustomerName,
    CO.CustomerOrderID,
    CO.OrderDate,
    CO.Status,
    P.ProductName,
    COI.Quantity,
    COI.UnitPrice,
    COI.Quantity * COI.UnitPrice AS ItemTotal
FROM CUSTOMER C
INNER JOIN CUSTOMERORDER CO
    ON C.CustomerID = CO.CustomerID
INNER JOIN CUSTOMERORDERITEM COI
    ON CO.CustomerOrderID = COI.CustomerOrderID
INNER JOIN PRODUCT P
    ON COI.ProductID = P.ProductID
WHERE C.CustomerID = 1
ORDER BY CO.OrderDate DESC,
         CO.CustomerOrderID,
         P.ProductName;
         
#Query 7: Pending and Processing Customer Orders
SELECT
    CO.CustomerOrderID,
    C.CustomerName,
    CO.OrderDate,
    CO.Status,
    SUM(COI.Quantity) AS TotalUnitsOrdered,
    SUM(COI.Quantity * COI.UnitPrice) AS TotalOrderValue
FROM CUSTOMERORDER CO
INNER JOIN CUSTOMER C
    ON CO.CustomerID = C.CustomerID
INNER JOIN CUSTOMERORDERITEM COI
    ON CO.CustomerOrderID = COI.CustomerOrderID
WHERE CO.Status IN ('Pending', 'Processing')
GROUP BY
    CO.CustomerOrderID,
    C.CustomerName,
    CO.OrderDate,
    CO.Status
ORDER BY CO.OrderDate ASC, CO.CustomerOrderID;

