/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_RENTAL_VALUE__INSERT AS 
WITH CTE AS (
    SELECT PARSE_JSON(a.$1['property/rental_value']['result'])  AS RESULT_DATA  
            ,PARSE_JSON(a.$1['address_info'])                   AS ADDRESS_INFO 
    FROM @STAGE.AZSTAGE/HOUSECANARY/RENTAL_VALUE(file_format => 'STAGE.JSON_FORMAT') AS a 
)
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(ADDRESS_INFO:address_full)                     AS address_full
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:price_upr),38,0)    AS price_upr
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:price_lwr),38,0)    AS price_lwr
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:price_mean),38,0)   AS price_mean
        ,TRY_TO_NUMBER(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:fsd),18,4)          AS fsd
        , CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                       AS ETL_INSERTED_DATE
        , CURRENT_USER()                                                            AS ETL_INSERTED_BY
        ,TRUE                                                                       AS IS_CURRENT 
FROM CTE 
WHERE address_full IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY address_full ORDER BY ETL_INSERTED_DATE) = 1
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_RENTAL_VALUE__INSERT AS 
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(SPLIT_PART(SPLIT_PART(metadata$filename, '/', 3), '_', 1), '')) AS address_full
        , NULLIF(a.$1['property/rental_value']['result']['price_upr'], '')                                  AS price_upr
        , NULLIF(a.$1['property/rental_value']['result']['price_lwr'], '')                                  AS price_lwr
        , NULLIF(a.$1['property/rental_value']['result']['price_mean'], '')                                 AS price_mean
        , NULLIF(a.$1['property/rental_value']['result']['fsd'], '')                                        AS fsd
        , CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                               AS ETL_INSERTED_DATE
        , CURRENT_USER()                                                                                    AS ETL_INSERTED_BY
        ,TRUE                                                                                               AS IS_CURRENT 
FROM @STAGE.AZSTAGE/HOUSECANARY/RENTAL_VALUE(file_format => 'STAGE.JSON_FORMAT') a 
WHERE address_full IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY address_full ORDER BY ETL_INSERTED_DATE) = 1
;