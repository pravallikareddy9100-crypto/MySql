-- EDA (Exploratory Data Analysis), EDA means Exploring Your Data.
-- Before doing analysis, you must first look at your data, understand it, and clean it — just like checking ingredients before cooking.
-- How many rows? How many columns?, Which columns have NULL or empty values?, we check shape, quality, duplicates, missing values, trends, and patterns.

#Check number of rows
SELECT COUNT(*) FROM layoffs;

#Look at sample data what excatly it lokks like 
SELECT * FROM layoffs;
# just two or three rows 
SELECT * FROM layoffs
LIMIT  5;

#4Identify missing values Or if you want to see the null values
SELECT company FROM layoffs
where total_laid_off IS NULL ;

SELECT company FROM layoffs
where total_laid_off IS NOT NULL;

SELECT company FROM layoffs
where INDUSTRY IS NULL  ;

#Find duplicates
SELECT company, date, COUNT(*)
FROM layoffs
GROUP BY company, date
HAVING COUNT(*) > 1;

#See basic stats
SELECT MIN(total_laid_off), MAX(total_laid_off), AVG(total_laid_off)
FROM layoffs;



-- TOUGHER QUERIES-- Earlier we looked at Companies with the most Layoffs. Now let's look at that per year. It's a little more difficult.
#Using a CTE here to find avg 

WITH avg_layoff AS (
    SELECT AVG(total_laid_off) AS avg_value
    FROM layoffs
)
SELECT company, total_laid_off
FROM layoffs, avg_layoff
WHERE total_laid_off > avg_value;

#Top 3 Companies for Layoffs Each Year (CTE + Ranking)
-- Step 1: Total layoffs per company each year
WITH company_year AS (
    SELECT 
        company,
        YEAR(date) AS year,
        SUM(total_laid_off) AS total_layoffs
    FROM layoffs
    GROUP BY company, YEAR(date)
),

-- Step 2: Rank them within each year
ranked AS (
    SELECT 
        company,
        year,
        total_layoffs,
        RANK() OVER (PARTITION BY year ORDER BY total_layoffs DESC) AS rnk
    FROM company_year
)

-- Step 3: Take only the top 3 for each year
SELECT company, year, total_layoffs, rnk
FROM ranked
WHERE rnk <= 3
ORDER BY year, total_layoffs DESC;










