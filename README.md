# 🛒 ShopSphere
### E-Commerce Order & Inventory Management System

ShopSphere is a Database Management System (DBMS) project designed to manage the core operations of an e-commerce platform, including customer information, product catalogs, order processing, payments, shipments, and product returns.

The project focuses on designing and implementing a relational database using **MySQL**, with an emphasis on data integrity, structured relationships, SQL operations, and efficient data retrieval.

## 🎯 Project Objectives

- Design a structured relational database for an e-commerce platform.
- Manage customer, product, and order information.
- Maintain relationships between multiple entities using primary and foreign keys.
- Implement database constraints to ensure data integrity.
- Retrieve meaningful information using SQL queries and views.
- Understand real-world database design and management concepts.

## 🛠️ Technologies Used

- **Database:** MySQL
- **Database Management Tool:** MySQL Workbench
- **Language:** SQL

## 🗄️ Database Structure

The project consists of eight interconnected tables:

| Table | Description |
|---|---|
| Customers | Stores customer details |
| Categories | Maintains product categories |
| Products | Stores product and inventory information |
| Orders | Records customer orders |
| Order_Items | Stores individual items associated with orders |
| Payments | Maintains payment information |
| Shipments | Tracks order shipment details |
| Returns | Manages product return records |

## 🔗 Key Database Relationships

- Customers and Orders: One-to-Many
- Categories and Products: One-to-Many
- Orders and Products: Many-to-Many, implemented through Order_Items
- Orders and Payments: Linked through order references
- Orders and Shipments: Linked through order references
- Orders and Returns: Linked through order references

## 💡 SQL Concepts Implemented

- DDL (Data Definition Language)
- DML (Data Manipulation Language)
- DQL (Data Query Language)
- Primary Keys and Foreign Keys
- NOT NULL, UNIQUE and CHECK constraints
- Table relationships
- JOIN operations
- Subqueries
- Aggregate functions
- GROUP BY and HAVING
- SQL Views

## 👁️ Database Views

The project includes two views:

**1. `vw_order_summary`**
Provides a summarized representation of order-related information.

**2. `vw_product_catalog`**
Provides a structured view of product catalog information.

## ⚙️ How to Run the Project

1. Clone this repository:

   ```bash
   git clone https://github.com/navyanarang51/ShopSphere.git
   ```

2. Open MySQL Workbench.

3. Connect to your MySQL server.

4. Open the SQL script files included in the repository.

5. Execute the scripts in the appropriate order to create the database, tables, relationships, and views.

6. Run the SQL queries to explore the database functionality.

## 📂 Project Structure

```text
ShopSphere/
│
├── SQL/
│   ├── database_creation.sql
│   ├── table_creation.sql
│   ├── insert_data.sql
│   ├── queries.sql
│   └── views.sql
│
├── Documentation/
│   └── Project_Report.pdf
│
├── ER_Diagram/
│   └── er_diagram.png
│
└── README.md
```

*Note: The folder and file names above are a suggested structure. Adjust them to match the actual repository.*

## 🎓 Learning Outcomes

Through ShopSphere, I explored relational database design, SQL query writing, entity relationships, data integrity, and the practical implementation of database management concepts in an e-commerce use case.

## 👩‍💻 Author

**Navya Narang**

B.Tech Computer Science Engineering

GitHub: [@navyanarang51](https://github.com/navyanarang51)

---

*ShopSphere | Database Management System Project*
