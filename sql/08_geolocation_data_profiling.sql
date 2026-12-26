CREATE TABLE geolocation_staging (
    geolocation_zip_code_prefix VARCHAR2(20),
    geolocation_lat VARCHAR2(50),
    geolocation_lng VARCHAR2(50),
    geolocation_city VARCHAR2(100),
    geolocation_state VARCHAR2(10)
);


-- checking the total number of geolocation records

SELECT COUNT(*) AS total_records
FROM geolocation_staging;


-- checking the first 10 records

SELECT *
FROM geolocation_staging
WHERE ROWNUM <= 10;


--counting distinct ZIP code prefixes

SELECT COUNT(DISTINCT geolocation_zip_code_prefix) AS unique_zip_prefixes
FROM geolocation_staging;


-- counting distinct cities

SELECT COUNT(DISTINCT geolocation_city) AS unique_cities
FROM geolocation_staging;


-- count distinct states

SELECT COUNT(DISTINCT geolocation_state) AS unique_states
FROM geolocation_staging;



-- checking missing values in all geolocation columns

SELECT
    COUNT(*) AS total_records,
    COUNT(geolocation_zip_code_prefix) AS zip_prefix_count,
    COUNT(geolocation_lat) AS latitude_count,
    COUNT(geolocation_lng) AS longitude_count,
    COUNT(geolocation_city) AS city_count,
    COUNT(geolocation_state) AS state_count
FROM geolocation_staging;


-- Identifying exact duplicate geolocation records

SELECT COUNT(*) AS duplicate_groups
FROM (
    SELECT
        geolocation_zip_code_prefix,
        geolocation_lat,
        geolocation_lng,
        geolocation_city,
        geolocation_state
    FROM geolocation_staging
    GROUP BY
        geolocation_zip_code_prefix,
        geolocation_lat,
        geolocation_lng,
        geolocation_city,
        geolocation_state
    HAVING COUNT(*) > 1
);



-- checking the most frequently repeated exact records

SELECT
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state,
    COUNT(*) AS record_count
FROM geolocation_staging
GROUP BY
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state
HAVING COUNT(*) > 1
ORDER BY record_count DESC
FETCH FIRST 10 ROWS ONLY;




-- calculating the total number of repeated records

SELECT
    SUM(record_count - 1) AS excess_duplicate_records,
    COUNT(*) AS duplicate_groups
FROM (
    SELECT COUNT(*) AS record_count
    FROM geolocation_staging
    GROUP BY
        geolocation_zip_code_prefix,
        geolocation_lat,
        geolocation_lng,
        geolocation_city,
        geolocation_state
    HAVING COUNT(*) > 1
);


-- Identifying ZIP prefixes with multiple coordinate pairs

SELECT *
FROM (
    SELECT
        geolocation_zip_code_prefix,
        COUNT(DISTINCT geolocation_lat || ',' || geolocation_lng)
            AS coordinate_locations
    FROM geolocation_staging
    GROUP BY geolocation_zip_code_prefix
    HAVING COUNT(DISTINCT geolocation_lat || ',' || geolocation_lng) > 1
    ORDER BY coordinate_locations DESC
)
WHERE ROWNUM <= 10;



-- checking for non-numeric latitude and longitude values

SELECT
    COUNT(*) AS total_records,

    SUM(CASE
        WHEN REGEXP_LIKE(TRIM(geolocation_lat),
             '^[-+]?[0-9]+([.][0-9]+)?$')
        THEN 0 ELSE 1
    END) AS invalid_latitudes,

    SUM(CASE
        WHEN REGEXP_LIKE(TRIM(geolocation_lng),
             '^[-+]?[0-9]+([.][0-9]+)?$')
        THEN 0 ELSE 1
    END) AS invalid_longitudes

FROM geolocation_staging;



-- checking latitude and longitude boundaries

SELECT
    COUNT(*) AS total_records,

    SUM(CASE
        WHEN TO_NUMBER(TRIM(geolocation_lat)) NOT BETWEEN -90 AND 90
        THEN 1 ELSE 0
    END) AS invalid_latitude_ranges,

    SUM(CASE
        WHEN TO_NUMBER(TRIM(geolocation_lng)) NOT BETWEEN -180 AND 180
        THEN 1 ELSE 0
    END) AS invalid_longitude_ranges

FROM geolocation_staging;


-- calculating geographical coordinate boundaries

SELECT
    MIN(TO_NUMBER(geolocation_lat)) AS minimum_latitude,
    MAX(TO_NUMBER(geolocation_lat)) AS maximum_latitude,
    MIN(TO_NUMBER(geolocation_lng)) AS minimum_longitude,
    MAX(TO_NUMBER(geolocation_lng)) AS maximum_longitude
FROM geolocation_staging;



-- geolocation records by state

SELECT
    geolocation_state,
    COUNT(*) AS total_records,
    COUNT(DISTINCT geolocation_zip_code_prefix) AS unique_zip_prefixes,
    COUNT(DISTINCT geolocation_city) AS unique_cities
FROM geolocation_staging
GROUP BY geolocation_state
ORDER BY total_records DESC;



-- Identifying extreme geographical coordinates
SELECT
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state
FROM geolocation_staging
WHERE
    TO_NUMBER(geolocation_lat) < -34
    OR TO_NUMBER(geolocation_lat) > 6
    OR TO_NUMBER(geolocation_lng) < -75
    OR TO_NUMBER(geolocation_lng) > -30
ORDER BY geolocation_state;



-- counting the  coordinates outside Brazil's approximate bounding box

SELECT
    COUNT(*) AS total_records,

    SUM(CASE
        WHEN TO_NUMBER(geolocation_lat) NOT BETWEEN -35 AND 6
          OR TO_NUMBER(geolocation_lng) NOT BETWEEN -75 AND -30
        THEN 1 ELSE 0
    END) AS potentially_outside_brazil,

    SUM(CASE
        WHEN TO_NUMBER(geolocation_lat) BETWEEN -35 AND 6
         AND TO_NUMBER(geolocation_lng) BETWEEN -75 AND -30
        THEN 1 ELSE 0
    END) AS within_approximate_bounds

FROM geolocation_staging;


-- Identifying which state labels have the most out-of-range coordinates

SELECT
    geolocation_state,
    COUNT(*) AS potentially_outside_records
FROM geolocation_staging
WHERE
    TO_NUMBER(geolocation_lat) NOT BETWEEN -35 AND 6
    OR TO_NUMBER(geolocation_lng) NOT BETWEEN -75 AND -30
GROUP BY geolocation_state
ORDER BY potentially_outside_records DESC;




-- Identifying ZIP prefixes associated with multiple states

SELECT COUNT(*) AS zip_prefixes_multiple_states
FROM (
    SELECT geolocation_zip_code_prefix
    FROM geolocation_staging
    GROUP BY geolocation_zip_code_prefix
    HAVING COUNT(DISTINCT geolocation_state) > 1
);


-- Identifying ZIP prefixes associated with multiple cities

SELECT COUNT(*) AS zip_prefixes_multiple_cities
FROM (
    SELECT geolocation_zip_code_prefix
    FROM geolocation_staging
    GROUP BY geolocation_zip_code_prefix
    HAVING COUNT(DISTINCT geolocation_city) > 1
);


-- Checking ZIP prefixes associated with multiple states

SELECT
    geolocation_zip_code_prefix,
    COUNT(DISTINCT geolocation_state) AS state_count,
    LISTAGG(DISTINCT geolocation_state, ', ')
        WITHIN GROUP (ORDER BY geolocation_state) AS states
FROM geolocation_staging
GROUP BY geolocation_zip_code_prefix
HAVING COUNT(DISTINCT geolocation_state) > 1
ORDER BY geolocation_zip_code_prefix;



-- Inspecting city-name variations for each ZIP prefix.

SELECT
    geolocation_zip_code_prefix,
    COUNT(*) AS city_count,
    LISTAGG(geolocation_city, ', ')
        WITHIN GROUP (ORDER BY geolocation_city) AS city_names
FROM (
    SELECT DISTINCT
        geolocation_zip_code_prefix,
        geolocation_city
    FROM geolocation_staging
)
GROUP BY geolocation_zip_code_prefix
HAVING COUNT(*) > 1
ORDER BY city_count DESC;
