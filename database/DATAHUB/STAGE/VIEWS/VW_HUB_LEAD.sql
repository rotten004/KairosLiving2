/*CHANGE*/
CREATE OR REPLACE VIEW stage.vw_hub_lead AS 
WITH src AS (
    SELECT lead_key            	
          ,salesforce_lead_id		
          ,formatted_address_id	
          ,formatted_address		
          ,property_key			
          ,current_status			
          ,lead_type				
          ,lead_subtype			
          ,lead_source			
          ,last_modified_date		
          ,CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::TIMESTAMP_NTZ AS etl_inserted_date	
          ,etl_inserted_by    	
          ,etl_task_key       	
          ,SHA1(UPPER(CONCAT(
                    TRIM(NVL(salesforce_lead_id::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(formatted_address_id::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(formatted_address::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(property_key::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(current_status::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(lead_type::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(lead_subtype::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(lead_source::STRING, 'UNKNOWN')), '|',
                    TRIM(NVL(last_modified_date::STRING, 'UNKNOWN'))
                ))) AS hash_diff_key
           
      FROM stage.hub_lead
)
--no changes
SELECT tgt.*
  FROM dv.hub_lead tgt
  LEFT JOIN src ON tgt.lead_key = src.lead_key
 WHERE src.lead_key IS NULL                     --no new record to process
    OR src.hash_diff_key = tgt.hash_diff_key    --no changes

UNION ALL 

--inserts & updates
SELECT src.* 
  FROM src
  LEFT JOIN dv.hub_lead tgt ON src.lead_key = tgt.lead_key
 WHERE tgt.lead_key IS NULL                   --new records
    OR tgt.hash_diff_key <> src.hash_diff_key --updates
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