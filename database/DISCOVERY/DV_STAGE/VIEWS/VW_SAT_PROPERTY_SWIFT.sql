/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_property_swift 
AS
select distinct 
        COALESCE(CONCAT(c.street_number, ' ', street_name), l.address_1) AS address_1
        ,nvl(l.address_2, '')                                            AS address_2
        ,COALESCE(c.formatted_address, CONCAT(REPLACE(l.address_1, ' ', '-'), '-', IFNULL(l.address_2, ''), l.city, '-', l.state_code, '-', l.zip)) AS address_full 
        ,UPPER(CONCAT(REPLACE(l.address_1, ' ', '-'), '-', IFNULL(l.address_2, ''), REPLACE(l.city, ' ', '-'), '-', l.state_code, '-', l.zip))      AS formatted_address
        ,COALESCE(c.city, l.city)                                        AS city
        ,COALESCE(c.state_code, l.state_code)                            AS state_code
        ,COALESCE(c.zip, l.zip)                                          AS zip
        ,UPPER(COALESCE(c.original_address,CONCAT(REPLACE(l.address_1, ' ', '-'), '-', IFNULL(l.address_2, ''), l.city, '-', l.state_code, '-', l.zip))) AS original_address
        ,l.bedrooms
        ,l.bathrooms
        ,l.square_footage
        ,l.lot_size
        ,l.year_built
        ,l.pool
        ,l.property_type
        ,l.hoa_fee
        ,l.hoa_frequency
        ,l.occupancy_v_o
        ,l.lease_end_date
        ,REPLACE(REPLACE(l.rent_monthly_in_place, '$', ''), ',', '') AS rent_monthly_in_place
        ,l.selling_reason
        ,l.selling_goal
        ,l.asking_price
        ,l.home_condition
        ,l.roof_age
        ,l.hvac_age
        ,l.sewage
        ,l.comments
        ,l.pictures_link
        ,l.seller_name_1
        ,l.seller_email_1
        ,l.seller_phone_1
        ,l.seller_name_2
        ,l.seller_email_2
        ,l.seller_phone_2
        ,l.external_id_1
        ,l.external_id_2
        ,l.external_id_3
        ,l.source_name                                              AS kl_source_name
        ,l.future_use_1
        ,l.future_use_2
        ,l.future_use_3
        ,l.seller_or_buying
        ,l.buying_location
        ,l.buying_mortgage_yes_no
        ,l.result
        ,l.net_offer
        ,l.reject_reason
        ,l.etl_inserted_date                                        AS lead_date
        ,convert_timezone('UTC', CURRENT_TIMESTAMP)::timestamp_ntz  AS etl_inserted_date
        ,CURRENT_USER                                               AS etl_inserted_by
        ,TRUE                                                       AS is_current
FROM vw_swift                   AS l 
LEFT JOIN google.clean_address  AS c ON UPPER(c.original_address) = UPPER(CONCAT(REPLACE(l.address_1, ' ', '-'), '-', ifnull(l.address_2, ''), REPLACE(l.city, ' ', '-'), '-', l.state_code, '-', l.zip)) AND c.is_processed = TRUE
WHERE l.is_current = TRUE 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_sat_property_swift 
;