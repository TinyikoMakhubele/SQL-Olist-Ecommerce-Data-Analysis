# Olist E-Commerce Business Analysis Findings

## 1. Project Overview

This document presents the findings from the multi-table business analysis of the Brazilian Olist E-Commerce dataset.

The purpose of this analysis was to investigate business performance, customer purchasing behaviour, product sales, payment preferences, seller performance, delivery efficiency and customer satisfaction.

The analysis was conducted using Oracle SQL, with multiple staging tables connected through SQL joins, Common Table Expressions (CTEs), aggregate functions and analytical window functions.

### Business Analysis Objectives

The analysis focused on answering the following questions:

- How does sales performance change over time?
- Which product categories generate the highest sales?
- Which Brazilian states contribute the most sales?
- What payment methods do customers prefer?
- Which sellers generate the highest sales?
- How frequently do customers purchase?
- How efficient is the delivery process?
- What factors are associated with customer satisfaction?
- How can the business improve customer retention and operational performance?

---

## 2. Sales Performance Analysis

### Query 1: Monthly Sales Performance

**Business question:** How did monthly sales performance change over time?

**Key findings:**

- November 2017 recorded the highest monthly product sales at R$987,765.37.
- May 2018 recorded R$977,544.69 in product sales.
- March 2018 generated R$953,356.25.
- November 2017 also recorded the highest number of delivered orders in the analysed period, with 7,289 orders.

**Business insight:**

Sales performance increased considerably during 2017, with November emerging as the strongest month. This indicates seasonal or promotional sales opportunities that the business could investigate further.

### Query 13: Monthly Order Trends

**Business question:** How did order volumes and cancellations change over time?

**Key findings:**

- November 2017 recorded the highest order volume, with 7,544 orders.
- January 2017 recorded 800 orders, showing substantial growth throughout the year.
- November 2017 had 37 cancelled orders, representing approximately 0.49% of its total orders.
- September and October 2018 showed unusually high cancellation percentages, but their order volumes were very small.

**Business insight:**

The business experienced substantial order growth during 2017. However, the final months of the dataset should be interpreted carefully because the available data appears incomplete.

### Query 18: Month-on-Month Revenue Growth

**Business question:** How did monthly product sales increase or decrease compared with the previous month?

**Key findings:**

- November 2017 recorded 52.37% month-on-month growth.
- December 2017 experienced a 26.50% decline.
- January 2018 recovered with 27.36% growth.
- May 2018 recorded relatively stable growth of 0.41%.
- June 2018 experienced a 12.43% decline.

**Business insight:**

Monthly sales fluctuated throughout the analysed period. Monitoring month-on-month growth can help the business identify strong sales periods and investigate revenue declines.

The exceptionally high January 2017 growth percentage was influenced by the very small December 2016 sales baseline.

---

## 3. Product Performance Analysis

### Query 2: Product Category Performance

**Business question:** Which product categories generate the highest sales and item volumes?

**Key findings:**

- Health and beauty generated the highest category sales at R$1,258,681.34.
- Watches and gifts ranked second with R$1,205,005.68.
- Bed, bath and table recorded the highest item volume, with 11,115 items.
- Computers had the highest average item price at R$1,098.34, across 203 items.
- The five highest-selling categories contributed approximately 39.74% of total product sales.

**Business insight:**

High sales value and high sales volume are not necessarily the same. Some categories generate revenue through higher-priced products, while others depend on larger sales volumes.

### Query 11: Freight Cost by Product Category

**Business question:** Which product categories have the highest freight costs relative to their sales value?

**Key findings:**

- Home comfort 2 had a freight-to-sales ratio of 53.97%, based on 30 items.
- Flowers recorded 44.04%, based on 33 items.
- Furniture mattress and upholstery recorded 37.33%.
- Electronics recorded a ratio of 29.07% across 2,767 items.
- Furniture decor generated R$729,762.49 in product sales and R$172,749.30 in freight.

**Business insight:**

Freight costs can represent a significant proportion of product sales in certain categories. The business should investigate logistics costs, particularly for bulky products and categories with consistently high freight-to-sales ratios.

Small categories should be investigated carefully before drawing broad conclusions.

### Query 19: Product Sales by Order Status

**Business question:** How much product sales value is associated with different order statuses?

**Key findings:**

- Delivered orders accounted for R$13,221,498.11 in product sales.
- Shipped orders represented R$150,727.44.
- Cancelled orders had R$95,235.27 in associated product values.
- Processing orders represented R$60,439.22.
- Unavailable orders had only R$2,007.69 in associated product values.

**Business insight:**

The majority of recorded product sales value was associated with delivered orders. However, product values attached to cancelled or incomplete orders should not automatically be treated as realised revenue.

---

## 4. Customer Behaviour and Geographic Analysis

### Query 3: Customer Spending by State

**Business question:** Which Brazilian states generate the highest product sales?

**Key findings:**

- São Paulo generated R$5,067,633.16 in delivered product sales.
- Rio de Janeiro ranked second with R$1,759,651.13.
- Minas Gerais ranked third with R$1,552,481.83.
- The three leading states contributed approximately 63.38% of delivered product sales.
- Paraíba recorded the highest average order value at R$217.77, although its order volume was considerably smaller than the leading states.

**Business insight:**

Sales are geographically concentrated in São Paulo, Rio de Janeiro and Minas Gerais. The business could prioritise these established markets while investigating growth opportunities in states with higher average order values.

### Query 6: Customer Purchasing Behaviour

**Business question:** Which customers generate the highest spending and how frequently do they purchase?

**Key findings:**

- The highest-spending customer in the returned results spent R$13,440 across one delivered order.
- Another customer placed four delivered orders, purchasing 24 items with total product sales of R$4,080.
- Most customers in the highest-spending group had only one delivered order.

**Business insight:**

High customer spending does not necessarily indicate frequent purchasing. The business should distinguish between high-value customers and loyal repeat customers when developing customer retention strategies.

### Query 20: Customer Purchase Frequency

**Business question:** How many customers made one purchase compared with those who returned for additional purchases?

**Key findings:**

- One-time customers: 90,557 (97.00%).
- Two-time customers: 2,573 (2.76%).
- Repeat customers with three or more orders: 228 (0.24%).
- The analysis covered 93,358 customers with at least one delivered order.

**Business insight:**

The overwhelming majority of customers made only one delivered purchase during the available dataset period.

This highlights a significant customer retention opportunity. Olist could investigate loyalty programmes, personalised promotions, post-purchase communication and targeted offers to encourage repeat purchasing.

These results represent purchasing behaviour within the dataset period, not necessarily customers' lifetime purchasing behaviour.

---

## 5. Payment Behaviour Analysis

### Query 4: Payment Method Analysis

**Business question:** Which payment methods contribute the most to total payment value?

**Key findings:**

- Credit cards contributed R$12,542,084.19, representing 78.34% of payment value.
- Boleto contributed R$2,869,361.27, representing 17.92%.
- Vouchers contributed R$379,436.87.
- Debit cards contributed R$217,989.79.

**Business insight:**

Credit cards are the dominant payment method in the Olist dataset. The business should continue supporting convenient credit card payments while maintaining alternative payment options.

### Query 7: Payment Method by Customer State

**Business question:** Do payment preferences differ across Brazilian states?

**Key findings:**

- Credit cards were the leading payment method by value across the states analysed.
- Boleto generally ranked second.
- São Paulo recorded R$4,676,662.34 in credit card payments.
- São Paulo also recorded R$1,084,604.44 in boleto payments.

**Business insight:**

Credit card usage is widespread across the analysed Brazilian states. This provides useful information for payment infrastructure planning and regional customer service strategies.

### Query 12: Payment Instalment Analysis

**Business question:** How do customers use payment instalments when purchasing products?

**Key findings:**

- One-instalment payments represented 52,546 payment records, or 50.58%.
- Two-instalment payments represented 11.95%.
- Three-instalment payments represented 10.07%.
- Ten-instalment payments represented 5.13% and R$2,211,577.34 in payment value.
- Two records contained zero instalments.

**Business insight:**

Single-instalment payments were the most common. However, instalment payments also represented a meaningful part of customer purchasing behaviour, suggesting that flexible payment options are relevant to the business.

### Query 15: Average Payment Value by Payment Method

**Business question:** Which payment methods are associated with the highest average payment values?

**Key findings:**

- Credit card: R$163.32 average payment.
- Boleto: R$145.03.
- Debit card: R$142.57.
- Voucher: R$65.70.
- Undefined payment methods had three records with zero payment value.

**Business insight:**

Credit cards recorded the highest average payment value, while vouchers had the lowest. The business could investigate how different payment options relate to customer purchasing patterns.

### Query 16: Customer Review Scores by Payment Method

**Business question:** Do customer review scores differ across payment methods?

**Key findings:**

- Debit card: 4.17 average review score.
- Boleto: 4.09.
- Credit card: 4.09.
- Voucher: 4.02.
- Undefined payment methods: 1.67, based on only three orders.

**Business insight:**

Customer satisfaction was relatively high across all defined payment methods. However, these results show an association and do not establish that payment method causes customer satisfaction differences.

---

## 6. Seller Performance Analysis

### Query 5: Seller Performance

**Business question:** Which sellers generate the highest sales and item volumes?

**Key findings:**

- The highest-revenue seller in the returned results generated R$229,472.63 from 1,156 order-item records.
- A seller in Lauro de Freitas, Bahia, generated R$222,776.05 from 410 items.
- The highest item volume among the returned sellers was 2,033 items.
- Seller performance varied considerably in total sales and average item prices.

**Business insight:**

Seller performance differs in both sales value and order-item volume. The business could use these findings to identify high-performing sellers and investigate opportunities to support lower-performing sellers.

---

## 7. Delivery and Customer Satisfaction Analysis

### Query 8: Delivery Performance by Customer State

**Business question:** How does delivery performance differ across customer locations?

**Key findings:**

- Roraima recorded the longest average delivery time at 29.34 days, based on 41 orders.
- São Paulo recorded the shortest average delivery time at 8.70 days, based on 40,494 orders.
- São Paulo had the highest late-delivery count, with 1,820 orders.
- Rio de Janeiro recorded 1,495 late deliveries.

**Business insight:**

Delivery performance varies significantly across customer locations. Olist should investigate logistics challenges in states with longer delivery times, while considering the different order volumes in each state.

### Query 9: Customer Satisfaction by State

**Business question:** How do average customer review scores differ across Brazilian states?

**Key findings:**

- São Paulo recorded the highest average review score at 4.25 out of 5, across 40,273 reviewed delivered orders.
- Paraná, Amapá and Amazonas recorded average scores of 4.24.
- Maranhão recorded the lowest average score at 3.83.
- Alagoas followed with 3.85.

**Business insight:**

Customer satisfaction varies geographically. The business could investigate customer feedback in lower-scoring states to identify potential service