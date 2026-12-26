CREATE TABLE sellers_staging (
    seller_id VARCHAR2(50),
    seller_zip_code_prefix VARCHAR2(20),
    seller_city VARCHAR2(100),
    seller_state VARCHAR2(10)
);
-- checking  the total number of seller records

SELECT COUNT(*) AS total_sellers
FROM sellers_staging;

--Viewing the first 10 data in sellers records
SELECT *
FROM sellers_staging
WHERE ROWNUM <= 10;

-- checking any missing values 

SELECT
    COUNT(*) AS total_sellers,
    COUNT(seller_id) AS seller_ids,
    COUNT(seller_zip_code_prefix) AS zip_codes,
    COUNT(seller_city) AS seller_cities,
    COUNT(seller_state) AS seller_states
FROM sellers_staging;

-- checking for duplicate seller IDs are unique

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT seller_id) AS unique_seller_ids,
    COUNT(*) - COUNT(DISTINCT seller_id) AS duplicate_records
FROM sellers_staging;



-- analysing the geographical distribution of sellers by state

SELECT
    seller_state,
    COUNT(*) AS total_sellers
FROM sellers_staging
GROUP BY seller_state
ORDER BY total_sellers DESC;

-- Identifying the cities with the highest number of sellers

SELECT
    seller_city,
    seller_state,
    COUNT(*) AS total_sellers
FROM sellers_staging
GROUP BY seller_city, seller_state
ORDER BY total_sellers DESC
FETCH FIRST 10 ROWS ONLY;

-- measuring the geographical coverage of the seller network.

SELECT
    COUNT(DISTINCT seller_city) AS unique_cities,
    COUNT(DISTINCT seller_state) AS unique_states
FROM sellers_staging;


-- calculating each state's percentage contribution to the seller network

SELECT
    seller_state,
    COUNT(*) AS total_sellers,
    ROUND(
        COUNT(*) * 100 / (SELECT COUNT(*) FROM sellers_staging),
        2
    ) AS percentage_of_sellers
FROM sellers_staging
GROUP BY seller_state
ORDER BY total_sellers DESC;


-- checking whether seller ZIP code prefixes contain valid numeric values

SELECT
    COUNT(*) AS total_sellers,
    COUNT(CASE
        WHEN REGEXP_LIKE(TRIM(seller_zip_code_prefix), '^[0-9]+$')
        THEN 1
    END) AS numeric_zip_codes,
    COUNT(CASE
        WHEN NOT REGEXP_LIKE(TRIM(seller_zip_code_prefix), '^[0-9]+$')
        THEN 1
    END) AS non_numeric_zip_codes
FROM sellers_staging;

-- measuring the number of distinct ZIP code areas represented by sellers
SELECT
    COUNT(DISTINCT seller_zip_code_prefix) AS unique_zip_prefixes
FROM sellers_staging;

-- checking the  seller coverage in order items dataset

SELECT
    COUNT(DISTINCT seller_id) AS sellers_with_orders,
    COUNT(*) AS total_order_items
FROM order_items_staging
WHERE seller_id IN (
    SELECT seller_id
    FROM sellers_staging
);

-- identifying sellers who have no matching order-item records

SELECT
    COUNT(*) AS sellers_without_orders
FROM sellers_staging s
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items_staging oi
    WHERE oi.seller_id = s.seller_id
);

-- Identifying the sellers with the highest number of order items

SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(*) AS total_order_items
FROM sellers_staging s
JOIN order_items_staging oi
    ON s.seller_id = oi.seller_id
GROUP BY
    s.seller_id,
    s.seller_city,
    s.seller_state
ORDER BY total_order_items DESC
FETCH FIRST 10 ROWS ONLY;


-- identifying the sellers generating the highest product sales value

SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(*) AS total_order_items,
    ROUND(SUM(TO_NUMBER(oi.price)), 2) AS total_sales_value,
    ROUND(AVG(TO_NUMBER(oi.price)), 2) AS average_item_price
FROM sellers_staging s
JOIN order_items_staging oi
    ON s.seller_id = oi.seller_id
GROUP BY
    s.seller_id,
    s.seller_city,
    s.seller_state
ORDER BY total_sales_value DESC
FETCH FIRST 10 ROWS ONLY;


-- Identifying sellers associated with the highest total freight charges

SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(*) AS total_order_items,
    ROUND(SUM(TO_NUMBER(oi.freight_value)), 2) AS total_freight_value
FROM sellers_staging s
JOIN order_items_staging oi
    ON s.seller_id = oi.seller_id
GROUP BY
    s.seller_id,
    s.seller_city,
    s.seller_state
ORDER BY total_freight_value DESC
FETCH FIRST 10 ROWS ONLY;


-- comparing freight charges with product sales value for each seller

SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(*) AS total_order_items,
    ROUND(SUM(TO_NUMBER(oi.price)), 2) AS total_sales_value,
    ROUND(SUM(TO_NUMBER(oi.freight_value)), 2) AS total_freight_value,
    ROUND(
        SUM(TO_NUMBER(oi.freight_value)) /
        NULLIF(SUM(TO_NUMBER(oi.price)), 0) * 100,
        2
    ) AS freight_percentage
FROM sellers_staging s
JOIN order_items_staging oi
    ON s.seller_id = oi.seller_id
GROUP BY
    s.seller_id,
    s.seller_city,
    s.seller_state
HAVING SUM(TO_NUMBER(oi.price)) > 0
ORDER BY freight_percentage DESC
FETCH FIRST 10 ROWS ONLY;



-- Identifying sellers with the highest average product value per order item

SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(*) AS total_order_items,
    ROUND(AVG(TO_NUMBER(oi.price)), 2) AS average_item_price
FROM sellers_staging s
JOIN order_items_staging oi
    ON s.seller_id = oi.seller_id
GROUP BY
    s.seller_id,
    s.seller_city,
    s.seller_state
HAVING COUNT(*) >= 10
ORDER BY average_item_price DESC
FETCH FIRST 10 ROWS ONLY;


-- analysing freight-to-sales ratios among sellers

SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(*) AS total_order_items,
    ROUND(SUM(TO_NUMBER(oi.price)), 2) AS total_sales_value,
    ROUND(SUM(TO_NUMBER(oi.freight_value)), 2) AS total_freight_value,
    ROUND(
        SUM(TO_NUMBER(oi.freight_value)) /
        NULLIF(SUM(TO_NUMBER(oi.price)), 0) * 100,
        2
    ) AS freight_percentage
FROM sellers_staging s
JOIN order_items_staging oi
    ON s.seller_id = oi.seller_id
GROUP BY
    s.seller_id,
    s.seller_city,
    s.seller_state
HAVING COUNT(*) >= 50
ORDER BY freight_percentage DESC
FETCH FIRST 10 ROWS ONLY;



-- classifying sellers according to their total product sales value

SELECT
    CASE
        WHEN total_sales_value >= 100000 THEN 'High Sales'
        WHEN total_sales_value >= 10000 THEN 'Medium Sales'
        ELSE 'Low Sales'
    END AS seller_performance,
    COUNT(*) AS number_of_sellers,
    ROUND(AVG(total_sales_value), 2) AS average_sales_value
FROM (
    SELECT
        seller_id,
        SUM(TO_NUMBER(price)) AS total_sales_value
    FROM order_items_staging
    GROUP BY seller_id
)
GROUP BY
    CASE
        WHEN total_sales_value >= 100000 THEN 'High Sales'
        WHEN total_sales_value >= 10000 THEN 'Medium Sales'
        ELSE 'Low Sales'
    END
ORDER BY average_sales_value DESC;

-- calculating overall seller network performance metric

SELECT
    COUNT(DISTINCT seller_id) AS total_active_sellers,
    ROUND(SUM(TO_NUMBER(price)), 2) AS total_product_sales,
    ROUND(AVG(TO_NUMBER(price)), 2) AS average_item_price,
    ROUND(SUM(TO_NUMBER(freight_value)), 2) AS total_freight_value,
    ROUND(AVG(TO_NUMBER(freight_value)), 2) AS average_freight_value
FROM order_items_staging;


-- calculating each seller performance group's contribution to total product sales value.

SELECT
    seller_performance,
    COUNT(*) AS number_of_sellers,
    ROUND(SUM(total_sales_value), 2) AS group_sales_value,
    ROUND(AVG(total_sales_value), 2) AS average_seller_sales,
    ROUND(
        COUNT(*) * 100 / MAX(total_sellers),
        2
    ) AS percentage_of_sellers,
    ROUND(
        SUM(total_sales_value) * 100 / MAX(overall_sales),
        2
    ) AS percentage_of_total_sales
FROM (
    SELECT
        seller_id,
        total_sales_value,
        COUNT(*) OVER () AS total_sellers,
        SUM(total_sales_value) OVER () AS overall_sales,
        CASE
            WHEN total_sales_value >= 100000 THEN 'High Sales'
            WHEN total_sales_value >= 10000 THEN 'Medium Sales'
            ELSE 'Low Sales'
        END AS seller_performance
    FROM (
        SELECT
            seller_id,
            SUM(TO_NUMBER(price)) AS total_sales_value
        FROM order_items_staging
        GROUP BY seller_id
    )
)
GROUP BY seller_performance
ORDER BY group_sales_value DESC;