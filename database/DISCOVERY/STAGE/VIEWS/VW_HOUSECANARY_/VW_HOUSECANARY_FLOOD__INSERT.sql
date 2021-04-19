/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_FLOOD__INSERT 
AS 
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(SPLIT_PART(SPLIT_PART(metadata$filename, '/', 3), '_', 1), '')) AS address_full
        ,NULLIF($1['property/flood']['result']['effective_date'], '')                                       AS effective_date
        ,NULLIF($1['property/flood']['result']['flood_risk'], '')                                           AS flood_risk
        ,NULLIF($1['property/flood']['result']['zone'], '')                                                 AS zone
        ,NULLIF($1['property/flood']['result']['panel_number'], '')                                         AS panel_number
        ,CURRENT_TIMESTAMP                                                                                  AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                                     AS ETL_INSERTED_BY
        ,TRUE                                                                                               AS IS_CURRENT 
FROM @STAGE.AZSTAGE/HOUSECANARY/FLOOD (file_format => 'STAGE.JSON_FORMAT')
WHERE address_full IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY address_full ORDER BY ETL_INSERTED_DATE) = 1
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_FLOOD__INSERT 
AS 
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF($1['address_info']['address_full'], ''))  AS address_full
        ,NULLIF($1['property/flood']['result']['effective_date'], '')                 AS effective_date
        ,NULLIF($1['property/flood']['result']['flood_risk'], '')                     AS flood_risk
        ,NULLIF($1['property/flood']['result']['zone'], '')                           AS zone
        ,NULLIF($1['property/flood']['result']['panel_number'], '')                   AS panel_number
        ,CURRENT_TIMESTAMP                                                            AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                               AS ETL_INSERTED_BY
        ,TRUE                                                                         AS IS_CURRENT 
FROM @STAGE.AZSTAGE/HOUSECANARY/FLOOD (file_format => 'STAGE.JSON_FORMAT')
WHERE ADDRESS_FULL <> 'null'
;