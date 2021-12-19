/*CHANGE*/
CREATE OR REPLACE VIEW dv.vw_pre_lead AS 
SELECT l.salesforce_lead_id                         AS "Id", 
       l.lead_key                                   AS "external_lead_id__c",
       p.property_key                               AS "Unique_ID__c",
       l.contact_key                                AS "Snowflake_Contact_Key__c",
       l.lead_date                                  AS "Lead_Date__c",  
       l.lead_source                                AS "Lead_Source__c",                    
       l.deal_source                                AS "Deal_Source__c",                --new
       REPLACE(l.original_address_id,'-',' ')       AS "Raw_Address__c", 
       split_part("Raw_Address__c",' ',1)           AS "Raw_Street_Number__c",         --new
       REPLACE(p.formatted_address,',','')          AS "Company",
       c.listing_office_name                        AS "Broker_Company__c",
       c.contact_phone                              AS "Broker_Phone__c",
       utility.fn_first_name(c.contact_name)        AS "FirstName",
       COALESCE(CASE 
          WHEN COALESCE(c.contact_name,'UNKNOWN') <> 'UNKNOWN' THEN utility.fn_last_name(c.contact_name)
          WHEN COALESCE(ps.seller_1_name,'UNKNOWN') <> 'UNKNOWN' THEN utility.fn_last_name(ps.seller_1_name)
          ELSE COALESCE(l.lead_source,'UNKNOWN')
       END,'UNKNOWN')                               AS "LastName",
       c.contact_phone                              AS "Phone",
       utility.fn_valid_email(c.contact_email)      AS "Email",                         
       utility.fn_valid_email(c.contact_email)      AS "Primary_Contact_Email__c",      
       c.contact_phone                              AS "Primary_Contact_Phone__c",
       utility.fn_first_name(c.contact_name)        AS "Additional_Broker_First_Name__c",
       utility.fn_last_name(c.contact_name)         AS "Additional_Broker_Last_Name__c",
       c.contact_phone                              AS "Additional_Broker_Phone__c",
       utility.fn_valid_email(c.contact_email)      AS "Additional_Broker_Email__c",      
       utility.fn_first_name(ps.seller_1_name)      AS "Additional_Seller_First_Name__c",    
       utility.fn_last_name(ps.seller_1_name)       AS "Additional_Seller_Last_Name__c",
       utility.fn_valid_email(ps.seller_1_email)    AS "Additional_Seller_Email__c",    
       utility.fn_first_name(ps.seller_2_name)      AS "Additional_Seller_First_Name_2__c",    
       utility.fn_last_name(ps.seller_2_name)       AS "Additional_Seller_Last_Name_2__c",    
       utility.fn_valid_email(ps.seller_2_email)    AS "Additional_Seller_Email_2__c",  
       ps.seller_1_phone                            AS "Seller_Phone__c",                   
       p.street_number                              AS "Street_Number__c",       
       p.street_name                                AS "Street_Name__c",       
       p.street_address                             AS "Street",
       p.city                                       AS "City",
       p.state_code                                 AS "State",
       p.county                                     AS "County__c",
       p.zip                                        AS "PostalCode",
       'USA'                                        AS "Country",
       p.latitude                                   AS "Latitude",
       p.longitude                                  AS "Longitude",

     /*** SAT_PROPERTY_SOURCE ***/
       ps.type                                      AS "Type__c",
       ps.subtype                                   AS "Subtype__c",
       ps.community_name                            AS "Community_Name__c",             --new
       ps.pin                                       AS "Parcel_PIN__c",
       ps.beds                                      AS "Beds__c",
       ps.baths                                     AS "Baths__c",
       ps.square_footage                            AS "Square_Footage__c",
       ps.year_built                                AS "Year_Built__c",
       ps.hoa_frequency_code                        AS "HOA_Frequency__C",             --new 
       ps.public_remarks                            AS "Public_Remarks__c", 
       ps.private_remarks                           AS "Private_Remarks__c", 
       ps.lease_end_date                            AS "In_Place_Lease_End_Date__c", 
       ps.list_price                                AS "List_Price__c", 
       left(ps.tenanted_code,255)                   AS "Tenanted_Yes_No__c",                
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
       ps.hoa_fee_amt                               AS "House_Canary_HOA_Fee__c",       
       ps.hoa_frequency_multiplier                  AS "House_Canary_HOA_Frequency__c", 
       ps.estimated_hoa_fee                         AS "Estimated_HOA__c",
       ps.home_warranty_duration                    AS "Home_Warranty_Duration__c",                                        
       ps.home_warranty_type                        AS "Home_Warranty_Type__c",        --new 
       ps.house_canary_url                          AS "House_Canary_Link__c", 
       ps.list_blind_avm                            AS "Blind_House_Canary_AVM__c",

     /*** SAT_PROPERTY_METRICS ***/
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
       pm.zillow_offmarket_airport_noise_code       AS "Airport_Noise__c",
       pm.zillow_offmarket_collateral_analytics     AS "collateral_analytics__c",
       pm.zillow_offmarket_core_logic               AS "core_logic__c", 
       pm.zillow_offmarket_flood_factor_score       AS "Flood_Factor_Score__c",
       pm.zillow_offmarket_local_noise_code         AS "Local_Noise_Score__c",
       pm.zillow_offmarket_quantarium               AS "quantarium__c",
       pm.zillow_offmarket_score_code               AS "Score_Text__c",
       pm.zillow_offmarket_total_score              AS "Total_Score__c",
       pm.zillow_offmarket_traffic_noise_code       AS "Traffic_Noise__c",
       pm.zillow_offmarket_transit_score            AS "Transit_Score__c",
       pm.zillow_offmarket_walk_score               AS "Walk_Score__c",
       pm.assessment_year_hc                        AS "House_Canary_Tax_Year__c",          
       NVL(pm.estimated_arv,25.00)                  AS "Estimated_ARV__c",
       pm.zestimate_minus_30                        AS "Minus_Thirty_Zestimate__c",
       pm.zestimate_forecast_std_deviation          AS "Forecast_Standard_Deviation__c",
       
     /*** SAT_PROPERTY_DETAILS ***/
       pd.bath_total_count_hc                                       AS "House_Canary_Baths__c",
       pd.bath_total_count_ml + (0.5 * pd.bath_partial_count_ml)    AS "Assessment_Baths__c", 
       pd.bedroom_count_hc                                          AS "House_Canary_Beds__c",
       pd.bedroom_count_ml                                          AS "Assessment_Beds__c",
       pd.building_square_feet_hc                                   AS "House_Canary_Square_Feet__c",
       pd.building_square_feet_ml                                   AS "Assessment_Square_Feet__c",
       pd.msa_name_hc                                               AS "MSA__c",
       pd.tract_hc                                                  AS "House_Canary_Census_Tract__c",
       SUBSTR(pd.tract_hc,3,3)                                      AS "County_Code__c",
       SUBSTR(pd.tract_hc,1,2)                                      AS "State_Code__c",
       SUBSTR(pd.tract_hc,6)                                        AS "Census_Tract_Code__c",
       pd.fema_zone_code                                            AS "Fema_Zone__c",
       pd.flood_zone_code                                           AS "Flood_Zone__c",
       pd.state_insurance_rate                                      AS "State_Insurance_Rate__c",
       pd.year_built_hc                                             AS "House_Canary_Year_Built__c",
       pd.year_built_ml                                             AS "Assessment_Year_Built__c",
       pd.zillow_id                                                 AS "Zillow_ID__c",
       pd.zillow_url                                                AS "Zillow_Link__c",
       pd.realtor_url                                               AS "realtor_url__c",
       pd.lot_size_square_feet_hc                                   AS "Lot_Size__c", 
       pd.ami_median_income_households                              AS "Area_Median_Income__c",
       pd.area_median_income_rent                                   AS "Area_Median_Income_Rent__c",            
       pd.tract_income_hc                                           AS "Census_Tract_Income__c",
       pd.tract_rent_hc                                             AS "Census_Tract_Rent__c",     
       NVL(pm.estimated_rent,1.00)                                  AS "Estimated_Rent__c",
       pd.flood_insurance_rate                                      AS "Flood_Insurance_Rate__c",
       pd.google_search_link                                        AS "Google_Search_Link__c",
       pd.building_square_feet_zp                                   AS "Zillow_Square_Feet__c",
       pd.calculated_square_feet                                    AS "Zillow_Calculated_Square_Feet__c",
       pd.year_built_zp                                             AS "Zillow_Year_Built__c",
       pd.sewer_type_zp                                             AS "Zillow_Sewer_Type__c",
       pd.bedroom_count_zp                                          AS "Zillow_Beds__c",
       pd.bath_total_count_zp                                       AS "Zillow_Baths__c",
       pd.bath_full_count_zp                                        AS "Zillow_Full_Baths__c",
       pd.bath_1Q_count_zp                                          AS "Zillow_Quarter_Baths__c",
       pd.bath_half_count_zp                                        AS "Zillow_Half_Baths__c",
       pd.bath_3Q_count_zp                                          AS "Zillow_Three_Quarter_Baths__c",
       pd.property_quality_zp                                       AS "Zillow_Property_Quality__c",
       pd.property_condition_zp                                     AS "Zillow_Property_Condition__c",
       pd.garage_type_zp                                            AS "Zillow_Garage_Type__c",
       pd.garage_car_count_zp                                       AS "Zillow_Garage_Car_Count__c",
       pd.land_use_desc                                             AS "Zillow_Land_Use__c",
       pd.garage_type_hc                                            AS "House_Canary_Garage_Type__c",
       pd.garage_car_count_hc                                       AS "House_Canary_Garage_Car_Count__c",
       pd.property_quality_hc                                       AS "House_Canary_Property_Quality__c",
       pd.property_condition_hc                                     AS "House_Canary_Property_Condition__c",
       pd.LAST_SALE_AMOUNT                                          AS "House_Canary_Last_Sale_Amount__c",
       pd.LAST_SALE_DATE                                            AS "House_Canary_Last_Sale_Date__c",
       pd.LAST_SALE_GRANTEE_1                                       AS "House_Canary_Last_Sale_Grantee1__c",
       pd.LAST_SALE_GRANTEE_1_FORENAMES                             AS "House_Canary_Last_Sale_Grantee1_Forename__c",
       pd.LAST_SALE_GRANTEE_2                                       AS "House_Canary_Last_Sale_Grantee2__c",
       pd.LAST_SALE_GRANTEE_2_FORENAMES                             AS "House_Canary_Last_Sale_Grantee2_Forename__c",
       pd.LAST_SALE_GRANTOR_1                                       AS "House_Canary_Last_Sale_Grantor1__c",
       pd.LAST_SALE_GRANTOR_1_FORENAMES                             AS "House_Canary_Last_Sale_Grantor1_Forename__c",
       pd.LAST_SALE_GRANTOR_2                                       AS "House_Canary_Last_Sale_Grantor2__c",
       pd.LAST_SALE_GRANTOR_2_FORENAMES                             AS "House_Canary_Last_Sale_Grantor2_Forename__c",
       pd.LAST_SALE_TYPE                                            AS "House_Canary_Last_Sale_Type__c",

     /*** FUNCTIONS ***/
       ps.square_footage * (IFF(ps.type = 'Auction',NVL(pd.rehab_auction_psf_amt,30), NVL(pd.rehab_mls_psf_amt,20)))    AS "Rehab_Budget__c",
       ROUND(IFF(NVL(ps.list_price,0) > NVL(pm.estimated_value,0),
	       NVL(ps.list_price,0) * 0.9,
	       NVL(pm.estimated_value,0) * 0.9) * NVL(pd.county_avg,pd.state_tax_rate),2)	                              AS "Estimated_Taxes__c",

     /*** FIXED VALUES ***/
       0                                                                   AS "Credit_At_Closing__c",
       true                                                                AS "IsUnreadByOwner",
       'Vacant'                                                            AS "Owner_Occupied_Yes_No__c",
       '0053h000001nRi9AAE'                                                AS "OwnerId",
       IFF(ps.channel='Swift','0123h000000roXCAAY','0123h000000roX2AAI')   AS "RecordTypeId",
       'Underwriting'                                                      AS "Status",
       l.etl_inserted_date         --we use this one because it determines if a lead has been updated in this run or not                    

  FROM dv.link_lead l
  
  JOIN dv.hub_property p 
       ON p.property_key = l.property_key
  JOIN dv.sat_property_metrics pm
       ON p.property_key = pm.property_key
       AND pm.is_current = true
  JOIN dv.sat_property_details pd
       ON p.property_key = pd.property_key
       AND pd.is_current = true
  JOIN dv.sat_property_source ps
       ON ps.property_key = p.property_key 
       AND UPPER(ps.deal_source) = UPPER(l.deal_source) 
       AND ps.is_current = true 
       AND UPPER(ps.deal_source) <> 'ADDRESS VALIDATOR'
  LEFT JOIN dv.hub_contact c
       ON l.contact_key = c.contact_key      

   --QUALIFY ROW_NUMBER() OVER (PARTITION BY l.lead_key ORDER BY ps.etl_inserted_date) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv.vw_pre_lead;