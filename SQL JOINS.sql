-- Joins are used when you want to get data from multiple tables at the same time.
-- Think of a JOIN like “matching rows based on a common column.” 

-- Create a small second table for practice
CREATE TABLE company_info (
    company VARCHAR(100),
    ceo VARCHAR(100),
    founded_year INT
);
-- lets insert some random data 
INSERT INTO company_info (company, ceo, founded_year)
VALUES
('Google', 'Sundar Pichai', 1998),
('Meta', 'Mark Zuckerberg', 2004),
('Amazon', 'Andy Jassy', 1994),
('Microsoft', 'Satya Nadella', 1975),
('Infosys', 'Salil Parekh', 1981),
('Stripe', 'Patrick Collison', 2010),
('Uber', 'Dara Khosrowshahi', 2009);

select * from company_info;  # table is created with all data 

-- lets see how how join works 	
SELECT l.company,  i.ceo
FROM layoffs l
LEFT JOIN company_info i 
ON l.company = i.company;  # here l and i represrents the tables 

-- There are two categories of joins:
-- INNER JOIN → give me only the matching rows
-- OUTER JOIN → give me all the rows (even if they don’t match)
-- OUTER JOIN includes all left,right and full outer joins 

#LEFT JOIN --“Show ALL rows from the LEFT table (first one), and matching rows from the right table.If no match → show NULL.”
SELECT *
FROM layoffs l
LEFT JOIN company_info c
ON l.company = c.company;  # here it shows the All companies from layoffs and CEO data from left table 

#RIGHT JOIN --“Show ALL rows from the RIGHT table (second one), and matching rows from the left table. If no match → NULL from layoffs.”
SELECT *
FROM layoffs l
RIGHT JOIN company_info c
ON l.company = c.company;   #All companies from company_info


#FULL OUTER JOIN--“Show ALL rows from BOTH tables that match where possible.If no match → show NULL.”
SELECT *
FROM layoffs l
LEFT JOIN company_info c
ON l.company = c.company

UNION

SELECT *
FROM layoffs l
RIGHT JOIN company_info c
ON l.company = c.company;

#Union UNION is used to combine the results of two SELECT statements into one output.
-- Think of it like stacking two tables on top of each other.
#RULES of UNION
-- Both SELECT queries must have same number of columns and the data types must be similar 
-- Column order must match
-- here we heve UNION ALL  that Keeps duplicates and faster where union keeps duplicates and slow 

SELECT country
FROM layoffs

UNION ALL 

SELECT ceo
FROM company_info;


-- We can join the multible tables 
-- SELECT *
-- FROM table1
-- JOIN table2 ON condition
-- JOIN table3 ON condition;

