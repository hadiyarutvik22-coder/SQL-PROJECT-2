[README (1).md](https://github.com/user-attachments/files/36198020/README.1.md)
# 📊 Data Transformer Project (MySQL)

A beginner-friendly SQL project demonstrating how to create a relational database, insert sample records, combine tables, transform values, and analyze data using MySQL.

## 🎯 Project Overview

The project creates a database named `data_transformer` and works with three related tables:

- **Customers** — customer names, email addresses, and registration dates.
- **Orders** — customer orders, order dates, and total amounts.
- **Employees** — employee names, departments, hire dates, and salaries.

## 🧰 Technologies Used

- MySQL
- SQL
- CSV files for query-result exports

## 📁 Project Files

| File | Description |
|---|---|
| `Data_Transformer_Project_MySQL(1).sql` | Main SQL script containing database setup, sample data, and queries |
| `2(2).csv` – `12.csv` | Supplied CSV result files from the project queries |
| `screenshots/` | Visual previews created from the supplied SQL structure and CSV results |

## 🧠 SQL Topics Covered

1. Database and table creation
2. Inserting sample records
3. Retrieving records with `SELECT`
4. `INNER JOIN`, `LEFT JOIN`, and `RIGHT JOIN`
5. Combining results with `UNION ALL`
6. Subqueries using `AVG()`
7. Date functions: `YEAR()`, `MONTH()`, `CURDATE()`, `DATEDIFF()`, `DATE_FORMAT()`
8. String functions: `CONCAT()`, `REPLACE()`, `UPPER()`, `LOWER()`, `TRIM()`
9. Window functions: `SUM() OVER()` and `RANK()`
10. Conditional calculations using `CASE`

## ▶️ How to Run the Project

1. Install and open **MySQL Workbench** (or another MySQL client).
2. Open `Data_Transformer_Project_MySQL(1).sql`.
3. Connect to your MySQL server.
4. Execute the complete script.
5. Run the `SELECT` statements to view the table data and query results.

> **Note:** The script uses MySQL functions and syntax. The `CREATE DATABASE` statement creates the project database if it does not already exist.

## 📷 Screenshots

### Project overview
![Project overview](screenshots/01_project_overview.png)

### Customers and Orders join result
![Customers and Orders join](screenshots/02_customers_orders_join.png)

### Order date transformation
![Order date parts](screenshots/03_order_date_parts.png)

### Customer full-name transformation
![Customer full names](screenshots/04_customer_full_names.png)

### Discount calculation
![Discount calculation](screenshots/05_discount_calculation.png)

### Employee salary category
![Salary category](screenshots/06_salary_category.png)

*These images are visual previews generated from the SQL script and CSV files supplied with the project. They are not screenshots captured from MySQL Workbench.*

## 📌 Sample Observations

- The sample data contains two customers, two orders, and two employees.
- The supplied join output connects each order to its customer.
- The date queries extract year/month information and format dates.
- The string queries combine and transform customer and employee names.
- The supplied discount output shows 0% discount for both sample orders because their amounts do not cross the script's discount thresholds.
- The salary-category output classifies the sample employee salaries using the `CASE` expression.

## 👨‍💻 Author

**Your Name**

---

⭐ If you find this project useful, feel free to explore the SQL queries and practice modifying the sample data.
