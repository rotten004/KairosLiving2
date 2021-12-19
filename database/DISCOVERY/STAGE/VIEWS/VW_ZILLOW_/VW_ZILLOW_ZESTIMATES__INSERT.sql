/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ZILLOW_ZESTIMATES__INSERT AS 
WITH cte AS (
    SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(SPLIT_PART(SPLIT_PART(metadata$filename, '/', 3), '_', 1), ''))     AS ADDRESS_FULL
            ,TO_NUMBER(NULLIF(TRIM(t.value:zpid::STRING),''),38,0)                                                  AS ZPID
            ,PARSE_JSON(NULLIF(t.value:Coordinates::STRING,''))                                                     AS COORDINATES 
            ,NULLIF(TO_NUMBER(NULLIF(TRIM(t.value:zestimate::STRING),''),38,0),0)                                   AS ZESTIMATE
            ,1 - (IFNULL(UTILITY.FN_CLEAN_UP_NUMBER(t.value:lowPercent::STRING),0) / 100)                           AS LOW_PCT
            ,1 + (IFNULL(UTILITY.FN_CLEAN_UP_NUMBER(t.value:highPercent::STRING),0) / 100)                          AS HIGH_PCT 
            ,TO_DATE(NULLIF(TRIM(t.value:timestamp::STRING),''))                                                    AS ZEST_DATE 
            ,NULLIF(TO_NUMBER(NULLIF(TRIM(t.value:rentalZestimate::STRING),''),38,0),0)                             AS RENTAL_ZESTIMATE
            ,1 - (IFNULL(UTILITY.FN_CLEAN_UP_NUMBER(t.value:lowPercent::STRING),0) / 100)                           AS RENTAL_LOW_PCT
            ,1 + (IFNULL(UTILITY.FN_CLEAN_UP_NUMBER(t.value:highPercent::STRING),0) / 100)                          AS RENTAL_HIGH_PCT 
            ,TO_DATE(NULLIF(TRIM(t.value:rentalTimestamp::STRING),''))                                              AS RENTAL_DATE
            ,NULLIF(TRIM(t.value:foreclosureZestimate::STRING),'')                                                  AS FORCLOSURE_ZESTIMATE
            ,NULLIF(TRIM(t.value:zillowUrl::STRING),'')                                                             AS ZILLOW_URL 
            ,NULLIF(TRY_TO_NUMBER(UTILITY.FN_CLEAN_UP_NUMBER(t.value:forecastStandardDeviation::STRING),18,4),0)    AS FORECAST_STD_DEVIATION 
            ,NULLIF(UTILITY.FN_CLEAN_UP_NUMBER(t.value:minus30::STRING),0)                                          AS MINUS_30 
    FROM @STAGE.AZSTAGE/ZILLOW/ZESTIMATES (file_format => 'STAGE.JSON_FORMAT') AS a
        ,lateral flatten(input=> parse_json(a.$1:bundle)) AS t 
    WHERE ZPID IS NOT NULL AND ADDRESS_FULL IS NOT NULL 
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ADDRESS_FULL ORDER BY ZPID DESC) = 1
)
SELECT ADDRESS_FULL 
        ,ZPID 
        ,COORDINATES 
        ,ZESTIMATE 
        ,ZESTIMATE * LOW_PCT                                        AS ZEST_LOWER 
        ,ZESTIMATE * HIGH_PCT                                       AS ZEST_UPPER 
        ,ZEST_DATE 
        ,RENTAL_ZESTIMATE 
        ,RENTAL_ZESTIMATE * RENTAL_LOW_PCT                          AS RENTAL_LOWER 
        ,RENTAL_ZESTIMATE * RENTAL_HIGH_PCT                         AS RENTAL_UPPER 
        ,RENTAL_DATE 
        ,FORCLOSURE_ZESTIMATE
        ,ZILLOW_URL 
        ,FORECAST_STD_DEVIATION 
        ,MINUS_30
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                        AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                             AS ETL_INSERTED_BY
        ,TRUE                                                       AS IS_CURRENT 
FROM cte 
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW STAGE.VW_ZILLOW_ZESTIMATES__INSERT AS 
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(SPLIT_PART(SPLIT_PART(metadata$filename, '/', 3), '_', 1), ''))     AS ADDRESS_FULL
        ,TO_NUMBER(NULLIF(TRIM(t.value:zpid::STRING),''),38,0)                                                  AS ZPID
        ,PARSE_JSON(NULLIF(t.value:coordinates::STRING,''))                                                     AS COORDINATES 
        ,NULLIF(TO_NUMBER(NULLIF(TRIM(t.value:zestimate::STRING),''),38,0),0)                                   AS ZESTIMATE
        ,NULLIF(TO_NUMBER(NULLIF(TRIM(t.value:lower::STRING),''),38,0),0)                                       AS ZEST_LOWER
        ,NULLIF(TO_NUMBER(NULLIF(TRIM(t.value:upper::STRING),''),38,0),0)                                       AS ZEST_UPPER
        ,TO_DATE(NULLIF(TRIM(t.value:date::STRING),''))                                                         AS ZEST_DATE 
        ,NULLIF(TO_NUMBER(NULLIF(TRIM(t.value:rental.zestimate::STRING),''),38,0),0)                            AS RENTAL_ZESTIMATE
        ,NULLIF(TO_NUMBER(NULLIF(TRIM(t.value:rental.lower::STRING),''),38,0),0)                                AS RENTAL_LOWER
        ,NULLIF(TO_NUMBER(NULLIF(TRIM(t.value:rental.upper::STRING),''),38,0),0)                                AS RENTAL_UPPER
        ,TO_DATE(NULLIF(TRIM(t.value:rental.date::STRING),''))                                                  AS RENTAL_DATE
        ,NULLIF(TRIM(t.value:foreclosureZestimate::STRING),'')                                                  AS FORCLOSURE_ZESTIMATE
        ,NULLIF(TRIM(t.value:zillowUrl::STRING),'')                                                             AS ZILLOW_URL 
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                                    AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                                         AS ETL_INSERTED_BY
        ,TRUE                                                                                                   AS IS_CURRENT 
FROM @STAGE.AZSTAGE/ZILLOW/ZESTIMATES (file_format => 'STAGE.JSON_FORMAT') AS a
    ,lateral flatten(input=> parse_json(a.$1:bundle)) AS t 
WHERE ZPID IS NOT NULL AND ADDRESS_FULL IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY ADDRESS_FULL ORDER BY ETL_INSERTED_DATE DESC, ZPID DESC) = 1
;