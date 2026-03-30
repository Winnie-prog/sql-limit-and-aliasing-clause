# sql-limit-and-aliasing-clause

## LIMIT and Aliasing

This chapter covers how to control query output using the **LIMIT** clause and how to improve readability using **Aliasing** in SQL.

---

## 🔍 Key Concepts

### LIMIT Clause

* Restricts the number of rows returned
* Useful for previewing data or selecting top records
* Often combined with `ORDER BY` for meaningful results

### Aliasing

* Renames columns or tables temporarily
* Improves readability of query results
* Helps simplify complex queries

---

## 📊 Examples Included

### 1. Basic LIMIT

Returns only the first 3 rows.

```sql
SELECT *
FROM employee_demographics
LIMIT 3;
```
<img width="1500" height="861" alt="image" src="https://github.com/user-attachments/assets/d88e1d2a-891c-42ef-a677-21cf443f0101" />

---

### 2. LIMIT with ORDER BY

Returns the top 3 oldest employees.

```sql
SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 3;
```
<img width="1347" height="747" alt="image" src="https://github.com/user-attachments/assets/8d273461-b32f-4890-bb7a-a1bf23e4c388" />

---

### 3. LIMIT with Offset

Skips rows and selects from a specific position.

```sql
SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 3, 1;
```

✔ Starts at position 3
✔ Returns 1 row

---
<img width="1492" height="800" alt="image" src="https://github.com/user-attachments/assets/32385d60-1062-420e-b4c0-564ab3930142" />


### 4. Aliasing with Aggregate Functions

Renames a column for easier use.

```sql
SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40;
```
<img width="1722" height="755" alt="image" src="https://github.com/user-attachments/assets/2adc7aef-f998-4e68-8eaf-7292c1ef78c4" />

---

### 5. Aliasing with AS

Improves readability and simplifies filtering.

```sql
SELECT gender, AVG(age) AS Avg_age
FROM employee_demographics
GROUP BY gender
HAVING Avg_age > 40;
```
<img width="1409" height="762" alt="image" src="https://github.com/user-attachments/assets/08fe328d-23df-4305-94ef-aa12a3acbe30" />

---

## 🧠 Summary

| Feature             | Purpose                               |
| ------------------- | ------------------------------------- |
| LIMIT               | Restricts number of rows returned     |
| ORDER BY + LIMIT    | Gets top/bottom records               |
| LIMIT offset, count | Skips rows and selects specific range |
| Aliasing (AS)       | Renames columns for clarity           |

---

## 🚀 Author
WINNIE NGANAU

SQL learning journey 🚀
