select * from layoffs__staging2;

#checking maximum and minimum laidoff
select max(total_laid_off), min(total_laid_off) from layoffs__staging2;


SELECT MAX(percentage_laid_off),  MIN(percentage_laid_off)
FROM layoffs__staging2;


SELECT *
FROM layoffs__staging2
WHERE  percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;
;

SELECT company, total_laid_off
FROM layoffs__staging
ORDER BY total_laid_off DESC
LIMIT 5;


SELECT company, SUM(total_laid_off) as total
FROM layoffs__staging2
GROUP BY company
ORDER BY sum(total_laid_off) DESC
LIMIT 10;

SELECT location, SUM(total_laid_off)
FROM layoffs__staging2
GROUP BY location
ORDER BY 2 DESC
LIMIT 10;

-- this it total in the past 3 years or in the dataset

SELECT country, SUM(total_laid_off)
FROM layoffs__staging2
GROUP BY country
ORDER BY 2 DESC;

SELECT YEAR(date), SUM(total_laid_off)
FROM layoffs__staging2
GROUP BY YEAR(date)
ORDER BY 1 ASC;


SELECT industry, SUM(total_laid_off)
FROM layoffs__staging2
GROUP BY industry
ORDER BY 2 DESC;


SELECT stage, SUM(total_laid_off)
FROM layoffs__staging2
GROUP BY stage
ORDER BY 2 DESC;

with years_laidoffs as
(
select company , year(`date`) as years, sum(total_laid_off) as total 
from layoffs__staging2
group by company,year(`date`)
order by sum(total_laid_off) Desc
),
ordering as 
(
select company ,years, total , dense_rank() over (partition by years order by total desc) as ranking
from years_laidoffs
)
select company,years,total,ranking from ordering 
where ranking <=3 and years is not null
order by years asc, total desc ;



WITH DATE_CTE AS 
(
SELECT SUBSTRING(date,1,7) as dates, SUM(total_laid_off) AS total_laid_off
FROM layoffs__staging2
GROUP BY dates
ORDER BY dates ASC
)
SELECT dates,total_laid_off, SUM(total_laid_off) OVER (ORDER BY dates ASC) as rolling_total_layoffs
FROM DATE_CTE
ORDER BY dates ASC;