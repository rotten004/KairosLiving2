/*CHANGE*/
INSERT INTO OFFMARKET_ZESTIMATE.OFFMARKET_ZESTIMATE 
WITH ROOT AS (
        SELECT ADDRESS_FULL_ID
                ,MAX(AIRPORT_NOISE)             AS AIRPORT_NOISE
                ,MAX(COLLATERAL_ANALYTICS)      AS COLLATERAL_ANALYTICS 
                ,MAX(CORE_LOGIC)                AS CORE_LOGIC
                ,MAX(FEMA_ZONE)                 AS FEMA_ZONE 
                ,MAX(FLOOD_FACTOR_SCORE)        AS FLOOD_FACTOR_SCORE
                ,MAX(LOCAL_NOISE)               AS LOCAL_NOISE 
                ,MAX(OFFMARKET_ZESTIMATE)       AS OFFMARKET_ZESTIMATE 
                ,MAX(QUANTARIUM)                AS QUANTARIUM 
                ,MAX(REALTOR_URL)               AS REALTOR_URL
                ,MAX(SCORE_TEXT)                AS SCORE_TEXT
                ,MAX(TOTAL_SCORE)               AS TOTAL_SCORE 
                ,MAX(TRAFFIC_NOISE)             AS TRAFFIC_NOISE 
                ,MAX(TRANSIT_SCORE)             AS TRANSIT_SCORE 
                ,MAX(WALK_SCORE)                AS WALK_SCORE 
                ,ETL_INSERTED_DATE 
                ,MAX(ETL_INSERTED_BY)           AS ETL_INSERTED_BY 
                ,MAX(ETL_TASK_KEY)              AS ETL_TASK_KEY 
        FROM offmarket_zestimate.offmarket_zestimate_bkp 
        GROUP BY ADDRESS_FULL_ID, ETL_INSERTED_DATE 
)
SELECT SHA1(CONCAT(ADDRESS_FULL_ID, '|', ETL_INSERTED_DATE::STRING)) AS TABLE_KEY 
        ,ADDRESS_FULL_ID
        ,AIRPORT_NOISE
        ,COLLATERAL_ANALYTICS
        ,CORE_LOGIC
        ,FEMA_ZONE
        ,FLOOD_FACTOR_SCORE
        ,LOCAL_NOISE
        ,OFFMARKET_ZESTIMATE
        ,QUANTARIUM
        ,REALTOR_URL
        ,SCORE_TEXT 
        ,TOTAL_SCORE
        ,TRAFFIC_NOISE
        ,TRANSIT_SCORE 
        ,WALK_SCORE
        ,ETL_INSERTED_DATE
        ,ETL_INSERTED_BY
        ,IFF(ROW_NUMBER() OVER(PARTITION BY ADDRESS_FULL_ID ORDER BY ETL_INSERTED_DATE DESC) = 1, TRUE, FALSE)  AS IS_CURRENT 
        ,ETL_TASK_KEY
        ,SHA1(UPPER(CONCAT(
                    TRIM(NVL(AIRPORT_NOISE::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(COLLATERAL_ANALYTICS::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(CORE_LOGIC::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(FEMA_ZONE::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(FLOOD_FACTOR_SCORE::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(LOCAL_NOISE::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(OFFMARKET_ZESTIMATE::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(QUANTARIUM::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(REALTOR_URL::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(SCORE_TEXT::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(TOTAL_SCORE::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(TRAFFIC_NOISE::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(TRANSIT_SCORE::STRING, 'UNKNOWN')), '|'  
                    ,TRIM(NVL(WALK_SCORE::STRING, 'UNKNOWN'))  
                                                                    ))) AS HASH_DIFF_KEY 
FROM ROOT 
;

/*ROLLBACK*/
SELECT 1;