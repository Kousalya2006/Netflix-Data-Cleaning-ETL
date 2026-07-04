-- =====================================
-- Netflix Data Analysis
-- =====================================

-- Total Records
SELECT COUNT(*) AS total_records
FROM netflix_clean;

-- Movies vs TV Shows
SELECT type, COUNT(*)
FROM netflix_clean
GROUP BY type;

-- Top 10 Countries
SELECT country, COUNT(*) AS total
FROM netflix_clean
GROUP BY country
ORDER BY total DESC
LIMIT 10;

-- Top 10 Directors
SELECT director, COUNT(*) AS total
FROM netflix_clean
WHERE director IS NOT NULL
GROUP BY director
ORDER BY total DESC
LIMIT 10;

-- Rating Distribution
SELECT rating, COUNT(*) AS total
FROM netflix_clean
GROUP BY rating
ORDER BY total DESC;

-- Movies Released Per Year
SELECT release_year, COUNT(*) AS total
FROM netflix_clean
GROUP BY release_year
ORDER BY release_year DESC;