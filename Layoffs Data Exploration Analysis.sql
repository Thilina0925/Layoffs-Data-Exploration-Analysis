-- 04)

SELECT company, sum(total_laid_off)
FROM world_layoffs.layoffs_staging2
ORDER BY 2 DESC
LIMIT 5;

-- 05)

SELECT min(`date`) , max(`date`)
FROM world_layoffs.layoffs_staging2;

-- 06)


-- 11)

select substring(`date` , 6 , 2) as `month` , sum(total_laid_off)
from layoffs_staging2
group by `month`;

-- 12)

select substring(`date` , 6 , 2) as `month` , sum(total_laid_off)
from layoffs_staging2
group by `month`
order by 1 asc;

-- 13)

select substring(`date` , 6 , 2) as `month` , sum(total_laid_off)
from layoffs_staging2
where `month` is not null
group by `month`
order by 1 asc;


-- 14)

select substring(`date` , 6 , 2) as `month` , sum(total_laid_off)
from layoffs_staging2
where substring(`date` , 6 , 2) is not null
group by `month`
order by 1 asc;

-- 15)

select substring(`date` , 1 , 7) as `month` , sum(total_laid_off)
from layoffs_staging2
group by `month`
order by 1 asc;

-- 16)

select substring(`date` , 1 , 7) as `month` , sum(total_laid_off)
from layoffs_staging2
where substring(`date` , 1 , 7) is not null
group by `month`
order by 1 asc;

-- 17)

WITH Rolling_Total AS 
(
SELECT SUBSTRING(`date`,1,7) as `Month`, SUM(total_laid_off) AS total_off
FROM layoffs_staging2
where substring(`date` , 1 , 7) is not null
GROUP BY `Month`
ORDER BY 1 ASC
)
SELECT `Month`, SUM(total_off) OVER (ORDER BY `Month` ASC) as rolling_total
FROM Rolling_Total;


-- 18)

select company , `date` , sum(total_laid_off)
from layoffs_staging2
group by company , `date`;


-- 19)

select company , year(`date`) , sum(total_laid_off)
from layoffs_staging2
group by company ,  year(`date`);
