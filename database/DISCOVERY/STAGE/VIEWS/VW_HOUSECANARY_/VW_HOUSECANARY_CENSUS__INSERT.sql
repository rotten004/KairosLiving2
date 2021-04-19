/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_CENSUS__INSERT 
AS 
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(SPLIT_PART(SPLIT_PART(metadata$filename, '/', 3), '_', 1), '')) AS address_full
        ,IFNULL(NULLIF(a.$1['property/census']['result']['block_group'], ''), -1)                           AS block_group
        ,IFNULL(NULLIF(a.$1['property/census']['result']['block'], ''), -1)                                 AS block
        ,IFNULL(NULLIF(a.$1['property/census']['result']['county_name'], ''),'UNKNOWN')                     AS county_name
        ,IFNULL(NULLIF(a.$1['property/census']['result']['fips'], ''),-1)                                   AS fips
        ,IFNULL(NULLIF(a.$1['property/census']['result']['msa_name'], ''),'UNKNOWN')                        AS msa_name
        ,IFNULL(NULLIF(a.$1['property/census']['result']['msa'], ''),-1)                                    AS msa
        ,IFNULL(NULLIF(a.$1['property/census']['result']['tract'], ''), -1)                                 AS tract
        ,IFNULL(NULLIF(a.$1['property/census']['result']['tribal_land'], ''), 'UNKNOWN')                    AS tribal_land
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                                AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                                     AS ETL_INSERTED_BY
        ,TRUE                                                                                               AS IS_CURRENT 
FROM @STAGE.AZSTAGE/HOUSECANARY/CENSUS (file_format => 'STAGE.JSON_FORMAT') a 
WHERE address_full IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY address_full ORDER BY ETL_INSERTED_DATE) = 1
;
                                     
/*ROLLBACK*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_CENSUS__INSERT 
AS 
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(a.$1['address_info']['address_full'], ''))  AS address_full
        ,IFNULL(NULLIF(a.$1['property/census']['result']['block_group'], ''), -1)       AS block_group
        ,IFNULL(NULLIF(a.$1['property/census']['result']['block'], ''), -1)             AS block
        ,IFNULL(NULLIF(a.$1['property/census']['result']['county_name'], ''),'UNKNOWN') AS county_name
        ,IFNULL(NULLIF(a.$1['property/census']['result']['fips'], ''),-1)               AS fips
        ,IFNULL(NULLIF(a.$1['property/census']['result']['msa_name'], ''),'UNKNOWN')    AS msa_name
        ,IFNULL(NULLIF(a.$1['property/census']['result']['msa'], ''),-1)                AS msa
        ,IFNULL(NULLIF(a.$1['property/census']['result']['tract'], ''), -1)             AS tract
        ,IFNULL(NULLIF(a.$1['property/census']['result']['tribal_land'], ''), 'UNKNOWN') AS tribal_land
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                            AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                 AS ETL_INSERTED_BY
        ,TRUE                                                                           AS IS_CURRENT 
FROM @STAGE.AZSTAGE/HOUSECANARY/CENSUS (file_format => 'STAGE.JSON_FORMAT') a 
WHERE ADDRESS_FULL IS NOT NULL 
;