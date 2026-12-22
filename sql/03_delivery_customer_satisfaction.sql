--establishing order performance
SELECT
    order_id,

    CASE
        WHEN TRUNC(TO_DATE(order_delivered_customer_date,
             'YYYY-MM-DD HH24:MI:SS'))
             < TRUNC(TO_DATE(order_estimated_delivery_date,
             'YYYY-MM-DD HH24:MI:SS'))
        THEN 'Early'

        WHEN TRUNC(TO_DATE(order_delivered_customer_date,
             'YYYY-MM-DD HH24:MI:SS'))
             = TRUNC(TO_DATE(order_estimated_delivery_date,
             'YYYY-MM-DD HH24:MI:SS'))
        THEN 'On Time'

        ELSE 'Late'
    END AS delivery_performance

FROM orders_staging

WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL;

--establishing the orders that fall in each category 

SELECT
    delivery_performance,
    COUNT(*) AS total_orders
FROM (
    SELECT
        CASE
            WHEN TRUNC(TO_DATE(order_delivered_customer_date,
                 'YYYY-MM-DD HH24:MI:SS'))
                 < TRUNC(TO_DATE(order_estimated_delivery_date,
                 'YYYY-MM-DD HH24:MI:SS'))
            THEN 'Early'

            WHEN TRUNC(TO_DATE(order_delivered_customer_date,
                 'YYYY-MM-DD HH24:MI:SS'))
                 = TRUNC(TO_DATE(order_estimated_delivery_date,
                 'YYYY-MM-DD HH24:MI:SS'))
            THEN 'On Time'

            ELSE 'Late'
        END AS delivery_performance

    FROM orders_staging
    WHERE order_status = 'delivered'
    AND order_delivered_customer_date IS NOT NULL
)
GROUP BY delivery_performance
ORDER BY total_orders DESC;

-- combining delivery information with customer reviews
SELECT
    o.order_id,
    r.average_review_score,
    r.number_of_reviews,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date

FROM orders_staging o

INNER JOIN (
    SELECT
        order_id,
        AVG(TO_NUMBER(review_score)) AS average_review_score,
        COUNT(*) AS number_of_reviews
    FROM reviews_staging
    GROUP BY order_id
) r

ON o.order_id = r.order_id

WHERE o.order_status = 'delivered'
AND o.order_delivered_customer_date IS NOT NULL;

-- calculating the average customer review score for each delivery performance category

SELECT
    delivery_performance,
    COUNT(*) AS total_orders,
    ROUND(AVG(average_review_score), 2) AS average_customer_rating

FROM (
    SELECT
        o.order_id,
        r.average_review_score,

        CASE
            WHEN TRUNC(TO_DATE(o.order_delivered_customer_date,
                 'YYYY-MM-DD HH24:MI:SS'))
                 < TRUNC(TO_DATE(o.order_estimated_delivery_date,
                 'YYYY-MM-DD HH24:MI:SS'))
            THEN 'Early'

            WHEN TRUNC(TO_DATE(o.order_delivered_customer_date,
                 'YYYY-MM-DD HH24:MI:SS'))
                 = TRUNC(TO_DATE(o.order_estimated_delivery_date,
                 'YYYY-MM-DD HH24:MI:SS'))
            THEN 'On Time'

            ELSE 'Late'
        END AS delivery_performance

    FROM orders_staging o

    INNER JOIN (
        SELECT
            order_id,
            AVG(TO_NUMBER(review_score)) AS average_review_score
        FROM reviews_staging
        GROUP BY order_id
    ) r

    ON o.order_id = r.order_id

    WHERE o.order_status = 'delivered'
    AND o.order_delivered_customer_date IS NOT NULL
)

GROUP BY delivery_performance
ORDER BY average_customer_rating DESC;

-- trying to understand how do customer ratings differ across delivery performance categories?

SELECT
    delivery_performance,
    customer_sentiment,
    COUNT(*) AS total_orders

FROM (
    SELECT
        o.order_id,

        CASE
            WHEN TRUNC(TO_DATE(o.order_delivered_customer_date,
                 'YYYY-MM-DD HH24:MI:SS'))
                 < TRUNC(TO_DATE(o.order_estimated_delivery_date,
                 'YYYY-MM-DD HH24:MI:SS'))
            THEN 'Early'

            WHEN TRUNC(TO_DATE(o.order_delivered_customer_date,
                 'YYYY-MM-DD HH24:MI:SS'))
                 = TRUNC(TO_DATE(o.order_estimated_delivery_date,
                 'YYYY-MM-DD HH24:MI:SS'))
            THEN 'On Time'

            ELSE 'Late'
        END AS delivery_performance,

    CASE
    WHEN r.average_review_score <= 2 THEN 'Negative'
    WHEN r.average_review_score < 4 THEN 'Neutral'
    ELSE 'Positive'
END AS customer_sentiment

    FROM orders_staging o

    INNER JOIN (
        SELECT
            order_id,
            AVG(TO_NUMBER(review_score)) AS average_review_score
        FROM reviews_staging
        GROUP BY order_id
    ) r

    ON o.order_id = r.order_id

    WHERE o.order_status = 'delivered'
    AND o.order_delivered_customer_date IS NOT NULL
)

GROUP BY delivery_performance, customer_sentiment
ORDER BY delivery_performance, customer_sentiment;


-- calculating customer sentiment percentages within each delivery performance category for a fair comparison

SELECT
    delivery_performance,
    customer_sentiment,
    total_orders,

    ROUND(
        total_orders * 100 /
        SUM(total_orders) OVER (
            PARTITION BY delivery_performance
        ), 2
    ) AS sentiment_percentage

FROM (
    SELECT
        delivery_performance,
        customer_sentiment,
        COUNT(*) AS total_orders

    FROM (
        SELECT
            o.order_id,

            CASE
                WHEN TRUNC(TO_DATE(o.order_delivered_customer_date,
                     'YYYY-MM-DD HH24:MI:SS'))
                     < TRUNC(TO_DATE(o.order_estimated_delivery_date,
                     'YYYY-MM-DD HH24:MI:SS'))
                THEN 'Early'

                WHEN TRUNC(TO_DATE(o.order_delivered_customer_date,
                     'YYYY-MM-DD HH24:MI:SS'))
                     = TRUNC(TO_DATE(o.order_estimated_delivery_date,
                     'YYYY-MM-DD HH24:MI:SS'))
                THEN 'On Time'

                ELSE 'Late'
            END AS delivery_performance,

            CASE
                WHEN r.average_review_score <= 2 THEN 'Negative'
                WHEN r.average_review_score < 4 THEN 'Neutral'
                ELSE 'Positive'
            END AS customer_sentiment

        FROM orders_staging o

        INNER JOIN (
            SELECT
                order_id,
                AVG(TO_NUMBER(review_score)) AS average_review_score
            FROM reviews_staging
            GROUP BY order_id
        ) r

        ON o.order_id = r.order_id

        WHERE o.order_status = 'delivered'
        AND o.order_delivered_customer_date IS NOT NULL
    )

    GROUP BY delivery_performance, customer_sentiment
)

ORDER BY delivery_performance, customer_sentiment;


-- grouping late deliveries by delay duration and calculate the average customer rating for each delay range

SELECT
    CASE
        WHEN delay_days BETWEEN 1 AND 3 THEN '1-3 Days'
        WHEN delay_days BETWEEN 4 AND 7 THEN '4-7 Days'
        WHEN delay_days BETWEEN 8 AND 14 THEN '8-14 Days'
        ELSE '15+ Days'
    END AS delay_category,

    COUNT(*) AS total_orders,
    ROUND(AVG(average_review_score), 2) AS average_customer_rating

FROM (
    SELECT
        o.order_id,
        TRUNC(TO_DATE(o.order_delivered_customer_date,
             'YYYY-MM-DD HH24:MI:SS'))
        -
        TRUNC(TO_DATE(o.order_estimated_delivery_date,
             'YYYY-MM-DD HH24:MI:SS')) AS delay_days,

        r.average_review_score

    FROM orders_staging o

    INNER JOIN (
        SELECT
            order_id,
            AVG(TO_NUMBER(review_score)) AS average_review_score
        FROM reviews_staging
        GROUP BY order_id
    ) r

    ON o.order_id = r.order_id

    WHERE o.order_status = 'delivered'
    AND o.order_delivered_customer_date IS NOT NULL
    AND TO_DATE(o.order_delivered_customer_date,
        'YYYY-MM-DD HH24:MI:SS')
        > TO_DATE(o.order_estimated_delivery_date,
        'YYYY-MM-DD HH24:MI:SS')
)

GROUP BY
    CASE
        WHEN delay_days BETWEEN 1 AND 3 THEN '1-3 Days'
        WHEN delay_days BETWEEN 4 AND 7 THEN '4-7 Days'
        WHEN delay_days BETWEEN 8 AND 14 THEN '8-14 Days'
        ELSE '15+ Days'
    END

ORDER BY MIN(delay_days);