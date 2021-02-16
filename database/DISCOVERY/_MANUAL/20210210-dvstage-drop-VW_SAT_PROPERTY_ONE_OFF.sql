/*CHANGE*/
DROP VIEW IF EXISTS dv_stage.vw_sat_property_one_off
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_property_one_off 
AS
SELECT DISTINCT 
       nvl(C.formatted_address, 'UNKNOWN')            AS ADDRESS
       ,nvl(C.original_address_id, 'UNKNOWN')                 AS ORIGINAL_ADDRESS
       ,nvl(c.formatted_address_id, UTILITY.FN_BUILD_ADDRESS_ID(L.address, NULL, L.city, L.state_code, L.zip)) AS FORMATTED_ADDRESS
       ,C.street_number
       ,C.street_name
       ,L.city
       ,L.state_code
       ,L.zip
       ,C.county
       ,C.latitude                                                    AS LAT
       ,C.longitude                                                   AS LONG
       ,L.msa
       ,L.pin
       ,L.bedrooms
       ,L.bathrooms
       ,L.square_footage
       ,L.year_built
       ,L.deal_type
       ,L.property_type
       ,L.deal_source
       ,L.source_type
       ,'UNKNOWN'                                                     AS EXTERNAL_ID
       ,L.occupancy_v_o
       ,L.leas_end_date
       ,L.rent_monthly_in_place
       ,L.list_price
       ,L.hoa_fee
       ,L.hoa_frequency
       ,L.portfolio_tag
       ,'DEAL UPLOAD'                                                 AS KL_SOURCE
       ,'UNKNOWN'                                                     AS IBUYER_COMMENT
       ,NULL                                                          AS OFFER
       ,'ONE OFF - DEAL UPLOAD'                                       AS SOURCE_NAME
       ,L.etl_inserted_date                                           AS LEAD_DATE
       ,CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::timestamp_ntz     AS ETL_INSERTED_DATE
       ,CURRENT_USER                                                  AS ETL_INSERTED_BY
       ,TRUE                                                          AS IS_CURRENT 
FROM one_off.deal_upload       AS L 
LEFT JOIN google.clean_address AS C ON C.FORMATTED_ADDRESS_ID = UTILITY.FN_BUILD_ADDRESS_ID(L.address, NULL, L.city, L.state_code, L.zip) AND C.is_processed = TRUE 
WHERE L.is_current = TRUE 
;
