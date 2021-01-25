-- INSERT INTO datahub_prod.stage.sat_property_swift 
CREATE OR REPLACE VIEW dv_stage.vw_sat_property_swift AS
select distinct COALESCE(concat(c.street_number, ' ', street_name), l.address_1)                                                                                        AS address_1 ,
                nvl(l.address_2, '')                                                                                                                                    AS address_2 ,
                COALESCE(c.formatted_address, concat(replace(l.address_1, ' ', '-'), '-', ifnull(nvl(l.address_2, ''),''), l.city, '-', l.state_code, '-', l.zip))      AS address_full , 
                upper(concat(replace(l.address_1, ' ', '-'), '-', ifnull(nvl(l.address_2, ''), ''), replace(l.city, ' ', '-'), '-', l.state_code, '-', l.zip))          AS formatted_address , 
                COALESCE(c.city, l.city)                                                                                                                                AS city,
                COALESCE(c.state_code, l.state_code)                                                                                                                    AS state_code,
                COALESCE(c.zip, l.zip)                                                                                                                                  AS zip ,
                upper(COALESCE(c.original_address,concat(replace(l.address_1, ' ', '-'), '-', ifnull(nvl(l.address_2, ''),''), l.city, '-', l.state_code, '-', l.zip))) AS original_address , 
                l.bedrooms                                                                                                                                              AS bedrooms ,
                l.bathrooms                                                                                                                                             AS bathrooms ,
                l.square_footage                                                                                                                                        AS square_footage ,
                l.lot_size                                                                                                                                              AS lot_size ,
                l.year_built                                                                                                                                            AS year_built ,
                l.pool                                                                                                                                                  AS pool ,
                l.property_type                                                                                                                                         AS property_type ,
                l.hoa_fee                                                                                                                                               AS hoa_fee ,
                l.hoa_frequency                                                                                                                                         AS hoa_frequency,
                l.occupancy_v_o                                                                                                                                         AS occupancy_v_o ,
                l.lease_end_date                                                                                                                                        AS lease_end_date,
                replace(replace(l.rent_monthly_in_place, '$', ''), ',', '')                                                                                             AS rent_monthly_in_place ,
                l.selling_reason                                                                                                                                        AS selling_reason,
                l.selling_goal                                                                                                                                          AS selling_goal,
                l.asking_price                                                                                                                                          AS asking_price,
                l.home_condition                                                                                                                                        AS home_condition,
                l.roof_age                                                                                                                                              AS roof_age ,
                l.hvac_age                                                                                                                                              AS hvac_age ,
                l.sewage                                                                                                                                                AS sewage,
                l.comments                                                                                                                                              AS comments,
                l.pictures_link                                                                                                                                         AS pictures_link,
                l.seller_name_1                                                                                                                                         AS seller_name_1,
                l.seller_email_1                                                                                                                                        AS seller_email_1 ,
                l.seller_phone_1                                                                                                                                        AS seller_phone_1,
                l.seller_name_2                                                                                                                                         AS seller_name_2,
                l.seller_email_2                                                                                                                                        AS seller_email_2,
                l.seller_phone_2                                                                                                                                        AS seller_phone_2,
                l.external_id_1                                                                                                                                         AS external_id_1 ,
                l.external_id_2                                                                                                                                         AS external_id_2,
                l.external_id_3                                                                                                                                         AS external_id_3,
                l.source_name                                                                                                                                           AS kl_source_name,
                l.future_use_1                                                                                                                                          AS future_use_1,
                l.future_use_2                                                                                                                                          AS future_use_2 ,
                l.future_use_3                                                                                                                                          AS future_use_3,
                l.seller_or_buying                                                                                                                                      AS seller_or_buying,
                l.buying_location                                                                                                                                       AS buying_location,
                l.buying_mortgage_yes_no                                                                                                                                AS buying_mortgage_yes_no,
                l.result                                                                                                                                                AS result ,
                l.net_offer                                                                                                                                             AS net_offer,
                l.reject_reason                                                                                                                                         AS reject_reason,
                l.etl_inserted_date                                                                                                                                     AS lead_date ,
                -- @TaskKey                                                                                                                                                AS etl_task_key ,
                convert_timezone('UTC', CURRENT_TIMESTAMP)::timestamp_ntz                                                                                               AS etl_inserted_date,
                CURRENT_USER                                                                                                                                            AS etl_inserted_by,
                true                                                                                                                                                    AS is_current
FROM            dv_stage.vw_swift l 
LEFT JOIN       google.clean_address c 
ON              upper(c.original_address) = upper(concat(replace(l.address_1, ' ', '-'), '-', ifnull(nvl(l.address_2, ''), ''), replace(l.city, ' ', '-'), '-', l.state_code, '-', l.zip)) 
WHERE           1=1
--   AND           ( 
--                                 l.etl_inserted_date >= to_timestamp('@CDCMinDate')
--                 OR              c.etl_inserted_date >= to_timestamp('@CDCMinDate') )
AND             c.is_processed = true 
AND             l.is_current = true 
;