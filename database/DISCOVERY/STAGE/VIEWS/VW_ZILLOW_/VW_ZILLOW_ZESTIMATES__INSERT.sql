/*CHANGE*/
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

/*ROLLBACK*/
CREATE OR REPLACE VIEW STAGE.VW_ZILLOW_ZESTIMATES__INSERT 
AS 
SELECT TO_NUMBER(NULLIF(TRIM(t.value:zpid::STRING),''),38,0)                            AS ZPID
        ,UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(TRIM(t.value:address::STRING),''))        AS ADDRESS_FULL
        ,PARSE_JSON(NULLIF(t.value:coordinates::STRING,''))                             AS COORDINATES 
        ,NULLIF(TO_NUMBER(NULLIF(TRIM(t.value:zestimate::STRING),''),38,0),0)           AS ZESTIMATE
        ,NULLIF(TO_NUMBER(NULLIF(TRIM(t.value:lower::STRING),''),38,0),0)               AS ZEST_LOWER
        ,NULLIF(TO_NUMBER(NULLIF(TRIM(t.value:upper::STRING),''),38,0),0)               AS ZEST_UPPER
        ,TO_DATE(NULLIF(TRIM(t.value:date::STRING),''))                                 AS ZEST_DATE 
        ,NULLIF(TO_NUMBER(NULLIF(TRIM(t.value:rental.zestimate::STRING),''),38,0),0)    AS RENTAL_ZESTIMATE
        ,NULLIF(TO_NUMBER(NULLIF(TRIM(t.value:rental.lower::STRING),''),38,0),0)        AS RENTAL_LOWER
        ,NULLIF(TO_NUMBER(NULLIF(TRIM(t.value:rental.upper::STRING),''),38,0),0)        AS RENTAL_UPPER
        ,TO_DATE(NULLIF(TRIM(t.value:rental.date::STRING),''))                          AS RENTAL_DATE
        ,NULLIF(TRIM(t.value:foreclosureZestimate::STRING),'')                          AS FORCLOSURE_ZESTIMATE
        ,NULLIF(TRIM(t.value:zillowUrl::STRING),'')                                     AS ZILLOW_URL 
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                            AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                 AS ETL_INSERTED_BY
        ,TRUE                                                                           AS IS_CURRENT 
FROM @STAGE.AZSTAGE/ZILLOW/ZESTIMATES (file_format => 'STAGE.JSON_FORMAT') AS a
    ,lateral flatten(input=> parse_json(a.$1:bundle)) AS t 
WHERE ZPID IS NOT NULL AND ADDRESS_FULL IS NOT NULL 
;
