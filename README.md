# Employee Management (Employment System) Database

A MySQL relational database for managing employee records in a company. It covers departments, positions, attendance, leave, salaries, payroll, benefits, trainings, performance reviews, holidays, and emergency contacts.

## Table of Contents
- [Overview](#overview)
- [Repository Structure](#repository-structure)
- [Requirements](#requirements)
- [How to Set Up](#how-to-set-up)
- [Database Schema](#database-schema)
- [Table Relationships](#table-relationships)
- [Sample Queries](#sample-queries)


## Overview

The system helps the HR department to:

- Keep employee records with their department and position
- Record daily attendance (time in and time out)
- Manage leave types and leave requests
- Track salaries and process payroll
- Assign benefits and trainings to employees
- Record performance reviews and company holidays
- Store emergency contacts of employees

## Repository Structure

```
.
├── Employment_System.sql   # Database schema + sample data
└── README.md               # Project documentation
```

## Requirements

- MySQL 5.7+ or MariaDB 10.3+
- Any MySQL client (MySQL Workbench, phpMyAdmin, XAMPP, or the command line)

## How to Set Up

The script uses the database `employee_management`, so create it first.

**Option 1: Command line**

```bash
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS employee_management;"
mysql -u root -p employee_management < Employment_System.sql
```

**Option 2: MySQL Workbench / phpMyAdmin**

1. Run `CREATE DATABASE IF NOT EXISTS employee_management;`
2. Open or import `Employment_System.sql`.
3. Run the script.

This creates 15 tables with 5 sample records each.

> Note: Run the script on an empty database. Re-running it will fail because the tables already exist.

## Database Schema

| # | Table | Description |
|---|-------|-------------|
| 1 | `departments` | Company departments and their locations |
| 2 | `positions` | Job titles and base salary |
| 3 | `employees` | Employee details, department, and position |
| 4 | `attendance` | Daily time in and time out of employees |
| 5 | `leave_types` | Types of leave and days allowed |
| 6 | `leave_requests` | Leave requests filed by employees and their status |
| 7 | `salaries` | Salary amount and its effective date |
| 8 | `payroll` | Gross pay, deductions, and net pay per pay date |
| 9 | `benefits` | List of benefits (SSS, PhilHealth, Pag-IBIG, etc.) |
| 10 | `employee_benefits` | Benefits assigned to each employee |
| 11 | `trainings` | Training programs and their dates |
| 12 | `employee_trainings` | Trainings taken by employees and their status |
| 13 | `performance_reviews` | Employee ratings per review date |
| 14 | `holidays` | Company/national holidays |
| 15 | `emergency_contacts` | Emergency contact person of each employee |

## Table Relationships

- `departments` 1 → many `employees`
- `positions` 1 → many `employees`
- `employees` 1 → many `attendance`, `leave_requests`, `salaries`, `payroll`, `performance_reviews`, `emergency_contacts`
- `leave_types` 1 → many `leave_requests`
- `employees` many ↔ many `benefits` through `employee_benefits`
- `employees` many ↔ many `trainings` through `employee_trainings`

## Sample Queries

**List employees with their department and position**

```sql
SELECT CONCAT(e.first_name, ' ', e.last_name) AS employee,
       d.department_name, p.position_title
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN positions p   ON e.position_id   = p.position_id;
```

**Show payroll with employee names**

```sql
SELECT CONCAT(e.first_name, ' ', e.last_name) AS employee,
       pr.pay_date, pr.gross_pay, pr.deductions, pr.net_pay
FROM payroll pr
JOIN employees e ON pr.employee_id = e.employee_id;
```

**Show approved leave requests**

```sql
SELECT CONCAT(e.first_name, ' ', e.last_name) AS employee,
       lt.leave_name, lr.start_date, lr.end_date
FROM leave_requests lr
JOIN employees e    ON lr.employee_id   = e.employee_id
JOIN leave_types lt ON lr.leave_type_id = lt.leave_type_id
WHERE lr.status = 'Approved';
```

**Average performance rating per department**

```sql
SELECT d.department_name, AVG(r.rating) AS avg_rating
FROM performance_reviews r
JOIN employees e   ON r.employee_id   = e.employee_id
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name;
```

