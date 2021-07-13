/*CHANGE*/
DELETE FROM etl_mgmt.etl_config WHERE area = 'CONVERT';

INSERT INTO etl_mgmt.etl_config (area,config_order,configuration) 
SELECT Column1 AS area, Column2 AS config_order, PARSE_JSON(Column3) AS configuration
FROM VALUES 
('CONVERT',1,
'{
"SourceType":"SALESFORCE"
,"TaskName":"Load SALESFORCE.LEAD"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"STAGE"
,"PRIMARY_SOURCE_TABLE_NAME":"SALESFORCE_LEAD"
,"DESTINATION_SCHEMA_NAME":"SALESFORCE"
,"DESTINATION_TABLE_NAME":"LEAD"
,"MergeType":"TYPE2"
,"BlobContainer":"source"
,"SelectColumnSQL":"SELECT id, Additional_Broker_Email__c, Additional_Broker_First_Name__c, Additional_Broker_Last_Name__c, Additional_Broker_Phone__c, Additional_Seller_Email__c, Additional_Seller_Email_2__c, Additional_Seller_First_Name__c, Additional_Seller_First_Name_2__c, Additional_Seller_Last_Name__c, Additional_Seller_Last_Name_2__c, Additional_Seller_Phone__c, Additional_Seller_Phone_2__c, Address__c, AddressFormula__c, Airport_Noise__c, AMI_Rent_Variance__c, Approval_Comments__c, Area_Median_Income__c, Area_Median_Income_Rent__c, Assessed_Value__c, Assessment_Baths__c, Assessment_Beds__c, Assessment_Square_Feet__c, Assessment_Year_Built__c, AVM_Standard_Deviation__c, AVM_Variance_Check__c, Baths__c, Beds__c, Best_and_Final_Price__c, Blind_House_Canary_AVM__c, Broker_Company__c, Broker_Name__c, Broker_Phone__c, Census_Tract_Code__c, Census_Tract_Income__c, Census_Tract_Rent__c, City, City__c, City_Formula__c, Closing_Date__c, Closing_date_formula__c, Collateral_analytics__c, Community_Name__c, Company, Construction_Estimate__c, Contract_Expiration_Date__c, Core_logic__c, Counter_Offer_Price__c, Country, County__c, County_Code__c, CreatedById, Credit_at_Closing__c, Deal_Name_Portfolio_Tag__c, Deal_Source__c, Debt__c, Discount_at_Max_Bid__c, Dual_Track__c, Email, Estimated_ARV__c, Estimated_As_Is_Value__c, Estimated_HOA__c, Estimated_Rent__c, Estimated_Taxes__c, External_ID_1__c, External_ID_2__c, External_ID_3__c, External_lead_id__c, Fema_Zone__c, FirstName, Flood_Factor_Score__c, Flood_Insurance_Rate__c, Flood_Zone__c, Floorplan_Model__c, GeocodeAccuracy, Google_Maps_URL__c, Google_Search_Link__c, has_backyard_patio__c, has_carpet__c, has_ceiling_fans__c, has_fenced_in_yard__c, has_finished_basement__c, has_fireplace__c, has_garbage_disposal__c, has_granite_countertops__c, has_hardwood_floors__c, has_high_ceilings__c, has_large_backyard__c, has_master_suite__c, has_open_layout_floorplan__c, has_screened_in_porch__c, has_stainless_steel_appliances__c, has_storm_shelter__c, has_unfinished_basement__c, has_walk_in_closets__c, HOA_Frequency__c, HOA_Input_Annual__c, Home_Warranty_Duration__c, Home_Warranty_Type__c, House_Canary_Baths__c, House_Canary_Beds__c, House_Canary_Census_Tract__c, House_Canary_Debt__c, House_Canary_HOA_Fee__c, House_Canary_HOA_Frequency__c, House_Canary_Link__c, House_Canary_Rent__c, House_Canary_Rent_CMA_Link__c, House_Canary_Rent_High__c, House_Canary_Rent_Low__c, House_Canary_Rent_Std_Dev__c, House_Canary_Square_Feet__c, House_Canary_Standard_Deviation__c, House_Canary_Tax_Year__c, House_Canary_Taxes__c, House_Canary_Value__c, House_Canary_Value_High__c, House_Canary_Value_Low__c, House_Canary_Year_Built__c, iBuyer_Comment__c, In_Place_Lease_End_Date__c, In_Place_Rent__c, Inspection_Diligence_Objection_Date__c, isPortfolioLead__c, Jigsaw, Landing_URL__c, LastModifiedById, LastName, Latitude, Lead_Date__c, Lead_Source__c, LeadID__c, LeadSource, Libor_Rate__c, List_Price__c, Local_Noise_Score__c, Longitude, Lot_Number__c, Lot_Size__c, Melissa_Value__c, MSA__c, Name, NumberOfEmployees, Off_Market_Zestimate__c, Opportunityflag__c, Owner_Occupied_Yes_No__c, OwnerId, Parcel_PIN__c, Phone, PhotoUrl, Portfolio__c, PostalCode, Pre_Opportunity_Offer_Amount__c, Primary_Contact_Email__c, Primary_Contact_Phone__c, Private_Remarks__c, Property_Type__c, Public_Remarks__c, Quantarium__c, Rating, Raw_Address__c, Ready_for_Offer__c, Realtor_URL__c, RecordTypeId, Referral_URL__c, Rehab_Budget__c, Rent_AVM_Standard_Deviation__c, Rent_Comp_1__c, Rent_Comp_1_Comments__c, Rent_Comp_2__c, Rent_Comp_2_Comments__c, Rent_Comp_3__c, Rent_Comp_3_Comments__c, Rent_Input__c, Reprocess_Date__c, Restricted_Source__c, Score_Text__c, Seller_Name__c, seller_name_full__c, Seller_Phone__c, smagicinteract__SMSOptOut__c, Square_Footage__c, Start_Date__c, State, State__c, State_Code__c, State_Insurance_Rate__c, stateformula__c, Status, Street, Street_Number__c, Street_Name__c, Subtype__c, Survey_Diligence_Objection_Date__c, Tax_Input__c, Tenanted_Yes_No__c, Title, Title_Company__c, Title_Diligence_Objection_Date__c, Title_Email__c, Total_Score__c, Traffic_Noise__c, Transit_Score__c, Type__c, Unique_ID__c, Value_Comp_1__c, Value_Comp_1_Comments__c, Value_Comp_2__c, Value_Comp_2_Comments__c, Value_Comp_3__c, Value_Comp_3_Comments__c, Value_Input__c, Walk_Score__c, Website, Year_Built__c, Zestimate__c, Zestimate_High__c, Zestimate_Low__c, Zillow_ID__c, Zillow_Link__c, Zillow_Rent__c, Zillow_Rent_High__c, Zillow_Rent_Low__c, Zillow_Rent_Standard_Deviation__c, Zillow_Standard_Deviation__c, Zip__c, Zipformula__c, isDeleted, Raw_Street_Number__c, Snowflake_Contact_Key__c FROM Lead"
,"CDCType":"0"
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_VIEW_NAME":""
,"PRIMARY_SOURCE_JOIN_KEYS":""
,"SQLContainer":""
,"SQLDirectory":""
,"SQLInsertFileName":""
}')
;

/*ROLLBACK*/
DELETE FROM etl_mgmt.etl_config WHERE area = 'TIER1';