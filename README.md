# 🔍 Data Digger – E-Commerce Database Project

---

## 📖 Project Description
**Data Digger** is a MySQL-based E-Commerce database project. It stores and manages data for **Customers**, **Orders**, **Products**, and **Order Details**. The project covers table creation with constraints, CRUD operations, filtering, sorting, and aggregate functions. Tables are linked using primary and foreign keys to keep the data consistent.

---

## ✨ Features
- 🗄️ Creates 4 related tables: Customers, Orders, Products, OrderDetails
- 🔑 Uses Primary Key, Foreign Key, Unique, and Not Null constraints
- ➕ Inserts sample data into all tables
- 🔍 Retrieves data using `WHERE`, `BETWEEN`, `ORDER BY`, and `LIMIT`
- ✏️ Updates existing records
- 🗑️ Deletes records
- 📊 Aggregate functions: `MAX`, `MIN`, `AVG`, `SUM`, `COUNT`
- 📈 Groups data using `GROUP BY`
- 📅 Filters recent orders using `CURDATE()` and `INTERVAL`

---

## 🛠️ Technologies Used
| Icon | Technology | Purpose |
|------|------------|---------|
| 🐬 | MySQL | Relational database management |
| 💾 | SQL | Querying and data manipulation |
| 🖥️ | MySQL Workbench / CLI | Running the queries |
| 📝 | VS Code | Writing and editing the SQL file |
| 🌿 | Git | Version control |
| 🐙 | GitHub | Hosting and sharing the project |

---

## ⚙️ How to Run / Installation

1. 📥 **Install MySQL** and MySQL Workbench on your system.
2. 📂 **Download** the project files (`data.sql`, `output.txt`, `README.md`) and keep them in one folder, then open that folder in your terminal.
   ```bash
   cd Data-Digger
   ```
3. 🐬 **Open MySQL** (Workbench or command line) and log in.
4. 🗄️ **Create the database** (if it doesn't exist).
   ```sql
   CREATE DATABASE DataDigger;
   ```
5. ▶️ **Run the SQL file.**
   ```bash
   mysql -u root -p < data.sql
   ```
   Or open `data.sql` in MySQL Workbench and click the ⚡ Execute button.
6. ✅ **Verify the setup.**
   ```sql
   USE DataDigger;
   SELECT * FROM Customers;
   ```

---

## 📁 Project Structure
```
📦 Data-Digger
 ┣ 📜 data.sql      → All SQL queries (tables, inserts, CRUD, aggregates)
 ┣ 📄 output.txt    → Output of the executed queries
 ┗ 📘 README.md     → Project documentation
```

---

## 📤 Output

---

## 👩‍💻 Author
**Kajal Mahato**
