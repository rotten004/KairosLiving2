/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_FLOOD__INSERT 
AS 
SELECT NULLIF(a.$1['address_info']['address_full'], '')                     AS address_full
        ,NULLIF(a.$1['property/flood']['result']['effective_date'], '')     AS effective_date
        ,NULLIF(a.$1['property/flood']['result']['flood_risk'], '')         AS flood_risk
        ,NULLIF(a.$1['property/flood']['result']['zone'], '')               AS zone
        ,NULLIF(a.$1['property/flood']['result']['panel_number'], '')       AS panel_number
        ,-1                                                                 AS ETL_TASK_KEY
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                     AS ETL_INSERTED_BY
        ,TRUE                                                               AS IS_CURRENT 
FROM @STAGE.AZSTAGE/HOUSECANARY/FLOOD (file_format => 'STAGE.JSON_FORMAT') AS a 
WHERE ADDRESS_FULL <> 'null'
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_HOUSECANARY_FLOOD__INSERT
;