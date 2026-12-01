-- DATA CLEANING
	-- checking duplicates 
	-- standardised columns : finding issues in the data and fixing it
    -- null values and blank values
    -- remove any columns : any unwanted columns

SELECT * FROM sql_project1;

CREATE TABLE world_layoffs	#always make another table before cleaning the data
LIKE sql_project1;

SELECT * FROM world_layoffs;

INSERT world_layoffs SELECT * FROM sql_project1;

WITH duplicate_cte AS
(
SELECT *,
ROW_NUMBER() OVER(PARTITION BY company, location,
industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) row_num
FROM world_layoffs
)
SELECT * FROM duplicate_cte 
WHERE row_num > 1;

SELECT * FROM world_layoffs
where company = "Casper";

CREATE TABLE `world_layoffs_2` ( 		# again creating an another table to remove the duplicate values
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SELECT * FROM world_layoffs_2;

INSERT INTO world_layoffs_2
SELECT *,
ROW_NUMBER() OVER(PARTITION BY company, location,
industry, total_laid_off, percentage_laid_off, `date`,
stage, country, funds_raised_millions) row_num
FROM world_layoffs;

DELETE FROM world_layoffs_2  #make sure to erase the duplicate values 
WHERE row_num>1;

-- Standardizing Data

SELECT company,TRIM(company) FROM world_layoffs_2; # removing the spaces from both side 
UPDATE world_layoffs_2
set company = TRIM(company);

SELECT DISTINCT(industry) # checking whether in industry column similar name multiple rows are there or not
from world_layoffs_2;

SELECT * 
from world_layoffs_2
WHERE industry LIKE "Crypto%";

UPDATE world_layoffs_2
set industry = 'Crypto'
WHERE industry like 'Crypto%';

SELECT DISTINCT(country), TRIM(TRAILING "." FROM country) # in country columm removing dot from one row 
FROM world_layoffs_2
ORDER BY 1;

UPDATE world_layoffs_2
SET country =  TRIM(TRAILING "." FROM country)
where country like "United states%";

-- null values and blank values

SELECT * FROM world_layoffs_2
WHERE total_laid_off IS NULL 
AND percentage_laid_off IS NULL;

SELECT * 				#check industry column has a null/blank value or not
from world_layoffs_2
WHERE industry is null 
or industry = '';

SELECT * FROM world_layoffs_2 #just checking one specific row weather their values are same nor not
WHERE company = "Airbnb";

SELECT TB1.industry, TB2.industry # created 2 tbl to check how many null/blank value is there, and also in how many not null 
FROM world_layoffs_2 TB1
JOIN world_layoffs_2 TB2
	ON TB1.company = TB2.company
WHERE (TB1.industry IS NULL OR TB1.industry = '') 
AND TB2.industry IS NOT NULL;

UPDATE world_layoffs_2  # converted the blank space to null value 
SET industry = NULL
where industry = '';

UPDATE world_layoffs_2 TB1 	# updating we are passing the tb2 not null values to tb1 null values 
JOIN world_layoffs_2 TB2
	ON TB1.company = TB2.company
SET TB1.industry = TB2.industry 
WHERE TB1.industry IS NULL 
AND TB2.industry IS NOT NULL;

DELETE 
FROM world_layoffs_2 # we dont need this null value rows in the upcoming EDA project so deleting it 
WHERE total_laid_off IS NULL 
AND percentage_laid_off IS NULL;

ALTER TABLE world_layoffs_2
DROP COLUMN row_num;

SELECT `date` from world_layoffs_2;

UPDATE world_layoffs_2		# changing the date column datatype from Text to Date 
SET `date` = str_to_date(`date`, "%m/%d/%Y");

ALTER Table world_layoffs_2
MODIFY column `date` date;

SELECT * FROM world_layoffs_2;
