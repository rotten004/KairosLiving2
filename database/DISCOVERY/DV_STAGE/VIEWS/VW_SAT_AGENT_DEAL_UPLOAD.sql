/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_AGENT_DEAL_UPLOAD
AS 
SELECT DISTINCT 
        UPPER(NVL(AGENT_COMPANY, 'UNKNOWN'))                        AS LISTING_OFFICE_NAME
        ,UPPER(NVL(NULLIF(TRIM(agent_name), ''), 'UNKNOWN'))        AS LISTING_AGENT_NAME
        ,UPPER(NVL(AGENT_PHONE, 'UNKNOWN'))                         AS LISTING_AGENT_PHONE
        ,UPPER(NVL(AGENT_EMAIL, 'UNKNOWN'))                         AS LISTING_AGENT_EMAIL
        ,ETL_INSERTED_DATE                                          AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                             AS ETL_INSERTED_BY
        ,TRUE                                                       AS IS_CURRENT 
FROM ONE_OFF.DEAL_UPLOAD 
WHERE IS_CURRENT = TRUE
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DV_STAGE.VW_SAT_AGENT_DEAL_UPLOAD
;