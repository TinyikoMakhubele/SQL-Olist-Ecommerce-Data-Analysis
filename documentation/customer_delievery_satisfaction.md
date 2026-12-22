# Delivery Performance and Customer Satisfaction Analysis

## 1. Project Overview

This analysis investigates the relationship between delivery performance and customer satisfaction using the Brazilian Olist e-commerce dataset.

The objective was to determine whether delivery delays are associated with lower customer ratings and to identify areas where improvements to the delivery process could benefit customers.

**Tools used:** Oracle SQL, Oracle SQL Developer and the Olist dataset.

## 2. Data Used

The analysis used two staging tables:

- `orders_staging` – order status, purchase dates, actual delivery dates and estimated delivery dates.
- `reviews_staging` – customer review scores and review information.

The tables were joined using `order_id`. Where multiple reviews existed for an order, the average review score was calculated first so that each order contributed one average rating.

## 3. Delivery Performance

A total of **96,470 delivered orders** had a recorded customer delivery date.

| Delivery performance | Orders | Percentage |
|---|---:|---:|
| Early | 88,644 | 91.89% |
| On time | 1,292 | 1.34% |
| Late | 6,534 | 6.77% |
| **Total** | **96,470** | **100%** |

Early deliveries represented the largest group. Late deliveries accounted for 6.77% of delivered orders in this analysis.

## 4. Customer Ratings by Delivery Performance

The delivery analysis was joined with aggregated customer reviews. This produced **95,824 delivered orders with available review data**.

| Delivery performance | Orders with reviews | Average rating |
|---|---:|---:|
| Early | 88,163 | 4.29 / 5 |
| On time | 1,280 | 4.04 / 5 |
| Late | 6,381 | 2.27 / 5 |

Late deliveries had a substantially lower average customer rating than early deliveries.

The difference between the average ratings for early and late deliveries was **2.02 points** on a five-point scale.

## 5. Customer Sentiment by Delivery Performance

Customer reviews were grouped into three sentiment categories using the average review score per order:

- **Negative:** average score of 2 or below.
- **Neutral:** average score above 2 but below 4.
- **Positive:** average score of 4 or above.

The percentage of each sentiment category was calculated within its delivery-performance group.

| Delivery performance | Negative | Neutral | Positive |
|---|---:|---:|---:|
| Early | 9.19% | 8.04% | 82.77% |
| On time | 12.27% | 14.14% | 73.59% |
| Late | 62.36% | 10.91% | 26.74% |

The negative sentiment rate for late deliveries was **62.36%**, compared with **9.19%** for early deliveries. This is a difference of **53.17 percentage points**.

Late deliveries also had a higher share of negative sentiment than positive sentiment.

## 6. Key Business Insights

1. Most recorded delivered orders arrived earlier than the estimated delivery date.
2. Orders delivered late had a much lower average customer rating than orders delivered early or on time.
3. Negative customer sentiment was considerably more common among late deliveries.
4. Delivery performance appears to be an important factor associated with customer satisfaction.

## 7. Business Recommendations

Based on the findings, Olist could:

- Investigate the operational causes of late deliveries.
- Improve coordination between sellers, carriers and delivery partners.
- Monitor orders that are at risk of missing their estimated delivery dates.
- Improve communication with customers when delays occur.
- Track delivery performance alongside customer review scores.

## 8. Limitations

This analysis identifies associations between delivery performance and customer satisfaction. It does not establish that delivery delays directly cause lower ratings.

The analysis also uses only orders with recorded delivery dates and available customer reviews for the relevant comparisons.

## 9. Conclusion

The analysis shows a strong relationship between delivery performance and customer satisfaction in the Olist dataset. Orders delivered late received considerably lower average ratings and had a much higher proportion of negative customer sentiment.

Improving delivery reliability and customer communication may therefore help Olist improve the overall customer experience.

This project demonstrates the use of SQL for data profiling, data cleaning considerations, joins, aggregation, date calculations, conditional classification and business insight generation.