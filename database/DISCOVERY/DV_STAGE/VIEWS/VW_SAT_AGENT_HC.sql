/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_AGENT_HC 
AS 
SELECT DISTINCT 
        UPPER(NVL(LISTING_OFFICE_NAME, 'UNKNOWN'))                      AS LISTING_OFFICE_NAME 
        ,UPPER(NVL(NULLIF(TRIM(listing_agent_name), ''), 'UNKNOWN'))    AS LISTING_AGENT_NAME 
        ,UPPER(NVL(LISTING_AGENT_PHONE, 'UNKNOWN'))                     AS LISTING_AGENT_PHONE 
        ,UPPER(NVL(LISTING_AGENT_EMAIL, 'UNKNOWN'))                     AS LISTING_AGENT_EMAIL
        ,CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::TIMESTAMP_NTZ      AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                 AS ETL_INSERTED_BY
        ,TRUE                                                           AS IS_CURRENT 
FROM HOUSECANARY.LEAD_FEED L
JOIN google.clean_address c ON c.original_address_id = l.id
WHERE IS_CURRENT = TRUE
;

/*ROLLBACK*/
