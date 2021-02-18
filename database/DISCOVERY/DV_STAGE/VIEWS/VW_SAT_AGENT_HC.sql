/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_agent_hc 
AS 
SELECT DISTINCT 
         UPPER(NVL(listing_office_name, 'UNKNOWN'))                     AS listing_office_name 
        ,UPPER(NVL(NULLIF(TRIM(listing_agent_name), ''), 'UNKNOWN'))    AS listing_agent_name 
        ,UPPER(NVL(listing_agent_phone, 'UNKNOWN'))                     AS listing_agent_phone 
        ,UPPER(NVL(listing_agent_email, 'UNKNOWN'))                     AS listing_agent_email
        ,l.etl_inserted_date
        ,CURRENT_USER()                                                 AS etl_inserted_by
        ,true                                                           AS is_current 
FROM housecanary.lead_feed l
JOIN google.clean_address c ON c.original_address_id = l.id
WHERE IS_CURRENT = TRUE
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_sat_agent_hc;