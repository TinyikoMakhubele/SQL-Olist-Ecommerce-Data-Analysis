# Product Data Analysis – Olist E-Commerce Project

## 1. Project Overview

This analysis examines the product dataset from the Brazilian Olist e-commerce platform. The objective was to assess product data quality, category distribution, pricing patterns, product performance and freight costs.

The analysis was conducted using Oracle SQL in Oracle SQL Developer.

**Main objectives:**
- Assess product data completeness and consistency.
- Examine product category distribution.
- Analyse product weights and dimensions.
- Identify top-performing product categories.
- Investigate product pricing and sales volume.
- Examine freight costs and their relationship with product value.

---

## 2. Dataset Overview

The product dataset contains **32,951 product records** and nine columns.

The dataset includes:
- Product ID
- Product category name
- Product name length
- Product description length
- Product photo quantity
- Product weight
- Product length
- Product height
- Product width

The product dataset was joined with the order items dataset using `product_id` to analyse actual product sales and freight information.

---

## 3. Data Quality Assessment

### 3.1 Record Count and Duplicates

- Total product records: 32,951
- Unique product IDs: 32,951
- Duplicate product IDs: 0

All product IDs were unique, indicating no duplicate product records based on the product identifier.

### 3.2 Missing Values

| Column | Missing records |
|---|---:|
| Product ID | 0 |
| Product category | 610 |
| Product name length | 610 |
| Product description length | 610 |
| Product photo quantity | 610 |
| Product weight | 2 |
| Product length | 2 |
| Product height | 2 |
| Product width | 2 |

Product category information was available for approximately **98.15%** of records, while 1.85% had missing category information.

Only two records were missing physical measurement information according to the completeness assessment.

### 3.3 Data Quality Observations

- No duplicate product IDs were identified.
- Missing category information was observed in 610 records.
- Two products had incomplete physical measurement information.
- Four products had a recorded weight of zero grams and were flagged for further investigation.

The zero-weight records were not automatically classified as errors because the available information did not establish whether the values were incorrect or represented missing measurements.

---

## 4. Product Category Distribution

The analysis identified products across numerous categories.

The five categories with the highest product counts were:

| Product category | Product count |
|---|---:|
| Bed, bath and table | 3,029 |
| Sports and leisure | 2,867 |
| Furniture and décor | 2,657 |
| Beauty and health | 2,444 |
| Household utilities | 2,335 |

A total of 610 products had no recorded category.

These findings indicate that bed, bath and table had the largest product representation in the catalogue.

---

## 5. Product Weight and Dimensions

### 5.1 Product Weight

| Metric | Result |
|---|---:|
| Minimum weight | 0 g |
| Maximum weight | 40,425 g |
| Average weight | 2,276.47 g |

Four products recorded a weight of zero grams. These records were flagged for further investigation.

### 5.2 Product Dimensions

| Dimension | Minimum | Maximum | Average |
|---|---:|---:|---:|
| Length | 7 cm | 105 cm | 30.82 cm |
| Height | 2 cm | 105 cm | 16.94 cm |
| Width | 6 cm | 118 cm | 23.20 cm |

The results provide an overview of product size variation, which may be relevant when evaluating shipping and logistics costs.

---

## 6. Product Pricing and Sales Performance

The product dataset was joined with the order items dataset to examine product-level and category-level performance.

The order items dataset contained 