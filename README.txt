ShopSphere final technical project bundle (MySQL 8.0+)

FILES
01_schema_and_data.sql — destructive clean install, eight tables, constraints, 20/5/30/40/80/40/25/10 sample rows, two views and required Products ALTER.
02_30_SQL_Tasks.sql — solutions/demonstrations for the assignment's 30 SQL task bank.
03_security_grant_revoke.sql — scoped test account GRANT/REVOKE demonstration (set/change password, then verify with a separate connection).
04_integrity_testing.sql — documented invalid statements (commented so they do not abort script) and integrity checks.
05_relational_normalization_notes.txt — functional dependencies, relational algebra, normalization and revenue policies.

RUN ORDER
1) Back up existing ShopSphere first: 01_schema_and_data.sql drops/recreates it.
2) Open 01_schema_and_data.sql in Workbench and execute. Confirm final counts in output.
3) Execute 02_30_SQL_Tasks.sql. Task 29 INTERSECT requires MySQL 8.0.31+; use the commented equivalent on earlier versions.
4) Run 03_security_grant_revoke.sql as admin, change the example password, then verify permissions in a second Workbench connection as the created user.
5) Run 04_integrity_testing.sql. Uncomment invalid statements one at a time to observe expected constraint errors; don't run them all as one batch.
6) Create/export your ER diagram from the implemented schema in Workbench. This is the remaining graphical deliverable.

Sample counts are seeded to exceed assignment minima: Customers 20, Categories 5, Products 30, Orders 40, Order_Items 80, Payments 40, Shipments 25, Returns 10.
The bundle contains executable SQL and reproducible data; it does not fabricate screenshots or query-result PDFs. Capture actual outputs from your own Workbench if your instructor's submission format asks for evidence.
