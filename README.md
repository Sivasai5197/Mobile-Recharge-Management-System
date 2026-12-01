# Mobile Recharge Management System

A beginner-to-intermediate SQL project built using **MySQL 8.0**. This project demonstrates relational database design and common SQL operations for a simple mobile recharge management system.

## Project objectives

- Store customer information.
- Maintain telecom operator details.
- Register customer mobile numbers.
- Manage recharge plans.
- Record recharge transactions and their statuses.
- Track recharge status changes using a trigger.

## Database structure

The database is named `Mobile_Recharge`.

| Table | Purpose |
|---|---|
| `customers` | Stores customer information |
| `operators` | Stores telecom operator names |
| `mobile_numbers` | Connects customers and operators to mobile numbers |
| `recharge_plans` | Stores operator-specific recharge plans |
| `recharges` | Stores recharge transactions |
| `recharge_logs` | Stores status changes recorded by a trigger |

The first five tables form the main application schema. `recharge_logs` is an additional audit table used by the trigger.

## Relationships

- One customer can have multiple mobile numbers.
- One operator can be associated with multiple mobile numbers.
- One operator can offer multiple recharge plans.
- One mobile number can have multiple recharge records.
- One recharge plan can be used in multiple recharge records.

## SQL concepts demonstrated

1. Requirement analysis and relational database design
2. Database and table creation
3. Primary keys and foreign keys
4. Constraints: `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`, `AUTO_INCREMENT`
5. `INSERT`, `UPDATE`, and `DELETE`
6. `SELECT`, `WHERE`, `LIKE`, `BETWEEN`, `ORDER BY`, `DISTINCT`
7. Aggregate functions, `GROUP BY`, and `HAVING`
8. `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, and subqueries
9. Views
10. Stored procedures
11. Triggers
12. Transactions: `COMMIT`, `ROLLBACK`, and `SAVEPOINT`

## How to run

1. Install MySQL 8.0 or later.
2. Open MySQL Workbench or the MySQL command-line client.
3. Open `Mobile_Recharge.sql`.
4. Execute the script in order.
5. Review the result sets and verification queries at the end.

> The script creates the database and tables, inserts demonstration records, and defines the view, stored procedures, trigger, and transaction examples. Run it on a fresh database for the cleanest result. If you execute it repeatedly, existing sample rows may cause duplicate-key errors.

## Sample data

The script includes demonstration customers, telecom operators (Jio, Airtel, Vi, BSNL), recharge plans, mobile numbers, and recharge transactions.

## Notes

- All customer details and credentials in this project are demonstration data. Do not use real passwords or personal information in a public repository.
- The `password` column is included to reflect the learning schema. A real application should store securely hashed passwords, never plain-text passwords.
- This is a SQL database project, not a deployed recharge application.

## Repository contents

- `Mobile_Recharge.sql` — database schema, sample data, and SQL examples.
- `README.md` — project overview and setup instructions.
- `ER_Diagram.png` — optional database relationship diagram (add this file if you create/export the diagram).

## Author

Add your name and GitHub profile here.
