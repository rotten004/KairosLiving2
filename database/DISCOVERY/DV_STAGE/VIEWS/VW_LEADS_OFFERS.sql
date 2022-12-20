/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_leads_offers AS  
SELECT property_key
	,contact_key
	,lead_source
	,lead_date
        ,deal_source
	,formatted_address_id
	,original_address_id
	,salesforce_lead_id 
	,salesforce_lead_status
	,buyer_key
	,buyer_id
	,buyer_name	
	,buyer_type	
	,send_lead_ind
	,send_offer_ind 
	,etl_inserted_date 
	,etl_inserted_by 
FROM dv_stage.vw_src_leads_offers 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DV_STAGE.VW_LEADS_OFFERS