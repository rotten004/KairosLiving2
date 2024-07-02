/*CHANGE*/

create or replace view RAW_ZILLOW.VW_RENTALS
as 

WITH CTE_RENTALS 
AS
(
    SELECT *,
        LAST_VALUE(zr.UNFORMATTEDPRICE) OVER (PARTITION BY zr.DETAILURL ORDER BY zr.etl_inserted_dtm) AS LAST_RENTAL_PRICE
    FROM RAW_ZILLOW.RENTALS zr
        LEFT JOIN (SELECT DISTINCT ZIPCODE, MARKET_MSA FROM RAW_YARDI.KL_PROPERTY) p
            ON zr.ADDRESSZIPCODE = p.zipcode
    WHERE UNFORMATTEDPRICE IS NOT NULL
        AND zr.etl_inserted_dtm > DATEADD(DAY, -120, CURRENT_TIMESTAMP)
),
CTE_COUNTY_MSA_MAP
AS
(
    -- mapping for properties we own
    SELECT DISTINCT COUNTY, MARKET_MSA
    FROM CTE_RENTALS
    WHERE MARKET_MSA IS NOT NULL

    -- mapping for properties of interest
    UNION SELECT 'Bradley County TN' AS COUNTY, 'Cleveland, TN MSA' AS MARKET_MSA
    UNION SELECT 'Hamilton County TN' AS COUNTY, 'Chattanooga, TN-GA MSA' AS MARKET_MSA
)
SELECT DISTINCT
    zr.DETAILURL,
    zr.LAST_RENTAL_PRICE,
    MIN(zr.UNFORMATTEDPRICE) AS RENTAL_PRICE_LOW,
    MAX(zr.UNFORMATTEDPRICE) AS RENTAL_PRICE_HIGH,
    CASE
    WHEN MIN(zr.UNFORMATTEDPRICE) - MAX(zr.UNFORMATTEDPRICE) = 0 THEN 'No'
    ELSE 'Yes'
    END AS WAS_PRICE_CHANGED,
    MIN(zr.RENTZESTIMATE) AS ZILLOW_ESTIMATE_LOW,
    MAX(zr.RENTZESTIMATE) AS ZILLOW_ESTIMATE_HIGH,
    zr.ADDRESSSTREET AS ADDRESS,
    zr.ADDRESSCITY AS CITY,
    zr.ADDRESSSTATE AS STATE,
    zr.ADDRESSZIPCODE AS ZIPCODE,
    zr.COUNTY,
    COALESCE(zr.MARKET_MSA, cmm.MARKET_MSA) AS MARKET_MSA,
    zr.BEDS,
    zr.BATHS,
    zr.AREA,
    to_date(MIN(zr.etl_inserted_dtm)) AS FIRST_DATE,
    to_date(MAX(zr.etl_inserted_dtm)) AS LAST_DATE,
    CASE
    WHEN to_date(MAX(zr.etl_inserted_dtm)) = (SELECT to_date(MAX(etl_inserted_dtm)) FROM RAW_ZILLOW.RENTALS) THEN 'Yes'
    ELSE 'No'
    END AS IN_LAST_RUN,
    CASE
    WHEN to_date(MAX(zr.etl_inserted_dtm)) = CURRENT_DATE() THEN 'Active'
    WHEN to_date(MAX(zr.etl_inserted_dtm)) >= DATEADD(DAY, -30, CURRENT_DATE()) AND to_date(MAX(zr.etl_inserted_dtm)) < CURRENT_DATE() THEN 'Leased 0-30'
    WHEN to_date(MAX(zr.etl_inserted_dtm)) >= DATEADD(DAY, -60, CURRENT_DATE()) AND to_date(MAX(zr.etl_inserted_dtm)) < DATEADD(DAY, -30, CURRENT_DATE()) THEN 'Leased 30-60'
    WHEN to_date(MAX(zr.etl_inserted_dtm)) >= DATEADD(DAY, -90, CURRENT_DATE()) AND to_date(MAX(zr.etl_inserted_dtm)) < DATEADD(DAY, -60, CURRENT_DATE()) THEN 'Leased 60-90'
    ELSE 'Leased 90+'
    END AS STATUS,
    COUNT(*) AS CNT,
    DATEDIFF(DAY, MIN(zr.etl_inserted_dtm), MAX(zr.etl_inserted_dtm)) + 1 AS DAYS_ON_MARKET,
    MIN(zr.UNFORMATTEDPRICE) / zr.AREA AS RENT_PER_AREA
FROM CTE_RENTALS zr
    INNER JOIN CTE_COUNTY_MSA_MAP cmm
        ON zr.COUNTY = cmm.COUNTY
GROUP BY
    zr.DETAILURL,
    zr.LAST_RENTAL_PRICE,
    zr.ADDRESSSTREET,
    zr.ADDRESSCITY,
    zr.ADDRESSSTATE,
    zr.ADDRESSZIPCODE,
    zr.COUNTY,
    COALESCE(zr.MARKET_MSA, cmm.MARKET_MSA),
    zr.BEDS,
    zr.BATHS,
    zr.AREA
;

 /*ROLLBACK*/