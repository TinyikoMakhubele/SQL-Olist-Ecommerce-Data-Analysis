# Olist Orders Dataset – Data Analysis

## 1. Project Overview

This analysis investigates the Olist orders dataset using Oracle SQL Developer and Oracle Database 11g. The objective is to assess order data quality and investigate delivery performance.

## 2. Dataset Overview

- Dataset: `olist_orders_dataset.csv`
- Total records: 99,441
- Total columns: 8
- Staging table: `ORDERS_STAGING`

## 3. Data Quality Assessment

Missing values identified:

| Column | Missing records |
|---|---:|
| Order approved timestamp | 160 |
| Order delivered carrier date | 1,783 |
| Order delivered customer date | 2,965 |
| Order estimated delivery date | 0 |

### Status-related investigation

- 1,107 shipped orders had no customer delivery date.
- 619 cancelled orders had no customer delivery date.
- 609 unavailable orders had no customer delivery date.
- Eight delivered orders had no customer delivery date.
- Six cancelled orders had customer delivery dates.

The 14 unusual records were isolated for further investigation.

## 4. Delivery Performance Analysis

A total of 96,470 delivered orders with recorded customer delivery timestamps were analysed.

| Performance | Orders | Percentage |
|---|---:|---:|
| Early | 88,644 | 91.89% |
| Late | 7,826 | 8.11% |
| On time | 0 | 0% |

The average delay among late deliveries was 9.55 days.

## 5. Monthly Delivery Performance

The following months recorded notable late-delivery rates:

| Purchase month | Late orders | Late-delivery rate |
|---|---:|---:|
| November 2017 | 1,043 | 14.31% |
| February 2018 | 1,048 | 15.99% |
| March 2018 | 1,496 | 21.36% |

March 2018 recorded the highest late-delivery rate in the analysed period.

## 6. Preliminary Business Insights

1. Most recorded delivered orders arrived earlier than their estimated delivery dates.
2. Late deliveries represented 8.11% of delivered orders.
3. Late orders experienced an average delay of 9.55 days.
4. March 2018 experienced the highest monthly late-delivery rate at 21.36%.
5. February 2018 had a higher average delay than March 2018, despite having fewer late orders.

These findings suggest opportunities to investigate delivery reliability and logistics performance.

## 7. Next Steps

- Investigate the relationship between delivery delays and customer review scores.
- Analyse customer purchasing behaviour.
- Explore seller and geographical delivery patterns.
- Develop a Power BI dashboard to communicate findings.

## 8. Tools Used

- Oracle Database
- Oracle SQL Developer
- SQL
- Git and GitHub
- Power BI (planned)