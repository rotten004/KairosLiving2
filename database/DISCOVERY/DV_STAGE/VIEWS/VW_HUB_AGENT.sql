/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_HUB_AGENT 
AS
WITH RAW AS (
    SELECT * FROM dv_stage.vw_sat_agent_hc WHERE IS_CURRENT = TRUE 
    UNION ALL 
    SELECT * FROM DV_STAGE.VW_SAT_AGENT_DEAL_UPLOAD WHERE IS_CURRENT = TRUE 
    UNION ALL 
    SELECT * FROM dv_stage.vw_sat_agent_swift WHERE IS_CURRENT = TRUE 
)
SELECT DISTINCT 
        SHA1(TRIM(NVL(CONCAT(listing_office_name, ' ', listing_agent_name, ' ', listing_agent_phone, ' ', listing_agent_email)::STRING, 'UNKNOWN'))) as agent_key
        ,listing_office_name
        ,listing_agent_name
        ,listing_agent_phone
        ,listing_agent_email
        ,etl_inserted_date
        ,CURRENT_USER()     AS etl_inserted_by 
  FROM RAW 
  QUALIFY ROW_NUMBER() OVER (PARTITION BY listing_office_name, listing_agent_name, listing_agent_phone, listing_agent_email ORDER BY etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW dv_stage.vw_hub_agent AS
WITH raw AS (
    SELECT * FROM dv_stage.vw_sat_agent_hc
    UNION 
    SELECT * FROM dv_stage.vw_sat_agent_one_off
    UNION
    SELECT * FROM dv_stage.vw_sat_agent_swift
)
SELECT DISTINCT SHA1(TRIM(NVL(CONCAT(listing_office_name, ' ', listing_agent_name, ' ', listing_agent_phone, ' ', listing_agent_email)::STRING, 'UNKNOWN'))) as agent_key,
       listing_office_name,
       listing_agent_name,
       listing_agent_phone,
       listing_agent_email,
       CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::TIMESTAMP_NTZ(9) AS etl_inserted_date,
       CURRENT_USER()                                               AS etl_inserted_by 

  FROM raw
;