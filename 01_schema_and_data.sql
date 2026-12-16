-- ShopSphere final schema and sample data | MySQL 8.0+
-- WARNING: Drops and recreates ShopSphere. Back up existing data first.
DROP DATABASE IF EXISTS ShopSphere;
CREATE DATABASE ShopSphere CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE ShopSphere;

CREATE TABLE Customers (
 customer_id INT AUTO_INCREMENT PRIMARY KEY, customer_name VARCHAR(100) NOT NULL,
 email VARCHAR(150) UNIQUE, phone VARCHAR(20), city VARCHAR(60), registration_date DATE NOT NULL
) ENGINE=InnoDB;
CREATE TABLE Categories (
 category_id INT AUTO_INCREMENT PRIMARY KEY, category_name VARCHAR(100) NOT NULL UNIQUE,
 description VARCHAR(255)
) ENGINE=InnoDB;
CREATE TABLE Products (
 product_id INT AUTO_INCREMENT PRIMARY KEY, product_name VARCHAR(150) NOT NULL,
 category_id INT NOT NULL, description VARCHAR(255), price DECIMAL(10,2) NOT NULL,
 stock INT NOT NULL DEFAULT 0, reorder_level INT NOT NULL DEFAULT 5, is_active BOOLEAN NOT NULL DEFAULT TRUE,
 CONSTRAINT fk_products_category FOREIGN KEY(category_id) REFERENCES Categories(category_id) ON UPDATE CASCADE ON DELETE RESTRICT,
 CONSTRAINT chk_product_price CHECK(price >= 0), CONSTRAINT chk_product_stock CHECK(stock >= 0),
 CONSTRAINT chk_product_reorder CHECK(reorder_level >= 0)
) ENGINE=InnoDB;
CREATE TABLE Orders (
 order_id INT AUTO_INCREMENT PRIMARY KEY, customer_id INT NOT NULL, order_date DATETIME NOT NULL,
 status VARCHAR(20) NOT NULL, shipping_fee DECIMAL(10,2) NOT NULL DEFAULT 0,
 discount_amount DECIMAL(10,2) NOT NULL DEFAULT 0,
 CONSTRAINT fk_orders_customer FOREIGN KEY(customer_id) REFERENCES Customers(customer_id) ON UPDATE CASCADE ON DELETE RESTRICT,
 CONSTRAINT chk_order_status CHECK(status IN ('Pending','Confirmed','Shipped','Delivered','Cancelled')),
 CONSTRAINT chk_shipping CHECK(shipping_fee >= 0), CONSTRAINT chk_discount CHECK(discount_amount >= 0)
) ENGINE=InnoDB;
CREATE TABLE Order_Items (
 order_item_id INT AUTO_INCREMENT PRIMARY KEY, order_id INT NOT NULL, product_id INT NOT NULL,
 quantity INT NOT NULL, unit_price DECIMAL(10,2) NOT NULL,
 UNIQUE KEY uq_order_product(order_id,product_id),
 CONSTRAINT fk_items_order FOREIGN KEY(order_id) REFERENCES Orders(order_id) ON UPDATE CASCADE ON DELETE RESTRICT,
 CONSTRAINT fk_items_product FOREIGN KEY(product_id) REFERENCES Products(product_id) ON UPDATE CASCADE ON DELETE RESTRICT,
 CONSTRAINT chk_item_quantity CHECK(quantity > 0), CONSTRAINT chk_item_price CHECK(unit_price >= 0)
) ENGINE=InnoDB;
CREATE TABLE Payments (
 payment_id INT AUTO_INCREMENT PRIMARY KEY, order_id INT NOT NULL, payment_date DATETIME NULL,
 amount DECIMAL(10,2) NOT NULL, payment_method VARCHAR(30) NOT NULL, payment_status VARCHAR(20) NOT NULL,
 transaction_reference VARCHAR(100) UNIQUE,
 CONSTRAINT fk_payments_order FOREIGN KEY(order_id) REFERENCES Orders(order_id) ON UPDATE CASCADE ON DELETE RESTRICT,
 CONSTRAINT chk_payment_amount CHECK(amount > 0),
 CONSTRAINT chk_payment_status CHECK(payment_status IN ('Pending','Successful','Failed','Refunded'))
) ENGINE=InnoDB;
CREATE TABLE Shipments (
 shipment_id INT AUTO_INCREMENT PRIMARY KEY, order_id INT NOT NULL, courier_name VARCHAR(100),
 tracking_number VARCHAR(100) UNIQUE, shipped_at DATETIME NULL, delivered_at DATETIME NULL,
 shipment_status VARCHAR(30) NOT NULL,
 CONSTRAINT fk_shipments_order FOREIGN KEY(order_id) REFERENCES Orders(order_id) ON UPDATE CASCADE ON DELETE RESTRICT,
 CONSTRAINT chk_shipment_status CHECK(shipment_status IN ('Pending','Shipped','In Transit','Delivered','Returned'))
) ENGINE=InnoDB;
CREATE TABLE Returns (
 return_id INT AUTO_INCREMENT PRIMARY KEY, order_id INT NOT NULL, product_id INT NOT NULL,
 return_quantity INT NOT NULL, return_date DATE NOT NULL, reason VARCHAR(255) NOT NULL,
 return_status VARCHAR(30) NOT NULL,
 CONSTRAINT fk_returns_order_product FOREIGN KEY(order_id,product_id) REFERENCES Order_Items(order_id,product_id) ON UPDATE CASCADE ON DELETE RESTRICT,
 CONSTRAINT chk_return_qty CHECK(return_quantity > 0),
 CONSTRAINT chk_return_status CHECK(return_status IN ('Requested','Approved','Rejected','Completed'))
) ENGINE=InnoDB;

INSERT INTO Categories(category_name,description) VALUES
('Electronics','Electronic devices and accessories'),
('Books','Printed and digital reading'),
('Home Appliances','Useful household equipment'),
('Fashion','Clothing and accessories'),
('Sports','Fitness and outdoor goods');

INSERT INTO Customers(customer_name,email,phone,city,registration_date) VALUES
('Customer 01','customer01@example.com','9876500001','Patiala','2025-02-02'),
('Customer 02','customer02@example.com','9876500002','Chandigarh','2025-03-03'),
('Customer 03','customer03@example.com','9876500003','Delhi','2025-04-04'),
('Customer 04','customer04@example.com','9876500004','Mumbai','2025-05-05'),
('Customer 05','customer05@example.com','9876500005','Pune','2025-06-06'),
('Customer 06','customer06@example.com','9876500006','Jaipur','2025-07-07'),
('Customer 07','customer07@example.com','9876500007','Bengaluru','2025-08-08'),
('Customer 08','customer08@example.com','9876500008','Hyderabad','2025-09-09'),
('Customer 09','customer09@example.com','9876500009','Kolkata','2025-10-10'),
('Customer 10','customer10@example.com','9876500010','Amritsar','2025-11-11'),
('Customer 11','customer11@example.com','9876500011','Patiala','2025-12-12'),
('Customer 12','customer12@example.com','9876500012','Chandigarh','2025-01-13'),
('Customer 13','customer13@example.com','9876500013','Delhi','2025-02-14'),
('Customer 14','customer14@example.com','9876500014','Mumbai','2025-03-15'),
('Customer 15','customer15@example.com','9876500015','Pune','2025-04-16'),
('Customer 16','customer16@example.com','9876500016','Jaipur','2025-05-17'),
('Customer 17','customer17@example.com','9876500017','Bengaluru','2025-06-18'),
('Customer 18','customer18@example.com','9876500018','Hyderabad','2025-07-19'),
('Customer 19','customer19@example.com','9876500019','Kolkata','2025-08-20'),
('Customer 20','customer20@example.com','9876500020','Amritsar','2025-09-21');

INSERT INTO Products(product_name,category_id,description,price,stock,reorder_level,is_active) VALUES
('Product 01',1,'ShopSphere catalog item 01',237.49,0,6,1),
('Product 02',2,'ShopSphere catalog item 02',274.99,2,7,1),
('Product 03',3,'ShopSphere catalog item 03',312.49,4,8,1),
('Product 04',4,'ShopSphere catalog item 04',349.99,8,9,1),
('Product 05',5,'ShopSphere catalog item 05',387.49,25,10,1),
('Product 06',1,'ShopSphere catalog item 06',424.99,0,5,1),
('Product 07',2,'ShopSphere catalog item 07',462.49,2,6,1),
('Product 08',3,'ShopSphere catalog item 08',499.99,4,7,1),
('Product 09',4,'ShopSphere catalog item 09',537.49,8,8,0),
('Product 10',5,'ShopSphere catalog item 10',574.99,25,9,1),
('Product 11',1,'ShopSphere catalog item 11',612.49,0,10,1),
('Product 12',2,'ShopSphere catalog item 12',649.99,2,5,1),
('Product 13',3,'ShopSphere catalog item 13',687.49,4,6,1),
('Product 14',4,'ShopSphere catalog item 14',724.99,8,7,1),
('Product 15',5,'ShopSphere catalog item 15',762.49,25,8,1),
('Product 16',1,'ShopSphere catalog item 16',799.99,0,9,1),
('Product 17',2,'ShopSphere catalog item 17',837.49,2,10,1),
('Product 18',3,'ShopSphere catalog item 18',874.99,4,5,1),
('Product 19',4,'ShopSphere catalog item 19',912.49,8,6,0),
('Product 20',5,'ShopSphere catalog item 20',949.99,25,7,1),
('Product 21',1,'ShopSphere catalog item 21',987.49,0,8,1),
('Product 22',2,'ShopSphere catalog item 22',1024.99,2,9,1),
('Product 23',3,'ShopSphere catalog item 23',1062.49,4,10,1),
('Product 24',4,'ShopSphere catalog item 24',1099.99,8,5,1),
('Product 25',5,'ShopSphere catalog item 25',1137.49,25,6,1),
('Product 26',1,'ShopSphere catalog item 26',1174.99,0,7,1),
('Product 27',2,'ShopSphere catalog item 27',1212.49,2,8,1),
('Product 28',3,'ShopSphere catalog item 28',1249.99,4,9,1),
('Product 29',4,'ShopSphere catalog item 29',1287.49,8,10,0),
('Product 30',5,'ShopSphere catalog item 30',1324.99,25,5,1);

INSERT INTO Orders(customer_id,order_date,status,shipping_fee,discount_amount) VALUES
(1,'2025-02-02 11:15:00','Delivered',9.99,5.00),
(2,'2025-03-03 12:15:00','Delivered',9.99,10.00),
(3,'2025-04-04 13:15:00','Confirmed',0,15.00),
(4,'2025-05-05 14:15:00','Pending',9.99,0.00),
(5,'2025-06-06 15:15:00','Cancelled',9.99,5.00),
(6,'2025-07-07 16:15:00','Shipped',0,10.00),
(7,'2025-08-08 17:15:00','Delivered',9.99,15.00),
(8,'2025-09-09 10:15:00','Delivered',9.99,0.00),
(9,'2025-10-10 11:15:00','Confirmed',0,5.00),
(10,'2025-11-11 12:15:00','Pending',9.99,10.00),
(11,'2025-12-12 13:15:00','Cancelled',9.99,15.00),
(12,'2025-01-13 14:15:00','Shipped',0,0.00),
(13,'2025-02-14 15:15:00','Delivered',9.99,5.00),
(14,'2025-03-15 16:15:00','Delivered',9.99,10.00),
(15,'2025-04-16 17:15:00','Confirmed',0,15.00),
(16,'2025-05-17 10:15:00','Pending',9.99,0.00),
(17,'2025-06-18 11:15:00','Cancelled',9.99,5.00),
(18,'2025-07-19 12:15:00','Shipped',0,10.00),
(19,'2025-08-20 13:15:00','Delivered',9.99,15.00),
(20,'2025-09-21 14:15:00','Delivered',9.99,0.00),
(1,'2025-10-22 15:15:00','Confirmed',0,5.00),
(2,'2025-11-23 16:15:00','Pending',9.99,10.00),
(3,'2025-12-24 17:15:00','Cancelled',9.99,15.00),
(4,'2025-01-25 10:15:00','Shipped',0,0.00),
(5,'2025-02-26 11:15:00','Delivered',9.99,5.00),
(6,'2025-03-27 12:15:00','Delivered',9.99,10.00),
(7,'2025-04-01 13:15:00','Confirmed',0,15.00),
(8,'2025-05-02 14:15:00','Pending',9.99,0.00),
(9,'2025-06-03 15:15:00','Cancelled',9.99,5.00),
(10,'2025-07-04 16:15:00','Shipped',0,10.00),
(11,'2025-08-05 17:15:00','Delivered',9.99,15.00),
(12,'2025-09-06 10:15:00','Delivered',9.99,0.00),
(13,'2025-10-07 11:15:00','Confirmed',0,5.00),
(14,'2025-11-08 12:15:00','Pending',9.99,10.00),
(15,'2025-12-09 13:15:00','Cancelled',9.99,15.00),
(16,'2025-01-10 14:15:00','Shipped',0,0.00),
(17,'2025-02-11 15:15:00','Delivered',9.99,5.00),
(18,'2025-03-12 16:15:00','Delivered',9.99,10.00),
(19,'2025-04-13 17:15:00','Confirmed',0,15.00),
(20,'2025-05-14 10:15:00','Pending',9.99,0.00);

INSERT INTO Order_Items(order_id,product_id,quantity,unit_price) VALUES
(1,2,2,274.99),
(1,3,3,312.49),
(2,4,3,349.99),
(2,5,1,387.49),
(3,6,1,424.99),
(3,7,2,462.49),
(4,8,2,499.99),
(4,9,3,537.49),
(5,10,3,574.99),
(5,11,1,612.49),
(6,12,1,649.99),
(6,13,2,687.49),
(7,14,2,724.99),
(7,15,3,762.49),
(8,16,3,799.99),
(8,17,1,837.49),
(9,18,1,874.99),
(9,19,2,912.49),
(10,20,2,949.99),
(10,21,3,987.49),
(11,22,3,1024.99),
(11,23,1,1062.49),
(12,24,1,1099.99),
(12,25,2,1137.49),
(13,26,2,1174.99),
(13,27,3,1212.49),
(14,28,3,1249.99),
(14,29,1,1287.49),
(15,30,1,1324.99),
(15,1,2,237.49),
(16,2,2,274.99),
(16,3,3,312.49),
(17,4,3,349.99),
(17,5,1,387.49),
(18,6,1,424.99),
(18,7,2,462.49),
(19,8,2,499.99),
(19,9,3,537.49),
(20,10,3,574.99),
(20,11,1,612.49),
(21,12,1,649.99),
(21,13,2,687.49),
(22,14,2,724.99),
(22,15,3,762.49),
(23,16,3,799.99),
(23,17,1,837.49),
(24,18,1,874.99),
(24,19,2,912.49),
(25,20,2,949.99),
(25,21,3,987.49),
(26,22,3,1024.99),
(26,23,1,1062.49),
(27,24,1,1099.99),
(27,25,2,1137.49),
(28,26,2,1174.99),
(28,27,3,1212.49),
(29,28,3,1249.99),
(29,29,1,1287.49),
(30,30,1,1324.99),
(30,1,2,237.49),
(31,2,2,274.99),
(31,3,3,312.49),
(32,4,3,349.99),
(32,5,1,387.49),
(33,6,1,424.99),
(33,7,2,462.49),
(34,8,2,499.99),
(34,9,3,537.49),
(35,10,3,574.99),
(35,11,1,612.49),
(36,12,1,649.99),
(36,13,2,687.49),
(37,14,2,724.99),
(37,15,3,762.49),
(38,16,3,799.99),
(38,17,1,837.49),
(39,18,1,874.99),
(39,19,2,912.49),
(40,20,2,949.99),
(40,21,3,987.49);

INSERT INTO Payments(order_id,payment_date,amount,payment_method,payment_status,transaction_reference) VALUES
(1,'2025-02-02 12:00:00',512.5,'UPI','Pending','TXN00001'),
(2,'2025-03-03 12:00:00',525.0,'NetBanking','Failed','TXN00002'),
(3,'2025-04-04 12:00:00',537.5,'Wallet','Successful','TXN00003'),
(4,'2025-05-05 12:00:00',550.0,'Card','Successful','TXN00004'),
(5,'2025-06-06 12:00:00',562.5,'UPI','Pending','TXN00005'),
(6,'2025-07-07 12:00:00',575.0,'NetBanking','Failed','TXN00006'),
(7,'2025-08-08 12:00:00',587.5,'Wallet','Successful','TXN00007'),
(8,'2025-09-09 12:00:00',600.0,'Card','Successful','TXN00008'),
(9,'2025-10-10 12:00:00',612.5,'UPI','Pending','TXN00009'),
(10,'2025-11-11 12:00:00',625.0,'NetBanking','Failed','TXN00010'),
(11,'2025-12-12 12:00:00',637.5,'Wallet','Successful','TXN00011'),
(12,'2025-01-13 12:00:00',650.0,'Card','Successful','TXN00012'),
(13,'2025-02-14 12:00:00',662.5,'UPI','Pending','TXN00013'),
(14,'2025-03-15 12:00:00',675.0,'NetBanking','Failed','TXN00014'),
(15,'2025-04-16 12:00:00',687.5,'Wallet','Successful','TXN00015'),
(16,'2025-05-17 12:00:00',700.0,'Card','Successful','TXN00016'),
(17,'2025-06-18 12:00:00',712.5,'UPI','Pending','TXN00017'),
(18,'2025-07-19 12:00:00',725.0,'NetBanking','Failed','TXN00018'),
(19,'2025-08-20 12:00:00',737.5,'Wallet','Successful','TXN00019'),
(20,'2025-09-21 12:00:00',750.0,'Card','Successful','TXN00020'),
(21,'2025-10-22 12:00:00',762.5,'UPI','Pending','TXN00021'),
(22,'2025-11-23 12:00:00',775.0,'NetBanking','Failed','TXN00022'),
(23,'2025-12-24 12:00:00',787.5,'Wallet','Successful','TXN00023'),
(24,'2025-01-25 12:00:00',800.0,'Card','Successful','TXN00024'),
(25,'2025-02-26 12:00:00',812.5,'UPI','Pending','TXN00025'),
(26,'2025-03-27 12:00:00',825.0,'NetBanking','Failed','TXN00026'),
(27,'2025-04-01 12:00:00',837.5,'Wallet','Successful','TXN00027'),
(28,'2025-05-02 12:00:00',850.0,'Card','Successful','TXN00028'),
(29,'2025-06-03 12:00:00',862.5,'UPI','Pending','TXN00029'),
(30,'2025-07-04 12:00:00',875.0,'NetBanking','Failed','TXN00030'),
(31,'2025-08-05 12:00:00',887.5,'Wallet','Successful','TXN00031'),
(32,'2025-09-06 12:00:00',900.0,'Card','Successful','TXN00032'),
(33,'2025-10-07 12:00:00',912.5,'UPI','Pending','TXN00033'),
(34,'2025-11-08 12:00:00',925.0,'NetBanking','Failed','TXN00034'),
(35,'2025-12-09 12:00:00',937.5,'Wallet','Successful','TXN00035'),
(36,'2025-01-10 12:00:00',950.0,'Card','Successful','TXN00036'),
(37,'2025-02-11 12:00:00',962.5,'UPI','Pending','TXN00037'),
(38,'2025-03-12 12:00:00',975.0,'NetBanking','Failed','TXN00038'),
(39,'2025-04-13 12:00:00',987.5,'Wallet','Successful','TXN00039'),
(40,'2025-05-14 12:00:00',1000.0,'Card','Successful','TXN00040');

INSERT INTO Shipments(order_id,courier_name,tracking_number,shipped_at,delivered_at,shipment_status) VALUES
(1,'Courier 2','TRACK00001','2025-02-02 09:00:00',NULL,'Shipped'),
(2,'Courier 3','TRACK00002','2025-03-03 09:00:00',NULL,'In Transit'),
(3,'Courier 1','TRACK00003',NULL,NULL,'Pending'),
(4,'Courier 2','TRACK00004','2025-05-05 09:00:00',NULL,'Returned'),
(5,'Courier 3','TRACK00005','2025-06-06 09:00:00','2025-06-06 17:00:00','Delivered'),
(6,'Courier 1','TRACK00006','2025-07-07 09:00:00',NULL,'Shipped'),
(7,'Courier 2','TRACK00007','2025-08-08 09:00:00',NULL,'In Transit'),
(8,'Courier 3','TRACK00008',NULL,NULL,'Pending'),
(9,'Courier 1','TRACK00009','2025-10-10 09:00:00',NULL,'Returned'),
(10,'Courier 2','TRACK00010','2025-11-11 09:00:00','2025-11-11 17:00:00','Delivered'),
(11,'Courier 3','TRACK00011','2025-12-12 09:00:00',NULL,'Shipped'),
(12,'Courier 1','TRACK00012','2025-01-13 09:00:00',NULL,'In Transit'),
(13,'Courier 2','TRACK00013',NULL,NULL,'Pending'),
(14,'Courier 3','TRACK00014','2025-03-15 09:00:00',NULL,'Returned'),
(15,'Courier 1','TRACK00015','2025-04-16 09:00:00','2025-04-16 17:00:00','Delivered'),
(16,'Courier 2','TRACK00016','2025-05-17 09:00:00',NULL,'Shipped'),
(17,'Courier 3','TRACK00017','2025-06-18 09:00:00',NULL,'In Transit'),
(18,'Courier 1','TRACK00018',NULL,NULL,'Pending'),
(19,'Courier 2','TRACK00019','2025-08-20 09:00:00',NULL,'Returned'),
(20,'Courier 3','TRACK00020','2025-09-21 09:00:00','2025-09-21 17:00:00','Delivered'),
(21,'Courier 1','TRACK00021','2025-10-22 09:00:00',NULL,'Shipped'),
(22,'Courier 2','TRACK00022','2025-11-23 09:00:00',NULL,'In Transit'),
(23,'Courier 3','TRACK00023',NULL,NULL,'Pending'),
(24,'Courier 1','TRACK00024','2025-01-25 09:00:00',NULL,'Returned'),
(25,'Courier 2','TRACK00025','2025-02-26 09:00:00','2025-02-26 17:00:00','Delivered');

INSERT INTO Returns(order_id,product_id,return_quantity,return_date,reason,return_status) VALUES
(1,2,1,'2025-02-02','Wrong item','Approved'),
(2,4,1,'2025-03-03','Not as expected','Rejected'),
(3,6,1,'2025-04-04','Damaged','Completed'),
(4,8,1,'2025-05-05','Wrong item','Requested'),
(5,10,1,'2025-06-06','Not as expected','Approved'),
(6,12,1,'2025-07-07','Damaged','Rejected'),
(7,14,1,'2025-08-08','Wrong item','Completed'),
(8,16,1,'2025-09-09','Not as expected','Requested'),
(9,18,1,'2025-10-10','Damaged','Approved'),
(10,20,1,'2025-11-11','Wrong item','Rejected');

-- Required meaningful schema modification (Task 3): warranty attribute.
ALTER TABLE Products ADD COLUMN warranty_months INT NOT NULL DEFAULT 0;
ALTER TABLE Products MODIFY COLUMN warranty_months INT NOT NULL DEFAULT 0 COMMENT 'Warranty duration in months';

CREATE VIEW vw_order_summary AS
SELECT o.order_id,c.customer_id,c.customer_name,o.order_date,o.status,
 COALESCE(SUM(oi.quantity*oi.unit_price),0) AS merchandise_total,
 o.discount_amount,o.shipping_fee,
 COALESCE(SUM(oi.quantity*oi.unit_price),0)-o.discount_amount+o.shipping_fee AS order_total
FROM Orders o JOIN Customers c ON c.customer_id=o.customer_id
LEFT JOIN Order_Items oi ON oi.order_id=o.order_id
GROUP BY o.order_id,c.customer_id,c.customer_name,o.order_date,o.status,o.discount_amount,o.shipping_fee;
CREATE VIEW vw_product_catalog AS
SELECT p.product_id,p.product_name,c.category_name,p.price,p.stock,p.reorder_level,p.is_active,
 p.warranty_months FROM Products p JOIN Categories c ON c.category_id=p.category_id;

-- Counts: Customers 20, Categories 5, Products 30, Orders 40,
-- Order_Items 80, Payments 40, Shipments 25, Returns 10.
SELECT 'Customers' table_name,COUNT(*) total FROM Customers UNION ALL
SELECT 'Categories',COUNT(*) FROM Categories UNION ALL SELECT 'Products',COUNT(*) FROM Products UNION ALL
SELECT 'Orders',COUNT(*) FROM Orders UNION ALL SELECT 'Order_Items',COUNT(*) FROM Order_Items UNION ALL
SELECT 'Payments',COUNT(*) FROM Payments UNION ALL SELECT 'Shipments',COUNT(*) FROM Shipments UNION ALL
SELECT 'Returns',COUNT(*) FROM Returns;
