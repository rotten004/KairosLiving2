/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_FLOOD__INSERT AS 
WITH CTE AS (
    SELECT PARSE_JSON(a.$1['property/flood']['result']) AS RESULT_DATA  
            ,PARSE_JSON(a.$1['address_info'])           AS ADDRESS_INFO 
    FROM @STAGE.AZSTAGE/HOUSECANARY/FLOOD (file_format => 'STAGE.JSON_FORMAT') AS a 
)
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(ADDRESS_INFO:address_full)                 AS address_full
        ,TRY_TO_DATE(UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:effective_date))  AS effective_date
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:flood_risk)                   AS flood_risk
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:zone)                         AS zone
        ,UTILITY.FN_PROCESS_API_FIELD(RESULT_DATA:panel_number)                 AS panel_number
        ,CURRENT_TIMESTAMP                                                      AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                         AS ETL_INSERTED_BY
        ,TRUE                                                                   AS IS_CURRENT 
FROM CTE 
WHERE address_full IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY address_full ORDER BY ETL_INSERTED_DATE) = 1
;

/*ROLLBACK*/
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