/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_property_source AS
WITH CTE AS (
     SELECT  --DEAL UPLOAD
         SHA1(c.formatted_address_id)                       AS property_key
        ,c.formatted_address_id                             AS formatted_address_id
        ,l.source_type                                      AS type
        ,l.deal_type                                        AS subtype
        ,'Deal Upload'                                      AS channel
        ,l.deal_source                                      AS lead_source 
        ,'DEAL UPLOAD'                                      AS deal_source
        ,l.portfolio_tag                                    AS portfolio_tag
        ,l.address                                          AS address_1
        ,NULL                                               AS address_2
        ,l.city                                             AS city
        ,l.state_code                                       AS state_code
        ,l.zip                                              AS zip
        ,l.msa                                              AS market
        ,NULL                                               AS subdivision
        ,l.community_name                                   AS community_name
        ,NVL(l.pin,d.assessment_apn)                        AS pin
        ,l.bathrooms                                        AS baths
        ,l.bedrooms                                         AS beds
        ,NVL(l.square_footage,900)                          AS square_footage
        ,l.year_built                                       AS year_built
        ,NVL(l.hoa_fee,0)                                   AS hoa_fee_amt  
        ,l.hoa_frequency                                    AS hoa_frequency_code
        ,NVL(h.multiplier,0)                                AS hoa_frequency_multiplier
        ,hoa_fee_amt * hoa_frequency_multiplier             AS estimated_hoa_fee
        ,NULL                                               AS public_remarks
        ,NULL                                               AS private_remarks
        ,l.lease_end_date                                   AS lease_end_date
        ,l.list_price                                       AS list_price
        ,NULL                                               AS list_blind_avm
        ,LEFT(l.occupancy_v_o,255)                          AS tenanted_code
        ,l.rent_monthly_in_place                            AS in_place_rent
        ,l.deal_source                                      AS external_id_1   
        ,nvl(l.external_id, 'UNKNOWN')                      AS external_id_2
        ,NULL                                               AS external_id_3
        ,NULL                                               AS pool_ind
        ,NULL                                               AS septic_ind
        ,NULL                                               AS sewage_ind
        ,l.floorplan_model                                  AS floorplan_model
        ,l.lot_number                                       AS lot_number
        ,LEFT(NVL(l.ibuyer_comment, 'UNKNOWN'),255)         AS ibuyer_comment
        ,l.property_type                                    AS property_type
        ,l.result                                           AS result
        ,l.has_backyard_patio                               AS backyard_patio_ind
        ,l.has_basement_finished                            AS basement_finished_ind
        ,l.has_basement_unfinished                          AS basement_unfinished_ind
        ,l.has_carpet                                       AS carpet_ind
        ,l.has_ceiling_fans                                 AS ceiling_fans_ind
        ,l.has_fenced_in_yard                               AS fenced_in_yard_ind
        ,l.has_fireplace                                    AS fireplace_ind
        ,l.has_garbage_disposal                             AS garbage_disposal_ind
        ,l.has_granite_countertops                          AS granite_countertops_ind
        ,l.has_hardwood_floors                              AS hardwood_floors_ind
        ,l.has_high_ceilings                                AS high_ceilings_ind
        ,l.has_large_backyard                               AS large_backyard_ind
        ,l.has_master_suite                                 AS master_suite_ind
        ,l.has_open_layout_floorplan                        AS open_layout_floorplan_ind
        ,l.has_screened_in_porch                            AS screened_in_porch_ind
        ,l.has_stainless_steel_appliances                   AS stainless_steel_appliances_ind
        ,l.has_storm_shelter                                AS storm_shelter_ind
        ,l.has_walk_in_closets                              AS walk_in_closets_ind
        ,l.home_warranty_expiration_date                    AS home_warranty_duration
        ,l.home_warranty_type                               AS home_warranty_type
        ,NULL                                               AS distressed_ind
        ,NULL                                               AS distressed_keywords
        ,utility.fn_housecanary_url(l.address,NULL,l.zip)   AS house_canary_URL         
        ,NULL                                               AS pictures_url
        ,NULL                                               AS seller_1_name
        ,NULL                                               AS seller_1_phone
        ,NULL                                               AS seller_1_email
        ,NULL                                               AS seller_2_name
        ,NULL                                               AS seller_2_phone
        ,NULL                                               AS seller_2_email
        ,l.etl_inserted_date                                AS etl_inserted_date
        ,l.etl_inserted_by                                  AS etl_inserted_by
        ,l.is_current::BOOLEAN                              AS is_current 
     FROM raw_one_off.deal_upload  AS l 
     JOIN google.clean_address AS c 
       ON c.original_address_id = l.address_full_id 
       AND c.is_processed = true 
     LEFT JOIN raw_admin.hoa h
       ON h.frequency = REPLACE(l.hoa_frequency,'Annual','Annually')
       AND h.is_current = true 
       AND h.is_active = true 
     LEFT JOIN housecanary.property_details AS d 
       ON c.original_address_id = d.address_full
       and d.is_current = TRUE 
     WHERE l.is_current = TRUE 

     UNION ALL

     SELECT     --HOUSE CANARY
         SHA1(c.formatted_address_id)       AS property_key
        ,c.formatted_address_id             AS formatted_address_id
        ,'MLS'                              AS type
        ,'Single Property'                  AS subtype
        ,'House Canary'                     AS channel
        ,l.mls                              AS lead_source 
        ,'HOUSE CANARY'                     AS deal_source
        ,NULL                               AS portfolio_tag
        ,l.address                          AS address_1
        ,NULL                               AS address_2
        ,l.city                             AS city
        ,l.state                            AS state_code
        ,l.zip                              AS zip
        ,l.market                           AS market
        ,NULL                               AS subdivision
        ,NULL                               AS community_name
        ,l.apn                              AS pin
        ,l.baths                            AS baths
        ,l.beds                             AS beds
        ,NVL(l.gla,900)                     AS square_footage
        ,l.year_built                       AS year_built
        ,NVL(l.hoa_fee,0)                   AS hoa_fee_amt  
        ,l.hoa_frequency                    AS hoa_frequency_code
        ,NVL(h.multiplier,0)                      AS hoa_frequency_multiplier
        ,hoa_fee_amt * hoa_frequency_multiplier   AS estimated_hoa_fee
        ,LEFT(l.public_remarks,500)               AS public_remarks
        ,LEFT(l.private_remarks,500)              AS private_remarks
        ,NULL                               AS lease_end_date
        ,l.list_price                       AS list_price
        ,l.list_blind_avm                   AS list_blind_avm
        ,NULL                               AS tenanted_code
        ,NULL                               AS in_place_rent
        ,NULL                               AS external_id_1   
        ,NULL                               AS external_id_2
        ,NULL                               AS external_id_3
        ,l.pool::BOOLEAN                    AS pool_ind
        ,l.septic::BOOLEAN                  AS septic_ind
        ,NULL                               AS sewage_ind
        ,NULL                               AS floorplan_model
        ,NULL                               AS lot_number
        ,NULL                               AS ibuyer_comment
        ,NULL                               AS property_type
        ,NULL                               AS result
        ,NULL                               AS backyard_patio_ind
        ,NULL                               AS basement_finished_ind
        ,NULL                               AS basement_unfinished_ind
        ,NULL                               AS carpet_ind
        ,NULL                               AS ceiling_fans_ind
        ,NULL                               AS fenced_in_yard_ind
        ,NULL                               AS fireplace_ind
        ,NULL                               AS garbage_disposal_ind
        ,NULL                               AS granite_countertops_ind
        ,NULL                               AS hardwood_floors_ind
        ,NULL                               AS high_ceilings_ind
        ,NULL                               AS large_backyard_ind
        ,NULL                               AS master_suite_ind
        ,NULL                               AS open_layout_floorplan_ind
        ,NULL                               AS screened_in_porch_ind
        ,NULL                               AS stainless_steel_appliances_ind
        ,NULL                               AS storm_shelter_ind
        ,NULL                               AS walk_in_closets_ind
        ,NULL                               AS home_warranty_duration
        ,NULL                               AS home_warranty_type
        ,l.is_distressed::BOOLEAN           AS distressed_ind
        ,l.distressed_keywords              AS distressed_keywords
        ,l.url                              AS house_canary_URL
        ,NULL                               AS pictures_url
        ,owner                              AS seller_1_name
        ,NULL                               AS seller_1_phone
        ,NULL                               AS seller_1_email
        ,NULL                               AS seller_2_name
        ,NULL                               AS seller_2_phone
        ,NULL                               AS seller_2_email
        ,l.etl_inserted_date                AS etl_inserted_date
        ,l.etl_inserted_by                  AS etl_inserted_by
        ,l.is_current::BOOLEAN              AS is_current 
     FROM housecanary.lead_feed AS l 
     JOIN google.clean_address  AS c 
       ON c.original_address_id = l.id
       AND c.is_processed = true 
     LEFT JOIN raw_admin.hoa h
       ON h.frequency = l.hoa_frequency
       AND h.is_current = true 
       AND h.is_active = true 
     WHERE l.address not like '%+-%' and l.is_current = true 

     UNION ALL

     SELECT -- SWIFT
         SHA1(c.formatted_address_id)       AS property_key
        ,c.formatted_address_id             AS formatted_address_id
        ,'Swift'                            AS type
        ,'Single Property'                  AS subtype
        ,'Swift'                            AS channel
        ,l.source_name                      AS lead_source     
        ,'SWIFT'                            AS deal_source
        ,NULL                               AS portfolio_tag
        ,l.address_1                        AS address_1
        ,l.address_2                        AS address_2
        ,l.city                             AS city
        ,l.state_code                       AS state_code
        ,l.zip                              AS zip
        ,NULL                               AS market
        ,NULL                               AS subdivision
        ,NULL                               AS community_name
        ,d.assessment_apn                   AS pin
        ,l.bathrooms                        AS baths
        ,l.bedrooms                         AS beds
        ,NVL(l.square_footage,900)          AS square_footage
        ,l.year_built                       AS year_built
        ,NVL(l.hoa_fee,0)                   AS hoa_fee_amt  
        ,l.hoa_frequency                    AS hoa_frequency_code
        ,NVL(h.multiplier,0)                      AS hoa_frequency_multiplier
        ,hoa_fee_amt * hoa_frequency_multiplier   AS estimated_hoa_fee
        ,NULL                                     AS public_remarks
        ,LEFT(l.comments,500)               AS private_remarks
        ,l.lease_end_date                   AS lease_end_date
        ,l.asking_price                     AS list_price
        ,NULL                               AS list_blind_avm
        ,LEFT(l.occupancy_v_o,255)          AS tenanted_code
        ,l.rent_monthly_in_place            AS in_place_rent
        ,l.external_id_1                    AS external_id_1   
        ,l.external_id_2                    AS external_id_2
        ,l.external_id_3                    AS external_id_3
        ,l.has_pool                         AS pool_ind
        ,NULL                               AS septic_ind
        ,l.sewage                           AS sewage_ind
        ,NULL                               AS floorplan_model
        ,NULL                               AS lot_number
        ,NULL                               AS ibuyer_comment
        ,l.property_type                    AS property_type
        ,NULL                               AS result
        ,NULL                               AS backyard_patio_ind
        ,NULL                               AS basement_finished_ind
        ,NULL                               AS basement_unfinished_ind
        ,NULL                               AS carpet_ind
        ,NULL                               AS ceiling_fans_ind
        ,NULL                               AS fenced_in_yard_ind
        ,NULL                               AS fireplace_ind
        ,NULL                               AS garbage_disposal_ind
        ,NULL                               AS granite_countertops_ind
        ,NULL                               AS hardwood_floors_ind
        ,NULL                               AS high_ceilings_ind
        ,NULL                               AS large_backyard_ind
        ,NULL                               AS master_suite_ind
        ,NULL                               AS open_layout_floorplan_ind
        ,NULL                               AS screened_in_porch_ind
        ,NULL                               AS stainless_steel_appliances_ind
        ,NULL                               AS storm_shelter_ind
        ,NULL                               AS walk_in_closets_ind
        ,NULL                               AS home_warranty_duration
        ,NULL                               AS home_warranty_type
        ,NULL                               AS distressed_ind
        ,NULL                                                       AS distressed_keywords
        ,utility.fn_housecanary_url(l.address_1,l.address_2,l.zip)  AS house_canary_URL 
        ,NULL                                                       AS pictures_url
        ,seller_name_1                      AS seller_1_name
        ,seller_phone_1                     AS seller_1_phone
        ,seller_email_1                     AS seller_1_email
        ,seller_name_2                      AS seller_2_name
        ,seller_phone_2                     AS seller_2_phone
        ,seller_email_2                     AS seller_2_email
        ,l.etl_inserted_date                AS etl_inserted_date
        ,l.etl_inserted_by                  AS etl_inserted_by
        ,l.is_current                       AS is_current 
     FROM dv_stage.vw_src_swift    AS l 
     JOIN google.clean_address AS c 
       ON c.original_address_id = l.address_full_id 
       AND c.is_processed = true 
     LEFT JOIN raw_admin.hoa h
       ON h.frequency = l.hoa_frequency
       AND h.is_current = true 
       AND h.is_active = true 
     LEFT JOIN housecanary.property_details AS d 
       ON c.original_address_id = d.address_full
       and d.is_current = TRUE 
     WHERE l.is_current = TRUE 

     UNION ALL

     SELECT  -- Address validator
         SHA1(c.formatted_address_id)       AS property_key
        ,c.formatted_address_id             AS formatted_address_id
        --,l.address_full_id                  AS original_address_id       --removed, should be one record per property per source
        ,'Address Validator'                AS type
        ,'Single Property'                  AS subtype
        ,'Address Validator'                AS channel
        ,'Address Validator'                AS lead_source     
        ,'Address Validator'                AS deal_source
        ,l.portfolio_tag                    AS portfolio_tag
        ,l.address                          AS address_1
        ,NULL                               AS address_2
        ,l.city                             AS city
        ,l.state_code                       AS state_code
        ,l.zip                              AS zip
        ,NULL                               AS market
        ,NULL                               AS subdivision
        ,NULL                               AS community_name
        ,NULL                               AS pin
        ,NULL                               AS baths
        ,NULL                               AS beds
        ,NULL                               AS square_footage
        ,NULL                               AS year_built
        ,NULL                               AS hoa_fee_amt  
        ,NULL                               AS hoa_frequency_code
        ,NULL                               AS hoa_frequency_multiplier
        ,NULL                               AS estimated_hoa_fee
        ,NULL                               AS public_remarks
        ,NULL                               AS private_remarks
        ,NULL                               AS lease_end_date
        ,NULL                               AS list_price
        ,NULL                               AS list_blind_avm
        ,NULL                               AS tenanted_code
        ,NULL                               AS in_place_rent
        ,NULL                               AS external_id_1   
        ,NULL                               AS external_id_2
        ,NULL                               AS external_id_3
        ,NULL                               AS pool_ind
        ,NULL                               AS septic_ind
        ,NULL                               AS sewage_ind
        ,NULL                               AS floorplan_model
        ,NULL                               AS lot_number
        ,NULL                               AS ibuyer_comment
        ,NULL                               AS property_type
        ,NULL                               AS result
        ,NULL                               AS backyard_patio_ind
        ,NULL                               AS basement_finished_ind
        ,NULL                               AS basement_unfinished_ind
        ,NULL                               AS carpet_ind
        ,NULL                               AS ceiling_fans_ind
        ,NULL                               AS fenced_in_yard_ind
        ,NULL                               AS fireplace_ind
        ,NULL                               AS garbage_disposal_ind
        ,NULL                               AS granite_countertops_ind
        ,NULL                               AS hardwood_floors_ind
        ,NULL                               AS high_ceilings_ind
        ,NULL                               AS large_backyard_ind
        ,NULL                               AS master_suite_ind
        ,NULL                               AS open_layout_floorplan_ind
        ,NULL                               AS screened_in_porch_ind
        ,NULL                               AS stainless_steel_appliances_ind
        ,NULL                               AS storm_shelter_ind
        ,NULL                               AS walk_in_closets_ind
        ,NULL                               AS home_warranty_duration
        ,NULL                               AS home_warranty_type
        ,NULL                               AS distressed_ind
        ,NULL                               AS distressed_keywords
        ,NULL                               AS house_canary_URL 
        ,NULL                               AS pictures_url
        ,NULL                               AS seller_1_name
        ,NULL                               AS seller_1_phone
        ,NULL                               AS seller_1_email
        ,NULL                               AS seller_2_name
        ,NULL                               AS seller_2_phone
        ,NULL                               AS seller_2_email
        ,l.etl_inserted_date                AS etl_inserted_date
        ,l.etl_inserted_by                  AS etl_inserted_by
        ,l.is_current                       AS is_current 
     FROM raw_one_off.address_validator AS l 
     JOIN google.clean_address AS c 
       ON c.original_address_id = l.address_full_id 
       AND c.is_processed = true 
     WHERE l.is_current = TRUE 
)
SELECT property_key
        ,formatted_address_id
        ,deal_source
        ,type
        ,subtype
        ,channel
        ,lead_source     
        ,portfolio_tag
        ,address_1
        ,address_2
        ,city
        ,state_code
        ,zip
        ,market
        ,subdivision
        ,community_name
        ,pin
        ,baths
        ,beds
        ,square_footage
        ,year_built
        ,hoa_fee_amt  
        ,hoa_frequency_code
        ,hoa_frequency_multiplier
        ,estimated_hoa_fee
        ,public_remarks
        ,private_remarks
        ,lease_end_date
        ,list_price
        ,list_blind_avm
        ,tenanted_code
        ,in_place_rent
        ,external_id_1   
        ,external_id_2
        ,external_id_3
        ,pool_ind
        ,septic_ind
        ,sewage_ind
        ,floorplan_model
        ,lot_number
        ,ibuyer_comment
        ,property_type
        ,result
        ,backyard_patio_ind
        ,basement_finished_ind
        ,basement_unfinished_ind
        ,carpet_ind
        ,ceiling_fans_ind
        ,fenced_in_yard_ind
        ,fireplace_ind
        ,garbage_disposal_ind
        ,granite_countertops_ind
        ,hardwood_floors_ind
        ,high_ceilings_ind
        ,large_backyard_ind
        ,master_suite_ind
        ,open_layout_floorplan_ind
        ,screened_in_porch_ind
        ,stainless_steel_appliances_ind
        ,storm_shelter_ind
        ,walk_in_closets_ind
        ,home_warranty_duration
        ,home_warranty_type
        ,distressed_ind
        ,distressed_keywords
        ,house_canary_URL 
        ,pictures_url
        ,seller_1_name
        ,seller_1_phone
        ,seller_1_email
        ,seller_2_name
        ,seller_2_phone
        ,seller_2_email
        ,etl_inserted_date
        ,etl_inserted_by
        ,is_current 
FROM CTE 
QUALIFY ROW_NUMBER() OVER (PARTITION BY property_key, deal_source ORDER BY etl_inserted_date desc) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_sat_property_source;