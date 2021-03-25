/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_hub_contact
AS
WITH RAW AS (
    SELECT * FROM dv_stage.vw_sat_agent_hc          WHERE is_current = true 
    UNION ALL 
    SELECT * FROM Dv_stage.vw_sat_agent_deal_upload WHERE is_current = true 
    UNION ALL 
    SELECT * FROM dv_stage.vw_sat_agent_swift       WHERE is_current = true 
)
SELECT DISTINCT 
        SHA1(TRIM(CONCAT(listing_office_name, ' ', listing_agent_name, ' ', listing_agent_phone, ' ', listing_agent_email)::STRING)) as agent_key
        ,listing_office_name
        ,listing_agent_name AS contact_name
        ,listing_agent_phone AS contact_phone
        ,listing_agent_email AS contact_email
        ,etl_inserted_date
        ,CURRENT_USER()     AS etl_inserted_by 
  FROM RAW 
  QUALIFY ROW_NUMBER() OVER (PARTITION BY listing_office_name, listing_agent_name, listing_agent_phone, listing_agent_email ORDER BY etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_hub_contact;