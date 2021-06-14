/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_AGENT_SWIFT 
AS 
SELECT DISTINCT 
        'UNKNOWN'                                               AS LISTING_OFFICE_NAME
        ,UPPER(NVL(NULLIF(TRIM(AGENT_NAME), ''), 'UNKNOWN'))    AS LISTING_AGENT_NAME
        ,UPPER(NVL(AGENT_PHONE, 'UNKNOWN'))                     AS LISTING_AGENT_PHONE
        ,UPPER(NVL(AGENT_EMAIL, 'UNKNOWN'))                     AS LISTING_AGENT_EMAIL
        ,ETL_INSERTED_DATE                                      AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                         AS ETL_INSERTED_BY
        ,TRUE                                                   AS IS_CURRENT 
FROM ONE_OFF.VW_SWIFT 
WHERE IS_CURRENT = TRUE 
;

/*ROLLBACK*/
SELECT 1;