SELECT * FROM world_layoffs_2;

SELECT MAX(total_laid_off), MAX(percentage_laid_off)
from world_layoffs_2;

SELECT * 
FROM world_layoffs_2
where percentage_laid_off = 1
order by funds_raised_millions desc;

SELECT country, SUM(total_laid_off)
from world_layoffs_2
group by country
order by 2 desc;

SELECT MIN(`date`),MAX(`date`)
FROM world_layoffs_2;

SELECT YEAR(`date`) AS YEAR, SUM(total_laid_off) AS TOTAL_LAID_OFF
FROM world_layoffs_2
WHERE `date` IS NOT NULL
GROUP BY YEAR(`date`)
ORDER BY 2 desc ;

SELECT substring(`date`,1,7) As `Month`,SUM(total_laid_off)
FROM world_layoffs_2
WHERE substring(`date`,1,7) is not null
GROUP BY `Month`
ORDER BY 1 ASC;

WITH Rolling_total AS
(
SELECT substring(`date`,1,7) AS `Month`, SUM(total_laid_off) AS sum_laid_off
FROM world_layoffs_2
WHERE substring(`date`,1,7) is not null
GROUP BY `Month`
ORDER BY 1 ASC
)
SELECT `Month`, sum_laid_off, SUM(sum_laid_off) OVER(ORDER BY `Month`) AS rolling_total
FROM Rolling_total;

-- How many companies are laying off per year
SELECT company, `date`, SUM(total_laid_off)
from world_layoffs_2
GROUP BY company, `date`
ORDER BY 3 DESC;

WITH company_year (company, years, total_layoffs) AS
(
SELECT company, YEAR(`date`), SUM(total_laid_off)
from world_layoffs_2
GROUP BY company, YEAR(`date`)
), company_year_rank As
(
SELECT *, dense_rank() OVER(PARTITION BY years ORDER BY total_layoffs DESC) AS Ranking
from company_year
WHERE years is not null
)
SELECT * FROM company_year_rank
where Ranking  <= 5;















