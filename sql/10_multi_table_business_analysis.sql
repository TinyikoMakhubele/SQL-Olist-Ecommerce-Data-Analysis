--Monthly sales analysis
WITH order_sales AS (
    SELECT
        order_id,
        COUNT(*) AS total_items,
        SUM(TO_NUMBER(price)) AS product_sales,
        SUM(TO_NUMBER(freight_value)) AS freight_total
    FROM order_items_staging
    GROUP BY order_id
)

SELECT
    TO_CHAR(
        TRUNC(
            TO_DATE(o.order_purchase_timestamp,
                    'YYYY-MM-DD HH24:MI:SS'),
            'MM'
        ),
        'YYYY-MM'
    ) AS sales_month,

    COUNT(o.order_id) AS total_orders,
    SUM(os.total_items) AS items_sold,
    ROUND(SUM(os.product_sales), 2) AS total_product_sales,
    ROUND(SUM(os.freight_total), 2) AS total_freight,
    ROUND(
        SUM(os.product_sales) / COUNT(o.order_id),
        2
    ) AS average_order_value

FROM orders_staging o

INNER JOIN order_sales os
    ON o.order_id = os.order_id

WHERE o.order_status = 'delivered'

GROUP BY
    TRUNC(
        TO_DATE(o.order_purchase_timestamp,
                'YYYY-MM-DD HH24:MI:SS'),
        'MM'
    )

ORDER BY sales_month;

--Which product categories generate the highest sales, and which categories sell the most items?
WITH category_sales AS (
    SELECT
        NVL(ct.product_category_name_english,
            NVL(p.product_category_name, 'Unclassified')
        ) AS category_name,

        COUNT(*) AS items_sold,

        SUM(TO_NUMBER(oi.price)) AS total_sales,

        AVG(TO_NUMBER(oi.price)) AS average_item_price

    FROM order_items_staging oi

    INNER JOIN products_staging p
        ON oi.product_id = p.product_id

    LEFT JOIN category_translation_staging ct
        ON p.product_category_name =
           ct.product_category_name

    GROUP BY
        NVL(ct.product_category_name_english,
            NVL(p.product_category_name, 'Unclassified')
        )
)

SELECT
    category_name,
    items_sold,
    ROUND(total_sales, 2) AS total_sales,
    ROUND(average_item_price, 2) AS average_item_price,

    ROUND(
        total_sales / SUM(total_sales) OVER () * 100,
        2
    ) AS sales_percentage

FROM category_sales

ORDER BY total_sales DESC;

--Which Brazilian states generate the highest product sales value, and where are the customers concentrated?
WITH order_sales AS (
    SELECT
        order_id,
        SUM(TO_NUMBER(price)) AS product_sales,
        COUNT(*) AS items_sold
    FROM order_items_staging
    GROUP BY order_id
)

SELECT
    c.customer_state,

    COUNT(DISTINCT o.order_id) AS total_orders,

    COUNT(DISTINCT c.customer_unique_id)
        AS unique_customers,

    SUM(os.items_sold) AS items_sold,

    ROUND(SUM(os.product_sales), 2)
        AS total_product_sales,

    ROUND(
        SUM(os.product_sales) /
        COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value

FROM orders_staging o

INNER JOIN customers_staging c
    ON o.customer_id = c.customer_id

INNER JOIN order_sales os
    ON o.order_id = os.order_id

WHERE o.order_status = 'delivered'

GROUP BY c.customer_state

ORDER BY total_product_sales DESC;

--Which payment methods generate the highest transaction value, and how do customers prefer to pay?
WITH order_payment_totals AS (
    SELECT
        order_id,
        payment_type,
        SUM(TO_NUMBER(payment_value)) AS total_payment,
        SUM(TO_NUMBER(payment_installments)) AS total_installments
    FROM order_payments_staging
    GROUP BY order_id, payment_type
)

SELECT
    payment_type,

    COUNT(*) AS payment_records,

    ROUND(SUM(total_payment), 2)
        AS total_payment_value,

    ROUND(AVG(total_payment), 2)
        AS average_payment_value,

    ROUND(
        SUM(total_payment) /
        SUM(SUM(total_payment)) OVER () * 100,
        2
    ) AS payment_value_percentage

FROM order_payment_totals

GROUP BY payment_type

ORDER BY total_payment_value DESC;


--Which sellers generate the highest revenue, and how does seller performance vary?
SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,

    COUNT(oi.order_id) AS order_items_sold,

    ROUND(SUM(TO_NUMBER(oi.price)), 2)
        AS total_sales_value,

    ROUND(AVG(TO_NUMBER(oi.price)), 2)
        AS average_item_price,

    ROUND(SUM(TO_NUMBER(oi.freight_value)), 2)
        AS total_freight_value

FROM sellers_staging s

INNER JOIN order_items_staging oi
    ON s.seller_id = oi.seller_id

GROUP BY
    s.seller_id,
    s.seller_city,
    s.seller_state

ORDER BY total_sales_value DESC;

--Who are the highest-spending customers, and how many delivered orders do they place?
-- calculating sales and item quantities per order.
WITH order_sales AS (
    SELECT
        order_id,
        COUNT(*) AS items_purchased,
        SUM(TO_NUMBER(price)) AS order_total
    FROM order_items_staging
    GROUP BY order_id
),

-- connecting each delivered order to its customer.
customer_orders AS (
    SELECT
        c.customer_unique_id,
        o.order_id,
        os.items_purchased,
        os.order_total
    FROM orders_staging o

    INNER JOIN customers_staging c
        ON o.customer_id = c.customer_id

    INNER JOIN order_sales os
        ON o.order_id = os.order_id

    WHERE o.order_status = 'delivered'
)

-- calculating customer-level purchasing behaviour.
SELECT *
FROM (
    SELECT
        customer_unique_id,

        COUNT(DISTINCT order_id) AS delivered_orders,

        SUM(items_purchased) AS total_items_purchased,

        ROUND(SUM(order_total), 2) AS total_spending,

        ROUND(AVG(order_total), 2) AS average_order_value

    FROM customer_orders

    GROUP BY customer_unique_id

    ORDER BY total_spending DESC
)
WHERE ROWNUM <= 15;

--Do customers who spend more tend to use different payment methods?
SELECT
    c.customer_state,
    p.payment_type,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(SUM(TO_NUMBER(p.payment_value)), 2)
        AS total_payment_value,

    ROUND(AVG(TO_NUMBER(p.payment_value)), 2)
        AS average_payment_value

FROM customers_staging c

INNER JOIN orders_staging o
    ON c.customer_id = o.customer_id

INNER JOIN order_payments_staging p
    ON o.order_id = p.order_id

GROUP BY
    c.customer_state,
    p.payment_type

ORDER BY
    c.customer_state,
    total_payment_value DESC;
    
--Which states experience the longest delivery times, and where is delivery performance strongest?
SELECT
    c.customer_state,

    COUNT(o.order_id) AS delivered_orders,

    ROUND(
        AVG(
            TO_DATE(
                SUBSTR(o.order_delivered_customer_date, 1, 10),
                'YYYY-MM-DD'
            )
            -
            TO_DATE(
                SUBSTR(o.order_purchase_timestamp, 1, 10),
                'YYYY-MM-DD'
            )
        ), 2
    ) AS average_delivery_days,

    ROUND(
        AVG(
            TO_DATE(
                SUBSTR(o.order_estimated_delivery_date, 1, 10),
                'YYYY-MM-DD'
            )
            -
            TO_DATE(
                SUBSTR(o.order_purchase_timestamp, 1, 10),
                'YYYY-MM-DD'
            )
        ), 2
    ) AS average_estimated_days,

    SUM(
        CASE
            WHEN TO_DATE(
                SUBSTR(o.order_delivered_customer_date, 1, 10),
                'YYYY-MM-DD'
            ) >
            TO_DATE(
                SUBSTR(o.order_estimated_delivery_date, 1, 10),
                'YYYY-MM-DD'
            )
            THEN 1
            ELSE 0
        END
    ) AS late_deliveries

FROM orders_staging o

INNER JOIN customers_staging c
    ON o.customer_id = c.customer_id

WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL

GROUP BY c.customer_state

ORDER BY average_delivery_days DESC;

--Which Brazilian states have the highest and lowest customer satisfaction?
WITH review_scores AS (
    SELECT
        order_id,
        AVG(TO_NUMBER(review_score)) AS average_review_score
    FROM reviews_staging
    GROUP BY order_id
)

SELECT
    c.customer_state,

    COUNT(DISTINCT o.order_id) AS reviewed_orders,

    ROUND(AVG(r.average_review_score), 2)
        AS average_review_score,

    SUM(
        CASE
            WHEN r.average_review_score >= 4
            THEN 1
            ELSE 0
        END
    ) AS positive_reviews,

    SUM(
        CASE
            WHEN r.average_review_score <= 2
            THEN 1
            ELSE 0
        END
    ) AS negative_reviews

FROM orders_staging o

INNER JOIN customers_staging c
    ON o.customer_id = c.customer_id

INNER JOIN review_scores r
    ON o.order_id = r.order_id

WHERE o.order_status = 'delivered'

GROUP BY c.customer_state

ORDER BY average_review_score ASC;

--Do sellers in certain Brazilian states have better delivery performance than others?
WITH seller_orders AS (
    -- Identify each unique seller-order combination.
    SELECT DISTINCT
        seller_id,
        order_id
    FROM order_items_staging
),

delivery_data AS (
    SELECT
        s.seller_state,
        so.seller_id,
        o.order_id,

        TO_DATE(
            SUBSTR(o.order_delivered_customer_date, 1, 10),
            'YYYY-MM-DD'
        )
        -
        TO_DATE(
            SUBSTR(o.order_purchase_timestamp, 1, 10),
            'YYYY-MM-DD'
        ) AS delivery_days,

        CASE
            WHEN TO_DATE(
                SUBSTR(o.order_delivered_customer_date, 1, 10),
                'YYYY-MM-DD'
            ) >
            TO_DATE(
                SUBSTR(o.order_estimated_delivery_date, 1, 10),
                'YYYY-MM-DD'
            )
            THEN 1
            ELSE 0
        END AS late_delivery

    FROM seller_orders so

    INNER JOIN sellers_staging s
        ON so.seller_id = s.seller_id

    INNER JOIN orders_staging o
        ON so.order_id = o.order_id

    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
)

SELECT
    seller_state,

    COUNT(DISTINCT order_id) AS delivered_orders,

    COUNT(DISTINCT seller_id) AS active_sellers,

    ROUND(AVG(delivery_days), 2) AS average_delivery_days,

    SUM(late_delivery) AS late_deliveries,

    ROUND(
        SUM(late_delivery) / COUNT(*) * 100,
        2
    ) AS late_delivery_percentage

FROM delivery_data

GROUP BY seller_state

ORDER BY average_delivery_days DESC;


--Which product categories have the highest freight costs compared with their product prices?
SELECT
    NVL(
        ct.product_category_name_english,
        NVL(p.product_category_name, 'Unclassified')
    ) AS product_category,

    COUNT(*) AS order_items,

    ROUND(SUM(TO_NUMBER(oi.price)), 2)
        AS total_product_sales,

    ROUND(SUM(TO_NUMBER(oi.freight_value)), 2)
        AS total_freight,

    ROUND(
        AVG(TO_NUMBER(oi.freight_value)), 2
    ) AS average_freight,

    ROUND(
        SUM(TO_NUMBER(oi.freight_value)) /
        NULLIF(SUM(TO_NUMBER(oi.price)), 0) * 100,
        2
    ) AS freight_to_sales_percentage

FROM order_items_staging oi

INNER JOIN products_staging p
    ON oi.product_id = p.product_id

LEFT JOIN category_translation_staging ct
    ON p.product_category_name =
       ct.product_category_name

GROUP BY
    NVL(
        ct.product_category_name_english,
        NVL(p.product_category_name, 'Unclassified')
    )

ORDER BY freight_to_sales_percentage DESC;

--How do customers distribute their purchases across payment instalments, and which instalment options account for the highest payment values?
SELECT
    payment_installments,

    COUNT(*) AS payment_records,

    ROUND(SUM(TO_NUMBER(payment_value)), 2)
        AS total_payment_value,

    ROUND(AVG(TO_NUMBER(payment_value)), 2)
        AS average_payment_value,

    ROUND(
        COUNT(*) /
        SUM(COUNT(*)) OVER () * 100,
        2
    ) AS percentage_of_payment_records

FROM order_payments_staging

GROUP BY payment_installments

ORDER BY TO_NUMBER(payment_installments);


--Which months and years experienced the highest order activity?
SELECT
    TO_CHAR(
        TO_DATE(
            SUBSTR(order_purchase_timestamp, 1, 10),
            'YYYY-MM-DD'
        ),
        'YYYY-MM'
    ) AS purchase_month,

    COUNT(*) AS total_orders,

    SUM(
        CASE
            WHEN order_status = 'delivered'
            THEN 1 ELSE 0
        END
    ) AS delivered_orders,

    SUM(
        CASE
            WHEN order_status = 'canceled'
            THEN 1 ELSE 0
        END
    ) AS cancelled_orders,

    ROUND(
        SUM(
            CASE
                WHEN order_status = 'canceled'
                THEN 1 ELSE 0
            END
        ) / COUNT(*) * 100,
        2
    ) AS cancellation_percentage

FROM orders_staging

WHERE order_purchase_timestamp IS NOT NULL

GROUP BY
    TO_CHAR(
        TO_DATE(
            SUBSTR(order_purchase_timestamp, 1, 10),
            'YYYY-MM-DD'
        ),
        'YYYY-MM'
    )

ORDER BY purchase_month;


--What proportion of Olist orders successfully reached delivery, and how many remained cancelled or in other processing stages?
SELECT
    order_status,

    COUNT(*) AS total_orders,

    ROUND(
        COUNT(*) /
        SUM(COUNT(*)) OVER () * 100,
        2
    ) AS percentage_of_orders

FROM orders_staging

GROUP BY order_status

ORDER BY total_orders DESC;

--Which payment methods are associated with the highest average order value?
SELECT
    payment_type,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(SUM(payment_value), 2) AS total_payment_value,

    ROUND(AVG(payment_value), 2) AS average_payment_value

FROM order_payments_staging

GROUP BY payment_type

ORDER BY average_payment_value DESC;


--Do customer review scores differ across payment methods?
WITH order_reviews AS (
    SELECT
        order_id,
        AVG(TO_NUMBER(review_score)) AS average_review_score
    FROM reviews_staging
    WHERE REGEXP_LIKE(review_score, '^[1-5]$')
    GROUP BY order_id
),

order_payment_methods AS (
    SELECT DISTINCT
        order_id,
        payment_type
    FROM order_payments_staging
)

SELECT
    p.payment_type,

    COUNT(DISTINCT p.order_id) AS total_orders,

    ROUND(AVG(r.average_review_score), 2) AS average_review_score

FROM order_payment_methods p

INNER JOIN order_reviews r
    ON p.order_id = r.order_id

GROUP BY p.payment_type

ORDER BY average_review_score DESC;

--Do delivered, cancelled and other order statuses have different average review scores?
WITH order_reviews AS (
    SELECT
        order_id,
        AVG(TO_NUMBER(review_score)) AS average_review_score
    FROM reviews_staging
    WHERE REGEXP_LIKE(review_score, '^[1-5]$')
    GROUP BY order_id
)

SELECT
    o.order_status,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(AVG(r.average_review_score), 2) AS average_review_score

FROM orders_staging o

INNER JOIN order_reviews r
    ON o.order_id = r.order_id

GROUP BY o.order_status

ORDER BY average_review_score DESC;

--How much did monthly product sales increase or decrease compared with the previous month?
WITH monthly_sales AS (
    SELECT
        TO_CHAR(
            TO_DATE(o.order_purchase_timestamp,
            'YYYY-MM-DD HH24:MI:SS'),
            'YYYY-MM'
        ) AS sales_month,

        SUM(oi.price) AS total_sales

    FROM orders_staging o

    INNER JOIN order_items_staging oi
        ON o.order_id = oi.order_id

    WHERE o.order_status = 'delivered'

    GROUP BY TO_CHAR(
        TO_DATE(o.order_purchase_timestamp,
        'YYYY-MM-DD HH24:MI:SS'),
        'YYYY-MM'
    )
),

sales_growth AS (
    SELECT
        sales_month,
        total_sales,

        LAG(total_sales) OVER (
            ORDER BY sales_month
        ) AS previous_month_sales

    FROM monthly_sales
)

SELECT
    sales_month,

    ROUND(total_sales, 2) AS total_sales,

    ROUND(previous_month_sales, 2) AS previous_month_sales,

    ROUND(
        (total_sales - previous_month_sales)
        / NULLIF(previous_month_sales, 0) * 100,
        2
    ) AS growth_percentage

FROM sales_growth

ORDER BY sales_month;

--How much product sales value is associated with each order status?
SELECT
    o.order_status,

    COUNT(DISTINCT o.order_id) AS total_orders,

    COUNT(oi.order_id) AS total_items,

    ROUND(SUM(oi.price), 2) AS total_product_sales,

    ROUND(SUM(oi.freight_value), 2) AS total_freight

FROM orders_staging o

LEFT JOIN order_items_staging oi
    ON o.order_id = oi.order_id

GROUP BY o.order_status

ORDER BY total_product_sales DESC NULLS LAST;

--How many customers made one purchase versus returning to make multiple purchases?
WITH customer_orders AS (
    SELECT
        c.customer_unique_id,

        COUNT(DISTINCT o.order_id) AS total_orders

    FROM orders_staging o

    INNER JOIN customers_staging c
        ON o.customer_id = c.customer_id

    WHERE o.order_status = 'delivered'

    GROUP BY c.customer_unique_id
)

SELECT
    CASE
        WHEN total_orders = 1 THEN 'One-time customers'
        WHEN total_orders = 2 THEN 'Two-time customers'
        ELSE 'Repeat customers (3+)'
    END AS customer_segment,

    COUNT(*) AS total_customers,

    ROUND(
        COUNT(*) / SUM(COUNT(*)) OVER () * 100,
        2
    ) AS customer_percentage

FROM customer_orders

GROUP BY
    CASE
        WHEN total_orders = 1 THEN 'One-time customers'
        WHEN total_orders = 2 THEN 'Two-time customers'
        ELSE 'Repeat customers (3+)'
    END

ORDER BY total_customers DESC;