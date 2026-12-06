# University Database - SQL Logic & Queries

## 📌 About the Project

This repository contains a collection of SQL queries developed 
as part of the preparation for a university Database Systems exam.

The project focuses on solving real-world scenarios within 
an academic environment, including student records, exam 
management, grade tracking, and faculty administration.

## 🚀 Technologies

- **Microsoft SQL Server (T-SQL)** – the primary language 
  used for writing SQL queries.
- **Relational Database** – consisting of multiple interconnected 
  tables (`student`, `predmet`, `zapisnik`, `ispitni_rok`, 
  `profesor`).

## 📊 SQL Concepts Covered

The following SQL concepts are demonstrated throughout 
the project:

- **Complex JOIN Operations:** Combining data from multiple 
  related tables, including students, exams, courses, 
  and examination periods.
- **Aggregation and Filtering:** Retrieving and analyzing 
  data based on specific conditions, such as grades above 5 
  and selected academic years.
- **Set Operators:** Using `INTERSECT` and `EXCEPT` to 
  compare results between different groups of students.
- **Conditional Logic:** Applying the `CASE` expression 
  to display examination status based on student grades.
- **DML Operations:** Updating existing database records 
  using `UPDATE` statements.
- **String Manipulation:** Formatting student identification 
  numbers using `CONCAT`, `CAST`, and `SUBSTRING` functions.

## 📝 Example Queries and Business Logic

Some of the problems solved within this repository include:

1. Retrieving students who passed exams during a specific 
   examination period (e.g., February 2018/19).
2. Identifying common courses selected by students from 
   different study programs or academic years using `INTERSECT`.
3. Implementing "Passed/Failed" status logic based on 
   examination grades.
4. Identifying differences between courses passed by 
   two students using `EXCEPT`.

## 🛠️ How to Use

1. Execute `university-schema.sql` (if available) to create 
   the database structure and establish table relationships.
2. Execute `university-queries.sql` to test the implemented 
   SQL queries against the database.

## 🎓 Project Purpose

This project was developed for educational purposes to 
demonstrate practical knowledge of relational databases, 
complex SQL queries, data analysis, and business logic 
within an academic information system.

The repository showcases the ability to retrieve, filter, 
compare, and transform structured data using SQL to solve 
real-world problems and support data reporting.
