-- creating a staging table for  order payments

CREATE TABLE order_payments_staging (
    order_id VARCHAR2(50),
    payment_sequential VARCHAR2(20),
    payment_type VARCHAR2(50),
    payment_installments VARCHAR2(20),
    payment_value VARCHAR2(30)
);

-- checking the number of imported payment records

SELECT COUNT(*)
FROM order_payments_staging;

-- checking the first 10 payment records

SELECT *
FROM order_payments_staging
WHERE ROWNUM <= 10;

-- checking for missing values

SELECT
    COUNT(*) AS total_records,
    COUNT(order_id) AS order_ids,
    COUNT(payment_type) AS payment_types,
    COUNT(payment_value) AS payment_values,
    COUNT(payment_installments) AS installment_values
FROM order_payments_staging;

-- checking for duplicate payment records 

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id || '-' || payment_sequential) AS unique_payments
FROM order_payments_staging;

-- identifying which payment method  is the most used 
SELECT
    payment_type,
    COUNT(*) AS number_of_payments,
    ROUND(
        COUNT(*) * 100 / SUM(COUNT(*)) OVER (), 2
    ) AS percentage
FROM order_payments_staging
GROUP BY payment_type
ORDER BY number_of_payments DESC;

-- calculating total and average payment values

SELECT
    ROUND(SUM(TO_NUMBER(payment_value)), 2) AS total_payment_value,
    ROUND(AVG(TO_NUMBER(payment_value)), 2) AS average_payment_value,
    ROUND(MIN(TO_NUMBER(payment_value)), 2) AS lowest_payment,
    ROUND(MAX(TO_NUMBER(payment_value)), 2) AS highest_payment
FROM order_payments_staging;

-- analysing the number of instalments choosed by customers  by customers

SELECT
    payment_installments,
    COUNT(*) AS number_of_payments
FROM order_payments_staging
GROUP BY payment_installments
ORDER BY TO_NUMBER(payment_installments);


-- investigating zero payment values and zero instalment records

SELECT
    payment_type,
    payment_value,
    payment_installments,
    COUNT(*) AS number_of_records
FROM order_payments_staging
WHERE TO_NUMBER(payment_value) = 0
   OR TO_NUMBER(payment_installments) = 0
   OR payment_type = 'not_defined'
GROUP BY
    payment_type,
    payment_value,
    payment_installments
ORDER BY payment_type;