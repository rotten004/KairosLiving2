/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_property_one_off 
AS
SELECT DISTINCT 
       COALESCE(C.formatted_address, L.address, 'UNKNOWN')            AS ADDRESS
       ,UPPER(IFNULL(C.original_address, 'UNKNOWN'))                  AS ORIGINAL_ADDRESS
       ,UPPER(REPLACE(TRIM(REPLACE(COALESCE(C.formatted_address,CONCAT(L.address, '-',L.city,'-',L.state_code,'-', L.zip),'UNKNOWN'), ',', '')), ' ', '-')) AS FORMATTED_ADDRESS
       ,C.street_number
       ,C.street_name
       ,IFNULL(C.city, L.city)                                        AS CITY
       ,IFNULL(C.state_code, L.state_code)                            AS STATE_CODE
       ,IFNULL(C.zip, L.zip)                                          AS ZIP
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
LEFT JOIN google.clean_address AS C ON UPPER(C.original_address) = UPPER(CONCAT(REPLACE(L.address, ' ', '-'), '-', L.city, '-', L.state_code, '-', L.zip)) AND C.is_processed = TRUE 
WHERE L.is_current = TRUE 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_sat_property_one_off
;