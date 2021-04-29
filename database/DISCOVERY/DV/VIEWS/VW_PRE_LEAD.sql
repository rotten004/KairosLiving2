/*CHANGE*/
CREATE OR REPLACE VIEW dv.vw_pre_lead AS
SELECT l.salesforce_lead_id                         AS "Id",  --doesn't have when we initially send so don't need in this view
       l.lead_key                                   AS "external_lead_id__c",--TBD
       p.property_key                               AS "Unique_ID__c",
       p.formatted_address                          AS "Company",
       c.listing_office_name                        AS "Broker_Company__c",
       c.contact_phone                              AS "Broker_Phone__c",
       utility.fn_first_name(c.contact_name)        AS "FirstName",
       utility.fn_last_name(c.contact_name)         AS "LastName",
       c.contact_phone                              AS "Phone",
       utility.fn_valid_email(c.contact_email)      AS "Email",                         --TBD add backup of lead.seller_email_1
       utility.fn_valid_email(c.contact_email)      AS "Primary_Contact_Email__c",      --TBD add backup of lead.seller_email_1
       c.contact_phone                              AS "Primary_Contact_Phone__c",
       utility.fn_first_name(c.contact_name)        AS "Additional_Broker_First_Name__c",
       utility.fn_last_name(c.contact_name)         AS "Additional_Broker_Last_Name__c",
       c.contact_phone                              AS "Additional_Broker_Phone__c",
       utility.fn_valid_email(c.contact_email)      AS "Additional_Broker_Email__c",    --TBD add backup of lead.seller_email_1
       NULL                                         AS "Additional_Seller_First_Name__c",    --TBD
       NULL                                         AS "Additional_Seller_Last_Name__c",    --TBD
       NULL                                         AS "Additional_Seller_Email__c",    --TBD utility.fn_valid_email(lead.seller_email_1) 
       NULL                                         AS "Additional_Seller_First_Name_2__c",    --TBD
       NULL                                         AS "Additional_Seller_Last_Name_2__c",    --TBD
       NULL                                         AS "Additional_Seller_Email_2__c",  --TBD utility.fn_valid_email(lead.seller_email_2) 
       NULL                                         AS "Seller_Phone__c",                   --TBD
//       p.street_number                              ,       --didn't they want to add these?
//       p.street_name                                ,       --didn't they want to add these?
       p.street_address                             AS "Street",
       p.city                                       AS "City",
       p.state_code                                 AS "State",
       p.county                                     AS "County__c",
       p.zip                                        AS "PostalCode",
       'USA'                                        AS "Country",
       p.latitude                                   AS "Latitude",
       p.longitude                                  AS "Longitude",
       ps.type                                      AS "Type__c",
       ps.subtype                                   AS "Subtype__c",
       ps.lead_source                               AS "Lead_Source__c",
       ps.deal_source                               AS "Deal_Source__c",                --new
       ps.community_name                            AS "Community_Name__c",             --new
       ps.pin                                       AS "Parcel_PIN__c",
       ps.baths                                     AS "Beds__c",
       ps.beds                                      AS "Baths__c",
       ps.square_footage                            AS "Square_Footage__c",
       ps.year_built                                AS "Year_Built__c",
       ps.original_address_id                       AS "Raw_Address__c", 
       ps.hoa_frequency                             AS "HOA_Frequency__C",             --new 
       ps.public_remarks                            AS "Public_Remarks__c", 
       ps.private_remarks                           AS "Private_Remarks__c", 
       ps.lease_end_date                            AS "In_Place_Lease_End_Date__c", 
       ps.list_price                                AS "List_Price__c", 
       ps.tenanted_code                             AS "Tenanted_Yes_No__c",               --check 
       ps.portfolio_tag                             AS "Deal_Name_Portfolio_Tag__c", 
       ps.in_place_rent                             AS "In_Place_Rent__c", 
       ps.external_id_1                             AS "External_ID_1__c", 
       ps.external_id_2                             AS "External_ID_2__c", 
       ps.external_id_3                             AS "External_ID_3__c", 
       ps.floorplan_model                           AS "Floorplan_Model__c",           --new 
       ps.lot_number                                AS "Lot_Number__c",                --new 
       ps.ibuyer_comment                            AS "IBuyer_Comment__c",            --new 
       ps.property_type                             AS "Property_Type__c",             --new 
       ps.backyard_patio_ind                        AS "has_backyard_patio__c",        --new 
       ps.basement_finished_ind                     AS "has_finished_basement__c",     --new 
       ps.basement_unfinished_ind                   AS "has_unfinished_basement__c",   --new 
       ps.carpet_ind                                AS "has_carpet__c",                --new
       ps.ceiling_fans_ind                          AS "has_ceiling_fans__c",          --new 
       ps.fenced_in_yard_ind                        AS "has_fenced_in_yard__c",        --new 
       ps.fireplace_ind                             AS "has_fireplace__c",             --new
       ps.garbage_disposal_ind                      AS "has_garbage_disposal__c",      --new 
       ps.granite_countertops_ind                   AS "has_granite_countertops__c",   --new
       ps.hardwood_floors_ind                       AS "has_hardwood_floors__c",       --new
       ps.high_ceilings_ind                         AS "has_high_ceilings__c",         --new
       ps.large_backyard_ind                        AS "has_large_backyard__c",        --new 
       ps.master_suite_ind                          AS "has_master_suite__c",          --new
       ps.open_layout_floorplan_ind                 AS "has_open_layout_floorplan__c", --new
       ps.screened_in_porch_ind                     AS "has_screened_in_porch__c",     --new
       ps.stainless_steel_appliances_ind            AS "has_stainless_steel_appliances__c", --new 
       ps.storm_shelter_ind                         AS "has_storm_shelter__c",         --new
       ps.walk_in_closets_ind                       AS "has_walk_in_closets__c",       --new
        ps.hoa_fee                                  AS "House_Canary_HOA_Fee__c",       
        ps.hoa_frequency                            AS "House_Canary_HOA_Frequency__c", 
       --ps.home_warranty_duration                    AS "Home_Warranty_Duration__c",               --they still need to rename                         
       ps.home_warranty_type                        AS "Home_Warranty_Type__c",        --new 
//       ps.distressed_ind                            ,             --didn't they want to add this? 
//       ps.distressed_keywords                       ,             --didn't they want to add this?
       --ps.pictures_url                              AS "PhotoURL",                                    --temporary
       ps.house_canary_url                          AS "House_Canary_Link__c", 
       pm.assessment_tax_amt_hc                     AS "House_Canary_Taxes__c", 
       pm.assessment_total_value_ml                 AS "Assessed_Value__c", 
       pm.estimated_value                           AS "Melissa_Value__c", 
       pm.ltv_property_value_lower_amt              AS "House_Canary_Value_Low__c", 
       pm.ltv_property_value_mean_amt               AS "House_Canary_Value__c", 
       pm.ltv_property_value_upper_amt              AS "House_Canary_Value_High__c", 
       pm.rental_lower_amt                          AS "House_Canary_Rent_Low__c", 
       pm.rental_mean_amt                           AS "House_Canary_Rent__c", 
       pm.rental_upper_amt                          AS "House_Canary_Rent_High__c", 
       pm.total_lien_amt                            AS "House_Canary_Debt__c", 
       pm.total_lien_amt                            AS "Debt__c", 
       pm.zestimate_amt                             AS "Zestimate__c", 
       pm.zestimate_offmarket_amt                   AS "Off_Market_Zestimate__c", 
       pm.zestimate_lower_amt                       AS "Zestimate_Low__c", 
       pm.zestimate_upper_amt                       AS "Zestimate_High__c", 
       pm.zestimate_rental_amt                      AS "Zillow_Rent__c", 
       pm.zestimate_rental_lower_amt                AS "Zillow_Rent_Low__c", 
       pm.zestimate_rental_upper_amt                AS "Zillow_Rent_High__c", 
       pm.zillow_offmarket_airport_noise_code       AS "Airport_Noise__c",            --new 
       pm.zillow_offmarket_collateral_analytics     AS "collateral_analytics__c",     --new 
       pm.zillow_offmarket_core_logic               AS "core_logic__c",               --new 
       --pm.fema zone?
       pm.zillow_offmarket_flood_factor_score       AS "Flood_Factor_Score__c",       --new 
       pm.zillow_offmarket_local_noise_code         AS "Local_Noise_Score__c",        --new 
       pm.zillow_offmarket_quantarium               AS "quantarium__c",               --new 
       pm.zillow_offmarket_score_code               AS "Score_Text__c",               --new 
       pm.zillow_offmarket_total_score              AS "Total_Score__c",              --new 
       pm.zillow_offmarket_traffic_noise_code       AS "Traffic_Noise__c",            --new 
       pm.zillow_offmarket_transit_score            AS "Transit_Score__c",            --new 
       pm.zillow_offmarket_walk_score               AS "Walk_Score__c",               --new 

       
     /*** SAT_PROPERTY_DETAILS ***/
//      sat_melissa.INTROOMINFO_BATHCOUNT + (sat_melissa.INTROOMINFO_PARTIALBATHCOUNT * .5), --"Assessment_Baths__c"  --data issues
       pd.bath_total_count_hc                       AS "House_Canary_Baths__c",
       pd.bath_total_count_ml + (0.5 * pd.bath_partial_count_ml) AS "Assessment_Baths__c", 
       pd.bedroom_count_hc                          AS "House_Canary_Beds__c",
       pd.bedroom_count_ml                          AS "Assessment_Beds__c",
       pd.building_square_feet_hc                   AS "House_Canary_Square_Feet__c",
       pd.building_square_feet_ml                   AS "Assessment_Square_Feet__c",
       pd.census_msa_name                           AS "MSA__c",
       pd.census_tract                              AS "House_Canary_Census_Tract__c",
       SUBSTR(pd.census_tract,3,3)                  AS "County_Code__c",
       SUBSTR(pd.census_tract,1,2)                  AS "State_Code__c",
       SUBSTR(pd.census_tract,6)                    AS "Census_Tract_Code__c",
       pd.fema_zone_code                            AS "Fema_Zone__c",
       pd.flood_zone_code                           AS "Flood_Zone__c",
       pd.state_insurance_rate                      AS "State_Insurance_Rate__c",
      
       pd.year_built_hc                             AS "House_Canary_Year_Built__c",
       pd.year_built_ml                             AS "Assessment_Year_Built__c",
       pd.zillow_id                                 AS "Zillow_ID__c",
       pd.zillow_url                                AS "Zillow_Link__c",
       pd.realtor_url                               AS "realtor_url__c",

     /*** FUNCTIONS ***/
       pd.ami_median_income_households              AS "Area_Median_Income__c",
       pd.ami_median_income_households::NUMBER(36,2)/36 AS "Area_Median_Income_Rent__c",            --should we round?
       ps.square_footage * (IFF(ps.type = 'Auction',NVL(pd.rehab_auction_psf,30), NVL(pd.rehab_mls_psf,20))) AS "Rehab_Budget__c",

       pd.est_tract_median_family_income            AS "Census_Tract_Income__c",
       pd.est_tract_median_family_income/36.        AS "Census_Tract_Rent__c",                      --should we round?

       ps.list_blind_avm                            AS "Blind_House_Canary_AVM__c",
       CASE WHEN NVL(pm.zestimate_rental_amt,0) = 0 AND NVL(pm.rental_mean_amt,0) > 0
            THEN IFF(DIV0(NVL(pm.rental_mean_amt,0),(pd.est_tract_median_family_income/3)) <=1,
                     pm.rental_mean_amt,
                     pm.rental_lower_amt)
            WHEN NVL(pm.zestimate_rental_amt,0) > 0 AND NVL(pm.rental_mean_amt,0) > 0
            THEN NVL(pm.zestimate_rental_amt,0) + NVL(pm.rental_mean_amt,0)
//            WHEN NVL(pm.zestimate_rental_amt,0) > 0 AND NVL(pm.rental_mean_amt,0) = 0
//            THEN IIF(NVL(pm.zestimate_rental_amt,0) * (1 + ZILLOW_PREMIUM)) > pd.est_tract_median_family_income, --???
//                     NVL(pm.zestimate_rental_amt,0),
//                     NVL(pm.zestimate_rental_amt,0) * (1 + ZILLOW_PREMIUM)) --???
            ELSE 950 
       END AS "Estimated_Rent__c",
       IFF(NVL(ps.list_price,0) > NVL(pm.estimated_value,0),
	       NVL(ps.list_price,0) * 0.9,
	       NVL(pm.estimated_value,0) * 0.9) * NVL(pd.county_avg,pd.state_tax_rate)	AS "Estimated_Taxes__c",
       NVL(pd.flood_insurance_rate,0.0000) AS "Flood_Insurance_Rate__c",
       CONCAT('https://www.google.com/maps/place/',CONCAT_WS('%20',p.street_address, p.city, p.state_code, CAST(p.zip AS STRING))) AS "Google_Search_Link__c",

       --NVL(ps.hoa_fee,0)  * NVL(HOA_MULTIPLIER,0)                                 AS "Estimated_HOA__c"  --depends on assumptions.HOA_MULTIPLIER which depends on a sat_prop_source field.  we're going to move there.
       
//      ((IFF(NVL(ps.square_footage,0) < 900), 900, ps.square_footage) + "Estimated_Gross_Income__c") 
//       * COALESCE(pd.msa_rate, pd.state_insurance_rate, 0) + NVL(pd.flood_insurance_rate,0) / 100
//       + 125                                                                      AS "Insurance__c"   --Estimated_Gross_Income__c is for Offer
        (NVL(pm.property_value_mean_amt, 0) + NVL(pm.zestimate_amt, 0) + NVL(pm.estimated_value,0)) 
        / IFF(NVL(pm.property_value_mean_amt, 0) + NVL(pm.zestimate_amt, 0) + NVL(pm.estimated_value,0) = 0,
     	      1,
     	      (IFF(pm.zestimate_amt > 0, 1, 0) 
               + IFF(pm.property_value_mean_amt > 0, 1, 0) 
               + IFF(pm.estimated_value > 0, 1, 0)))                                AS "Estimated_ARV__c",

   
      /*** PLACEHOLDERS ***/
        0   AS "Estimated_HOA__c",                  --depends on assumptions.HOA_MULTIPLIER which depends on a sat_prop_source field.  we're going to move there.
        ''  AS "House_Canary_Rent_CMA_Link__c",     --new??
        0   AS "House_Canary_Tax_Year__c",          --new??
        0   AS "Insurance__c",                      --depends on Estimated_Gross_Income__c which is on Offer
        ''  AS "Lead_Date__c",                      --new??
        0   AS "Lot_Size__c",                       --should be on lead??
  

     /*** FIXED VALUES ***/
        0                                           AS "Credit_At_Closing__c",
        true                                        AS "IsUnreadByOwner",
       'Vacant'                                     AS "Owner_Occupied_Yes_No__c",
       '0053h000001nRi9AAE'                         AS "OwnerId",
       IFF(ps.channel='Swift','0123h000000roXCAAY','0123h000000roX2AAI') AS "RecordTypeId",
       'Underwriting'                               AS "Status"

        
        

//       l.salesforce_lead_status,                             --doesn't have when we initially send so don't need in this view
//       p.formatted_address_id,        
//       ps.market                                  , 
//       ps.subdivision                             , 
//       ps.hoa_fee                                 , 
//       ps.pool_ind                                , 
//       ps.septic_ind                              , 
//       ps.sewage_ind                              , 
//       ps.channel,        
//       ps.table_key                               AS "",
//       ps.property_key                            AS "", 
//       ps.formatted_address_id                    AS "", 
//       ps.effective_from_date                     AS "", 
//       ps.effective_to_date                       AS "", 
//       ps.address_1                               AS "", 
//       ps.address_2                               AS "", 
//       ps.city                                    AS "", 
//       ps.state_code                              AS "", 
//       ps.zip                                     AS "", 
//       ps.list_blind_avm                            , 
//       ps.result                                    , 
//       ps.source_name                               , 

//       pm.assessment_apn                            , 
//       pm.assessment_improvements_pct               , 
//       pm.assessment_improvements_value             , 
//       pm.assessment_land_value                     , 
//       pm.assessment_previous_value                 , 
//       pm.assessment_tax_year_hc                    , 
//       pm.assessment_tax_year_ml                    , --? 
//       pm.assessment_total_value_hc                 , 
//       pm.assessment_year_hc                        , 
//       pm.current_liens_info                        , 
//       pm.estimated_value_minimum                   , 
//       pm.estimated_value_maximum                   , 
//       pm.in_default_ind                            , 
//       pm.last_default_date                         , 
//       pm.ltv_as_of_month                           , 
//       pm.ltv_fsd                                   ,
//       pm.ltv_pct_lower_amt                         , 
//       pm.ltv_pct_mean_amt                          , 
//       pm.ltv_pct_upper_amt                         , 
//       pm.ml_confidence_score                       , 
//       pm.ml_valuation_date                         , 
//       pm.property_value_lower_amt                  , 
//       pm.property_value_upper_amt                  , 
//       pm.property_value_mean_amt                   , 
//       pm.rental_fsd                                ,
//       pm.total_equity_lower_amt                    , 
//       pm.total_equity_mean_amt                     , 
//       pm.total_equity_upper_amt                    , 
//       pm.total_monthly_payments                    , 
//       pm.total_notice_ids                          , 
//       pm.zestimate_date                            , 
//       pm.zestimate_foreclosure_amt                 , 
//       pm.zestimate_rental_date                     , 
//       pm.realtor_url                               ,

//       pd.air_conditioning_type                     ,
//       pd.attic_ind                                 ,
//       pd.basement_type                             ,
//       pd.bath_full_count_hc                        ,
//       pd.bath_partial_count_hc                     ,
//       pd.building_count                            ,
//       pd.building_condition_score                  ,
//       pd.building_quality_score                    ,
//       pd.census_block                              ,
//       pd.census_block_group                        ,
//       pd.census_county_name                        ,
//       pd.census_fips                               ,
//       pd.census_msa                                ,
//       pd.census_tribal_land_name                   ,
//       pd.construction_type                         ,
//       pd.exterior_walls_type                       ,
//       pd.fireplace_ind                             ,
//       pd.flood_risk_code                           ,
//       pd.flood_panel_number                        ,
//       pd.garage_car_count                          ,
//       pd.garage_type                               ,
//       pd.heating_fuel_type                         ,
//       pd.heating_system_type                       ,
//       pd.pool_ind                                  ,
//       pd.property_site_acres_count                 ,
//       pd.property_style_type                       ,
//       pd.property_type_code                        ,
//       pd.realtor_url                               ,
//       pd.roof_cover_type                           ,
//       pd.roof_type                                 ,
//       pd.room_count                                ,
//       pd.sewer_type                                ,
//       pd.stories_count                             ,
//       pd.subdivision_name                          ,
//       pd.unit_count                                ,
//       pd.water_delivery_type                       ,
//       pd.zillow_coordinates                        ,
//       pd.zoning_type,                      


  FROM dv.link_lead l
  
  JOIN dv.hub_property p --211,593
       ON p.property_key = l.property_key
  JOIN dv.sat_property_metrics pm
       ON p.property_key = pm.property_key
       AND pm.is_current = true
  JOIN dv.sat_property_details pd
       ON p.property_key = pd.property_key
       AND pd.is_current = true
  JOIN dv.sat_property_source ps
       ON p.property_key = ps.property_key
       AND ps.is_current = true
  
  LEFT JOIN dv.hub_contact c
       ON l.contact_key = c.contact_key      
       
 WHERE ps.type NOT IN ('Address Validator')
   AND l.lead_key IN ('7478b7c65b86139368061626b048c5140a16a838',   --MLS
                      '705ec37c4b222c9581f35a2ac69d4a75df10eba4',   --Auction
                      --'7e4ac9d915a5799affe1ee884c3f89a9de824dcc',   --MLS Existing
                      --'42e4545459f7b1e393c3046ddc8caac61ea4767a',   --Auction Existing
                      --'db7f55ac1c6eb04984b569a9374f229f1f70f8f3',   --Swift Existing
                      'd6038c32dbfd5e9df663d6652554aa39277fa790'    --New Construction
                     )
 QUALIFY ROW_NUMBER() OVER (PARTITION BY l.lead_key ORDER BY ps.etl_inserted_date) = 1
--   AND l.salesforce_lead_id IS NULL
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv.vw_pre_lead;