/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_PROPERTY_HC_LEAD_FEED 
AS
SELECT DISTINCT 
        L.id
        ,L.recorded_at                              AS LEAD_DATE
        ,L.market
        ,COALESCE(C.FORMATTED_ADDRESS, 'UNKNOWN')   AS FORMATTED_ADDRESS
        ,NVL(C.ORIGINAL_ADDRESS_ID, L.id)           AS ORIGINAL_ADDRESS_ID
        ,NVL(C.FORMATTED_ADDRESS_ID, 'UNKNOWN')     AS FORMATTED_ADDRESS_ID
        ,L.subdivision   
        ,C.street_number
        ,C.street_name
        ,L.city
        ,L.state
        ,L.zip
        ,L.county
        ,L.url
        ,L.apn
        ,L.lat
        ,L.lng                                      AS LONG
        ,L.baths
        ,L.beds
        ,L.gla
        ,L.construction_type
        ,L.flood_zone
        ,L.parking_garage_count
        ,L.no_of_stories
        ,L.lot_area
        ,L.pool
        ,L.year_built
        ,L.high_school_score
        ,L.middle_school_score
        ,L.elementary_school_score
        ,L.tax_year
        ,L.tax_amount
        ,L.mls
        ,L.listing_id
        ,L.days_on_market
        ,L.avm
        ,L.fsd
        ,L.rental_avm
        ,L.rental_fsd
        ,L.gross_yield
        ,L.hoa_association
        ,L.hoa_fee
        ,L.hoa_frequency
        ,L.hoa_fee_includes
        ,L.public_remarks
        ,L.septic
        ,L.list_blind_avm
        ,L.private_remarks
        ,L.lc_score_national
        ,L.lc_score_local
        ,L.lc_score_confidence_score
        ,L.list_price
        ,L.most_recent_tax_amount_public
        ,L.most_recent_tax_year_public
        ,L.prior_tax_year_public
        ,L.prior_tax_amount_public
        ,L.prior_tax_year_2_public
        ,L.prior_tax_year_2_amount_public
        ,L.is_distressed
        ,L.distressed_keywords
        ,L.senior_community
        ,L.total_lien
        ,L.last_sale_amount
        ,L.owner
        ,L.last_sale_date
        ,L.projected_annual_tax
        ,L.hoa_association_2
        ,L.hoa_fee_2
        ,L.hoa_frequency_2
        ,L.hoa_fee_includes_2
        ,L.mls_state
        ,L.event_type
        ,CURRENT_TIMESTAMP      AS ETL_INSERTED_DATE
        ,CURRENT_USER()         AS ETL_INSERTED_BY
        ,TRUE                   AS IS_CURRENT 
FROM HOUSECANARY.LEAD_FEED      AS L 
LEFT JOIN GOOGLE.CLEAN_ADDRESS  AS C ON C.ORIGINAL_ADDRESS_ID = L.id AND C.IS_PROCESSED = TRUE 
WHERE L.ADDRESS NOT LIKE '%+-%' AND L.IS_CURRENT = TRUE 
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_PROPERTY_HC_LEAD_FEED 
AS
SELECT DISTINCT 
        L.id
        ,L.recorded_at                  AS LEAD_DATE
        ,L.market
        ,COALESCE(C.formatted_address,CONCAT(L.address, ', ', L.city, ', ', L.state,' ', L.zip), 'UNKNOWN') AS ADDRESS
        ,C.original_address
        ,UPPER(REPLACE(TRIM(REPLACE(COALESCE(C.original_address, C.formatted_address, CONCAT(L.address, ', ', L.city, ', ', L.state, ' ' , L.zip),'UNKNOWN'), ',', '')), ' ', '-')) AS FORMATTED_ADDRESS
        ,L.subdivision                  AS SUBDIVISION
        ,C.street_number
        ,C.street_name
        ,IFNULL(C.city, L.city)         AS CITY
        ,IFNULL(C.state_code, L.state)  AS STATE
        ,IFNULL(C.zip, L.zip)           AS ZIP
        ,IFNULL(C.county, L.county)     AS COUNTY
        ,L.url
        ,L.apn
        ,IFNULL(C.latitude, L.lat)      AS LAT
        ,IFNULL(C.longitude, L.lng)     AS LONG
        ,L.baths
        ,L.beds
        ,L.gla
        ,L.construction_type
        ,L.flood_zone
        ,L.parking_garage_count
        ,L.no_of_stories
        ,L.lot_area
        ,L.pool
        ,L.year_built
        ,L.high_school_score
        ,L.middle_school_score
        ,L.elementary_school_score
        ,L.tax_year
        ,L.tax_amount
        ,L.mls
        ,L.listing_id
        ,L.days_on_market
        ,L.avm
        ,L.fsd
        ,L.rental_avm
        ,L.rental_fsd
        ,L.gross_yield
        ,L.hoa_association
        ,L.hoa_fee
        ,L.hoa_frequency
        ,L.hoa_fee_includes
        ,L.public_remarks
        ,L.septic
        ,L.list_blind_avm
        ,L.private_remarks
        ,L.lc_score_national
        ,L.lc_score_local
        ,L.lc_score_confidence_score
        ,L.list_price
        ,L.most_recent_tax_amount_public
        ,L.most_recent_tax_year_public
        ,L.prior_tax_year_public
        ,L.prior_tax_amount_public
        ,L.prior_tax_year_2_public
        ,L.prior_tax_year_2_amount_public
        ,L.is_distressed
        ,L.distressed_keywords
        ,L.senior_community
        ,L.total_lien
        ,L.last_sale_amount
        ,L.owner
        ,L.last_sale_date
        ,L.projected_annual_tax
        ,L.hoa_association_2
        ,L.hoa_fee_2
        ,L.hoa_frequency_2
        ,L.hoa_fee_includes_2
        ,L.mls_state
        ,L.event_type
        ,CURRENT_TIMESTAMP            AS ETL_INSERTED_DATE
        ,CURRENT_USER()               AS ETL_INSERTED_BY
        ,TRUE                         AS IS_CURRENT 
FROM housecanary.lead_feed      AS L 
LEFT JOIN google.clean_address  AS C 
  ON UPPER(C.original_address) = UPPER(L.id) AND C.is_processed = TRUE
WHERE l.address NOT LIKE '%+-%' AND L.is_current = true 
;