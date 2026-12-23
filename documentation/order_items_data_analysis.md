# Order Items Data Analysis

## 1. Overview

This analysis examines the Olist order items dataset to understand product sales values, freight charges and data quality.

The dataset contains individual items purchased within customer orders, including product identifiers, seller identifiers, item prices and freight values.

## 2. Data Completeness

A total of 112,650 records were imported successfully.

All checked fields were populated:
- Order ID
- Product ID
- Seller ID
- Price
- Freight value

No missing values were identified in these fields.

## 3. Duplicate Records

The dataset contained 112,650 total records and 112,650 unique order-item combinations.

No duplicate order-item combinations were identified using the combination of order ID and order item ID.

## 4. Financial Overview
These values are in Brazilian reais (R$), the dataset's currency.

| Metric | Value |
|---|---:|
| Total product value | R$13,591,643.70 |
| Total freight value | R$2,251,909.54 |
| Average item price | R$120.65 |
| Average freight value | R$19.99 |

The total product value represents the sum of item prices, while freight value represents the associated shipping charges.

These figures describe the order items dataset and should not automatically be interpreted as recognised company revenue.

## 5. Product Price Range

| Metric | Value |
|---|---:|
| Lowest item price | R$0.85 |
| Highest item price | R$6,735.00 |

The price range indicates that Olist's marketplace includes products with varying price points.

## 6. Key Findings

1. All 112,650 order item records were successfully imported.
2. No missing values were identified in the five checked fields.
3. No duplicate order-item combinations were identified.
4. Total product value was R$13.59 million.
5. Total freight value was approximately R$2.25 million.
6. The average item price was R$120.65.

## 7. Conclusion

The order items dataset passed the initial completeness and duplicate checks. It provides useful information for further analysis of product performance, seller performance, sales values and freight charges.

Further analysis will investigate which product categories and sellers contribute most to marketplace sales.
