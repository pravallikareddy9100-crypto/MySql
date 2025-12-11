-- CASE statements allow us to apply logic in SQL.
-- They work like IF / ELSE IF / ELSE in programming languages or Excel.
-- We can create new labels, categories, or perform calculations.

SELECT company,
       total_laid_off,
       CASE
           WHEN total_laid_off < 100 THEN 'Small'
       END AS layoff_size
FROM layoffs;     #If layoffs < 100 → label it as Small and here Everything else becomes NULL because no other CASE is defined.

# we can run with multiple cases 
SELECT company,
       total_laid_off,
       CASE
           WHEN total_laid_off < 100 THEN 'Small'
           WHEN total_laid_off BETWEEN 100 AND 500 THEN 'Medium'
           WHEN total_laid_off > 500 THEN 'Large'
       END AS layoff_size
FROM layoffs;

#Categorize percentage of layoffs

SELECT company,
       percentage_laid_off,
       CASE
           WHEN percentage_laid_off = 1 THEN 'Shutdown'
           WHEN percentage_laid_off >= 0.5 THEN 'Major Layoff'
           WHEN percentage_laid_off > 0 THEN 'Some Layoffs'
           ELSE 'No Data'
       END AS impact
FROM layoffs;


#Categorize industries by risk

SELECT industry,
       SUM(total_laid_off) AS total_layoffs,
       CASE
           WHEN SUM(total_laid_off) > 5000 THEN 'High Risk'
           WHEN SUM(total_laid_off) > 1000 THEN 'Medium Risk'
           ELSE 'Low Risk'
       END AS risk_level
FROM layoffs
GROUP BY industry;

#Categorize company funding stage

SELECT company,
       stage,
       CASE
           WHEN stage IN ('Seed','Series A') THEN 'Early Startup'
           WHEN stage IN ('Series B','Series C') THEN 'Growing Startup'
           WHEN stage IN ('Series D','Series E') THEN 'Late Startup'
           ELSE 'Unknown'
       END AS stage_type
FROM layoffs;

-- CASE statements let you run conditional logic in SQL.
-- Use CASE when you want to:
-- ✔ Add new labels
-- ✔ Categorize values
-- ✔ Perform conditional calculations
-- ✔ Apply business rules

-- (CASE syntax:
#CASE
   -- WHEN condition THEN result
   -- WHEN condition THEN result
	-- ELSE optional_result
#END)  
