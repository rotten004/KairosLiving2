/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_VALUE__INSERT 
AS 
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(a.$1['address_info']['address_full'], '')) AS address_full
        , NULLIF(a.$1['property/value']['result']['value']['fsd'], '') AS fsd
        , NULLIF(a.$1['property/value']['result']['value']['price_lwr'], '') AS price_lwr
        , NULLIF(a.$1['property/value']['result']['value']['price_mean'], '') AS price_mean
        , NULLIF(a.$1['property/value']['result']['value']['price_upr'], '') AS price_upr
        , current_timestamp::TIMESTAMP_NTZ(9) AS ETL_INSERTED_DATE
        , current_user() AS ETL_INSERTED_BY
        , TRUE AS IS_CURRENT 
FROM @STAGE.AZSTAGE/HOUSECANARY/VALUE (file_format => 'STAGE.JSON_FORMAT') a 
WHERE ADDRESS_FULL <> 'null'
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_HOUSECANARY_VALUE__INSERT
;