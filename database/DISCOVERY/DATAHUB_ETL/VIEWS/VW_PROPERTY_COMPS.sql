/*CHANGE*/

create or replace view DATAHUB_ETL.VW_PROPERTY_COMPS(
	PROPERTY_COMPS_KEY,
	PROPERTY_KEY,
	PROPERTY_ID,
	YARDI_PROPERTY_CODE,
	ZPID,
	PROPERTY_EVENT_HISTORY,
	EVENT_HISTORY_DTM,
	EVENT_HISTORY_RANK,
	PROPERTY_SOURCE,
	URL,
	HOME_TYPE,
	HOME_STATUS,
	BEDROOMS,
	BATHROOMS,
	SQUARE_FEET,
	ADDRESS,
	CITY,
	COUNTY,
	STATE,
	ZIP_CODE,
	LATITUDE,
	LONGITUDE,
	ZESTIMATE,
	KL_VALUATION,
	RENT_ZESTIMATE,
	ZILLOW_MARKETED_RENT,
	KL_MARKETED_RENT,
	KL_BASE_RENT,
	KL_TOTAL_RENT
) as
WITH

-- 0. PROPERTY MASTER
property AS (
    SELECT
        PROPERTY_KEY,
        PROPERTY_ID,
        YARDI_PROPERTY_CODE,
        ADDRESS,
        CITY,
        STATE,
        COUNTY,
        ZIP_CODE,
        LATITUDE,
        LONGITUDE,
        SQUARE_FEET,
        BEDROOMS,
        BATHROOMS,
        PROPERTY_TYPE,
        YARDI_URL,
        UPPER(TRIM(ADDRESS))  AS ADDRESS_NORM,
        UPPER(TRIM(ZIP_CODE)) AS ZIP_NORM
    FROM DATAHUB_ETL.VW_PROPERTY
),

property_by_address AS (
    SELECT *
    FROM property
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ADDRESS_NORM, ZIP_NORM ORDER BY PROPERTY_KEY) = 1
),

-- 1. ZILLOW LISTINGS (join via address + zip)
zillow AS (
    SELECT
        p.PROPERTY_KEY,
        p.PROPERTY_ID,
        p.YARDI_PROPERTY_CODE,
        z.ZPID,
        'Zillow Listing'                              AS PROPERTY_EVENT_HISTORY,
        z.ETL_INSERTED_DTM                            AS EVENT_HISTORY_DTM,
        'ZILLOW'                                      AS PROPERTY_SOURCE,
        z.DETAILURL                                   AS URL,
        z.HOMETYPE                                    AS HOME_TYPE,
        z.HOMESTATUS                                  AS HOME_STATUS,
        z.BEDS                                        AS BEDROOMS,
        z.BATHS                                       AS BATHROOMS,
        z.AREA                                        AS SQUARE_FEET,
        z.ADDRESSSTREET                               AS ADDRESS,
        z.ADDRESSCITY                                 AS CITY,
        TRIM(REGEXP_REPLACE(
            REGEXP_REPLACE(z.COUNTY, '\\s+[A-Z]{2}$', ''),
            '\\s+County$', ''))                       AS COUNTY,
        z.ADDRESSSTATE                                AS STATE,
        z.ADDRESSZIPCODE                              AS ZIP_CODE,
        z.LATITUDE,
        z.LONGITUDE,
        z.ZESTIMATE,
        NULL                                          AS KL_VALUATION,
        z.RENTZESTIMATE                               AS RENT_ZESTIMATE,
        z.UNFORMATTEDPRICE                            AS ZILLOW_MARKETED_RENT,
        NULL                                          AS KL_MARKETED_RENT,
        NULL                                          AS KL_BASE_RENT,
        NULL                                          AS KL_TOTAL_RENT,
    FROM (SELECT DISTINCT * FROM RAW_ZILLOW.RENTALS) z
    LEFT JOIN property_by_address p
        ON UPPER(TRIM(z.ADDRESSSTREET))  = p.ADDRESS_NORM
       AND UPPER(TRIM(z.ADDRESSZIPCODE)) = p.ZIP_NORM
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY z.ZPID, z.ETL_INSERTED_DTM, z.ZESTIMATE, z.RENTZESTIMATE, z.UNFORMATTEDPRICE
        ORDER BY z.ETL_INSERTED_DTM
    ) = 1
),

-- 2. RENT CHANGE HISTORY
rent_change AS (
    SELECT
        p.PROPERTY_KEY,
        p.PROPERTY_ID,
        p.YARDI_PROPERTY_CODE,
        NULL                                          AS ZPID,
        'Rent Change'                                 AS PROPERTY_EVENT_HISTORY,
        rc.START_DATE                                 AS EVENT_HISTORY_DTM,
        'INTERNAL'                                    AS PROPERTY_SOURCE,
        p.YARDI_URL                                   AS URL,
        p.PROPERTY_TYPE                               AS HOME_TYPE,
        NULL                                          AS HOME_STATUS,
        p.BEDROOMS,
        p.BATHROOMS,
        p.SQUARE_FEET,
        p.ADDRESS,
        p.CITY,
        p.COUNTY,
        p.STATE,
        p.ZIP_CODE,
        p.LATITUDE,
        p.LONGITUDE,
        NULL                                          AS ZESTIMATE,
        NULL                                          AS KL_VALUATION,
        NULL                                          AS RENT_ZESTIMATE,
        NULL                                          AS ZILLOW_MARKETED_RENT,
        rc.RENT                                       AS KL_MARKETED_RENT,
        NULL                                          AS KL_BASE_RENT,
        NULL                                          AS KL_TOTAL_RENT,
    FROM RAW_YARDI.KL_RENT_CHANGE_HISTORY rc
    INNER JOIN property p
        ON p.PROPERTY_ID         = rc.HPROPERTY
       AND p.YARDI_PROPERTY_CODE = rc.YARDI_ID
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY p.YARDI_PROPERTY_CODE, rc.START_DATE, rc.RENT
        ORDER BY rc.START_DATE
    ) = 1
),

-- 3. VALUATIONS (join on PROPERTY_ID = HCODE)
valuation AS (
    SELECT
        p.PROPERTY_KEY,
        p.PROPERTY_ID,
        p.YARDI_PROPERTY_CODE,
        NULL                                          AS ZPID,
        'Valuation'                                   AS PROPERTY_EVENT_HISTORY,
        v.VALUATIONDT                                 AS EVENT_HISTORY_DTM,
        'INTERNAL'                                    AS PROPERTY_SOURCE,
        p.YARDI_URL                                   AS URL,
        p.PROPERTY_TYPE                               AS HOME_TYPE,
        NULL                                          AS HOME_STATUS,
        p.BEDROOMS,
        p.BATHROOMS,
        p.SQUARE_FEET,
        p.ADDRESS,
        p.CITY,
        p.COUNTY,
        p.STATE,
        p.ZIP_CODE,
        p.LATITUDE,
        p.LONGITUDE,
        NULL                                          AS ZESTIMATE,
        v.ASISVALUE                                   AS KL_VALUATION,
        NULL                                          AS RENT_ZESTIMATE,
        NULL                                          AS ZILLOW_MARKETED_RENT,
        NULL                                          AS KL_MARKETED_RENT,
        NULL                                          AS KL_BASE_RENT,
        NULL                                          AS KL_TOTAL_RENT,
    FROM RAW_YARDI.PROPBUT_VALUATIONS v
    INNER JOIN property p
        ON p.PROPERTY_ID = v.HCODE
        QUALIFY ROW_NUMBER() OVER (
        PARTITION BY p.PROPERTY_ID, v.VALUATIONDT, v.ASISVALUE
        ORDER BY v.VALUATIONDT
    ) = 1
),

-- 4. OCCUPANCY EVENTS
occupancy AS (
    SELECT
        o.PROPERTY_KEY,
        o.PROPERTY_ID,
        o.YARDI_PROPERTY_CODE,
        NULL                                          AS ZPID,
        o.EVENT                                       AS PROPERTY_EVENT_HISTORY,
        o.EVENT_START_DATE                            AS EVENT_HISTORY_DTM,
        'INTERNAL'                                    AS PROPERTY_SOURCE,
        p.YARDI_URL                                   AS URL,
        p.PROPERTY_TYPE                               AS HOME_TYPE,
        o.PROPERTY_STATUS                             AS HOME_STATUS,
        p.BEDROOMS,
        p.BATHROOMS,
        p.SQUARE_FEET,
        p.ADDRESS,
        p.CITY,
        p.COUNTY,
        p.STATE,
        p.ZIP_CODE,
        p.LATITUDE,
        p.LONGITUDE,
        NULL                                          AS ZESTIMATE,
        NULL                                          AS KL_VALUATION,
        NULL                                          AS RENT_ZESTIMATE,
        NULL                                          AS ZILLOW_MARKETED_RENT,
        NULL                                          AS KL_MARKETED_RENT,
        o.BASE_RENT                                   AS KL_BASE_RENT,
        o.TOTAL_RENT                                  AS KL_TOTAL_RENT,
    FROM DATAHUB_ETL.VW_PROPERTY_OCCUPANCY o
    LEFT JOIN property p
        ON p.PROPERTY_ID = o.PROPERTY_ID
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY o.PROPERTY_ID, o.EVENT, o.EVENT_START_DATE, o.BASE_RENT, o.TOTAL_RENT
        ORDER BY o.EVENT_START_DATE
    ) = 1
),

-- 5. UNION ALL SOURCES
unioned AS (
    SELECT * FROM zillow
    UNION ALL SELECT * FROM rent_change
    UNION ALL SELECT * FROM valuation
    UNION ALL SELECT * FROM occupancy
)

-- 6. FINAL: rank earliest -> latest events
SELECT
    HASH(YARDI_PROPERTY_CODE, ZPID, PROPERTY_EVENT_HISTORY, EVENT_HISTORY_DTM, KL_BASE_RENT, KL_TOTAL_RENT, KL_MARKETED_RENT, KL_VALUATION, ZESTIMATE, ZILLOW_MARKETED_RENT, RENT_ZESTIMATE) AS PROPERTY_COMPS_KEY,
    PROPERTY_KEY,
    PROPERTY_ID,
    YARDI_PROPERTY_CODE,
    ZPID,
    PROPERTY_EVENT_HISTORY,
    EVENT_HISTORY_DTM,
    RANK() OVER (
        PARTITION BY ADDRESS, CITY, ZIP_CODE, BEDROOMS, SQUARE_FEET
        ORDER BY EVENT_HISTORY_DTM, PROPERTY_EVENT_HISTORY, PROPERTY_COMPS_KEY
    )                                                 AS EVENT_HISTORY_RANK,
    PROPERTY_SOURCE,
    URL,
    HOME_TYPE,
    HOME_STATUS,
    BEDROOMS,
    BATHROOMS,
    SQUARE_FEET,
    ADDRESS,
    CITY,
    COUNTY,
    STATE,
    ZIP_CODE,
    LATITUDE,
    LONGITUDE,
    ZESTIMATE,
    KL_VALUATION,
    RENT_ZESTIMATE,
    ZILLOW_MARKETED_RENT,
    KL_MARKETED_RENT,
    KL_BASE_RENT,
    KL_TOTAL_RENT,
FROM unioned

--filter out properties with missing critical fields
WHERE 
    (
    BEDROOMS IS NOT NULL
    AND BATHROOMS IS NOT NULL
    AND SQUARE_FEET IS NOT NULL
    AND (EVENT_HISTORY_DTM <= CURRENT_TIMESTAMP() OR KL_BASE_RENT != 0)
    AND (
          Zestimate IS NOT NULL 
          OR KL_VALUATION IS NOT NULL 
          OR RENT_ZESTIMATE IS NOT NULL 
          OR ZILLOW_MARKETED_RENT IS NOT NULL 
          OR KL_MARKETED_RENT IS NOT NULL
          OR KL_BASE_RENT IS NOT NULL
          OR KL_TOTAL_RENT IS NOT NULL
          )
    )
ORDER BY ADDRESS, EVENT_HISTORY_RANK;

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_PROPERTY_COMPS;