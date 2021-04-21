/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_hub_contact AS
SELECT DISTINCT 
        SHA1(TRIM(CONCAT_WS(' ',listing_office_name, contact_name, contact_phone, contact_email)::STRING)) as agent_key
        ,listing_office_name
        ,contact_name
        ,contact_phone
        ,contact_email
        ,source_name
        ,true AS is_current
        ,etl_inserted_date
        ,CURRENT_USER()     AS etl_inserted_by 
  FROM dv_stage.vw_sat_contact 
  QUALIFY ROW_NUMBER() OVER (PARTITION BY listing_office_name, contact_name, contact_phone, contact_email ORDER BY etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_hub_contact;