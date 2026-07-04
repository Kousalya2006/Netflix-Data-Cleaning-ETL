-- Count Total Records
SELECT COUNT(*)
FROM netflix_raw;

-- View First 5 Rows
SELECT *
FROM netflix_raw
LIMIT 5;

-- Movies vs TV Shows
SELECT type,
COUNT(*)
FROM netflix_raw
GROUP BY type;

-- Missing Values
SELECT
COUNT(*) FILTER (WHERE director IS NULL) AS missing_director,
COUNT(*) FILTER (WHERE "cast" IS NULL) AS missing_cast,
COUNT(*) FILTER (WHERE country IS NULL) AS missing_country,
COUNT(*) FILTER (WHERE date_added IS NULL) AS missing_date,
COUNT(*) FILTER (WHERE rating IS NULL) AS missing_rating
FROM netflix_raw;

-- Duplicate Records
SELECT
show_id,
COUNT(*)
FROM netflix_raw
GROUP BY show_id
HAVING COUNT(*) > 1;