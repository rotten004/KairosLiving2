/*CHANGE*/
CREATE OR REPLACE VIEW stage.vw_offmarket_zestimate_offmarket_zestimate__insert AS
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(SPLIT_PART(SPLIT_PART(metadata$filename, '/', 3), '_', 1), '')) AS ADDRESS_FULL_ID
        ,NULLIF(TRIM(t.value:airportNoise), '')                                                             AS AIRPORT_NOISE
        ,TRY_TO_NUMBER(NULLIF(TRIM(t.value:collateralAnalytics::string), ''),38,0)                          AS COLLATERAL_ANALYTICS
        ,TRY_TO_NUMBER(NULLIF(TRIM(t.value:coreLogic::string), ''),38,0)                                    AS CORE_LOGIC
        ,NULLIF(TRIM(t.value:femaZone), '')                                                                 AS FEMA_ZONE
        ,TRY_TO_NUMBER(NULLIF(TRIM(t.value:floodFactorScore), ''),38,0)                                     AS FLOOD_FACTOR_SCORE
        ,NULLIF(TRIM(t.value:localNoise), '')                                                               AS LOCAL_NOISE
        ,TRY_TO_NUMBER(NULLIF(TRIM(t.value:offMarketModel::string), ''),38,0)                               AS OFFMARKET_ZESTIMATE
        ,TRY_TO_NUMBER(NULLIF(TRIM(t.value:quantarium::string), ''),38,0)                                   AS QUANTARIUM
        ,NULLIF(TRIM(t.value:realtorURL::string), '')                                                       AS REALTOR_URL
        ,NULLIF(TRIM(t.value:scoreText), '')                                                                AS SCORE_TEXT
        ,TRY_TO_NUMBER(NULLIF(TRIM(t.value:totalScore), ''),38,0)                                           AS TOTAL_SCORE
        ,NULLIF(TRIM(t.value:trafficNoise), '')                                                             AS TRAFFIC_NOISE
        ,TRY_TO_NUMBER(NULLIF(TRIM(t.value:transitScore), ''),38,0)                                         AS TRANSIT_SCORE
        ,TRY_TO_NUMBER(NULLIF(TRIM(t.value:walkScore), ''),38,0)                                            AS WALK_SCORE  
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                                AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                                     AS ETL_INSERTED_BY
        ,TRUE                                                                                               AS IS_CURRENT
  FROM @STAGE.AZSTAGE/OFFMARKET_ZESTIMATE/OFFMARKET_ZESTIMATE (FILE_FORMAT => 'STAGE.JSON_FORMAT') AS a 
       ,LATERAL FLATTEN(INPUT => parse_json(a.$1:data)) AS t
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW stage.vw_offmarket_zestimate_offmarket_zestimate__insert AS
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(SPLIT_PART(SPLIT_PART(metadata$filename, '/', 3), '_', 1), '')) AS address_full, 
       NULLIF(t.value:offMarketModel, '')                                    AS offmarket_zestimate, 
       CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                   AS etl_inserted_date, 
       CURRENT_USER()                                                        AS etl_inserted_by, 
       true                                                                  AS is_current 
  FROM @STAGE.AZSTAGE/OFFMARKET_ZESTIMATE/OFFMARKET_ZESTIMATE (FILE_FORMAT => 'STAGE.JSON_FORMAT') a, 
       LATERAL FLATTEN(INPUT => parse_json(a.$1:data)) t
;

/*ROLLBACK*/
SELECT 1;
