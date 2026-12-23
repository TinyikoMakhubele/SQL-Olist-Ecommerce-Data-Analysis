# Olist Payment Data Analysis

## 1. Overview

This analysis examines payment transactions in the Olist e-commerce dataset to understand customer payment preferences, transaction values and instalment behaviour.

## 2. Data Completeness

A total of 103,886 payment records were successfully imported.

All checked fields were populated:
- Order ID
- Payment type
- Payment value
- Payment instalments

No missing values were identified in these fields.

## 3. Duplicate Checks

The dataset contained 103,886 payment records and 103,886 unique combinations of order ID and payment sequence.

No duplicate payment combinations were identified.

## 4. Payment Method Analysis

| Payment method | Transactions | Percentage |
|---|---:|---:|
| Credit card | 76,795 | 73.92% |
| Boleto | 19,784 | 19.04% |
| Voucher | 5,775 | 5.56% |
| Debit card | 1,529 | 1.47% |
| Not defined | 3 | 0.00% |

Credit cards were the most frequently recorded payment method, accounting for 73.92% of payment records. Boleto was the second most popular method.

## 5. Payment Value Analysis
These values are in Brazilian reais (R$), the dataset's currency.
| Metric | Value |
|---|---:|
| Total payment value | R$16,008,872.12 |
| Average payment value | R$154.10 |
| Lowest payment value | R$0.00 |
| Highest payment value | R$13,664.08 |

These figures represent recorded payment transactions. They should not be interpreted as unique order counts or recognised company revenue.

## 6. Instalment Analysis

Single-instalment payments were the most common, with 52,546 records.

Other popular instalment choices included:
- Two instalments: 12,413 records.
- Three instalments: 10,461 records.
- Four instalments: 7,098 records.
- Ten instalments: 5,328 records.

This indicates that customers used both single-payment and instalment payment options.

## 7. Data Quality Observations

The investigation identified 11 unusual payment records:

- Two credit card records had positive payment values but zero instalments.
- Three undefined payment records had zero payment values.
- Six voucher records had zero payment values.

These records were retained in the staging table and flagged for further investigation rather than deleted.

## 8. Key Business Insights

1. Credit cards dominate the payment methods recorded in the dataset.
2. Boleto represents the second-largest payment method.
3. Single-instalment payments are the most common.
4. Some payment records contain unusual zero-value or zero-instalment combinations.

## 9. Business Recommendations

- Maintain support for the most popular payment methods.
- Monitor payment records with undefined payment types.
- Investigate unusual instalment values.
- Review zero-value transactions to understand their business purpose.

## 10. Conclusion

The payment analysis provides insight into customer payment preferences and transaction patterns. Credit cards are the dominant payment method, while instalment options provide additional payment flexibility.

The identified data-quality anomalies should be investigated further to improve the reliability of payment reporting.
