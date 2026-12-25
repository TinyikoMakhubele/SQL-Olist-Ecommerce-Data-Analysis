-- Create staging table for Olist product data
CREATE TABLE products_staging (
    product_id VARCHAR2(50),
    product_category_name VARCHAR2(100),
    product_name_lenght VARCHAR2(50),
    product_description_lenght VARCHAR2(50),
    product_photos_qty VARCHAR2(50),
    product_weight_g VARCHAR2(50),
    product_length_cm VARCHAR2(50),
    product_height_cm VARCHAR2(50),
    product_width_cm VARCHAR2(50)
);
--checking the number of imported data
SELECT COUNT(*) AS total_products
FROM products_staging;

-- checking the first 10 product records
SELECT *
FROM products_staging
WHERE ROWNUM <= 10;

-- check for any missing values in product columns
SELECT
    COUNT(*) AS total_products,
    COUNT(product_id) AS product_ids,
    COUNT(product_category_name) AS category_names,
    COUNT(product_name_lenght) AS name_lengths,
    COUNT(product_description_lenght) AS description_lengths,
    COUNT(product_photos_qty) AS photo_quantities,
    COUNT(product_weight_g) AS product_weights,
    COUNT(product_length_cm) AS product_lengths,
    COUNT(product_height_cm) AS product_heights,
    COUNT(product_width_cm) AS product_widths
FROM products_staging;

-- counting distinct product IDs
SELECT
    COUNT(DISTINCT product_id) AS unique_product_ids
FROM products_staging;

-- Identifying  duplicate product IDs
SELECT
    COUNT(*) AS duplicate_product_ids
FROM (
    SELECT product_id
    FROM products_staging
    GROUP BY product_id
    HAVING COUNT(*) > 1
);

-- counting products in each category
SELECT
    product_category_name,
    COUNT(*) AS total_products
FROM products_staging
GROUP BY product_category_name
ORDER BY total_products DESC;

-- count products with no category names
SELECT
    COUNT(*) AS products_without_category
FROM products_staging
WHERE product_category_name IS NULL;

-- analysing product weight
SELECT
    MIN(TO_NUMBER(product_weight_g)) AS minimum_weight,
    MAX(TO_NUMBER(product_weight_g)) AS maximum_weight,
    ROUND(AVG(TO_NUMBER(product_weight_g)), 2) AS average_weight
FROM products_staging
WHERE product_weight_g IS NOT NULL;

-- analysing product dimensions
SELECT
    MIN(TO_NUMBER(product_length_cm)) AS minimum_length,
    MAX(TO_NUMBER(product_length_cm)) AS maximum_length,
    ROUND(AVG(TO_NUMBER(product_length_cm)), 2) AS average_length,
    MIN(TO_NUMBER(product_height_cm)) AS minimum_height,
    MAX(TO_NUMBER(product_height_cm)) AS maximum_height,
    ROUND(AVG(TO_NUMBER(product_height_cm)), 2) AS average_height,
    MIN(TO_NUMBER(product_width_cm)) AS minimum_width,
    MAX(TO_NUMBER(product_width_cm)) AS maximum_width,
    ROUND(AVG(TO_NUMBER(product_width_cm)), 2) AS average_width
FROM products_staging;

-- Identifying  products recorded with zero weight
SELECT COUNT(*) AS zero_weight_products
FROM products_staging
WHERE TO_NUMBER(product_weight_g) = 0;

-- products with zero recorded weight
SELECT
    product_id,
    product_category_name,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
FROM products_staging
WHERE TO_NUMBER(product_weight_g) = 0;

-- Identifying  products with no physical measurements
SELECT *
FROM products_staging
WHERE product_weight_g IS NULL
   OR product_length_cm IS NULL
   OR product_height_cm IS NULL
   OR product_width_cm IS NULL;
   
-- checking  physical measurements for the two incomplete products
SELECT
    product_id,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
FROM products_staging
WHERE product_id IN (
    '09ff539a621711667c43eba6a3bd8466',
    '5eb564652db742ff8f28759cd8d2652a'
);


-- checking the number of product and order-item records
SELECT COUNT(*) AS total_products
FROM products_staging;

SELECT COUNT(*) AS total_order_items
FROM order_items_staging;

-- analysing average product price across product categories
SELECT
    p.product_category_name,
    COUNT(oi.product_id) AS total_items_sold,
    ROUND(AVG(oi.price), 2) AS average_product_price
FROM products_staging p
JOIN order_items_staging oi
    ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY average_product_price DESC;


-- calculating total product sales value by category
SELECT
    NVL(p.product_category_name, 'Unclassified') AS product_category,
    COUNT(oi.product_id) AS total_items_sold,
    ROUND(SUM(oi.price), 2) AS total_sales_value
FROM products_staging p
JOIN order_items_staging oi
    ON p.product_id = oi.product_id
GROUP BY NVL(p.product_category_name, 'Unclassified')
ORDER BY total_sales_value DESC;

-- calculating each category's percentage contribution to total sales value
SELECT
    product_category,
    total_sales_value,
    ROUND(
        total_sales_value / SUM(total_sales_value) OVER () * 100,
        2
    ) AS sales_percentage
FROM (
    SELECT
        NVL(p.product_category_name, 'Unclassified') AS product_category,
        SUM(oi.price) AS total_sales_value
    FROM products_staging p
    JOIN order_items_staging oi
        ON p.product_id = oi.product_id
    GROUP BY NVL(p.product_category_name, 'Unclassified')
)
ORDER BY sales_percentage DESC;

-- Identifying  the 10 products with the highest total sales value
SELECT *
FROM (
    SELECT
        p.product_id,
        p.product_category_name,
        COUNT(*) AS total_order_items,
        ROUND(SUM(oi.price), 2) AS total_sales_value
    FROM products_staging p
    JOIN order_items_staging oi
        ON p.product_id = oi.product_id
    GROUP BY
        p.product_id,
        p.product_category_name
    ORDER BY total_sales_value DESC
)
WHERE ROWNUM <= 10;


-- Identifying  the 10 most frequently ordered products
SELECT *
FROM (
    SELECT
        p.product_id,
        p.product_category_name,
        COUNT(*) AS total_order_items,
        ROUND(AVG(oi.price), 2) AS average_item_price
    FROM products_staging p
    JOIN order_items_staging oi
        ON p.product_id = oi.product_id
    GROUP BY
        p.product_id,
        p.product_category_name
    ORDER BY total_order_items DESC
)
WHERE ROWNUM <= 10;

-- Identifying the 10 products with the highest total freight costs

SELECT *
FROM (
    SELECT
        p.product_id,
        p.product_category_name,
        COUNT(*) AS total_order_items,
        ROUND(SUM(oi.freight_value), 2) AS total_freight,
        ROUND(AVG(oi.freight_value), 2) AS average_freight
    FROM products_staging p
    JOIN order_items_staging oi
        ON p.product_id = oi.product_id
    GROUP BY
        p.product_id,
        p.product_category_name
    ORDER BY total_freight DESC
)
WHERE ROWNUM <= 10;


-- comparing  total product value against total freight cost per product

SELECT *
FROM (
    SELECT
        p.product_id,
        p.product_category_name,
        COUNT(*) AS total_order_items,
        ROUND(SUM(oi.price), 2) AS total_product_value,
        ROUND(SUM(oi.freight_value), 2) AS total_freight,
        ROUND(
            SUM(oi.freight_value) / NULLIF(SUM(oi.price), 0) * 100,
            2
        ) AS freight_percentage
    FROM products_staging p
    JOIN order_items_staging oi
        ON p.product_id = oi.product_id
    GROUP BY
        p.product_id,
        p.product_category_name
    ORDER BY freight_percentage DESC
)
WHERE ROWNUM <= 10;

-- Identifying products with the highest average selling prices
SELECT *
FROM (
    SELECT
        p.product_id,
        p.product_category_name,
        COUNT(*) AS total_order_items,
        ROUND(AVG(oi.price), 2) AS average_price,
        ROUND(SUM(oi.price), 2) AS total_product_value
    FROM products_staging p
    JOIN order_items_staging oi
        ON p.product_id = oi.product_id
    GROUP BY
        p.product_id,
        p.product_category_name
    ORDER BY average_price DESC
)
WHERE ROWNUM <= 10;

-- analysing overall product category performance
SELECT
    NVL(p.product_category_name, 'Unclassified') AS product_category,
    COUNT(*) AS total_order_items,
    ROUND(SUM(oi.price), 2) AS total_product_value,
    ROUND(AVG(oi.price), 2) AS average_selling_price
FROM products_staging p
JOIN order_items_staging oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_category_name
ORDER BY
    total_product_value DESC;