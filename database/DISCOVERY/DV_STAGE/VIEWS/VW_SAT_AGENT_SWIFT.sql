/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_AGENT_SWIFT 
AS 
SELECT DISTINCT 
        'UNKNOWN'                                                   AS LISTING_OFFICE_NAME
        ,UPPER(NVL(NULLIF(TRIM(agent_name), ''), 'UNKNOWN'))        AS LISTING_AGENT_NAME
        ,UPPER(NVL(AGENT_PHONE, 'UNKNOWN'))                         AS LISTING_AGENT_PHONE
        ,UPPER(NVL(AGENT_EMAIL, 'UNKNOWN'))                         AS LISTING_AGENT_EMAIL
        ,CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::TIMESTAMP_NTZ  AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                             AS ETL_INSERTED_BY
        ,TRUE                                                       AS IS_CURRENT 
FROM DV_STAGE.VW_SWIFT 
WHERE IS_CURRENT = TRUE 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DV_STAGE.VW_SAT_AGENT_SWIFT
;