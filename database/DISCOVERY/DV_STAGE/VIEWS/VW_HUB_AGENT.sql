/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_HUB_AGENT 
AS
WITH RAW AS (
    SELECT * FROM DV_STAGE.VW_SAT_AGENT_HC          WHERE IS_CURRENT = TRUE 
    UNION ALL 
    SELECT * FROM DV_STAGE.VW_SAT_AGENT_DEAL_UPLOAD WHERE IS_CURRENT = TRUE 
    UNION ALL 
    SELECT * FROM DV_STAGE.VW_SAT_AGENT_SWIFT       WHERE IS_CURRENT = TRUE 
)
SELECT DISTINCT 
        SHA1(TRIM(CONCAT(listing_office_name, ' ', listing_agent_name, ' ', listing_agent_phone, ' ', listing_agent_email)::STRING)) as agent_key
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
SELECT 1;