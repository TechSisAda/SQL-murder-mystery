# 🕵️ SQL Murder Mystery: A Database Detective Story

> _Solving a fictional murder case in SQL City using PostgreSQL queries, CTEs, and multi-table joins_

---

## Project Overview

This project is an investigative SQL exercise where we solve a murder mystery by querying a relational database. Using witness statements, gym records, driver's license data, and social media check-ins, we also identified both the **killer** and the **mastermind** behind the crime.

The challenge demonstrates proficiency in:

- Complex SQL queries with multiple joins
- Common Table Expressions (CTEs)
- Subqueries and filtering techniques
- Data analysis and logical deduction

---

## Project Goals

1. **Retrive the original crime scene report** for the murder that occurred on January 15, 2018, in SQL City
2. **Identify witnesses** from crime scene reports.
3. **Trace suspects** using data provided.
4. **Solve the case** by finding both the direct perpetrator.
5. **Demonstrate advanced SQL skills** through clean, efficient queries

---

## Tech Stack

- **Database**: PostgreSQL
- **Query Language**: SQL (ANSI standard with PostgreSQL extensions)
- **Tools**: pgAdmin, VSCode
- **Version Control**: Git/GitHub

---

## 🔍 Investigation Process

The investigation followed an 11-step methodical approach to solve the case:

1. **Crime Scene Report**
2. **Witness Identification**
3. **Witness Interviews**
4. **Gym Member Search**
5. **Check-in Verification**
6. **License Plate Match**
7. **Suspect Interviews**
8. **Mastermind Profile**
9. **Income Analysis**
10. **Event Attendance**
11. **Case Closed**

**📄 For detailed step-by-step queries and observations, see [murder_investigation_log.pdf](murder_investigation_log.pdf)**

---

## 🚀 How to Reproduce

### Prerequisites

- PostgreSQL (v12 or higher)
- SQL client (pgAdmin, DBeaver, or psql)
- IDE (Optional; VSCode)

### Setup Instructions

1. **Clone the repository**

   ```bash
   git clone https://github.com/yourusername/sql-murder-mystery.git
   cd sql-murder-mystery
   ```

2. **Create database Or use the GUI in pgAdmin**

   ```bash
   psql -U postgres
   CREATE DATABASE sql_murder_mystery;
   \c sql_murder_mystery
   ```

3. **Run schema and insert scripts**

   ```bash
   psql -U postgres -d sql_murder_mystery -f schemas_and_inserts.sql
   ```

4. **Execute investigation queries**

   ```bash
   psql -U postgres -d sql_murder_mystery -f investigation_queries.sql
   ```

5. **Run bonus challenge (the one-script solution)**
   ```bash
   psql -U postgres -d sql_murder_mystery -f bonus_challenge.sql
   ```

---

## 🏆 Bonus Challenge: One-Script Solution

_Solved the entire mystery using a single query with CTEs and subqueries:_
Details of this challenge are added at the bottom of the final queries file.

---

## 📊 Key SQL Techniques Used

- **JOINs**: Inner, Left, Right joins across 9 tables
- **CTEs**: Modular query structure for complex logic
- **Subqueries**: Nested SELECT statements for filtering
- **Aggregations**: COUNT, GROUP BY, HAVING clauses
- **Pattern Matching**: ILIKE for case-insensitive searches
- **Date Filtering**: BETWEEN for temporal queries
- **Ordering & Limiting**: Strategic use of ORDER BY and LIMIT

---

## 👥 Contributors

**Group C1**

- _Harmony_
- _Zainab_
- _Ayomide_
- _Lorna_

---

**⭐ If you found this investigation interesting, please star this repository!**
