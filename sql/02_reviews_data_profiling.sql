--checking number of records
SELECT COUNT(*)
FROM reviews_staging;

--Inspect impported data of first 10 rows 
SELECT * 
FROM reviews_staging
WHERE ROWNUM <=10;

--checking for missing values
SELECT
    COUNT(*) AS total_records,
    COUNT(review_id) AS records_with_review_id,
    COUNT(order_id) AS records_with_order_id,
    COUNT(review_score) AS records_with_score
FROM REVIEWS_STAGING;


--identifying orders associated with multiple review records.
SELECT
    COUNT(*) AS total_review_records,
    COUNT(DISTINCT order_id) AS unique_orders_reviewed
FROM REVIEWS_STAGING;


--identifying orders with more than 1  review 
SELECT
    order_id,
    COUNT(*) AS review_count
FROM REVIEWS_STAGING
GROUP BY order_id
HAVING COUNT(*) > 1;


--counting how many individual orders have more than one review record
SELECT COUNT(*) AS orders_with_multiple_reviews
FROM (
    SELECT order_id
    FROM reviews_staging
    GROUP BY order_id
    HAVING COUNT(*) > 1
);

--checking whether orders with multiple reviews with the same IDs
SELECT
    order_id,
    COUNT(*) AS review_records,
    COUNT(DISTINCT review_id) AS distinct_review_ids
FROM reviews_staging
GROUP BY order_id
HAVING COUNT(*) > 1;


--counting how many reviews recieved a score 
SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM reviews_staging
GROUP BY review_score
ORDER BY review_score;

--counting average scores of reviews 
SELECT
    ROUND(AVG(TO_NUMBER(review_score)), 2) AS average_review_score
FROM reviews_staging;


--checking that reviews are from 1 to 5 
SELECT
    COUNT(*) AS invalid_scores
FROM reviews_staging
WHERE TO_NUMBER(review_score) NOT BETWEEN 1 AND 5;

SELECT
    order_id,
    ROUND(AVG(TO_NUMBER(review_score)), 2) AS average_review_score,
    COUNT(*) AS number_of_reviews
FROM reviews_staging
GROUP BY order_id;

--number of unique  order ids

SELECT COUNT(*) AS orders_with_reviews
FROM (
    SELECT order_id
    FROM reviews_staging
    GROUP BY order_id
);

SELECT
    order_id,
    order_status,
    order_delivered_customer_date,
    order_estimated_delivery_date
FROM orders_staging
WHERE ROWNUM <= 10;