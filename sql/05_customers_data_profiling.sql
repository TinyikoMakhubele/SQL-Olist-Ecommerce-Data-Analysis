-- checking the total number of customer records
SELECT COUNT(*) AS total_customers
FROM customers_staging;

-- checking the first 10 customer records
SELECT *
FROM customers_staging
WHERE ROWNUM <= 10;

-- checking for any  missing values
SELECT
    COUNT(*) AS total_records,
    COUNT(customer_id) AS customer_ids,
    COUNT(customer_unique_id) AS unique_customer_ids,
    COUNT(customer_zip_code_prefix) AS zip_codes,
    COUNT(customer_city) AS cities,
    COUNT(customer_state) AS states
FROM customers_staging;


-- checking for duplicate customer IDs
SELECT
    COUNT(*) AS duplicate_customer_ids
FROM (
    SELECT customer_id
    FROM customers_staging
    GROUP BY customer_id
    HAVING COUNT(*) > 1
);

-- checking  how many distinct customers are represented
SELECT
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customers_staging;

-- checking for duplicate customer unique IDs
SELECT
    COUNT(*) AS repeated_customer_unique_ids
FROM (
    SELECT customer_unique_id
    FROM customers_staging
    GROUP BY customer_unique_id
    HAVING COUNT(*) > 1
);

-- counting  customers from  Brazilian state
SELECT
    customer_state,
    COUNT(*) AS total_customer_records
FROM customers_staging
GROUP BY customer_state
ORDER BY total_customer_records DESC;

-- Identifying the top 10 cities by customer records
SELECT
    customer_city,
    customer_state,
    COUNT(*) AS total_customers
FROM customers_staging
GROUP BY customer_city, customer_state
ORDER BY total_customers DESC
FETCH FIRST 10 ROWS ONLY;


-- Identifying the number of distinct customers in each state
SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customers_staging
GROUP BY customer_state
ORDER BY unique_customers DESC;

-- Identifying the top 10 cities by distinct customers
SELECT
    customer_city,
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customers_staging
GROUP BY customer_city, customer_state
ORDER BY unique_customers DESC
FETCH FIRST 10 ROWS ONLY;

-- counting the  coverage of Olist's customer base
SELECT
    COUNT(DISTINCT customer_state) AS total_states,
    COUNT(DISTINCT customer_city) AS total_cities,
    COUNT(DISTINCT customer_zip_code_prefix) AS total_zip_code_prefixes
FROM customers_staging;