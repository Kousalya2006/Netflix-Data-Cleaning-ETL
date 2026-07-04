# Netflix Data Cleaning & Analysis using PostgreSQL

## Project Overview

This project demonstrates an ETL (Extract, Transform, Load) pipeline using PostgreSQL on the Netflix Movies and TV Shows dataset.

## Dataset

- Source: Netflix Movies and TV Shows Dataset
- Records: 8807

## Technologies Used

- PostgreSQL
- SQL
- VS Code
- pgAdmin

## Project Structure

```
Netflix-Data-Cleaning-ELT
│
├── dataset
├── python
├── screenshots
├── sql
│   ├── 01_create_table.sql
│   ├── 02_data_understanding.sql
│   ├── 03_data_cleaning.sql
│   └── 04_analysis.sql
└── README.md
```

## Cleaning Performed

- Removed duplicate records
- Filled missing country values
- Filled missing rating values
- Converted date format
- Split duration into value and type
- Created a clean table

## Analysis

- Total records
- Movies vs TV Shows
- Top Countries
- Top Directors
- Rating Distribution
- Release Year Analysis