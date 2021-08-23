/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ZILLOW_PUBLIC_PARCEL__INSERT AS 
WITH CTE AS (
    SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(SPLIT_PART(SPLIT_PART(metadata$filename, '/', 3), '_', 1), '')) AS ADDRESS_FULL_ID
            ,PARSE_JSON(t.value)                                                                                AS ROWDATA 
            ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                                AS ETL_INSERTED_DATE
    FROM @STAGE.AZSTAGE/ZILLOW/PUBLIC_PARCEL (FILE_FORMAT => 'STAGE.JSON_FORMAT') AS a 
        ,lateral flatten(input=> parse_json(a.$1:bundle)) AS t 
    WHERE ADDRESS_FULL_ID IS NOT NULL 
)
, BUILDING AS (
    SELECT CTE.ADDRESS_FULL_ID 
            ,TRY_TO_NUMBER(NULLIF(TRIM(b.value:bedrooms::STRING),''),4,0)                       AS BEDROOM_COUNT
            ,TRY_TO_NUMBER(NULLIF(TRIM(b.value:fullBaths::STRING),''),4,0)                      AS BATH_FULL_COUNT
            ,TRY_TO_NUMBER(NULLIF(TRIM(b.value:quarterBaths::STRING),''),4,0)                   AS BATH_1Q_COUNT
            ,TRY_TO_NUMBER(NULLIF(TRIM(b.value:halfBaths::STRING),''),4,0)                      AS BATH_HALF_COUNT
            ,TRY_TO_NUMBER(NULLIF(TRIM(b.value:threeQuarterBaths::STRING),''),4,0)              AS BATH_3Q_COUNT
            ,TRY_TO_NUMBER(NULLIF(TRIM(b.value:baths::STRING),''),4,1)                          AS BATH_TOTAL_COUNT
            ,LEFT(NULLIF(TRIM(b.value:occupancyStatus::STRING),''),255)                         AS OCCUPANCY_STATUS
            ,LEFT(NULLIF(TRIM(b.value:condition::STRING),''),255)                               AS PROPERTY_CONDITION 
            ,LEFT(NULLIF(TRIM(b.value:quality::STRING),''),255)                                 AS PROPERTY_QUALITY
            ,LEFT(NULLIF(TRIM(b.value:sewer::STRING),''),255)                                   AS SEWER_TYPE 
            ,LEFT(NULLIF(TRIM(b.value:water::STRING),''),255)                                   AS WATER_TYPE
            ,TRY_TO_NUMBER(NULLIF(TRIM(b.value:yearBuilt::STRING),''),4,0)                      AS YEAR_BUILT
    FROM CTE 
        ,lateral flatten(input=> parse_json(CTE.ROWDATA:building)) AS b 
    QUALIFY ROW_NUMBER() OVER (PARTITION BY CTE.ADDRESS_FULL_ID ORDER BY YEAR_BUILT DESC) = 1
)
, AREA_INFO AS (
    SELECT CTE.ADDRESS_FULL_ID 
            ,UPPER(LEFT(NULLIF(TRIM(a.value:type::STRING),''),255))                             AS AREA_TYPE
            ,NVL(TRY_TO_NUMBER(NULLIF(TRIM(a.value:areaSquareFeet::STRING),''),38,4),0.0000)    AS AREA_AMT 
    FROM CTE 
        ,lateral flatten(input=> parse_json(CTE.ROWDATA:areas)) AS a 
)
, AREAS AS (
    SELECT ADDRESS_FULL_ID 
            ,SUM(IFF(AREA_TYPE = 'TOTAL BUILDING AREA',AREA_AMT,0))                             AS BUILDING_SQUARE_FEET
            ,SUM(IFF(AREA_TYPE = 'ZILLOW CALCULATED FINISHED AREA',AREA_AMT,0))                 AS CALCULATED_SQUARE_FEET
    FROM AREA_INFO
    GROUP BY ADDRESS_FULL_ID 
)
, GARAGES AS (
    SELECT CTE.ADDRESS_FULL_ID 
            ,NVL(TRY_TO_NUMBER(NULLIF(TRIM(g.value:carCount::STRING),''),2,1),0.0)              AS GARAGE_CAR_COUNT
            ,TRIM(g.value:type::STRING)                                                         AS GARAGE_TYPE 
    FROM CTE 
        ,lateral flatten(input=> parse_json(CTE.ROWDATA:garages)) AS g 
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ADDRESS_FULL_ID ORDER BY GARAGE_TYPE) = 1
) 
SELECT CTE.ADDRESS_FULL_ID
        ,LEFT(NULLIF(TRIM(ROWDATA:apn::STRING),''),255)                                         AS ASSESSMENT_APN
        ,BEDROOM_COUNT
        ,BATH_FULL_COUNT
        ,BATH_1Q_COUNT
        ,BATH_HALF_COUNT
        ,BATH_3Q_COUNT
        ,BATH_TOTAL_COUNT
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:numberOfBuildings::STRING),''),4,0)                  AS BUILDING_COUNT
        ,AREAS.BUILDING_SQUARE_FEET
        ,AREAS.CALCULATED_SQUARE_FEET
        ,LEFT(NULLIF(TRIM(REPLACE(ROWDATA:county::STRING,'County')),''),255)                    AS COUNTY_NAME
        ,GARAGES.GARAGE_CAR_COUNT
        ,GARAGES.GARAGE_TYPE
        ,LEFT(NULLIF(TRIM(ROWDATA:landUseDescription::STRING),''),255)                          AS LAND_USE_DESC
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:lotSizeAces::STRING),''),38,4)                       AS LOT_SIZE_ACRES
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:lotSizeSquareFeet::STRING),''),38,4)                 AS LOT_SIZE_SQUARE_FEET
        ,OCCUPANCY_STATUS
        ,LEFT(NULLIF(TRIM(ROWDATA:ownerName::STRING),''),255) AS OWNER_NAMES
        ,IFF(NVL(NULLIF(TRIM(ROWDATA:pools::STRING,' []'),''),'xxx') = 'xxx',FALSE,TRUE)        AS POOL_IND 
        ,PROPERTY_CONDITION 
        ,PROPERTY_QUALITY
        ,SEWER_TYPE 
        ,WATER_TYPE
        ,YEAR_BUILT
        ,ETL_INSERTED_DATE 
        ,CURRENT_USER()                                                                         AS ETL_INSERTED_BY
        ,TRUE                                                                                   AS IS_CURRENT 
FROM CTE 
LEFT JOIN BUILDING ON BUILDING.ADDRESS_FULL_ID = CTE.ADDRESS_FULL_ID 
LEFT JOIN AREAS ON AREAS.ADDRESS_FULL_ID = CTE.ADDRESS_FULL_ID 
LEFT JOIN GARAGES ON GARAGES.ADDRESS_FULL_ID = CTE.ADDRESS_FULL_ID 
QUALIFY ROW_NUMBER() OVER (PARTITION BY CTE.ADDRESS_FULL_ID ORDER BY ETL_INSERTED_DATE DESC) = 1
;

/*ROLLBACK*/
SELECT 1;