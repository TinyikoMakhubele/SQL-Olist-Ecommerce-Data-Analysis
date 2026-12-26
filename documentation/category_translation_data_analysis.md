# Product Category Translation Data Analysis

## 1. Project Overview

This analysis examines the Olist product category translation dataset using Oracle SQL. The purpose was to assess translation completeness, identify duplicate records, validate translation consistency and measure translation coverage against the product dataset.

**Tools used:** Oracle SQL Developer, Oracle SQL, Git and GitHub.

## 2. Dataset Overview

The dataset contains 71 records and two columns:

- `product_category_name`: Original Portuguese category name.
- `product_category_name_english`: English translation of the category.

| Metric | Result |
|---|---:|
| Total records | 71 |
| Unique Portuguese categories | 71 |
| Unique English categories | 71 |

## 3. Data Quality Assessment

### 3.1 Missing Values

Both columns contained 71 populated records.

**Finding:** No missing translation values were identified.

### 3.2 Duplicate Records

The analysis identified zero exact duplicate translation groups.

**Finding:** No duplicate translation pairs were found.

### 3.3 Translation Consistency

Two mapping checks were performed:

- Portuguese categories associated with multiple English names: 0.
- English names associated with multiple Portuguese names: 0.

**Finding:** All 71 translation pairs had consistent one-to-one mappings.

## 4. Translation Coverage Against the Product Dataset

The translation table was joined to `products_staging` using the original Portuguese category name.

| Metric | Result |
|---|---:|
| Total products | 32,951 |
| Products with translations | 32,328 |
| Products without translations | 13 |
| Products with missing category names | 610 |
| Translation coverage | 98.11% |

### 4.1 Unmatched Product Categories

Two Portuguese product categories did not have corresponding English translations.

| Portuguese category | Products affected |
|---|---:|
| portateis_cozinha_e_preparadores_de_alimentos | 10 |
| pc_gamer | 3 |
| **Total** | **13** |

These category names were retained in their original form and flagged for further attention.

## 5. Key Business Insights

1. **High translation coverage:** Approximately 98.11% of all product records have matching English category translations.

2. **Consistent mappings:** All 71 translation pairs passed the one-to-one mapping checks.

3. **Limited missing translations:** Only 13 products across two categories lack English translations.

4. **Missing product categories:** Another 610 product records have no category name recorded, meaning translation cannot be performed for those records.

5. **Improved reporting:** English category translations make product performance reports more accessible to English-speaking business stakeholders.

## 6. Recommendations

- Preserve the original Portuguese category names.
- Investigate the two unmatched product categories.
- Maintain missing category values as unidentified rather than assigning invented labels.
- Use a LEFT JOIN when combining products with translations to avoid unintentionally excluding unmatched products.
- Retain a clear distinction between missing category names and missing English translations.

## 7. Conclusion

The product category translation dataset demonstrated strong completeness and consistent mappings.

Although two product categories lacked English translations, the overall translation coverage was approximately 98.11%.

The translation table provides a reliable foundation for English-language product category reporting and future multi-table business analysis.