/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ZILLOW_OFFMARKET__INSERT AS 
WITH CTE AS (
    SELECT metadata$filename    AS FILEDATA 
            ,PARSE_JSON($1)     AS ROWDATA 
    FROM @STAGE.AZSTAGE/ZILLOW/OFFMARKET (FILE_FORMAT => 'STAGE.JSON_FORMAT') 
)
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(SPLIT_PART(SPLIT_PART(FILEDATA, '/', 3), '_', 1), ''))      AS ADDRESS_FULL_ID
        ,LEFT(NULLIF(TRIM(ROWDATA:noiseData:airport_text::STRING), ''),255)                             AS AIRPORT_NOISE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:AVMs:collateral::STRING), ''),38,0)                          AS COLLATERAL_ANALYTICS
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:AVMs:corelogic::STRING), ''),38,0)                                               AS CORE_LOGIC
        ,LEFT(REPLACE(REPLACE(REPLACE(NULLIF(TRIM(ROWDATA:floodFactorData:fema_zone::STRING), ''), '"'), '['), ']'),255)    AS FEMA_ZONE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:floodFactorData:flood_factor_score::STRING), ''),38,0)                           AS FLOOD_FACTOR_SCORE
        ,LEFT(NULLIF(TRIM(ROWDATA:homeStatus::STRING), ''),255)                                         AS HOME_STATUS
        ,LEFT(NULLIF(TRIM(ROWDATA:noiseData:local_text::STRING), ''),255)                               AS LOCAL_NOISE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:offMarketModel::STRING), ''),38,0)                           AS OFFMARKET_ZESTIMATE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:AVMs:quantarium::STRING), ''),38,0)                          AS QUANTARIUM
        ,LEFT(NULLIF(TRIM(ROWDATA:realtor_url::STRING), ''),500)                                        AS REALTOR_URL
        ,LEFT(NULLIF(TRIM(ROWDATA:noiseData:score_text::STRING), ''),255)                               AS SCORE_TEXT
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:noiseData:score::STRING), ''),38,0)                          AS TOTAL_SCORE
        ,LEFT(NULLIF(TRIM(ROWDATA:noiseData:traffic_text::STRING), ''),255)                             AS TRAFFIC_NOISE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:walkAndTransitScoreData:transit_score::STRING), ''),38,0)    AS TRANSIT_SCORE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:walkAndTransitScoreData:walkScore::STRING), ''),38,0)        AS WALK_SCORE  
        ,LEFT(NULLIF(TRIM(ROWDATA:error_message::STRING), ''),500)                                      AS ERROR_MESSAGE 
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                            AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                                 AS ETL_INSERTED_BY
        ,TRUE                                                                                           AS IS_CURRENT 
FROM CTE 
QUALIFY ROW_NUMBER() OVER (PARTITION BY ADDRESS_FULL_ID ORDER BY ETL_INSERTED_DATE DESC) = 1
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW STAGE.VW_ZILLOW_OFFMARKET__INSERT AS 
WITH CTE AS (
    SELECT metadata$filename    AS FILEDATA 
            ,PARSE_JSON($1)     AS ROWDATA 
    FROM @STAGE.AZSTAGE/ZILLOW/OFFMARKET (FILE_FORMAT => 'STAGE.JSON_FORMAT') 
)
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(SPLIT_PART(SPLIT_PART(FILEDATA, '/', 3), '_', 1), ''))                          AS ADDRESS_FULL_ID
        ,LEFT(NULLIF(TRIM(ROWDATA:noiseData:airport_text::STRING), ''),255)                                                 AS AIRPORT_NOISE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:AVMs:collateral::STRING), ''),38,0)                                              AS COLLATERAL_ANALYTICS
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:AVMs:corelogic::STRING), ''),38,0)                                               AS CORE_LOGIC
        ,LEFT(REPLACE(REPLACE(REPLACE(NULLIF(TRIM(ROWDATA:floodFactorData:fema_zone::STRING), ''), '"'), '['), ']'),255)    AS FEMA_ZONE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:floodFactorData:flood_factor_score::STRING), ''),38,0)                           AS FLOOD_FACTOR_SCORE
        ,LEFT(NULLIF(TRIM(ROWDATA:noiseData:local_text::STRING), ''),255)                                                   AS LOCAL_NOISE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:offMarketModel::STRING), ''),38,0)                                               AS OFFMARKET_ZESTIMATE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:AVMs:quantarium::STRING), ''),38,0)                                              AS QUANTARIUM
        ,LEFT(NULLIF(TRIM(ROWDATA:realtor_url::STRING), ''),500)                                                            AS REALTOR_URL
        ,LEFT(NULLIF(TRIM(ROWDATA:noiseData:score_text::STRING), ''),255)                                                   AS SCORE_TEXT
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:noiseData:score::STRING), ''),38,0)                                              AS TOTAL_SCORE
        ,LEFT(NULLIF(TRIM(ROWDATA:noiseData:traffic_text::STRING), ''),255)                                                 AS TRAFFIC_NOISE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:walkAndTransitScoreData:transit_score::STRING), ''),38,0)                        AS TRANSIT_SCORE
        ,TRY_TO_NUMBER(NULLIF(TRIM(ROWDATA:walkAndTransitScoreData:walkScore::STRING), ''),38,0)                            AS WALK_SCORE  
        ,LEFT(NULLIF(TRIM(ROWDATA:error_message::STRING), ''),500)                                                          AS ERROR_MESSAGE 
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                                                AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                                                     AS ETL_INSERTED_BY
        ,TRUE                                                                                                               AS IS_CURRENT 
FROM CTE 
QUALIFY ROW_NUMBER() OVER (PARTITION BY ADDRESS_FULL_ID ORDER BY ETL_INSERTED_DATE DESC) = 1
;
