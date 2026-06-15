# Customer Sales Insights Using SQL

## Project Overview

This project analyzes the Superstore dataset using advanced SQL concepts including Subqueries, Common Table Expressions (CTEs), and Window Functions. The objective is to transform raw sales data into a structured database and generate meaningful business insights about customers, orders, and sales performance.

## Database Design

The original Superstore dataset was imported into a raw table named `superstore_raw`. From this table, three logical tables were created:

* **customers** – Stores customer information such as customer ID, name, segment, and location.
* **products** – Stores product details including product ID, category, sub-category, and product name.
* **orders** – Stores transactional order data including sales, quantity, discount, profit, customer ID, and product ID.

Data was populated into these tables using `SELECT DISTINCT` queries to eliminate redundant records where applicable.

## SQL Concepts Implemented

### Subqueries

* Identified orders with sales greater than the average sales value.
* Retrieved the highest sales order for each customer.

### Common Table Expressions (CTEs)

* Calculated total sales for each customer.
* Identified customers whose total sales exceeded the overall average customer sales.

### Window Functions

* Ranked customers based on total sales.
* Assigned row numbers to orders within each customer group using `PARTITION BY`.
* Retrieved the top-performing customers based on sales rankings.

## Business Insights Generated

The project answered several key business questions:

* Who are the top 5 customers by total sales?
* Who are the bottom 5 customers by total sales?
* Which customers placed only one order?
* Which customers generated above-average sales?
* What is the highest order value for each customer?

## Key Learnings

* Practical use of Subqueries for comparative analysis.
* Efficient use of CTEs for reusable intermediate results.
* Application of Window Functions for ranking and row numbering.
* Understanding the difference between order-level and order-line-level data in the Superstore dataset.
* Data normalization by separating customer, product, and order information into dedicated tables.

## Conclusion

This project demonstrates how SQL can be used to transform raw transactional data into actionable business insights. By combining Subqueries, CTEs, Window Functions, and JOIN operations, meaningful customer sales analysis can be performed efficiently and accurately.
