# Retail Store Sales & Customer Analysis (SQL)

A relational database and data analysis project built with **MySQL** to explore retail store sales, customer purchasing patterns, and revenue trends.

## Key Business Questions Answered
- What are the top-selling products by total quantity sold?
- How does total revenue trend month over month?
- Who are the repeat customers (more than one order)?
- Which cities generate the highest total revenue?

## Database Schema
- `Customers` (`customer_id`, `name`, `city`, `join_date`)
- `Products` (`product_id`, `product_name`, `category`, `price`)
- `Orders` (`order_id`, `customer_id`, `order_date`)
- `Order_Details` (`detail_id`, `order_id`, `product_id`, `quantity`)

## Files in This Repository
- `Retail_Setup.sql` — Creates the database schema and inserts sample retail data.
- `Retail_Analysis.sql` — Contains analytical SQL queries (`JOIN`, `GROUP BY`, `HAVING`, date formatting).

## How to Run
1. Open **MySQL Workbench** and run `Retail_Setup.sql` to create the database and populate the tables.
2. Run `Retail_Analysis.sql` to execute the analytical queries and view the results.
