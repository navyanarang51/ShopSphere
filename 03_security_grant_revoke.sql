-- Task 30 security demo. Execute as MySQL administrator; replace password before use.
-- Avoid granting global privileges. Create a scoped analyst account.
CREATE USER IF NOT EXISTS 'shopsphere_analyst'@'localhost' IDENTIFIED BY 'ChangeThis_Strong_2026!';
GRANT SELECT ON ShopSphere.vw_order_summary TO 'shopsphere_analyst'@'localhost';
GRANT SELECT ON ShopSphere.vw_product_catalog TO 'shopsphere_analyst'@'localhost';
SHOW GRANTS FOR 'shopsphere_analyst'@'localhost';
-- Verification: connect in a SECOND Workbench connection as shopsphere_analyst;
-- SELECT * FROM ShopSphere.vw_order_summary; should succeed;
-- SELECT * FROM ShopSphere.Customers; should be denied (no direct table grant).
-- Revoke one grant, then repeat test: view access should be denied.
REVOKE SELECT ON ShopSphere.vw_product_catalog FROM 'shopsphere_analyst'@'localhost';
SHOW GRANTS FOR 'shopsphere_analyst'@'localhost';
-- Optional cleanup after documenting: DROP USER 'shopsphere_analyst'@'localhost';
