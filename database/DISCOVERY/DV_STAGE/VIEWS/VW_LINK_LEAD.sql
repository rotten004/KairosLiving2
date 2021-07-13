/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_link_lead AS 
SELECT DISTINCT 
        property_key 
        ,contact_key
        ,lead_source 
        ,lead_date 
        ,deal_source 
        ,formatted_address_id
        ,original_address_id 
        ,salesforce_lead_id  
        ,salesforce_lead_status  
        ,etl_inserted_date 
        ,etl_inserted_by 
FROM DV_STAGE.VW_SRC_LEADS_OFFERS 
WHERE SEND_LEAD_IND = TRUE 
;

/*ROLLBACK*/
SELECT 1;