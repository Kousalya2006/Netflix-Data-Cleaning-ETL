# 🎬 Netflix Data Cleaning & Analysis (SQL + PostgreSQL + Power BI)

## 📌 Project Overview

This project demonstrates an end-to-end data analysis workflow using SQL, PostgreSQL, and Power BI.

The project includes:

- Data Understanding
- Data Cleaning
- Data Transformation
- SQL Analysis
- Interactive Power BI Dashboard

---

## 🛠️ Tools & Technologies

- PostgreSQL 17
- pgAdmin 4
- SQL
- Power BI Desktop
- VS Code
- Git & GitHub

---

## 📂 Project Structure

```
Netflix-Data-Cleaning-ETL/
│
├── dataset/
│   └── netflix_titles.csv
│
├── sql/
│   ├── 01_create_table.sql
│   ├── 02_data_understanding.sql
│   ├── 03_data_cleaning.sql
│   └── 04_analysis.sql
│
├── screenshots/
│
└── README.md
```

---

# Dataset Preview

![Dataset Preview](screenshots/first_5_rows.png)

---

# Missing Values Analysis

![Missing Values](screenshots/missing_values.png)

---

# Duplicate Records Check

![Duplicate Records](screenshots/duplicate_records.png)

---

# Total Records

```sql
SELECT COUNT(*) AS total_records
FROM netflix_clean;
```

Result:

![Total Records](screenshots/count_records.png)

---

# Movies vs TV Shows

```sql
SELECT type, COUNT(*) AS total
FROM netflix_clean
GROUP BY type;
```

Result:

![Movies vs TV Shows](screenshots/movies_vs_tvshows_query.png)

---

# Top 10 Countries

```sql
SELECT country, COUNT(*) AS total
FROM netflix_clean
GROUP BY country
ORDER BY total DESC
LIMIT 10;
```

Result:

![Top Countries](screenshots/top_countries_query.png)

---

# Top 10 Directors

```sql
SELECT director, COUNT(*) AS total
FROM netflix_clean
WHERE director IS NOT NULL
GROUP BY director
ORDER BY total DESC
LIMIT 10;
```

Result:

![Top Directors](screenshots/top_directors_query.png)

---

# Rating Distribution

```sql
SELECT rating, COUNT(*) AS total
FROM netflix_clean
GROUP BY rating
ORDER BY total DESC;
```

Result:

![Rating Distribution](screenshots/rating_distribution_query.png)

---

# Release Year Analysis

```sql
SELECT release_year, COUNT(*) AS total
FROM netflix_clean
GROUP BY release_year
ORDER BY release_year DESC;
```

Result:

![Release Year](screenshots/release_year_query.png)

---

# 📊 Power BI Dashboard

The dashboard includes:

- Total Records
- Total Movies
- Total TV Shows
- Movies vs TV Shows
- Top 10 Countries
- Top 10 Directors
- Rating Distribution
- Movies Released Per Year
- Interactive Filters

Dashboard Preview

![Dashboard](screenshots/dashboardNETFLIX.png)

---

## 📈 Key Insights

- Total Titles: **8,807**
- Movies: **6,131**
- TV Shows: **2,676**
- United States has the highest number of Netflix titles.
- TV-MA is the most common rating.
- Content production increased significantly after 2015.

---

## 👩‍💻 Author

**Kousalya Vallamkonda**

GitHub:
https://github.com/Kousalya2006