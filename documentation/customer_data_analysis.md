# Customer Data Analysis

## 1. Project Overview

This analysis explores the customer dataset from the Brazilian Olist E-Commerce dataset using Oracle SQL. The objective is to assess data quality, identify repeat customers and understand the geographical distribution of Olist's customer base.

## 2. Dataset Overview

- **Total customer records:** 99,441
- **Distinct customers:** 96,096
- **States represented:** 27
- **Cities represented:** 4,119
- **ZIP-code prefixes represented:** 14,994

## 3. Data Quality Assessment

The customer dataset was checked for missing values and duplicate customer identifiers.

Findings:
- All 99,441 records contained populated values across the five customer columns.
- No duplicate `customer_id` values were identified.
- A total of 96,096 distinct `customer_unique_id` values were identified.
- 2,997 `customer_unique_id` values appeared more than once, indicating customers associated with multiple customer records.

Repeated customer identifiers were retained because they can provide insight into repeat purchasing behaviour.

## 4. Customer Geographical Distribution

### Distribution by State

The analysis identified São Paulo (SP), Rio de Janeiro (RJ) and Minas Gerais (MG) as the three states with the highest numbers of unique customers.

| State | Unique Customers |
|---|---:|
| São Paulo (SP) | 40,302 |
| Rio de Janeiro (RJ) | 12,384 |
| Minas Gerais (MG) | 11,259 |

Together, these three states account for approximately 66.5% of the total unique customer base.

### Top 10 Cities

| City | State | Unique Customers |
|---|---|---:|
| São Paulo | SP | 14,984 |
| Rio de Janeiro | RJ | 6,620 |
| Belo Horizonte | MG | 2,672 |
| Brasília | DF | 2,069 |
| Curitiba | PR | 1,465 |
| Campinas | SP | 1,398 |
| Porto Alegre | RS | 1,326 |
| Salvador | BA | 1,209 |
| Guarulhos | SP | 1,153 |
| São Bernardo do Campo | SP | 908 |

São Paulo city had the highest number of unique customers, followed by Rio de Janeiro and Belo Horizonte.

## 5. Key Business Insights

1. **Geographical concentration:** A significant proportion of Olist's customers are located in São Paulo, Rio de Janeiro and Minas Gerais.
2. **Strong presence in São Paulo:** São Paulo state alone accounts for approximately 42% of the unique customer base.
3. **Repeat customer activity:** Repeated `customer_unique_id` values indicate that some customers are associated with multiple customer records.
4. **Wide geographical reach:** Olist's customer records cover all 27 Brazilian states and 4,119 cities.

## 6. Conclusion

The customer analysis revealed a complete dataset with no missing values across the five assessed columns and no duplicate customer record identifiers.

The findings also highlighted a strong geographical concentration in southeastern Brazil, particularly in São Paulo.

These insights provide a foundation for further analysis of customer purchasing behaviour, sales performance and regional business opportunities.

## 7. Tools Used

- Oracle Database 
- Oracle SQL Developer
- SQL
- Git and GitHub