# Retail Sales Analysis

## Overview
This project is a MySQL-based analysis of retail sales data. It involves creating a retail sales database, performing data cleaning, and answering key business questions through SQL queries. The project explores sales trends, customer demographics, and category-wise performance to derive actionable business insights.

## Table of Contents
- [Project Description](#project-description)
- [Dataset](#dataset)
- [SQL Queries](#sql-queries)
- [Setup Instructions](#setup-instructions)
- [How to Use](#how-to-use)
- [Contributing](#contributing)
- [License](#license)

## Project Description
The `Retail Sales Analysis` project uses a MySQL database to store and analyze retail sales data. The dataset includes information about transactions, customers, and products. The project includes SQL scripts for:
- Creating the database schema
- Cleaning the data
- Performing exploratory data analysis
- Answering business-specific questions (e.g., total sales by category, top customers, best-selling months)

## Dataset
The dataset is stored in the `RETAIL_SALES` table with the following schema:
- `transactions_id`: Unique identifier for each transaction (INT)
- `sale_date`: Date of the sale (DATE)
- `sale_time`: Time of the sale (TIME)
- `customer_id`: Unique customer identifier (INT)
- `gender`: Customer gender (VARCHAR)
- `age`: Customer age (INT)
- `category`: Product category (VARCHAR)
- `quantiy`: Quantity sold (INT)
- `price_per_unit`: Price per unit (FLOAT)
- `cogs`: Cost of goods sold (FLOAT)
- `total_sale`: Total sale amount (FLOAT)

## SQL Queries
The SQL script (`Retail Sales Analysis_Project1.sql`) includes the following analyses:
1. Retrieve sales data for a specific date ('2022-11-05').
2. Filter transactions for the 'Clothing' category with quantities >= 4 in November 2022.
3. Calculate total sales and order count by category.
4. Find the average age of customers purchasing from the 'Beauty' category.
5. Identify transactions with total sales > $1000.
6. Count transactions by gender and category.
7. Determine the best-selling month for each year based on average sales.
8. Identify the top 5 customers by total sales.
9. Count unique customers per category.
10. Analyze the number of orders by shift (Morning, Afternoon, Evening).

## Setup Instructions
To run this project locally, follow these steps:
1. **Install MySQL**: Ensure MySQL is installed on your system [](https://dev.mysql.com/downloads/).
2. **Create the Database**:
   - Create a new database in MySQL: `CREATE DATABASE retail_sales_db;`
   - Use the database: `USE retail_sales_db;`
3. **Run the SQL Script**:
   - Copy the contents of `Retail Sales Analysis_Project1.sql`.
   - Paste and execute the script in your MySQL client (e.g., MySQL Workbench, phpMyAdmin, or CLI).
4. **Load Data**: If you have a dataset (e.g., CSV), import it into the `RETAIL_SALES` table using MySQL's `LOAD DATA INFILE` or a similar method.

## How to Use
1. Clone the repository:
   ```bash
   git clone https://github.com/your-username/Retail-Sales-Analysis.git
