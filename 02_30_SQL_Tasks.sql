-- ShopSphere SQL Task Bank (MySQL 8.0+). Run after 01_schema_and_data.sql.
USE ShopSphere;
-- Task 1: CREATE DATABASE/tables: implemented in 01_schema_and_data.sql.
-- Task 2: Referentially valid sample data: seeded in 01_schema_and_data.sql.
-- Task 3: Products warranty_months ALTER ADD and MODIFY: in setup script.
-- Task 4: Simulated inventory replenishment; transaction rollback leaves baseline unchanged.
START TRANSACTION; UPDATE Products SET stock=stock+10 WHERE product_id IN (1,2,3); SELECT product_id,stock FROM Products WHERE product_id IN (1,2,3); ROLLBACK;
-- Task 5: Safe order status update demonstration; rollback after observing.
START TRANSACTION; UPDATE Orders SET status='Confirmed' WHERE order_id=3; SELECT order_id,status FROM Orders WHERE order_id=3; ROLLBACK;
-- Task 6: disposable isolated customer; insert then delete, no dependent order.
START TRANSACTION; INSERT INTO Customers(customer_name,email,registration_date) VALUES('Disposable QA','qa-disposable@example.com',CURRENT_DATE); SET @qa_id=LAST_INSERT_ID(); SELECT * FROM Customers WHERE customer_id=@qa_id; DELETE FROM Customers WHERE customer_id=@qa_id; ROLLBACK;
-- Task 7
SELECT product_name,price,stock FROM Products WHERE is_active=1 ORDER BY price DESC;
-- Task 8
SELECT product_id,product_name,stock,reorder_level FROM Products WHERE stock<=reorder_level ORDER BY stock;
-- Task 9
SELECT * FROM Customers WHERE registration_date BETWEEN '2025-01-01' AND '2025-06-30' ORDER BY registration_date;
-- Task 10
SELECT order_id,customer_id,status FROM Orders WHERE status IN ('Pending','Cancelled','Delivered');
-- Task 11
SELECT product_id,product_name,price FROM Products WHERE price BETWEEN 500 AND 1500 ORDER BY price;
-- Task 12
SELECT COUNT(*) total_products,SUM(is_active=1) active_products FROM Products;
-- Task 13
SELECT AVG(price) average_price,MIN(price) minimum_price,MAX(price) maximum_price FROM Products;
-- Task 14
SELECT c.customer_id,c.customer_name,COUNT(o.order_id) order_count FROM Customers c LEFT JOIN Orders o ON o.customer_id=c.customer_id GROUP BY c.customer_id,c.customer_name ORDER BY order_count DESC;
-- Task 15: qualifying sales = delivered orders only; canceled and non-delivered excluded.
SELECT p.product_id,p.product_name,COALESCE(SUM(CASE WHEN o.status='Delivered' THEN oi.quantity ELSE 0 END),0) quantity_sold FROM Products p LEFT JOIN Order_Items oi ON oi.product_id=p.product_id LEFT JOIN Orders o ON o.order_id=oi.order_id GROUP BY p.product_id,p.product_name;
-- Task 16: delivered merchandise revenue, excluding shipping; net returns not subtracted because returns status is not a monetary refund record.
SELECT c.category_id,c.category_name,SUM(oi.quantity*oi.unit_price) delivered_merchandise_revenue FROM Categories c JOIN Products p ON p.category_id=c.category_id JOIN Order_Items oi ON oi.product_id=p.product_id JOIN Orders o ON o.order_id=oi.order_id WHERE o.status='Delivered' GROUP BY c.category_id,c.category_name;
-- Task 17
SELECT c.customer_id,c.customer_name,COUNT(o.order_id) order_count FROM Customers c JOIN Orders o ON o.customer_id=c.customer_id GROUP BY c.customer_id,c.customer_name HAVING COUNT(o.order_id)>1;
-- Task 18
SELECT o.order_id,c.customer_name,o.order_date,o.status FROM Orders o JOIN Customers c ON c.customer_id=o.customer_id ORDER BY o.order_date;
-- Task 19
SELECT oi.order_id,p.product_name,oi.quantity,oi.unit_price FROM Order_Items oi JOIN Products p ON p.product_id=oi.product_id ORDER BY oi.order_id;
-- Task 20
SELECT c.* FROM Customers c LEFT JOIN Orders o ON o.customer_id=c.customer_id WHERE o.order_id IS NULL;
-- Task 21
SELECT p.* FROM Products p LEFT JOIN Order_Items oi ON oi.product_id=p.product_id WHERE oi.order_item_id IS NULL;
-- Task 22
SELECT product_id,product_name,price FROM Products WHERE price>(SELECT AVG(price) FROM Products);
-- Task 23: qualifying order merchandise value > 1000, excluding shipping and subtracting order discount.
SELECT c.customer_id,c.customer_name,o.order_id,SUM(oi.quantity*oi.unit_price)-o.discount_amount qualifying_value FROM Customers c JOIN Orders o ON o.customer_id=c.customer_id JOIN Order_Items oi ON oi.order_id=o.order_id GROUP BY c.customer_id,c.customer_name,o.order_id,o.discount_amount HAVING qualifying_value>1000;
-- Task 24
SELECT o.order_id,o.status FROM Orders o WHERE NOT EXISTS (SELECT 1 FROM Payments p WHERE p.order_id=o.order_id AND p.payment_status='Successful');
-- Task 25: delivered merchandise revenue, gross before discounts and returns.
SELECT p.product_id,p.product_name,SUM(oi.quantity*oi.unit_price) qualifying_revenue FROM Products p JOIN Order_Items oi ON oi.product_id=p.product_id JOIN Orders o ON o.order_id=oi.order_id WHERE o.status='Delivered' GROUP BY p.product_id,p.product_name ORDER BY qualifying_revenue DESC LIMIT 5;
-- Task 26
SELECT DATE_FORMAT(o.order_date,'%Y-%m') sales_month,SUM(oi.quantity*oi.unit_price) delivered_merchandise_revenue FROM Orders o JOIN Order_Items oi ON oi.order_id=o.order_id WHERE o.status='Delivered' AND o.order_date>='2025-01-01' AND o.order_date<'2026-01-01' GROUP BY DATE_FORMAT(o.order_date,'%Y-%m') ORDER BY sales_month;
-- Task 27
SELECT c.customer_id,c.customer_name,COUNT(DISTINCT DATE_FORMAT(o.order_date,'%Y-%m')) distinct_order_months FROM Customers c JOIN Orders o ON o.customer_id=c.customer_id GROUP BY c.customer_id,c.customer_name HAVING COUNT(DISTINCT DATE_FORMAT(o.order_date,'%Y-%m'))>1;
-- Task 28: view created in setup; use it.
SELECT * FROM vw_order_summary ORDER BY order_id;
-- Task 29: portable relational equivalent using JOIN (works across MySQL 8.0 releases).
SELECT DISTINCT c.customer_id FROM Customers c JOIN Orders o ON o.customer_id=c.customer_id WHERE c.city IN ('Patiala','Chandigarh');
-- Task 30: see 03_security_grant_revoke.sql; execute as admin, then test by connecting as limited user.
