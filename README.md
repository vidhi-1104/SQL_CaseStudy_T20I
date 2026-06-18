# 🏏 T20I 2024 — SQL Case Study

A structured SQL case study built on 2024 T20 International match data, covering team performance, winning margins, head-to-head records, and match trends using T-SQL concepts including CTEs, window functions, string parsing, and dynamic variables.

---

## 📂 Files

| File | Description |
|------|-------------|
| `T20I_InsertData.sql` | Creates the `T20I` table and inserts all match records |
| `SQLQuery1_t20.sql` | All case study queries (Q1–Q9) with comments |

---

## 🗃️ Dataset

The dataset covers T20I international fixtures played throughout 2024 across multiple series and venues.

**Table:** `T20I`

| Column | Type | Description |
|--------|------|-------------|
| `Team1` | VARCHAR(50) | First team in the fixture |
| `Team2` | VARCHAR(50) | Second team in the fixture |
| `Winner` | VARCHAR(50) | Winning team (or 'tied' / 'no result') |
| `Margin` | VARCHAR(50) | Win margin — e.g. '5 wickets', '13 runs' |
| `MatchDate` | DATE | Date the match was played |
| `Ground` | VARCHAR(50) | Venue/ground name |

---

## 🔍 Queries Covered

| # | Question | Concepts Used |
|---|----------|---------------|
| Q1 | Matches between two specific teams in 2024 and their results | `WHERE`, `YEAR()`, multi-condition filtering |
| Q2 | Team with the highest number of wins in 2024 | `TOP`, `COUNT()`, `GROUP BY`, `ORDER BY` |
| Q3 | Rank all teams by total wins in 2024 | `DENSE_RANK()`, `OVER()`, `WHERE NOT IN` |
| Q4 | Team with the highest average winning margin (runs) | `AVG()`, `SUBSTRING()`, `CHARINDEX()`, `CAST()` |
| Q5 | Matches where margin exceeded the overall average | CTE + `LEFT JOIN` on constant, string parsing |
| Q6 | Team with the most wins while chasing (win by wickets) | Subquery + `RANK()`, `LIKE '%wickets'` |
| Q7 | Head-to-head record between two selected teams | `DECLARE` variables, symmetric match filter |
| Q8 | Month in 2024 with the highest number of T20I matches | `MONTH()`, `DATENAME()`, `GROUP BY` |
| Q9 | Matches played and win % for each team in 2024 | Multiple CTEs, `UNION ALL`, `LEFT JOIN` |

---

## 💡 Key Findings

- **India** dominated 2024 T20I cricket — consistently topping win counts and recording some of the largest run margins of the year (135 runs vs South Africa in Johannesburg).
- **Australia** was the most dominant team when defending totals, leading in average winning margin by runs.
- **November** was the busiest month for T20I cricket in 2024, driven by back-to-back bilateral series across multiple venues.
- Teams winning by **wickets (chasing)** showed a different profile from teams winning by **runs (defending)** — reflecting distinct team strategies.
- The **England vs Australia** head-to-head and **India vs South Africa** series produced the most contested fixtures in the dataset.

---

## 🛠️ How to Run

1. Open **SQL Server Management Studio (SSMS)** or Azure Data Studio
2. Use an existing database or create one: `CREATE DATABASE Case_study`
3. Run `T20I_InsertData.sql` to create the table and load match data
4. Run `SQLQuery1_t20.sql` to execute all case study queries

> Tested on: Microsoft SQL Server 2022 / T-SQL

---

## 🧠 Concepts Practiced

- Common Table Expressions (CTEs)
- Window functions — `DENSE_RANK()`, `RANK()` with `OVER()`
- String parsing — `SUBSTRING()`, `CHARINDEX()`, `CAST()`
- `DECLARE` variables for reusable team filters
- `UNION ALL` for symmetric match participation counts
- Date functions — `YEAR()`, `MONTH()`, `DATENAME()`
- Filtering on semi-structured text data (`LIKE '%runs'`, `LIKE '%wickets'`)

---

## 👩‍💻 Author

**Vidhi**
MBA Candidate · Delhi School of Management, DTU
[LinkedIn](https://linkedin.com/in/vidhi-teotia-531362215) · [GitHub](https://github.com/vidhi-1104)
