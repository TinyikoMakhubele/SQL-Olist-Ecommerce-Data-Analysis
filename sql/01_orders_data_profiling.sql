--creating a temporary staging table to prepare for data analysis
CREATE TABLE orders_staging (
    order_id VARCHAR2(50),
    customer_id VARCHAR2(50),
    order_status VARCHAR2(30),
    order_purchase_timestamp VARCHAR2(30),
    order_approved_at VARCHAR2(30),
    order_delivered_carrier_date VARCHAR2(30),
    order_delivered_customer_date VARCHAR2(30),
    order_estimated_delivery_date VARCHAR2(30)
);

--counting the number of records imported from the staging table to ensure the CSV import was sucessfull
SELECT COUNT(*)
FROM orders_staging;

--displaying  the first 10 records to inspect data from the table 
SELECT *
FROM orders_staging
WHERE ROWNUM <= 10;

--counting the available values in important timestamp columns
SELECT
    COUNT(*) AS total_orders,
    COUNT(order_approved_at) AS approved_dates,
    COUNT(order_delivered_carrier_date) AS carrier_dates,
    COUNT(order_delivered_customer_date) AS customer_delivery_dates,
    COUNT(order_estimated_delivery_date) AS estimated_delivery_dates
FROM orders_staging;

--grouping orders by their current status and count how many have recorded customer delivery timestamp
SELECT
    order_status,
    COUNT(*) AS total_orders,
    COUNT(order_delivered_customer_date) AS delivered_orders,
    COUNT(*) - COUNT(order_delivered_customer_date) AS missing_delivery_dates
FROM orders_staging
GROUP BY order_status
ORDER BY total_orders DESC;

--Identifying  groups with unusual records:
--1.orders marked with delievered with no timestamps 
--2.orders marked as cancelled with timestamps 
SELECT
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_delivered_carrier_date,
    order_delivered_customer_date
FROM orders_staging
WHERE
    (order_status = 'delivered'
     AND order_delivered_customer_date IS NULL)
    OR
    (order_status = 'canceled'
     AND order_delivered_customer_date IS NOT NULL);
     
 /*classifying  completed orders into three delivery categories:
1. early: Actual delivery date is before the estimated date
2. late: Actual delivery date is after the estimated date
3. on Time: Actual delivery date matches the estimated date */   
     
     SELECT
    CASE
        WHEN order_delivered_customer_date >
             order_estimated_delivery_date
        THEN 'Late'

        WHEN order_delivered_customer_date <
             order_estimated_delivery_date
        THEN 'Early'

        ELSE 'On Time'
    END AS delivery_performance,

    COUNT(*) AS total_orders

FROM orders_staging

WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL

GROUP BY
    CASE
        WHEN order_delivered_customer_date >
             order_estimated_delivery_date
        THEN 'Late'

        WHEN order_delivered_customer_date <
             order_estimated_delivery_date
        THEN 'Early'

        ELSE 'On Time'
    END

ORDER BY total_orders DESC;

--calculating the average number of days between the estimated delivery date and the actual customer delivery date

SELECT
    ROUND(
        AVG(
            TO_DATE(order_delivered_customer_date, 'YYYY-MM-DD HH24:MI:SS')
            -
            TO_DATE(order_estimated_delivery_date, 'YYYY-MM-DD HH24:MI:SS')
        ), 2
    ) AS avg_days_late
FROM orders_staging
WHERE order_status = 'delivered'
  AND TO_DATE(order_delivered_customer_date, 'YYYY-MM-DD HH24:MI:SS')
      >
      TO_DATE(order_estimated_delivery_date, 'YYYY-MM-DD HH24:MI:SS');
      
--calculating the number of late orders and their average delay for each purchase month
SELECT
    TO_CHAR(
        TO_DATE(order_purchase_timestamp, 'YYYY-MM-DD HH24:MI:SS'),
        'YYYY-MM'
    ) AS purchase_month,

    COUNT(*) AS late_orders,

    ROUND(
        AVG(
            TO_DATE(order_delivered_customer_date, 'YYYY-MM-DD HH24:MI:SS')
            -
            TO_DATE(order_estimated_delivery_date, 'YYYY-MM-DD HH24:MI:SS')
        ), 2
    ) AS avg_days_late

FROM orders_staging

WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND TO_DATE(order_delivered_customer_date, 'YYYY-MM-DD HH24:MI:SS')
      >
      TO_DATE(order_estimated_delivery_date, 'YYYY-MM-DD HH24:MI:SS')

GROUP BY TO_CHAR(
    TO_DATE(order_purchase_timestamp, 'YYYY-MM-DD HH24:MI:SS'),
    'YYYY-MM'
)

ORDER BY purchase_month;


--calculating monthly delivered order volumes, late order volumes and late-delivery percentages
SELECT
    TO_CHAR(
        TO_DATE(order_purchase_timestamp, 'YYYY-MM-DD HH24:MI:SS'),
        'YYYY-MM'
    ) AS purchase_month,

    COUNT(*) AS total_delivered_orders,

    SUM(
        CASE
            WHEN TO_DATE(order_delivered_customer_date, 'YYYY-MM-DD HH24:MI:SS')
                 >
                 TO_DATE(order_estimated_delivery_date, 'YYYY-MM-DD HH24:MI:SS')
            THEN 1
            ELSE 0
        END
    ) AS late_orders,

    ROUND(
        SUM(
            CASE
                WHEN TO_DATE(order_delivered_customer_date, 'YYYY-MM-DD HH24:MI:SS')
                     >
                     TO_DATE(order_estimated_delivery_date, 'YYYY-MM-DD HH24:MI:SS')
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS late_delivery_percentage

FROM orders_staging

WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL

GROUP BY TO_CHAR(
    TO_DATE(order_purchase_timestamp, 'YYYY-MM-DD HH24:MI:SS'),
    'YYYY-MM'
)

ORDER BY purchase_month;
