
-- SQL Project: Layoffs Data Cleaning
-- Data source: https://www.kaggle.com/datasets/swaptr/layoffs-2022

-- Step 1: Create a staging table to preserve the original data
CREATE TABLE world_layoffs.layoffs_staging LIKE world_layoffs.layoffs;

INSERT INTO world_layoffs.layoffs_staging
SELECT * FROM world_layoffs.layoffs;

-- Step 2: Remove exact duplicates
-- First we add a column with the row number to identify duplicates
CREATE TABLE world_layoffs.layoffs_staging2 AS
SELECT *, 
       ROW_NUMBER() OVER (
           PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
           ORDER BY company
       ) AS row_num
FROM world_layoffs.layoffs_staging;

-- Then we remove the duplicate records
DELETE FROM world_layoffs.layoffs_staging2
WHERE row_num > 1;

-- Finally, we remove the auxiliary column row_num
ALTER TABLE world_layoffs.layoffs_staging2
DROP COLUMN row_num;

-- Step 3: Data Standardization

-- Fix empty values in 'industry'
UPDATE world_layoffs.layoffs_staging2
SET industry = NULL
WHERE industry = '';

-- Fill in null values for 'industry' based on other rows from the same company
UPDATE world_layoffs.layoffs_staging2 t1
JOIN world_layoffs.layoffs_staging2 t2 ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL AND t2.industry IS NOT NULL;

-- Standardize values of the 'industry' column
UPDATE world_layoffs.layoffs_staging2
SET industry = 'Crypto'
WHERE industry IN ('Crypto Currency', 'CryptoCurrency');

-- Fix inconsistent values in 'country' column
UPDATE world_layoffs.layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country);

-- Convert 'date' column to DATE type
UPDATE world_layoffs.layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

ALTER TABLE world_layoffs.layoffs_staging2
MODIFY COLUMN `date` DATE;

-- Step 4: Handling null values

-- remove records where there is no relevant dismissal data
DELETE FROM world_layoffs.layoffs_staging2
WHERE total_laid_off IS NULL
  AND percentage_laid_off IS NULL;

-- Final Step: Check the final table 
SELECT * FROM world_layoffs.layoffs_staging2;
