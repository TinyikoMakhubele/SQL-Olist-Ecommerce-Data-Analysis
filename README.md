# Olist E-Commerce Data Analytics Project

An end-to-end e-commerce data analytics project using **Oracle SQL and Microsoft Power BI** to investigate sales performance, customer behaviour, product trends, payment methods and delivery performance using the Brazilian Olist E-Commerce dataset.

## Project Overview

The goal of this project was to transform raw e-commerce data into meaningful business insights through data profiling, SQL analysis, data modelling and interactive visualisation.

The analysis explores how the business performs, which product categories generate the most sales, where customers are located, and how delivery performance relates to customer satisfaction.

## Tools & Technologies

- **Oracle SQL:** Data profiling, data cleaning checks, querying and multi-table business analysis.
- **Microsoft Power BI:** Data modelling, DAX measures, interactive dashboards and visualisation.
- **Git & GitHub:** Version control and project documentation.

## Project Workflow

1. **Data Profiling:** Examined the datasets, checked data quality and explored individual tables using Oracle SQL.
2. **Business Analysis:** Used multi-table SQL queries to investigate sales, customers, products, payments, sellers and delivery performance.
3. **Data Modelling:** Imported the datasets into Power BI and established relationships between relevant tables.
4. **DAX Measures:** Created measures for sales, orders, customers, delivery performance and customer satisfaction.
5. **Validation:** Compared Power BI results against SQL findings to check consistency and accuracy.
6. **Visualisation:** Developed a four-page Power BI report to communicate the findings.

## Power BI Dashboard

The report contains four pages:

| Page | Description |
|---|---|
| Overview | Executive summary of sales, orders, customers and overall business performance. |
| Sales & Product Analysis | Sales performance by product category, order volume and average product prices. |
| Delivery & Customer Insights | Delivery performance, customer satisfaction and payment transaction distribution. |
| SQL Validation  | Comparison of key Power BI calculations against the Oracle SQL analysis. |

#### 1. Overview

![Total Sales](powerbi/images/Total%20Sales.PNG)
![Total Orders](powerbi/images/Total%20Orders.PNG)
![Total Customers](powerbi/images/Total%20Customers.PNG)
![Average Order Value](powerbi/images/Average%20Order%20Value.PNG)
![Average Review Score](powerbi/images/Average%20Review%20Score.PNG)
![Monthly Sales Trend](powerbi/images/Monthly%20Sales%20Trend.PNG)
![Orders by Status](powerbi/images/Order%20By%20Status.PNG)
![Sales by Customer State](powerbi/images/Sales%20by%20Customer%20State.PNG)
![Delivery Success Rate](powerbi/images/Delievery%20Success%20Rate.PNG)
#### 2. Sales & Product Analysis

![Sales by Product Category](powerbi/images/Sales%20by%20Product%20Category.PNG)
![Categories by Order Volume](powerbi/images/Product%20Categories%20by%20Order.PNG)
![Categories by Average Product Price](powerbi/images/Categories%20by%20Average%20Product%20price.PNG)

#### 3. Delivery & Customer Insights

![Customer Satisfaction](powerbi/images/Customer%20Satisfaction.PNG)
![Customer States by Order Volume](powerbi/images/Customer%20states%20by%20order%20volume.PNG)
![Delivery Success Rate](powerbi/images/Delievery%20Success%20Rate.PNG)
![Payment Transactions by Method](powerbi/images/Payment%20transaction%20by%20method.PNG)

**Interactive Power BI Report:**  
[Download Olist_Ecommerce_Analysis.pbix](powerbi/Olist_Ecommerce_Analysis.pbix)

Download the PBIX file and open it using Power BI Desktop to explore the report interactively.

## Key Business Findings

### Sales Performance
- Total product sales value: **R$13.59 million**
- Total orders: **99,441**
- Total payment value: **R$16.01 million**
- Total items sold: **112,650**

### Customer Insights
- Total unique customers: **96,096**
- São Paulo (SP) recorded the highest customer concentration.
- The top three customer states were São Paulo, Rio de Janeiro and Minas Gerais.

### Product Performance
- Health & Beauty generated approximately **R$1.26 million** in sales.
- Watches & Gifts generated approximately **R$1.21 million** in sales.
- Bed, Bath & Table recorded the highest item volume, with **11,115 items**.

### Delivery & Customer Satisfaction
- Delivery success rate: **97.02%**
- Late delivery rate: **8.11%**
- Average delivery time: **12.50 days**
- Average delay among late deliveries: **9.55 days**
- Average review score: **4.09 out of 5**

Late deliveries were associated with substantially lower customer satisfaction. Late deliveries received an average review score of **2.27**, compared with **4.29** for early deliveries.

This indicates a relationship between delivery performance and customer experience, although it does not establish causation.

### Payment Analysis
- Credit card transactions accounted for the largest share of payment records.
- Boleto was the second most frequently recorded payment method.


## Skills Demonstrated

- SQL querying and multi-table analysis
- Data profiling and data quality checks
- Relational data modelling
- DAX calculations and measures
- Business intelligence and data visualisation
- Analytical thinking and interpretation of business findings
- Data validation and documentation
- Git and GitHub version control

## Project Outcome

This project demonstrates an end-to-end data analytics workflow, from exploring raw datasets and writing SQL queries to developing an interactive Power BI dashboard and translating analytical results into business insights.

**Dataset:** Brazilian Olist E-Commerce Public Dataset.
