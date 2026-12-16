-- Data-integrity tests. Run each invalid statement separately and expect rejection.
USE ShopSphere;
-- PASS expected: CHECK rejects negative product price.
-- INSERT INTO Products(product_name,category_id,price,stock,reorder_level,is_active) VALUES('Bad price',1,-1,2,1,1);
-- PASS expected: CHECK rejects negative stock.
-- INSERT INTO Products(product_name,category_id,price,stock,reorder_level,is_active) VALUES('Bad stock',1,10,-2,1,1);
-- PASS expected: FK rejects nonexistent category.
-- INSERT INTO Products(product_name,category_id,price,stock,reorder_level,is_active) VALUES('Bad FK',9999,10,2,1,1);
-- PASS expected: FK rejects order for missing customer.
-- INSERT INTO Orders(customer_id,order_date,status) VALUES(9999,NOW(),'Pending');
-- PASS expected: UNIQUE rejects duplicate category name.
-- INSERT INTO Categories(category_name) VALUES('Electronics');
-- PASS expected: FK/restrict protects referenced historical customer deletion.
-- DELETE FROM Customers WHERE customer_id=1;
-- Valid boundary check examples:
SELECT COUNT(*) AS zero_stock_products FROM Products WHERE stock=0;
SELECT COUNT(*) AS inactive_products FROM Products WHERE is_active=0;
SELECT COUNT(*) AS low_stock_products FROM Products WHERE stock<=reorder_level;
SELECT COUNT(*) AS customers_without_orders FROM Customers c WHERE NOT EXISTS(SELECT 1 FROM Orders o WHERE o.customer_id=c.customer_id);
SELECT COUNT(*) AS customers_with_multiple_orders FROM (SELECT customer_id FROM Orders GROUP BY customer_id HAVING COUNT(*)>1) x;
-- Referential actions are ON UPDATE CASCADE, ON DELETE RESTRICT (protect historical data).
-- Returns use composite FK (order_id, product_id) to ensure the returned product was in that order.
-- Cross-row cumulative return quantity is an application/query validation, not a simple CHECK.
