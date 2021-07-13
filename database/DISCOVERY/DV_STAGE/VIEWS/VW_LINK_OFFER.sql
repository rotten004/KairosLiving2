/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_link_offer AS 
SELECT property_key
        ,contact_key
        ,lead_source
        ,lead_date
        ,buyer_key
        ,deal_source 
        ,formatted_address_id
        ,buyer_id
        ,buyer_name
        ,buyer_type
        ,etl_inserted_date
        ,etl_inserted_by 
FROM DV_STAGE.VW_SRC_LEADS_OFFERS
WHERE SEND_OFFER_IND = TRUE 
; 

/*ROLLBACK*/
SELECT 1;