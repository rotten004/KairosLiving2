/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SRC_LEADS_OFFERS AS  /* Note that we don't pull the address validator records into this, they only exist in the property tables */
WITH root AS (
    SELECT -- HOUSE CANARY
            c.formatted_address_id
            ,l.id                                                       AS original_address_id 
            ,UPPER(NVL(listing_office_name,'UNKNOWN'))                  AS listing_office_name
            ,UPPER(NVL(NULLIF(TRIM(listing_agent_name),''),'UNKNOWN'))  AS contact_name
            ,UPPER(NVL(listing_agent_phone,'UNKNOWN'))                  AS contact_phone
            ,UPPER(NVL(listing_agent_email,'UNKNOWN'))                  AS contact_emaiL
            ,'House Canary'                                             AS deal_source 
            ,'HOUSE CANARY'                                             AS lead_source  
            ,1                                                          AS accepts_mls_ind
            ,NULL                                                       AS accepts_swift_ind 
            ,NULL                                                       AS accepts_other_ind 
            ,l.etl_inserted_date                                        AS lead_date
            ,l.etl_inserted_date
            ,l.etl_inserted_by
    FROM housecanary.lead_feed AS l
    JOIN google.clean_address  AS c ON c.original_address_id = l.id
    WHERE l.is_current = TRUE AND UPPER(l.mls_state) IN ('ACTIVE', 'MATCHED BUY BOX') 
  
    UNION ALL

    SELECT -- DEAL UPLOAD
            c.formatted_address_id
            ,l.address_full_id                                  AS original_address_id 
            ,UPPER(NVL(agent_company,'UNKNOWN'))                AS listing_office_name
            ,UPPER(NVL(NULLIF(TRIM(agent_name),''),'UNKNOWN'))  AS contact_name
            ,UPPER(NVL(agent_phone,'UNKNOWN'))                  AS contact_phone
            ,UPPER(NVL(agent_email,'UNKNOWN'))                  AS contact_email
            ,'Deal Upload'                                      AS deal_source 
            ,'DEAL UPLOAD'                                      AS lead_source 
            ,NULL                                               AS accepts_mls_ind
            ,NULL                                               AS accepts_swift_ind 
            ,1                                                  AS accepts_other_ind 
            ,l.etl_inserted_date                                AS lead_date
            ,l.etl_inserted_date
            ,l.etl_inserted_by
    FROM raw_one_off.deal_upload  AS l
    JOIN google.clean_address AS c ON c.original_address_id = l.address_full_id
    WHERE l.is_current = TRUE 

    UNION ALL

    SELECT -- SWIFT
            c.formatted_address_id
            ,address_full_id                                        AS original_address_id 
            ,'UNKNOWN'                                              AS listing_office_name
            ,UPPER(NVL(NULLIF(TRIM(seller_name_1),''),'UNKNOWN'))   AS contact_name
            ,UPPER(NVL(NULLIF(TRIM(seller_phone_1),''),'UNKNOWN'))  AS contact_phone
            ,UPPER(NVL(NULLIF(TRIM(seller_email_1),''),'UNKNOWN'))  AS contact_email
            ,'Swift'                                                AS deal_source 
            ,UPPER(source_name)                                     AS lead_source 
            ,NULL                                                   AS accepts_mls_ind
            ,1                                                      AS accepts_swift_ind 
            ,NULL                                                   AS accepts_other_ind 
            ,l.etl_inserted_date                                    AS lead_date
            ,l.etl_inserted_date
            ,l.etl_inserted_by
    FROM dv_stage.vw_src_swift AS l
    JOIN google.clean_address  AS c ON c.original_address_id = l.address_full_id
    WHERE l.is_current = TRUE 
)
, rawLeads AS (
    SELECT SHA1(formatted_address_id)                                                                       AS property_key
            ,UTILITY.FN_BUILD_CONTACT_KEY(listing_office_name, contact_name, contact_phone, contact_email)  AS contact_key  
            ,lead_source 
            ,DATE_TRUNC(DAY, lead_date)::DATE                                                               AS lead_date  
            ,deal_source 
            ,formatted_address_id
            ,original_address_id 
            ,listing_office_name
            ,contact_name
            ,contact_phone
            ,contact_email
            ,accepts_mls_ind::BOOLEAN       AS accepts_mls_ind 
            ,accepts_swift_ind::BOOLEAN     AS accepts_swift_ind 
            ,accepts_other_ind::BOOLEAN     AS accepts_other_ind 
            ,etl_inserted_date
            ,etl_inserted_by
    FROM root
    QUALIFY ROW_NUMBER() OVER (PARTITION BY property_key, contact_key, lead_source ORDER BY etl_inserted_date DESC) = 1
)
, sfl AS (
    SELECT property_key 
            ,contact_key 
            ,lead_source 
            ,lead_date 
            ,id
            ,status

    FROM stage.salesforce_lead
    WHERE is_current = TRUE and isdeleted = false
      AND RecordTypeId NOT IN ('0122h0000007WUWAA2','0123h000000VIukAAG','0122h0000007emFAAQ','0123h000000VJ2PAAW','0122h0000007jc4AAA','0123h000000VJK0')
    QUALIFY ROW_NUMBER() OVER (PARTITION BY property_key, contact_key, lead_source ORDER BY lead_date DESC) = 1
)
,filteredLeads AS (
    SELECT l.property_key
            ,l.contact_key
            ,l.lead_source 
            ,l.lead_date                                                                AS LEAD_DATE_DISC 
            ,sfl.lead_date                                                              AS LEAD_DATE_SF
            ,l.deal_source 
            ,l.formatted_address_id
            ,l.original_address_id 
            ,l.listing_office_name
            ,l.contact_name
            ,l.contact_phone
            ,l.contact_email
            ,l.accepts_mls_ind
            ,l.accepts_swift_ind 
            ,l.accepts_other_ind 
            ,sfl.id
            ,sfl.status
            ,l.etl_inserted_date
            ,l.etl_inserted_by
            ,IFF(sfl.id IS NOT NULL AND UPPER(sfl.status) IN ('UNDERWRITING','PRE-UNDERWRITING','APPROVAL'), TRUE, FALSE)  AS LEAD_IS_ACTIVE
            ,IFF(sfl.id IS NOT NULL AND UPPER(sfl.status) IN ('CONVERTED','REJECTED') AND DATEDIFF(day, NVL(sfl.lead_date,'2020-01-01'), l.lead_date) > 120, TRUE, FALSE) 
                                                                                                        AS CONV_IS_OLD 
    FROM rawLeads AS l 
    LEFT JOIN sfl ON sfl.property_key = l.property_key AND sfl.contact_key = l.contact_key AND sfl.lead_source = l.lead_source 
)
, potentialLeads AS (
    SELECT l.property_key 
            ,l.contact_key
            ,l.lead_source 
            ,IFF(l.LEAD_IS_ACTIVE = TRUE, l.LEAD_DATE_SF, l.LEAD_DATE_DISC) AS lead_date 
            ,l.deal_source 
            ,l.formatted_address_id
            ,l.original_address_id 
            ,l.listing_office_name
            ,l.contact_name 
            ,l.contact_phone 
            ,l.contact_email
            ,l.accepts_mls_ind
            ,l.accepts_swift_ind 
            ,l.accepts_other_ind 
            ,IFF(l.LEAD_IS_ACTIVE = TRUE, l.id, NULL)                       AS salesforce_lead_id  
            ,IFF(l.LEAD_IS_ACTIVE = TRUE, l.status, NULL)                   AS salesforce_lead_status  
            ,p.zip
            ,NVL(NULLIF(s.baths,0),GREATEST(NVL(d.bath_total_count_hc,0),NVL(d.bath_total_count_zp,0),NVL(d.bath_total_count_ml,0)))                        AS calc_baths
            ,NVL(NULLIF(s.beds,0),GREATEST(NVL(d.bedroom_count_hc,0),NVL(d.bedroom_count_zp,0),NVL(d.bedroom_count_ml,0)))                                  AS calc_beds
            ,NVL(d.garage_car_count_hc, d.garage_car_count_zp)                                                                                              AS calc_garage_car_count 
            ,COALESCE(s.pool_ind, d.pool_ind_hc, d.pool_ind_zp)                                                                                             AS calc_pool_ind
            ,GREATEST(NVL(d.lot_size_square_feet_hc,0),NVL(d.lot_size_square_feet_zp,0))                                                                    AS calc_lot_size 
            ,NVL(NULLIF(s.square_footage,0),GREATEST(NVL(d.building_square_feet_hc,0),NVL(d.building_square_feet_zp,0),NVL(d.building_square_feet_ml,0)))   AS calc_square_feet
            ,NVL(d.water_delivery_type_hc, d.water_delivery_type_zp)                                                                                        AS calc_water_delivery_type 
            ,NVL(s.year_built,GREATEST(NVL(d.year_built_hc,0),NVL(d.year_built_zp,0),NVL(d.year_built_ml,0)))                                               AS calc_year_built
            ,d.ami_median_income_households
            ,m.estimated_arv
            ,m.estimated_rent
            ,d.flood_zone_code
            ,s.list_price
            ,s.property_type
            ,m.property_value_mean_amt
            ,m.rental_mean_amt
            ,s.septic_ind
            ,m.zestimate_amt
            ,m.zestimate_rental_amt
            ,l.etl_inserted_date 
            ,l.etl_inserted_by 
    FROM filteredLeads           AS l 
    JOIN dv.hub_property         AS p ON l.property_key = p.property_key
    JOIN dv.sat_property_details AS d ON d.property_key = p.property_key AND d.is_current = TRUE
    JOIN dv.sat_property_metrics AS m ON m.property_key = p.property_key AND m.is_current = TRUE
    JOIN dv.sat_property_source  AS s ON s.property_key = p.property_key AND s.is_current = TRUE AND UPPER(s.deal_source) = UPPER(l.deal_source) 
    LEFT JOIN dv.hub_contact     AS c ON l.contact_key = c.contact_key     
    WHERE l.id IS NULL OR l.LEAD_IS_ACTIVE = TRUE OR l.CONV_IS_OLD = TRUE 
)
, buyers AS (
    SELECT b.buyer_name
            ,b.buyer_type
            ,b.accepts_mls_ind
            ,b.accepts_swift_ind 
            ,b.accepts_other_ind 
            ,f.*
    FROM dv.hub_buyer AS b
    LEFT JOIN dv.sat_buyer_filters AS f ON f.buyer_key = b.buyer_key AND f.is_current = TRUE AND f.is_active = TRUE 
)
, AllLinkOffers AS (
    SELECT l.property_key 
            ,l.contact_key
            ,l.lead_source 
            ,l.lead_date 
            ,l.deal_source 
            ,l.formatted_address_id
            ,l.original_address_id 
            ,l.listing_office_name
            ,l.contact_name 
            ,l.contact_phone 
            ,l.contact_email
            ,l.accepts_mls_ind
            ,l.accepts_swift_ind 
            ,l.accepts_other_ind 
            ,l.salesforce_lead_id  
            ,l.salesforce_lead_status 
            ,b.buyer_key 
            ,b.buyer_id 
            ,b.buyer_name 
            ,b.buyer_type 
            ,IFF((NULLIF(l.ami_median_income_households,0) IS NULL OR l.ami_median_income_households BETWEEN b.ami_min AND b.ami_max), TRUE, FALSE)     AS passed_ami_median_ind 
            ,IFF((NULLIF(l.property_value_mean_amt,0) IS NULL OR l.property_value_mean_amt BETWEEN b.hc_val_min AND b.hc_val_max), TRUE, FALSE)         AS passed_assessment_total_ind 
            ,IFF((NULLIF(l.calc_baths,0) IS NULL OR l.calc_baths BETWEEN b.baths_min AND b.baths_max), TRUE, FALSE)                                     AS passed_baths_ind 
            ,IFF((NULLIF(l.calc_beds,0) IS NULL OR l.calc_beds BETWEEN b.beds_min AND b.beds_max), TRUE, FALSE)                                         AS passed_beds_ind 
            ,IFF((NVL(b.exclude_condo,false) = false OR UPPER(NVL(l.property_type,'xxx')) <> 'CONDOMINIUM'), TRUE, FALSE)                               AS passed_condo_ind
            ,IFF((NVL(b.exclude_duplex,false) = false OR UPPER(NVL(l.property_type,'xxx')) <> 'MULTI FAMILY'), TRUE, FALSE)                             AS passed_duplex_ind
            ,IFF((NULLIF(l.estimated_arv,0) IS NULL OR l.estimated_arv BETWEEN b.avg_avm_min AND b.avg_avm_max), TRUE, FALSE)                           AS passed_estimated_arv_ind 
            ,IFF((NULLIF(l.estimated_rent,0) IS NULL OR l.estimated_rent BETWEEN b.avg_avm_rent_min AND b.avg_avm_rent_max), TRUE, FALSE)               AS passed_estimated_rent_ind 
            ,IFF((NVL(b.exclude_flood_zone,false) = false OR l.flood_zone_code::STRING LIKE '%A%'), TRUE, FALSE)                                        AS passed_flood_zone_ind 
            ,IFF((NULLIF(l.calc_garage_car_count,0) IS NULL OR l.calc_garage_car_count BETWEEN b.garage_spots_min AND b.garage_spots_max), TRUE, FALSE) AS passed_garage_cars_ind 
            ,IFF((NULLIF(l.list_price,0) IS NULL OR l.list_price BETWEEN b.purchase_price_min AND b.purchase_price_max), TRUE, FALSE)                   AS passed_list_price_ind 
            ,IFF((NULLIF(l.calc_lot_size,0) IS NULL OR l.calc_lot_size BETWEEN b.lot_size_min AND b.lot_size_max), TRUE, FALSE)                         AS passed_lot_size_ind 
            ,IFF((NVL(b.exclude_pool,false) = false OR NVL(l.calc_pool_ind,false) = false), TRUE, FALSE)                                                AS passed_pool_ind 
            ,IFF((NULLIF(l.rental_mean_amt,0) IS NULL OR l.rental_mean_amt BETWEEN b.hc_rent_min AND b.hc_rent_max), TRUE, FALSE)                       AS passed_rental_mean_ind 
            ,IFF((NVL(b.exclude_septic,false) = false OR NVL(l.septic_ind,false) = false), TRUE, FALSE)                                                 AS passed_septic_ind
            ,IFF((NULLIF(l.calc_square_feet,0) IS NULL OR l.calc_square_feet BETWEEN b.sq_ft_min AND b.sq_ft_max), TRUE, FALSE)                         AS passed_square_ft_ind 
            ,IFF((NVL(b.exclude_townhome,false) = false OR UPPER(NVL(l.property_type,'xxx')) <> 'TOWNHOME'), TRUE, FALSE)                               AS passed_townhome_ind
            ,IFF((NVL(b.exclude_well,false) = false OR UPPER(NVL(l.calc_water_delivery_type,'xxx')) <> 'WELL'), TRUE, FALSE)                            AS passed_well_ind 
            ,IFF((NULLIF(l.calc_year_built,0) IS NULL OR l.calc_year_built BETWEEN b.yr_built_min AND b.yr_built_max), TRUE, FALSE)                     AS passed_year_built_ind 
            ,IFF((NULLIF(l.zestimate_amt,0) IS NULL OR l.zestimate_amt BETWEEN b.zestimate_min AND b.zestimate_max), TRUE, FALSE)                       AS passed_zestimate_amt_ind 
            ,IFF((NULLIF(l.zestimate_rental_amt,0) IS NULL OR l.zestimate_rental_amt BETWEEN b.z_rent_min AND b.z_rent_max), TRUE, FALSE)               AS passed_zestimate_rental_ind 
            ,IFF(passed_ami_median_ind = TRUE  
                    AND passed_assessment_total_ind = TRUE  
                    AND passed_baths_ind = TRUE 
                    AND passed_beds_ind = TRUE 
                    AND passed_condo_ind = TRUE 
                    AND passed_duplex_ind = TRUE 
                    AND passed_estimated_arv_ind = TRUE  
                    AND passed_estimated_rent_ind = TRUE  
                    AND passed_flood_zone_ind = TRUE
                    AND passed_garage_cars_ind = TRUE  
                    AND passed_list_price_ind = TRUE  
                    AND passed_lot_size_ind = TRUE 
                    AND passed_pool_ind = TRUE  
                    AND passed_rental_mean_ind = TRUE  
                    AND passed_septic_ind = TRUE 
                    AND passed_square_ft_ind = TRUE 
                    AND passed_townhome_ind = TRUE 
                    AND passed_well_ind = TRUE  
                    AND passed_year_built_ind = TRUE 
                    AND passed_zestimate_amt_ind = TRUE  
                    AND passed_zestimate_rental_ind = TRUE  
                                                     , TRUE, FALSE) AS passed_filters_ind  
            ,IFF(z.zip IS NOT NULL, TRUE, FALSE)                    AS zip_match_ind 
            ,l.etl_inserted_date 
            ,l.etl_inserted_by
    FROM potentialLeads              AS l 
    LEFT JOIN buyers                 AS b ON b.accepts_mls_ind = l.accepts_mls_ind OR b.accepts_swift_ind = l.accepts_swift_ind OR b.accepts_other_ind = l.accepts_other_ind 
    LEFT JOIN dv.sat_buyer_zip_codes AS z ON b.buyer_key = z.buyer_key AND l.zip = z.zip AND z.is_current = TRUE AND z.is_active = TRUE 
)
SELECT * 
        ,CASE WHEN accepts_mls_ind   = TRUE AND zip_match_ind = TRUE AND passed_filters_ind = TRUE   THEN TRUE 
              WHEN accepts_swift_ind = TRUE AND zip_match_ind = TRUE AND passed_filters_ind = TRUE   THEN TRUE 
              WHEN accepts_other_ind = TRUE                                                          THEN TRUE 
              ELSE FALSE END                                       AS SEND_LEAD_IND 
        ,CASE WHEN accepts_mls_ind   = TRUE AND zip_match_ind = TRUE AND passed_filters_ind = TRUE   THEN TRUE 
              WHEN accepts_swift_ind = TRUE AND zip_match_ind = TRUE AND passed_filters_ind = TRUE   THEN TRUE 
              WHEN accepts_other_ind = TRUE                                                          THEN TRUE 
              ELSE FALSE END                                       AS SEND_OFFER_IND 
FROM AllLinkOffers 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DV_STAGE.VW_SRC_LEADS_OFFERS;