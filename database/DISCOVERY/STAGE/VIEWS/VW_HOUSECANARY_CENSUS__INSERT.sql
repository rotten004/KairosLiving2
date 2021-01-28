/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_CENSUS__INSERT 
AS 
SELECT NULLIF(a.$1['address_info']['address_full'], '')                                 AS address_full
        ,IFNULL(NULLIF(a.$1['property/census']['result']['block_group'], ''), -1)       AS block_group
        ,IFNULL(NULLIF(a.$1['property/census']['result']['block'], ''), -1)             AS block
        ,IFNULL(NULLIF(a.$1['property/census']['result']['county_name'], ''),'UNKNOWN') AS county_name
        ,IFNULL(NULLIF(a.$1['property/census']['result']['fips'], ''),-1)               AS fips
        ,IFNULL(NULLIF(a.$1['property/census']['result']['msa_name'], ''),'UNKNOWN')    AS msa_name
        ,IFNULL(NULLIF(a.$1['property/census']['result']['msa'], ''), -1)               AS msa
        ,IFNULL(NULLIF(a.$1['property/census']['result']['tract'], ''), -1)             AS tract
        ,IFNULL(NULLIF(a.$1['property/census']['result']['tribal_land'], ''),'UNKNOWN') AS tribal_land
        ,-1                                                                             AS ETL_TASK_KEY
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                            AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                 AS ETL_INSERTED_BY
        ,TRUE                                                                           AS IS_CURRENT 
FROM @STAGE.AZSTAGE/HOUSECANARY/CENSUS (file_format => 'STAGE.JSON_FORMAT') AS a 
WHERE ADDRESS_FULL <> 'null'
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_HOUSECANARY_CENSUS__INSERT
;