SELECT * FROM intern_files. cleaned_sample_superstore;

RENAME TABLE `uncleaned sample superstore` TO cleaned_sample_superstore;

SET SQL_SAFE_UPDATES = 0;

-- Row ID so duplicates can be removed safely
ALTER TABLE cleaned_sample_superstore
ADD COLUMN row_id INT AUTO_INCREMENT PRIMARY KEY FIRST;

ALTER TABLE cleaned_sample_superstore
  RENAME COLUMN `ï»¿Ship Mode`    TO ship_mode,
  RENAME COLUMN Segment        TO segment,
  RENAME COLUMN Country        TO country,
  RENAME COLUMN City           TO city,
  RENAME COLUMN State          TO state,
  RENAME COLUMN `Postal Code`  TO postal_code,
  RENAME COLUMN Region         TO region,
  RENAME COLUMN Category       TO category,
  RENAME COLUMN `Sub-Category` TO sub_category,
  RENAME COLUMN Sales          TO sales,
  RENAME COLUMN Quantity       TO quantity,
  RENAME COLUMN Discount       TO discount,
  RENAME COLUMN Profit         TO profit;

UPDATE cleaned_sample_superstore
SET ship_mode    = TRIM(ship_mode),
    segment        = TRIM(segment),
    country        = TRIM(country),
    city           = CONCAT(UPPER(LEFT(TRIM(city),1)), LOWER(SUBSTRING(TRIM(city),2))),
    state          = TRIM(state),
    postal_code  = LPAD(TRIM(postal_code), 5, '0'),
    region         = TRIM(region),
    category       = TRIM(category),
    sub_category = TRIM(sub_category);

UPDATE cleaned_sample_superstore SET sales    = NULL WHERE sales = '';
UPDATE cleaned_sample_superstore SET quantity = NULL WHERE quantity = '';
UPDATE cleaned_sample_superstore SET discount = NULL WHERE discount = '';
UPDATE cleaned_sample_superstore SET profit   = NULL WHERE profit = '';

SELECT DISTINCT sales FROM cleaned_sample_superstore
WHERE sales NOT REGEXP '^-?[0-9]+(\\.[0-9]+)?$' OR sales IS NULL;

SELECT DISTINCT quantity FROM cleaned_sample_superstore
WHERE quantity NOT REGEXP '^[0-9]+$' OR quantity IS NULL;

SELECT DISTINCT discount FROM cleaned_sample_superstore
WHERE discount NOT REGEXP '^[0-9]*\\.?[0-9]+$' OR discount IS NULL;

SELECT DISTINCT profit FROM cleaned_sample_superstore
WHERE profit NOT REGEXP '^-?[0-9]+(\\.[0-9]+)?$' OR profit IS NULL;

UPDATE cleaned_sample_superstore
SET sales    = REPLACE(REPLACE(REPLACE(TRIM(sales), '$', ''), ',', ''), ' ', ''),
    profit   = REPLACE(REPLACE(REPLACE(TRIM(profit), '$', ''), ',', ''), ' ', ''),
    quantity = TRIM(quantity),
    discount = REPLACE(TRIM(discount), '%', '');
    
    UPDATE cleaned_sample_superstore SET sales = NULL
WHERE sales NOT REGEXP '^-?[0-9]+(\\.[0-9]+)?$';

UPDATE cleaned_sample_superstore SET profit = NULL
WHERE profit NOT REGEXP '^-?[0-9]+(\\.[0-9]+)?$';

UPDATE cleaned_sample_superstore SET quantity = NULL
WHERE quantity NOT REGEXP '^[0-9]+$';

UPDATE cleaned_sample_superstore SET discount = NULL
WHERE discount NOT REGEXP '^[0-9]*\\.?[0-9]+$';

DELETE FROM cleaned_sample_superstore
WHERE sales IS NULL OR profit IS NULL OR quantity IS NULL
   OR CAST(sales AS DECIMAL(12,2)) < 0
   OR CAST(quantity AS SIGNED) <= 0
   OR CAST(discount AS DECIMAL(4,2)) NOT BETWEEN 0 AND 1;

ALTER TABLE uncleaned_sample_superstore
  MODIFY Sales    DECIMAL(12,2),
  MODIFY Quantity INT,
  MODIFY Discount DECIMAL(4,2),
  MODIFY Profit   DECIMAL(12,2);

ALTER TABLE cleaned_sample_superstore
ADD COLUMN profit_margin DECIMAL(8,4);

UPDATE cleaned_sample_superstore
SET profit_margin = profit / NULLIF(sales, 0);

SELECT COUNT(*) FROM cleaned_sample_superstore;
SELECT DISTINCT ship_mode, segment, region, category
FROM cleaned_sample_superstore;
SELECT MIN(sales), MAX(sales), MIN(profit), MAX(profit)
FROM cleaned_sample_superstore;

SET SQL_SAFE_UPDATES = 1;

SELECT * FROM cleaned_sample_superstore;