/*CHANGE*/ 
drop view if exists dv_stage.vw_sat_lead;
drop view if exists dv_stage.vw_sat_salesforce_lead;

CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_LEAD_SALESFORCE AS 
SELECT LEAD_KEY
        ,PROPERTY_KEY
        ,CONTACT_KEY
        ,LEAD_SOURCE 
        ,LEAD_DATE
        ,ID 
        ,Additional_Broker_Email__c
        ,Additional_Broker_First_Name__c
        ,Additional_Broker_Last_Name__c	
        ,Additional_Broker_Phone__c	
        ,Additional_Seller_Email__c	
        ,Additional_Seller_Email_2__c	
        ,Additional_Seller_First_Name__c	
        ,Additional_Seller_First_Name_2__c	
        ,Additional_Seller_Last_Name__c	
        ,Additional_Seller_Last_Name_2__c	
        ,Additional_Seller_Phone__c	
        ,Additional_Seller_Phone_2__c	
        ,Address__c	
        ,AddressFormula__c	
        ,Airport_Noise__c	
        ,AMI_Rent_Variance__c	
        ,Approval_Comments__c	
        ,Area_Median_Income__c	
        ,Area_Median_Income_Rent__c	
        ,Assessed_Value__c	
        ,Assessment_Baths__c	
        ,Assessment_Beds__c	
        ,Assessment_Square_Feet__c	
        ,Assessment_Year_Built__c	
        ,AVM_Standard_Deviation__c	
        ,AVM_Variance_Check__c	
        ,Baths__c	
        ,Beds__c	
        ,Best_and_Final_Price__c	
        ,Blind_House_Canary_AVM__c	
        ,Broker_Company__c	
        ,Broker_Name__c	
        ,Broker_Phone__c	
        ,Census_Tract_Code__c	
        ,Census_Tract_Income__c	
        ,Census_Tract_Rent__c	
        ,City	
        ,City__c	
        ,City_Formula__c	
        ,Closing_Date__c	
        ,Closing_date_formula__c	
        ,Collateral_analytics__c	
        ,Community_Name__c	
        ,Company	
        ,Construction_Estimate__c	
        ,Contract_Expiration_Date__c	
        ,Core_logic__c	
        ,Counter_Offer_Price__c	
        ,Country	
        ,County__c	
        ,County_Code__c	
        ,CreatedById	
        ,Credit_at_Closing__c	
        ,Deal_Name_Portfolio_Tag__c	
        ,Deal_Source__c	
        ,Debt__c	
        ,Discount_at_Max_Bid__c	
        ,Dual_Track__c	
        ,Email	
        ,Estimated_ARV__c	
        ,Estimated_As_Is_Value__c	
        ,Estimated_HOA__c	
        ,Estimated_Rent__c	
        ,Estimated_Taxes__c	
        ,External_ID_1__c	
        ,External_ID_2__c	
        ,External_ID_3__c	
        ,External_lead_id__c	
        ,Fema_Zone__c	
        ,FirstName	
        ,Flood_Factor_Score__c	
        ,Flood_Insurance_Rate__c	
        ,Flood_Zone__c	
        ,Floorplan_Model__c	
        ,GeocodeAccuracy	
        ,Google_Maps_URL__c	
        ,Google_Search_Link__c	
        ,Has_backyard_patio__c	
        ,Has_carpet__c	
        ,Has_ceiling_fans__c	
        ,Has_fenced_in_yard__c	
        ,Has_finished_basement__c	
        ,Has_fireplace__c	
        ,Has_garbage_disposal__c	
        ,Has_granite_countertops__c	
        ,Has_hardwood_floors__c	
        ,Has_high_ceilings__c	
        ,Has_large_backyard__c	
        ,Has_master_suite__c	
        ,Has_open_layout_floorplan__c	
        ,Has_screened_in_porch__c	
        ,Has_stainless_steel_appliances__c	
        ,Has_storm_shelter__c	
        ,Has_unfinished_basement__c	
        ,Has_walk_in_closets__c	
        ,HOA_Frequency__c	
        ,HOA_Input_Annual__c	
        ,Home_Warranty_Duration__c	
        ,Home_Warranty_Type__c	
        ,House_Canary_Baths__c	
        ,House_Canary_Beds__c	
        ,House_Canary_Census_Tract__c	
        ,House_Canary_Debt__c	
        ,House_Canary_HOA_Fee__c	
        ,House_Canary_HOA_Frequency__c	
        ,House_Canary_Link__c	
        ,House_Canary_Rent__c	
        ,House_Canary_Rent_CMA_Link__c	
        ,House_Canary_Rent_High__c	
        ,House_Canary_Rent_Low__c	
        ,House_Canary_Rent_Std_Dev__c	
        ,House_Canary_Square_Feet__c	
        ,House_Canary_Standard_Deviation__c	
        ,House_Canary_Tax_Year__c	
        ,House_Canary_Taxes__c	
        ,House_Canary_Value__c	
        ,House_Canary_Value_High__c	
        ,House_Canary_Value_Low__c	
        ,House_Canary_Year_Built__c	
        ,iBuyer_Comment__c	
        ,In_Place_Lease_End_Date__c	
        ,In_Place_Rent__c	
        ,Inspection_Diligence_Objection_Date__c	
	    ,IsDeleted								
        ,isPortfolioLead__c	
        ,Jigsaw	
        ,Landing_URL__c	
        ,LastModifiedById	
        ,LastName	
        ,Latitude	
        ,Lead_Date__c	
        ,Lead_Source__c	
        ,LeadID__c	
        ,LeadSource	
        ,Libor_Rate__c	
        ,List_Price__c	
        ,Local_Noise_Score__c	
        ,Longitude	
        ,Lot_Number__c	
        ,Lot_Size__c	
        ,Melissa_Value__c	
        ,MSA__c	
        ,Name	
        ,NumberOfEmployees	
        ,Off_Market_Zestimate__c	
        ,Opportunityflag__c	
        ,Owner_Occupied_Yes_No__c	
        ,OwnerId	
        ,Parcel_PIN__c	
        ,Phone	
        ,PhotoUrl	
        ,Portfolio__c	
        ,PostalCode	
        ,Pre_Opportunity_Offer_Amount__c	
        ,Primary_Contact_Email__c	
        ,Primary_Contact_Phone__c	
        ,Private_Remarks__c	
        ,Property_Type__c	
        ,Public_Remarks__c	
        ,Quantarium__c	
        ,Rating	
        ,Raw_Address__c	
	    ,Raw_Street_Number__c					
        ,Ready_for_Offer__c	
        ,Realtor_URL__c	
        ,RecordTypeId	
        ,Referral_URL__c	
        ,Rehab_Budget__c	
        ,Rent_AVM_Standard_Deviation__c	
        ,Rent_Comp_1__c	
        ,Rent_Comp_1_Comments__c	
        ,Rent_Comp_2__c	
        ,Rent_Comp_2_Comments__c	
        ,Rent_Comp_3__c	
        ,Rent_Comp_3_Comments__c	
        ,Rent_Input__c	
        ,Reprocess_Date__c	
        ,Restricted_Source__c	
        ,Score_Text__c	
        ,Seller_Name__c	
        ,seller_name_full__c	
        ,Seller_Phone__c	
        ,smagicinteract__SMSOptOut__c	
        ,Square_Footage__c	
        ,Start_Date__c	
        ,State	
        ,State__c	
        ,State_Code__c	
        ,State_Insurance_Rate__c	
        ,stateformula__c	
        ,Status	
        ,Street	
        ,Street_Number__c	
        ,Street_Name__c	
        ,Subtype__c	
        ,Survey_Diligence_Objection_Date__c	
        ,Tax_Input__c	
        ,Tenanted_Yes_No__c	
        ,Title	
        ,Title_Company__c	
        ,Title_Diligence_Objection_Date__c	
        ,Title_Email__c	
        ,Total_Score__c	
        ,Traffic_Noise__c	
        ,Transit_Score__c	
        ,Type__c	
        ,Unique_ID__c	
        ,Value_Comp_1__c	
        ,Value_Comp_1_Comments__c	
        ,Value_Comp_2__c	
        ,Value_Comp_2_Comments__c	
        ,Value_Comp_3__c	
        ,Value_Comp_3_Comments__c	
        ,Value_Input__c	
        ,Walk_Score__c	
        ,Website	
        ,Year_Built__c	
        ,Zestimate__c	
        ,Zestimate_High__c	
        ,Zestimate_Low__c	
        ,Zillow_ID__c	
        ,Zillow_Link__c	
        ,Zillow_Rent__c	
        ,Zillow_Rent_High__c	
        ,Zillow_Rent_Low__c	
        ,Zillow_Rent_Standard_Deviation__c
        ,Zillow_Standard_Deviation__c	
        ,Zip__c	
        ,Zipformula__c	
        ,'SALESFORCE'                           AS SOURCE_NAME 
        ,ETL_INSERTED_DATE
        ,ETL_INSERTED_BY
        ,IS_CURRENT
FROM SALESFORCE.LEAD 
WHERE IS_CURRENT = TRUE
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_lead_SALESFORCE AS  
/*
WITH combos AS (
    SELECT unique_id__c, contact_key, lead_date__c, id 
    FROM salesforce.lead 
    WHERE is_current = true 
    QUALIFY ROW_NUMBER() OVER (PARTITION BY unique_id__c, CONTACT_KEY, lead_date__c, id ORDER BY etl_inserted_date) = 1
)
*/
SELECT          external_lead_id__c                  AS lead_key,
                unique_id__c                         AS property_key,
                CONTACT_KEY,
                lead_date__c, 
                id, 
                name, 
                recordtypeid                           AS record_type_id, 
                title, 
                company, 
                street, 
                city, 
                state, 
                postalcode                             AS postal_code, 
                country, 
                latitude, 
                longitude, 
                phone, 
                email, 
                website, 
                photourl                               AS photo_url, 
                leadsource                             AS lead_source, 
                status, 
                rating, 
                numberofemployees, 
                ownerid                                AS owner_id, 
                createdbyid                            AS created_by_id, 
                lastmodifiedbyid                       AS last_modified_by_id, 
                jigsaw, 
                type__c                                AS type_c, 
                subtype__c                             AS subtype_c, 
                unique_id__c                           AS unique_id_c, 
                beds__c                                AS beds_c, 
                baths__c                               AS baths_c, 
                additional_seller_first_name__c        AS additional_seller_first_name_c, 
                additional_seller_last_name__c         AS additional_seller_last_name_c, 
                additional_seller_first_name_2__c      AS additional_seller_first_name_2_c, 
                additional_seller_last_name_2__c       AS additional_seller_last_name_2_c, 
                additional_broker_first_name__c        AS additional_broker_first_name_c, 
                additional_broker_last_name__c         AS additional_broker_last_name_c, 
                lead_source__c                         AS lead_source_c, 
                estimated_arv__c                       AS estimated_arv_c,                          --?
                estimated_as_is_value__c               AS estimated_as_is_value_c,                  --?
                estimated_taxes__c                     AS estimated_taxes_c, 
                estimated_hoa__c                       AS estimated_hoa_c, 
                counter_offer_price__c                 AS counter_offer_price_c,                    --?
                best_and_final_price__c                AS best_and_final_price_c,                   --?
                title_company__c                       AS title_company_c, 
                parcel_pin__c                          AS parcel_pin_c, 
                square_footage__c                      AS square_footage_c, 
                tenanted_yes_no__c                     AS tenanted_yes_no_c, 
                owner_occupied_yes_no__c               AS owner_occupied_yes_no_c, 
                title_diligence_objection_date__c      AS title_diligence_objection_date_c, 
                inspection_diligence_objection_date__c AS inspection_diligence_objection_date_c,
                survey_diligence_objection_date__c     AS survey_diligence_objection_date_c, 
                contract_expiration_date__c            AS contract_expiration_date_c, 
                closing_date__c                        AS closing_date_c, 
                pre_opportunity_offer_amount__c        AS pre_opportunity_offer_amount_c, 
                landing_url__c                         AS landing_url_c, 
                referral_url__c                        AS referral_url_c, 
                debt__c                                AS debt_c, 
                rent_comp_1__c                         AS rent_comp_1_c, 
                rent_comp_1_comments__c                AS rent_comp_1_comments_c, 
                rent_comp_2__c                         AS rent_comp_2_c, 
                rent_comp_2_comments__c                AS rent_comp_2_comments_c, 
                rent_comp_3__c                         AS rent_comp_3_c, 
                rent_comp_3_comments__c                AS rent_comp_3_comments_c, 
                rent_input__c                          AS rent_input_c, 
                value_comp_1__c                        AS value_comp_1_c, 
                value_comp_1_comments__c               AS value_comp_1_comments_c, 
                value_comp_2__c                        AS value_comp_2_c, 
                value_comp_2_comments__c               AS value_comp_2_comments_c, 
                value_comp_3__c                        AS value_comp_3_c, 
                value_comp_3_comments__c               AS value_comp_3_comments_c, 
                value_input__c                         AS value_input_c, 
                zestimate__c                           AS zestimate_c, 
                house_canary_value__c                  AS house_canary_value_c, 
                melissa_value__c                       AS melissa_value_c, 
                zillow_rent__c                         AS zillow_rent_c, 
                house_canary_rent__c                   AS house_canary_rent_c, 
                construction_estimate__c               AS construction_estimate_c, 
                list_price__c                          AS list_price_c, 
                approval_comments__c                   AS approval_comments_c, 
                zillow_link__c                         AS zillow_link_c, 
                house_canary_link__c                   AS house_canary_link_c, 
                google_search_link__c                  AS google_search_link_c, 
                dual_track__c                          AS dual_track_c, 
                restricted_source__c                   AS restricted_source_c, 
                area_median_income__c                  AS area_median_income_c, 
                area_median_income_rent__c             AS area_median_income_rent_c, 
                portfolio__c                           AS portfolio_c, 
                additional_broker_email__c             AS additional_broker_email_c, 
                additional_seller_email__c             AS additional_seller_email_c, 
                additional_seller_email_2__c           AS additional_seller_email_2_c, 
                primary_contact_email__c               AS primary_contact_email_c, 
                title_email__c                         AS title_email_c, 
                additional_broker_phone__c             AS additional_broker_phone_c, 
                additional_seller_phone__c             AS additional_seller_phone_c, 
                additional_seller_phone_2__c           AS additional_seller_phone_2_c, 
                primary_contact_phone__c               AS primary_contact_phone_c, 
                ready_for_offer__c                     AS ready_for_offer_c, 
                county__c                              AS county_c, 
                opportunityflag__c                     AS opportunityflag_c, 
                state__c                               AS state_c, 
                address__c                             AS address_c, 
                zip__c                                 AS zip_c, 
                city__c                                AS city_c, 
                stateformula__c                        AS stateformula_c, 
                zipformula__c                          AS zipformula_c, 
                city_formula__c                        AS city_formula_c, 
                msa__c                                 AS msa_c, 
                in_place_lease_end_date__c             AS in_place_lease_end_date_c, 
                in_place_rent__c                       AS in_place_rent_c, 
                rehab_budget__c                        AS rehab_budget_c, 
                zillow_id__c                           AS zillow_id_c, 
                house_canary_taxes__c                  AS house_canary_taxes_c, 
                off_market_zestimate__c                AS off_market_zestimate_c, 
                blind_house_canary_avm__c              AS blind_house_canary_avm_c, 
                zestimate_low__c                       AS zestimate_low_c, 
                zestimate_high__c                      AS zestimate_high_c, 
                house_canary_value_low__c              AS house_canary_value_low_c, 
                house_canary_value_high__c             AS house_canary_value_high_c, 
                zillow_rent_low__c                     AS zillow_rent_low_c, 
                zillow_rent_high__c                    AS zillow_rent_high_c, 
                house_canary_rent_low__c               AS house_canary_rent_low_c, 
                house_canary_rent_high__c              AS house_canary_rent_high_c, 
                tax_input__c                           AS tax_input_c, 
                hoa_input_annual__c                    AS hoa_input_annual_c, 
                public_remarks__c                      AS public_remarks_c, 
                private_remarks__c                     AS private_remarks_c, 
                broker_company__c                      AS broker_company_c, 
                broker_phone__c                        AS broker_phone_c, 
                seller_phone__c                        AS seller_phone_c, 
                deal_name_portfolio_tag__c             AS deal_name_portfolio_tag_c, 
                ami_rent_variance__c                   AS ami_rent_variance_c, 
                census_tract_income__c                 AS census_tract_income_c, 
                census_tract_rent__c                   AS census_tract_rent_c, 
                zillow_standard_deviation__c           AS zillow_standard_deviation_c, 
                house_canary_standard_deviation__c     AS house_canary_standard_deviation_c, 
                zillow_rent_standard_deviation__c      AS zillow_rent_standard_deviation_c, 
                house_canary_rent_std_dev__c           AS house_canary_rent_std_dev_c, 
                flood_zone__c                          AS flood_zone_c, 
                house_canary_beds__c                   AS house_canary_beds_c, 
                house_canary_baths__c                  AS house_canary_baths_c, 
                house_canary_square_feet__c            AS house_canary_square_feet_c, 
                house_canary_year_built__c             AS house_canary_year_built_c, 
                house_canary_census_tract__c           AS house_canary_census_tract_c, 
                state_code__c                          AS state_code_c, 
                county_code__c                         AS county_code_c, 
                census_tract_code__c                   AS census_tract_code_c, 
                house_canary_debt__c                   AS house_canary_debt_c, 
                lot_size__c                            AS lot_size_c, 
                assessed_value__c                      AS assessed_value_c, 
                addressformula__c                      AS addressformula_c, 
                external_id_1__c                       AS external_id_1_c, 
                external_id_2__c                       AS external_id_2_c, 
                external_id_3__c                       AS external_id_3_c, 
                google_maps_url__c                     AS google_maps_url_c, 
                house_canary_rent_cma_link__c          AS house_canary_rent_cma_link_c, 
                house_canary_hoa_fee__c                AS house_canary_hoa_fee_c, 
                house_canary_hoa_frequency__c          AS house_canary_hoa_frequency_c, 
                estimated_rent__c                      AS estimated_rent_c, 
                assessment_baths__c                    AS assessment_baths_c, 
                assessment_beds__c                     AS assessment_beds_c, 
                assessment_square_feet__c              AS assessment_square_feet_c, 
                assessment_year_built__c               AS assessment_year_built_c, 
                raw_address__c                         AS raw_address_c, 
                year_built__c                          AS year_built_c, 
                libor_rate__c                          AS libor_rate_c, 
                reprocess_date__c                      AS reprocess_date_c, 
                
                'SALESFORCE'                           AS source_name,
                etl_inserted_date,
                CURRENT_USER()                         AS etl_inserted_by, 
                is_current                             AS is_current 
FROM salesforce.lead 
WHERE UPPER(unique_id__c) NOT LIKE '%PARENTLEAD' AND IS_CURRENT = TRUE 
--QUALIFY ROW_NUMBER() OVER (PARTITION BY property_key, contact_key ORDER BY etl_inserted_date DESC) = 1
; 