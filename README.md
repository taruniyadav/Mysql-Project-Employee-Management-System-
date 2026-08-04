# Employee Management System – MySQL

## Project Overview

The **Employee Management System** is a relational database project developed using **MySQL** to organize and manage employee and department information efficiently.

The project demonstrates how a structured relational database can be designed to store employee records, department details, reporting relationships, salaries, and hiring information, while enabling meaningful data retrieval and analysis through SQL.

The database is designed around two primary entities — **Employee** and **Department** — with a relationship established between them using a foreign key.

---

## Objectives

* Design a structured relational database for employee management.
* Establish relationships between employees and departments.
* Store and manage employee information efficiently.
* Retrieve and analyze employee data using SQL queries.
* Perform department-wise and employee-level analysis.
* Implement database objects such as views, indexes, and stored procedures.
* Apply advanced SQL techniques for data analysis.

---

## Database Structure

### Department

The `Department` table stores information about the organization's departments.

| Column   | Data Type   | Description                  |
| -------- | ----------- | ---------------------------- |
| DeptID   | INT         | Unique department identifier |
| DeptName | VARCHAR(30) | Department name              |
| Location | VARCHAR(30) | Department location          |

### Employee

The `Employee` table stores employee-related information.

| Column    | Data Type     | Description                   |
| --------- | ------------- | ----------------------------- |
| EmpID     | INT           | Unique employee identifier    |
| EmpName   | VARCHAR(30)   | Employee name                 |
| Gender    | VARCHAR(10)   | Employee gender               |
| Age       | INT           | Employee age                  |
| Salary    | DECIMAL(10,2) | Employee salary               |
| HireDate  | DATE          | Date of joining               |
| DeptID    | INT           | Department identifier         |
| ManagerID | INT           | Employee's manager identifier |

### Relationship

The `Employee.DeptID` column references `Department.DeptID`, establishing a relationship between employees and departments.

The `ManagerID` column represents the reporting relationship between employees within the organization.

---

## Technologies Used

* **MySQL**
* **SQL**
* **Relational Database Concepts**

---

## Project Implementation

The project includes:

### Database & Tables

* Database creation
* Table creation
* Primary keys
* Foreign key relationships
* Data insertion

### Data Management

The project supports retrieving and analyzing employee information based on:

* Salary
* Age
* Gender
* Department
* Location
* Hiring date

### Data Analysis

The SQL scripts perform analysis such as:

* Total number of employees
* Highest and lowest salary
* Average salary
* Department-wise employee count
* Department-wise total salary
* Employees earning above the average salary
* Employees with specific salary ranges
* Employees based on hiring dates
* Salary-based employee ranking

### Advanced SQL

The project also demonstrates:

* Joins
* Subqueries
* Common Table Expressions (CTEs)
* Aggregate functions
* `GROUP BY` and `HAVING`
* Window functions
* `RANK()`
* `ROW_NUMBER()`
* `LAG()`
* Running totals using `SUM() OVER()`

### Database Objects

The project includes:

* **Views** for reusable data representations
* **Indexes** for employee name and salary columns
* **Stored procedures** for reusable database operations

---

## Example Use Cases

The database can be used to answer questions such as:

* Which employees earn more than the company average?
* What is the average salary of employees?
* How many employees work in each department?
* What is the total salary expenditure of each department?
* Which employee has the highest salary?
* Which employees work in a particular location?
* How are employees ranked based on salary?
* What is the running total of salaries?
* Which employees have salaries above a specified threshold?

---

## Project Structure

```text
Mysql-Project-Employee-Management-System/
│
├── Employee_Management_System.sql
└── README.md
```

---

## How to Run the Project

### 1. Install MySQL

Install MySQL Server and a MySQL client such as MySQL Workbench.

### 2. Open the SQL Script

Open the project SQL file in MySQL Workbench or another MySQL-compatible environment.

### 3. Execute the Script

Run the script to:

1. Create the `EMS` database.
2. Create the `Department` table.
3. Create the `Employee` table.
4. Insert sample department and employee records.
5. Execute the SQL queries.
6. Create views, indexes, and stored procedures.

### 4. Explore the Database

After execution, the `EMS` database can be explored through MySQL Workbench.

---

## Learning Outcome

This project provided practical experience in designing a relational database and working with employee-related data using SQL.

It also helped reinforce the connection between **database design, data management, querying, and analysis** by bringing these concepts together within a single project.

---

## Repository

GitHub:
https://github.com/taruniyadav/Mysql-Project-Employee-Management-System

---

## Author

**Taruni Yadav**

GitHub:
https://github.com/taruniyadav
