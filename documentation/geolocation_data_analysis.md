# Geolocation Data Analysis

## 1. Project Overview

This analysis explores the Olist geolocation dataset using Oracle SQL. The objective was to assess geographical data quality, understand the distribution of geolocation records across Brazil, and identify inconsistencies that could affect geographical reporting and analysis.

**Tools used:** Oracle SQL Developer, Oracle SQL, Git and GitHub.

## 2. Dataset Overview

The geolocation dataset contains 1,000,163 records and five columns:

- `geolocation_zip_code_prefix`
- `geolocation_lat`
- `geolocation_lng`
- `geolocation_city`
- `geolocation_state`

### Dataset Statistics

| Metric | Result |
|---|---:|
| Total records | 1,000,163 |
| Unique ZIP code prefixes | 19,015 |
| Unique cities | 8,011 |
| Unique states | 27 |

## 3. Data Quality Assessment

### 3.1 Missing Values

All five columns contained 1,000,163 populated records.

**Finding:** No missing values were identified.

### 3.2 Duplicate Records

The analysis identified:

- 128,174 groups of exact duplicate records.
- 261,831 excess duplicate records beyond the first occurrence in each group.

Some coordinate combinations appeared hundreds of times. These records were retained because their repetition may reflect the structure of the source dataset.

### 3.3 Multiple Coordinates per ZIP Prefix

A total of 3,840 ZIP code prefixes were associated with multiple coordinate pairs.

This indicates that a ZIP code prefix does not necessarily represent one single geographical point.

### 3.4 Coordinate Validation

All latitude and longitude values passed the numeric format checks.

All coordinates also fell within the valid mathematical latitude and longitude ranges.

The observed boundaries were:

| Coordinate | Minimum | Maximum |
|---|---:|---:|
| Latitude | -36.6054 | 45.0659 |
| Longitude | -101.4668 | 121.1054 |

However, 29 records fell outside the approximate geographical boundaries used to screen Brazilian coordinates.

These records were flagged for further investigation rather than automatically corrected or removed.

## 4. Geographical Distribution

### 4.1 Records by State

The states with the highest numbers of geolocation records were:

| State | Records |
|---|---:|
| SP | 404,268 |
| MG | 126,336 |
| RJ | 121,169 |
| RS | 61,851 |
| PR | 57,859 |
| SC | 38,328 |
| BA | 36,045 |

São Paulo accounted for approximately 40.42% of all geolocation records.

This indicates a strong concentration of geographical records in São Paulo.

## 5. Geographical Data Inconsistencies

### 5.1 ZIP Prefixes Associated with Multiple States

Eight ZIP code prefixes were associated with more than one state.

Examples included:

- 02116: RN and SP
- 04011: AC and SP
- 21550: AC and RJ
- 72915: DF and GO
- 80630: PR and SC

These combinations were flagged for further validation.

### 5.2 ZIP Prefixes Associated with Multiple Cities

A total of 5,556 ZIP prefixes were associated with multiple city names.

The investigation identified variations involving:

- Accents and spelling differences.
- Hyphens, apostrophes and spacing.
- Alternative locality names.
- Different representations of the same city.

For example, the ZIP prefix `06900` included variations of Embu-Guaçu.

These inconsistencies may affect city-level reporting when raw city names are grouped without standardisation.

## 6. Key Business Insights

1. **Geographical concentration:** São Paulo accounts for approximately 40.42% of geolocation records