/*CHANGE*/
CREATE OR REPLACE VIEW stage.vw_hub_lead AS 
SELECT l.property_key                                                   as lead_key
        ,CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::TIMESTAMP_NTZ(9)   AS etl_inserted_date
        ,CURRENT_USER()                                                 AS etl_inserted_by 
FROM dv.sat_lead_salesforce as l 
LEFT JOIN dv.hub_lead as h on h.lead_key = l.property_key 
WHERE l.is_current = true and h.lead_key IS NULL 
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW STAGE.VW_HUB_LEAD as (
SELECT
  DISTINCT SHA1(CONCAT(TRIM(NVL(UPPER(CONCAT(L.NAME, ' ',L.EMAIL, ' ',L.COMPANY))::STRING, 'UNKNOWN')))) AS LEAD_KEY
    ,-1  AS ETL_TASK_KEY
   , CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::TIMESTAMP_NTZ AS ETL_INSERTED_DATE
   , CURRENT_USER  AS ETL_INSERTED_BY
  FROM DATAHUB_PROD.DV.SAT_LEAD_SALESFORCE L
-- FILTER OUT LATEST RECORDS
WHERE L.IS_CURRENT = TRUE
  AND LEAD_KEY NOT IN (SELECT LEAD_KEY FROM DATAHUB_PROD.DV.HUB_LEAD)
  );