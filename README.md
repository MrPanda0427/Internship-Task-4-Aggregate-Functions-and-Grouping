# 📊 RMS Internship Task 4 – Aggregate Functions and Grouping

## 🎯 Objective
Practice using **aggregate functions** (`SUM`, `COUNT`, `AVG`, `MIN`, `MAX`) and **GROUP BY** to summarize and analyze RMS database data.  
Learn how to filter grouped results with **HAVING**.

---

## 🛠️ Tools
- 💻 MySQL Workbench  
- 🌐 DB Browser for SQLite  

---

## 📝 Sample Queries

### 1️⃣ Count candidates per location
```sql
SELECT location, COUNT(*) AS total_candidates
FROM candidates
GROUP BY location;

-- 2 AVG – Average experience by technology
SELECT technology, AVG(experience) AS avg_experience
FROM candidates
GROUP BY technology;

-- 3 SUM – Total submissions per client
SELECT client_name, COUNT(*) AS total_submissions
FROM submissions
GROUP BY client_name;

-- 4 GROUP BY with HAVING – Only show technologies with average experience > 5 years
SELECT technology, AVG(experience) AS avg_experience
FROM candidates
GROUP BY technology
HAVING AVG(experience) > 5;

-- 5 Aggregation with recruiter – How many submissions per recruiter
SELECT recruiter_id, COUNT(*) AS total_submissions
FROM submissions
GROUP BY recruiter_id;

📂 Deliverables

task4_aggregate_queries.sql – SQL script containing queries with:

SUM, COUNT, AVG, MIN, MAX

GROUP BY

HAVING

🏆 Outcome

Gained ability to summarize and analyze tabular data using aggregate functions and grouping, making insights from the RMS database clearer and actionable.
