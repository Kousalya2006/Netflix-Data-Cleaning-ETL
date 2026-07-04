e- =====================================
-- Netflix Data Cleaning
-- Step 1: Create Clean Table
-- =====================================

DROP TABLE IF EXISTS netflix_clean;

CREATE TABLE netflix_clean AS
SELECT *
FROM netflix_raw;

-- =====================================
-- Step 2: Check Duplicate Records
-- =====================================

SELECT
    show_id,
    COUNT(*)
FROM netflix_clean
GROUP BY show_id
HAVING COUNT(*) > 1;

-- =====================================
-- Step 3: Check Missing Values
-- =====================================

SELECT
COUNT(*) FILTER (WHERE director IS NULL) AS missing_director,
COUNT(*) FILTER (WHERE "cast" IS NULL) AS missing_cast,
COUNT(*) FILTER (WHERE country IS NULL) AS missing_country,
COUNT(*) FILTER (WHERE date_added IS NULL) AS missing_date,
COUNT(*) FILTER (WHERE rating IS NULL) AS missing_rating
FROM netflix_clean;

-- =====================================
-- Step 4: Fill Missing Country
-- =====================================

UPDATE netflix_clean
SET country = 'Unknown'
WHERE country IS NULL;

-- =====================================
-- Step 5: Fill Missing Rating
-- =====================================

UPDATE netflix_clean
SET rating = 'Not Rated'
WHERE rating IS NULL;

-- =====================================
-- Step 6: Convert Date Format
-- =====================================

ALTER TABLE netflix_clean
ADD COLUMN date_added_new DATE;

UPDATE netflix_clean
SET date_added_new = TO_DATE(date_added, 'Month DD, YYYY')
WHERE date_added IS NOT NULL;

-- =====================================
-- Step 7: Split Duration
-- =====================================

ALTER TABLE netflix_clean
ADD COLUMN duration_value INT;

ALTER TABLE netflix_clean
ADD COLUMN duration_type VARCHAR(20);

UPDATE netflix_clean
SET
duration_value = SPLIT_PART(duration, ' ', 1)::INT,
duration_type = SPLIT_PART(duration, ' ', 2);