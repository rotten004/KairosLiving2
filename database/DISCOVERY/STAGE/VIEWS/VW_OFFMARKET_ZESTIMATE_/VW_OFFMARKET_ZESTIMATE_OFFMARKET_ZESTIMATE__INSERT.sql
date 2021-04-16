/*CHANGE*/
CREATE OR REPLACE VIEW stage.vw_offmarket_zestimate_offmarket_zestimate__insert AS 
WITH CTE AS (
    SELECT metadata$filename    AS FILEDATA 
            ,PARSE_JSON($1)     AS ROWDATA 
    FROM @STAGE.AZSTAGE/OFFMARKET_ZESTIMATE/OFFMARKET_ZESTIMATE (FILE_FORMAT => 'STAGE.JSON_FORMAT') 
)
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(SPLIT_PART(SPLIT_PART(FILEDATA, '/', 3), '_', 1), ''))                          AS ADDRESS_FULL_ID
        ,NULLIF(TRIM(ROWDATA:noiseData:airport_text::STRING), '')                                                           AS AIRPORT_NOISE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:AVMs:collateral::STRING), ''),38,0)                                              AS COLLATERAL_ANALYTICS
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:AVMs:corelogic::STRING), ''),38,0)                                               AS CORE_LOGIC
        ,REPLACE(REPLACE(REPLACE(NULLIF(TRIM(ROWDATA:floodFactorData:fema_zone::STRING), ''), '"', ''), '[', ''), ']', '')  AS FEMA_ZONE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:floodFactorData:flood_factor_score::STRING), ''),38,0)                           AS FLOOD_FACTOR_SCORE
        ,NULLIF(TRIM(ROWDATA:noiseData:local_text::STRING), '')                                                             AS LOCAL_NOISE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:offMarketModel::STRING), ''),38,0)                                               AS OFFMARKET_ZESTIMATE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:AVMs:quantarium::STRING), ''),38,0)                                              AS QUANTARIUM
        ,NULLIF(TRIM(ROWDATA:realtor_url::STRING), '')                                                                      AS REALTOR_URL
        ,NULLIF(TRIM(ROWDATA:noiseData:score_text::STRING), '')                                                             AS SCORE_TEXT
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:noiseData:score::STRING), ''),38,0)                                              AS TOTAL_SCORE
        ,NULLIF(TRIM(ROWDATA:noiseData:traffic_text::STRING), '')                                                           AS TRAFFIC_NOISE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:walkAndTransitScoreData:transit_score::STRING), ''),38,0)                        AS TRANSIT_SCORE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:walkAndTransitScoreData:walkScore::STRING), ''),38,0)                            AS WALK_SCORE  
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                                                AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                                                     AS ETL_INSERTED_BY
        ,TRUE                                                                                                               AS IS_CURRENT 
FROM CTE 
QUALIFY ROW_NUMBER() OVER (PARTITION BY ADDRESS_FULL_ID ORDER BY ETL_INSERTED_DATE DESC) = 1
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW stage.vw_offmarket_zestimate_offmarket_zestimate__insert AS 
WITH CTE AS (
    SELECT metadata$filename    AS FILEDATA 
            ,PARSE_JSON($1)     AS ROWDATA 
    FROM @STAGE.AZSTAGE/OFFMARKET_ZESTIMATE/OFFMARKET_ZESTIMATE (FILE_FORMAT => 'STAGE.JSON_FORMAT') 
)
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(SPLIT_PART(SPLIT_PART(FILEDATA, '/', 3), '_', 1), ''))                          AS ADDRESS_FULL_ID
        ,NULLIF(TRIM(ROWDATA:noiseData:airport_text::STRING), '')                                                           AS AIRPORT_NOISE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:AVMs:collateral::STRING), ''),38,0)                                              AS COLLATERAL_ANALYTICS
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:AVMs:corelogic::STRING), ''),38,0)                                               AS CORE_LOGIC
        ,REPLACE(REPLACE(REPLACE(NULLIF(TRIM(ROWDATA:floodFactorData:fema_zone::STRING), ''), '"', ''), '[', ''), ']', '')  AS FEMA_ZONE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:floodFactorData:flood_factor_score::STRING), ''),38,0)                           AS FLOOD_FACTOR_SCORE
        ,NULLIF(TRIM(ROWDATA:noiseData:local_text::STRING), '')                                                             AS LOCAL_NOISE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:offMarketModel::STRING), ''),38,0)                                               AS OFFMARKET_ZESTIMATE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:AVMs:quantarium::STRING), ''),38,0)                                              AS QUANTARIUM
        ,NULL                                                                                                               AS REALTOR_URL
        ,NULLIF(TRIM(ROWDATA:noiseData:score_text::STRING), '')                                                             AS SCORE_TEXT
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:noiseData:score::STRING), ''),38,0)                                              AS TOTAL_SCORE
        ,NULLIF(TRIM(ROWDATA:noiseData:traffic_text::STRING), '')                                                           AS TRAFFIC_NOISE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:walkAndTransitScoreData:transit_score::STRING), ''),38,0)                        AS TRANSIT_SCORE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:walkAndTransitScoreData:walkScore::STRING), ''),38,0)                            AS WALK_SCORE  
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                                                AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                                                     AS ETL_INSERTED_BY
        ,TRUE                                                                                                               AS IS_CURRENT 
FROM CTE
;