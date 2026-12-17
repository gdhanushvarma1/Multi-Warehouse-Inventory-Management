# Multi-Warehouse-Inventory-Management
Relational database design project for managing inventory, warehouses, and order management operations using data modeling and SQL.
# Multi-Warehouse Inventory and Order Management Database

## Project Overview

A relational database designed and implemented using MySQL to support inventory management, purchasing, and customer order operations for a medium-sized wholesale distribution company.

## Tools and Technologies

- MySQL
- MySQL Workbench
- SQL
- Entity-Relationship Modeling
- Crow's Foot Notation
- Relational Database Design

## Project Highlights

- 10 relational database tables
- 515 sample records
- 25 warehouses
- 50 products
- 25 suppliers
- 30 customers
- 15 user requirements
- 21 business rules
- 7 analytical SQL queries

## Database Architecture

The database consists of the following tables:

- Category
- Product
- Warehouse
- Inventory
- Supplier
- PurchaseOrder
- PurchaseOrderItem
- Customer
- CustomerOrder
- CustomerOrderItem

## Entity-Relationship Diagram

![ER Diagram](ER_Diagram.png)

## Database Implementation

- Designed a relational database using primary and foreign keys.
- Resolved many-to-many relationships using associative tables.
- Applied CHECK, UNIQUE, and NOT NULL constraints.
- Populated the database with sample business records.
- Maintained referential integrity across related tables.

## Business Analysis

Seven analytical SQL queries were developed to address the following business requirements:

1. Low-stock product identification
2. Inventory value by warehouse
3. Top five best-selling products
4. Supplier purchase order analysis
5. Monthly customer order analysis
6. Customer order history
7. Pending and processing customer orders

## SQL Skills Demonstrated

- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- Aggregate functions
- COUNT DISTINCT
- COALESCE
- Date functions
- Conditional filtering
- Calculated business metrics

## Business Applications

The database supports inventory monitoring, replenishment decisions, supplier purchasing analysis, customer order tracking, and monthly business reporting.

## Limitations

The project uses sample data. Inventory updates are manual, and automated replenishment, shipment tracking, payment processing, and warehouse-specific order fulfillment are outside the project scope.

## Conclusion

This project demonstrates the complete relational database development process, from business requirements and conceptual modeling to SQL implementation and analytical reporting.

Developed as an academic project for Data Modeling for Information Professionals at the University of North Texas.
