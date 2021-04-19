/*CHANGE*/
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

/*ROLLBACK*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_RENTAL_VALUE__INSERT 
AS 
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(a.$1['address_info']['address_full'], ''))  AS address_full
        , NULLIF(a.$1['property/rental_value']['result']['price_upr'], '')              AS price_upr
        , NULLIF(a.$1['property/rental_value']['result']['price_lwr'], '')              AS price_lwr
        , NULLIF(a.$1['property/rental_value']['result']['price_mean'], '')             AS price_mean
        , NULLIF(a.$1['property/rental_value']['result']['fsd'], '')                    AS fsd
        , CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                           AS ETL_INSERTED_DATE
        , CURRENT_USER()                                                                AS ETL_INSERTED_BY
        ,TRUE                                                                           AS IS_CURRENT 
FROM @STAGE.AZSTAGE/HOUSECANARY/RENTAL_VALUE(file_format => 'STAGE.JSON_FORMAT') a 
WHERE ADDRESS_FULL <> 'null'
;