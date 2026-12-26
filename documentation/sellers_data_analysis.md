# Olist Seller Data Analysis

## 1. Project Overview

This analysis explores the seller dataset from the Brazilian Olist e-commerce dataset. The objective is to understand seller data quality, geographical distribution, sales activity, product sales value, freight contribution, and overall seller performance.

The analysis uses Oracle SQL to investigate seller information and combine it with order-item data to identify business insights.

## 2. Tools and Technologies

- Oracle Database 
- Oracle SQL Developer
- SQL
- Git and GitHub

## 3. Dataset Overview

The seller dataset contains information about sellers operating on the Olist e-commerce platform.

**Main columns analysed:**

- `seller_id`: Unique identifier assigned to each seller.
- `seller_zip_code_prefix`: Seller's ZIP code prefix.
- `seller_city`: Seller's city.
- `seller_state`: Seller's state.

The dataset contains **3,095 seller records**.

## 4. Data Quality Assessment

Initial profiling was conducted to evaluate data completeness and uniqueness.

| Data quality check | Result |
|---|---:|
| Total seller records | 3,095 |
| Populated seller IDs | 3,095 |
| Populated ZIP code prefixes | 3,095 |
| Populated seller cities | 3,095 |
| Populated seller states | 3,095 |
| Unique seller IDs | 3,095 |
| Duplicate seller records | 0 |
| Non-numeric ZIP code prefixes | 0 |

All four seller columns were fully populated. No duplicate seller IDs were identified.

All 3,095 ZIP code prefixes passed the numeric validation check.

**Finding:** The imported seller dataset demonstrated complete column coverage and unique seller identifiers, with no missing values or duplicate seller IDs identified.

## 5. Geographical Distribution of Sellers

The geographical analysis examined seller distribution across Brazilian states and cities.

### 5.1 Seller Distribution by State

| State | Number of sellers | Percentage |
|---|---:|---:|
| SP | 1,849 | 59.74% |
| PR | 349 | 11.28% |
| MG | 244 | 7.88% |
| SC | 190 | 6.14% |
| RJ | 171 | 5.53% |
| RS | 129 | 4.17% |

The remaining sellers were distributed across other Brazilian states.

**Key findings:**

- São Paulo (SP) accounts for 59.74% of the seller network.
- Paraná (PR) ranks second with 11.28%.
- Minas Gerais (MG) ranks third with 7.88%.
- The three leading states account for approximately 78.90% of all sellers.

### 5.2 Top Cities by Seller Count

| City | State | Number of sellers |
|---|---|---:|
| São Paulo | SP | 694 |
| Curitiba | PR | 124 |
| Rio de Janeiro | RJ | 93 |
| Belo Horizonte | MG | 66 |
| Ribeirão Preto | SP | 52 |
| Guarulhos | SP | 50 |
| Ibitinga | SP | 49 |
| Santo André | SP | 45 |
| Campinas | SP | 41 |
| Maringá | PR | 40 |

São Paulo city has the highest number of sellers, with 694 records.

### 5.3 Geographical Coverage

| Metric | Result |
|---|---:|
| Unique seller cities | 611 |
| States represented | 23 |
| Unique ZIP code prefixes | 2,246 |

The seller network spans 23 states and 611 cities, demonstrating geographical coverage across multiple regions of Brazil.

## 6. Seller Activity Analysis

The seller dataset was joined with the order-items dataset using `seller_id`.

### 6.1 Seller Coverage

| Metric | Result |
|---|---:|
| Total sellers | 3,095 |
| Sellers with matching order items | 3,095 |
| Sellers without matching order items | 0 |
| Total order-item