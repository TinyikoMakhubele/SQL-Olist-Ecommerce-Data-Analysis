CREATE TABLE category_translation_staging (
    product_category_name VARCHAR2(100),
    product_category_name_english VARCHAR2(100)
);


-- counting total translation records

SELECT COUNT(*) AS total_records
FROM category_translation_staging;


-- checking the first 10 records

SELECT *
FROM category_translation_staging
WHERE ROWNUM <= 10;


-- counting unique Portuguese category names

SELECT COUNT(DISTINCT product_category_name)
       AS unique_portuguese_categories
FROM category_translation_staging;


-- counting unique English category names

SELECT COUNT(DISTINCT product_category_name_english)
       AS unique_english_categories
FROM category_translation_staging;


-- checking missing values
SELECT
    COUNT(*) AS total_records,
    COUNT(product_category_name) AS portuguese_names,
    COUNT(product_category_name_english) AS english_names
FROM category_translation_staging;



-- Identifying exact duplicate translation groups

SELECT COUNT(*) AS duplicate_groups
FROM (
    SELECT
        product_category_name,
        product_category_name_english
    FROM category_translation_staging
    GROUP BY
        product_category_name,
        product_category_name_english
    HAVING COUNT(*) > 1
);



-- checking Portuguese-to-English mapping consistency

SELECT
    product_category_name,
    COUNT(DISTINCT product_category_name_english) AS english_name_count
FROM category_translation_staging
GROUP BY product_category_name
HAVING COUNT(DISTINCT product_category_name_english) > 1;



-- checking for repeated English category mappings

SELECT
    product_category_name_english,
    COUNT(DISTINCT product_category_name) AS portuguese_name_count
FROM category_translation_staging
GROUP BY product_category_name_english
HAVING COUNT(DISTINCT product_category_name) > 1;



-- Identifying product categories without translations

SELECT
    COUNT(DISTINCT p.product_category_name) AS unmatched_categories
FROM products_staging p
LEFT JOIN category_translation_staging t
    ON p.product_category_name = t.product_category_name
WHERE p.product_category_name IS NOT NULL
  AND t.product_category_name IS NULL;


-- evaluating product category translation coverage
SELECT
    COUNT(*) AS total_products,
    SUM(CASE
        WHEN t.product_category_name IS NOT NULL THEN 1
        ELSE 0
    END) AS products_with_translation,
    SUM(CASE
        WHEN p.product_category_name IS NOT NULL
         AND t.product_category_name IS NULL THEN 1
        ELSE 0
    END) AS products_without_translation
FROM products_staging p
LEFT JOIN category_translation_staging t
    ON p.product_category_name = t.product_category_name;
    
    
-- Identifying the two unmatched Portuguese categories

SELECT DISTINCT
    p.product_category_name
FROM products_staging p
LEFT JOIN category_translation_staging t
    ON p.product_category_name = t.product_category_name
WHERE p.product_category_name IS NOT NULL
  AND t.product_category_name IS NULL;


-- counting products belonging to unmatched categories

SELECT
    p.product_category_name,
    COUNT(*) AS product_count
FROM products_staging p
LEFT JOIN category_translation_staging t
    ON p.product_category_name = t.product_category_name
WHERE p.product_category_name IS NOT NULL
  AND t.product_category_name IS NULL
GROUP BY p.product_category_name
ORDER BY product_count DESC;