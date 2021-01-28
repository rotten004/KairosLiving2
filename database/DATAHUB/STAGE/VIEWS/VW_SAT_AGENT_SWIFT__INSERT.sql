/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_SAT_AGENT_SWIFT__INSERT 
AS 
SELECT DISTINCT 
        'UNKNOWN'                                                   AS LISTING_OFFICE_NAME
        ,UPPER(NVL(NULLIF(TRIM(L.agent_name), ''), 'UNKNOWN'))      AS LISTING_AGENT_NAME
        ,UPPER(NVL(L.AGENT_PHONE, 'UNKNOWN'))                       AS LISTING_AGENT_PHONE
        ,UPPER(NVL(L.AGENT_EMAIL, 'UNKNOWN'))                       AS LISTING_AGENT_EMAIL
        ,-1                                                         AS ETL_TASK_KEY
        ,CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::TIMESTAMP_NTZ  AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                             AS ETL_INSERTED_BY
        ,TRUE                                                       AS IS_CURRENT 
FROM STAGE.VW_SWIFT AS L 
WHERE L.IS_CURRENT = TRUE --AND L.ETL_INSERTED_DATE >= '@CDCMinDate'
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_SAT_AGENT_SWIFT__INSERT
;