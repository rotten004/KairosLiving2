/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_LEAD 
AS 
WITH SRC AS (
    SELECT SHA1(CONCAT_WS('|'
                        ,PROPERTY_KEY
                        ,CONTACT_KEY 
                        ,LEAD_SOURCE  
                        ,LEAD_DATE::STRING 
                        ,ETL_INSERTED_DATE::STRING)) AS TABLE_KEY
        , *
        , SHA1(UPPER(CONCAT_WS('|'
                ,TRIM(NVL(Additional_Broker_Email__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Additional_Broker_First_Name__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Additional_Broker_Last_Name__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Additional_Broker_Phone__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Additional_Seller_Email__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Additional_Seller_Email_2__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Additional_Seller_First_Name__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Additional_Seller_First_Name_2__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Additional_Seller_Last_Name__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Additional_Seller_Last_Name_2__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Additional_Seller_Phone__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Additional_Seller_Phone_2__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Address__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(AddressFormula__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Airport_Noise__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(AMI_Rent_Variance__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Approval_Comments__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Area_Median_Income__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Area_Median_Income_Rent__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Assessed_Value__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Assessment_Baths__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Assessment_Beds__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Assessment_Square_Feet__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Assessment_Year_Built__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(AVM_Standard_Deviation__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(AVM_Variance_Check__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Baths__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Beds__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Best_and_Final_Price__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Blind_House_Canary_AVM__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Broker_Company__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Broker_Name__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Broker_Phone__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Census_Tract_Code__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Census_Tract_Income__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Census_Tract_Rent__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(City::STRING, 'UNKNOWN'))
                ,TRIM(NVL(City__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(City_Formula__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Closing_Date__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Closing_date_formula__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(collateral_analytics__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Community_Name__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Company::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Construction_Estimate__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(CONTACT_KEY::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Contract_Expiration_Date__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(core_logic__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Counter_Offer_Price__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Country::STRING, 'UNKNOWN'))
                ,TRIM(NVL(County__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(County_Code__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(CreatedById::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Credit_at_Closing__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Deal_Name_Portfolio_Tag__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Deal_Source__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Debt__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Discount_at_Max_Bid__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Dual_Track__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Email::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Estimated_ARV__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Estimated_As_Is_Value__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Estimated_HOA__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Estimated_Rent__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Estimated_Taxes__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(External_ID_1__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(External_ID_2__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(External_ID_3__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(external_lead_id__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Fema_Zone__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(FirstName::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Flood_Factor_Score__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Flood_Insurance_Rate__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Flood_Zone__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Floorplan_Model__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(GeocodeAccuracy::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Google_Maps_URL__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Google_Search_Link__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_backyard_patio__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_carpet__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_ceiling_fans__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_fenced_in_yard__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_finished_basement__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_fireplace__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_garbage_disposal__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_granite_countertops__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_hardwood_floors__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_high_ceilings__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_large_backyard__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_master_suite__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_open_layout_floorplan__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_screened_in_porch__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_stainless_steel_appliances__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_storm_shelter__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_unfinished_basement__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(has_walk_in_closets__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(HOA_Frequency__c, 'UNKNOWN'))
                ,TRIM(NVL(HOA_Input_Annual__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Home_Warranty_Duration__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Home_Warranty_Type__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Baths__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Beds__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Census_Tract__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Debt__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_HOA_Fee__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_HOA_Frequency__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Link__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Rent__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Rent_CMA_Link__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Rent_High__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Rent_Low__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Rent_Std_Dev__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Square_Feet__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Standard_Deviation__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Tax_Year__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Taxes__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Value__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Value_High__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Value_Low__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(House_Canary_Year_Built__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(iBuyer_Comment__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(In_Place_Lease_End_Date__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(In_Place_Rent__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Inspection_Diligence_Objection_Date__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(IsDeleted::STRING, 'UNKNOWN'))
                ,TRIM(NVL(isPortfolioLead__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Jigsaw::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Landing_URL__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(LastModifiedById::STRING, 'UNKNOWN'))
                ,TRIM(NVL(LastName::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Latitude::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Lead_Date__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Lead_Source__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(LeadID__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(LeadSource::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Libor_Rate__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(List_Price__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Local_Noise_Score__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Longitude::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Lot_Number__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Lot_Size__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Melissa_Value__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(MSA__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Name::STRING, 'UNKNOWN'))
                ,TRIM(NVL(NumberOfEmployees::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Off_Market_Zestimate__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(opportunityflag__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Owner_Occupied_Yes_No__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(OwnerId::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Parcel_PIN__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Phone::STRING, 'UNKNOWN'))
                ,TRIM(NVL(PhotoUrl::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Portfolio__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(PostalCode::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Pre_Opportunity_Offer_Amount__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Primary_Contact_Email__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Primary_Contact_Phone__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Private_Remarks__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Property_Type__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Public_Remarks__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(quantarium__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Rating::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Raw_Address__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Raw_Street_Number__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Ready_for_Offer__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(realtor_url__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(RecordTypeId::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Referral_URL__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Rehab_Budget__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Rent_AVM_Standard_Deviation__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Rent_Comp_1__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Rent_Comp_1_Comments__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Rent_Comp_2__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Rent_Comp_2_Comments__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Rent_Comp_3__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Rent_Comp_3_Comments__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Rent_Input__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Reprocess_Date__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Restricted_Source__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Score_Text__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Seller_Name__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(seller_name_full__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Seller_Phone__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(smagicinteract__SMSOptOut__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Square_Footage__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Start_Date__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(State::STRING, 'UNKNOWN'))
                ,TRIM(NVL(State__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(State_Code__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(State_Insurance_Rate__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(stateformula__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Status::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Street::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Street_Number__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Street_Name__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Subtype__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Survey_Diligence_Objection_Date__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Tax_Input__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Tenanted_Yes_No__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Title::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Title_Company__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Title_Diligence_Objection_Date__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Title_Email__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Total_Score__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Traffic_Noise__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Transit_Score__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Type__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Unique_ID__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Value_Comp_1__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Value_Comp_1_Comments__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Value_Comp_2__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Value_Comp_2_Comments__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Value_Comp_3__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Value_Comp_3_Comments__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Value_Input__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Walk_Score__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Website::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Year_Built__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Zestimate__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Zestimate_High__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Zestimate_Low__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Zillow_ID__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Zillow_Link__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Zillow_Rent__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Zillow_Rent_High__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Zillow_Rent_Low__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Zillow_Rent_Standard_Deviation__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Zillow_Standard_Deviation__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Zip__c::STRING, 'UNKNOWN'))
                ,TRIM(NVL(Zipformula__c::STRING, 'UNKNOWN'))
                                                                    ))) AS HASH_DIFF_KEY
    FROM STAGE.SALESFORCE_LEAD 
)
, TGT AS (
    SELECT *
    FROM SALESFORCE.LEAD 
    WHERE IS_CURRENT = TRUE
)
--NON-CURRENT RECORDS NOT PART OF MATCH PROCESS
SELECT * 
FROM SALESFORCE.LEAD 
WHERE IS_CURRENT = FALSE 

UNION ALL 

--CURRENT RECORDS THAT DID NOT CHANGE 
SELECT TGT.* 
FROM TGT 
LEFT JOIN SRC ON SRC.property_key = TGT.property_key AND SRC.contact_key = TGT.contact_key AND SRC.lead_source = TGT.lead_source  AND SRC.lead_date = TGT.lead_date 
WHERE SRC.TABLE_KEY IS NULL OR TGT.HASH_DIFF_KEY = SRC.HASH_DIFF_KEY

UNION ALL

--ALL SOURCE RECORDS NOT CURRENTLY FOUND IN TARGET OR WHOSE VALUES HAVE BEEN UPDATED
SELECT SRC.*
FROM SRC
LEFT JOIN TGT ON SRC.ID = TGT.ID 
WHERE TGT.TABLE_KEY IS NULL OR SRC.HASH_DIFF_KEY <> TGT.HASH_DIFF_KEY 

UNION ALL

--ALL TARGET RECORDS WITH CHANGES IN THE SOURCE, IS_CURRENT VALUE WILL BE UPDATED TO FALSE 
SELECT TGT.TABLE_KEY
        ,TGT.ID
        ,TGT.LEAD_KEY
	    ,TGT.PROPERTY_KEY
	    ,TGT.CONTACT_KEY
        ,TGT.LEAD_SOURCE
	    ,TGT.LEAD_DATE 
        ,TGT.Additional_Broker_Email__c
        ,TGT.Additional_Broker_First_Name__c
        ,TGT.Additional_Broker_Last_Name__c
        ,TGT.Additional_Broker_Phone__c
        ,TGT.Additional_Seller_Email__c
        ,TGT.Additional_Seller_Email_2__c
        ,TGT.Additional_Seller_First_Name__c
        ,TGT.Additional_Seller_First_Name_2__c
        ,TGT.Additional_Seller_Last_Name__c
        ,TGT.Additional_Seller_Last_Name_2__c
        ,TGT.Additional_Seller_Phone__c
        ,TGT.Additional_Seller_Phone_2__c
        ,TGT.Address__c
        ,TGT.AddressFormula__c
        ,TGT.Airport_Noise__c
        ,TGT.AMI_Rent_Variance__c
        ,TGT.Approval_Comments__c
        ,TGT.Area_Median_Income__c
        ,TGT.Area_Median_Income_Rent__c
        ,TGT.Assessed_Value__c
        ,TGT.Assessment_Baths__c
        ,TGT.Assessment_Beds__c
        ,TGT.Assessment_Square_Feet__c
        ,TGT.Assessment_Year_Built__c
        ,TGT.AVM_Standard_Deviation__c
        ,TGT.AVM_Variance_Check__c
        ,TGT.Baths__c
        ,TGT.Beds__c
        ,TGT.Best_and_Final_Price__c
        ,TGT.Blind_House_Canary_AVM__c
        ,TGT.Broker_Company__c
        ,TGT.Broker_Name__c
        ,TGT.Broker_Phone__c
        ,TGT.Census_Tract_Code__c
        ,TGT.Census_Tract_Income__c
        ,TGT.Census_Tract_Rent__c
        ,TGT.City
        ,TGT.City__c
        ,TGT.City_Formula__c
        ,TGT.Closing_Date__c
        ,TGT.Closing_date_formula__c
        ,TGT.collateral_analytics__c
        ,TGT.Community_Name__c
        ,TGT.Company
        ,TGT.Construction_Estimate__c
        ,TGT.Contract_Expiration_Date__c
        ,TGT.core_logic__c
        ,TGT.Counter_Offer_Price__c
        ,TGT.Country
        ,TGT.County__c
        ,TGT.County_Code__c
        ,TGT.CreatedById
        ,TGT.Credit_at_Closing__c
        ,TGT.Deal_Name_Portfolio_Tag__c
        ,TGT.Deal_Source__c
        ,TGT.Debt__c
        ,TGT.Discount_at_Max_Bid__c
        ,TGT.Dual_Track__c
        ,TGT.Email
        ,TGT.Estimated_ARV__c
        ,TGT.Estimated_As_Is_Value__c
        ,TGT.Estimated_HOA__c
        ,TGT.Estimated_Rent__c
        ,TGT.Estimated_Taxes__c
        ,TGT.External_ID_1__c
        ,TGT.External_ID_2__c
        ,TGT.External_ID_3__c
        ,TGT.external_lead_id__c
        ,TGT.Fema_Zone__c
        ,TGT.FirstName
        ,TGT.Flood_Factor_Score__c
        ,TGT.Flood_Insurance_Rate__c
        ,TGT.Flood_Zone__c
        ,TGT.Floorplan_Model__c
        ,TGT.GeocodeAccuracy
        ,TGT.Google_Maps_URL__c
        ,TGT.Google_Search_Link__c
        ,TGT.has_backyard_patio__c
        ,TGT.has_carpet__c
        ,TGT.has_ceiling_fans__c
        ,TGT.has_fenced_in_yard__c
        ,TGT.has_finished_basement__c
        ,TGT.has_fireplace__c
        ,TGT.has_garbage_disposal__c
        ,TGT.has_granite_countertops__c
        ,TGT.has_hardwood_floors__c
        ,TGT.has_high_ceilings__c
        ,TGT.has_large_backyard__c
        ,TGT.has_master_suite__c
        ,TGT.has_open_layout_floorplan__c
        ,TGT.has_screened_in_porch__c
        ,TGT.has_stainless_steel_appliances__c
        ,TGT.has_storm_shelter__c
        ,TGT.has_unfinished_basement__c
        ,TGT.has_walk_in_closets__c
        ,TGT.HOA_Frequency__c
        ,TGT.HOA_Input_Annual__c
        ,TGT.Home_Warranty_Duration__c
        ,TGT.Home_Warranty_Type__c
        ,TGT.House_Canary_Baths__c
        ,TGT.House_Canary_Beds__c
        ,TGT.House_Canary_Census_Tract__c
        ,TGT.House_Canary_Debt__c
        ,TGT.House_Canary_HOA_Fee__c
        ,TGT.House_Canary_HOA_Frequency__c
        ,TGT.House_Canary_Link__c
        ,TGT.House_Canary_Rent__c
        ,TGT.House_Canary_Rent_CMA_Link__c
        ,TGT.House_Canary_Rent_High__c
        ,TGT.House_Canary_Rent_Low__c
        ,TGT.House_Canary_Rent_Std_Dev__c
        ,TGT.House_Canary_Square_Feet__c
        ,TGT.House_Canary_Standard_Deviation__c
        ,TGT.House_Canary_Tax_Year__c
        ,TGT.House_Canary_Taxes__c
        ,TGT.House_Canary_Value__c
        ,TGT.House_Canary_Value_High__c
        ,TGT.House_Canary_Value_Low__c
        ,TGT.House_Canary_Year_Built__c
        ,TGT.iBuyer_Comment__c
        ,TGT.In_Place_Lease_End_Date__c
        ,TGT.In_Place_Rent__c
        ,TGT.Inspection_Diligence_Objection_Date__c
        ,TGT.IsDeleted 
        ,TGT.isPortfolioLead__c
        ,TGT.Jigsaw
        ,TGT.Landing_URL__c
        ,TGT.LastModifiedById
        ,TGT.LastName
        ,TGT.Latitude
        ,TGT.Lead_Date__c
        ,TGT.Lead_Source__c
        ,TGT.LeadID__c
        ,TGT.LeadSource
        ,TGT.Libor_Rate__c
        ,TGT.List_Price__c
        ,TGT.Local_Noise_Score__c
        ,TGT.Longitude
        ,TGT.Lot_Number__c
        ,TGT.Lot_Size__c
        ,TGT.Melissa_Value__c
        ,TGT.MSA__c
        ,TGT.Name
        ,TGT.NumberOfEmployees
        ,TGT.Off_Market_Zestimate__c
        ,TGT.opportunityflag__c
        ,TGT.Owner_Occupied_Yes_No__c
        ,TGT.OwnerId
        ,TGT.Parcel_PIN__c
        ,TGT.Phone
        ,TGT.PhotoUrl
        ,TGT.Portfolio__c
        ,TGT.PostalCode
        ,TGT.Pre_Opportunity_Offer_Amount__c
        ,TGT.Primary_Contact_Email__c
        ,TGT.Primary_Contact_Phone__c
        ,TGT.Private_Remarks__c
        ,TGT.Property_Type__c
        ,TGT.Public_Remarks__c
        ,TGT.quantarium__c
        ,TGT.Rating
        ,TGT.Raw_Address__c
        ,TGT.Raw_Street_Number__c 
        ,TGT.Ready_for_Offer__c
        ,TGT.realtor_url__c
        ,TGT.RecordTypeId
        ,TGT.Referral_URL__c
        ,TGT.Rehab_Budget__c
        ,TGT.Rent_AVM_Standard_Deviation__c
        ,TGT.Rent_Comp_1__c
        ,TGT.Rent_Comp_1_Comments__c
        ,TGT.Rent_Comp_2__c
        ,TGT.Rent_Comp_2_Comments__c
        ,TGT.Rent_Comp_3__c
        ,TGT.Rent_Comp_3_Comments__c
        ,TGT.Rent_Input__c
        ,TGT.Reprocess_Date__c
        ,TGT.Restricted_Source__c
        ,TGT.Score_Text__c
        ,TGT.Seller_Name__c
        ,TGT.seller_name_full__c
        ,TGT.Seller_Phone__c
        ,TGT.smagicinteract__SMSOptOut__c
        ,TGT.Snowflake_Contact_Key__c 
        ,TGT.Square_Footage__c
        ,TGT.Start_Date__c
        ,TGT.State
        ,TGT.State__c
        ,TGT.State_Code__c
        ,TGT.State_Insurance_Rate__c
        ,TGT.stateformula__c
        ,TGT.Status
        ,TGT.Street
        ,TGT.Street_Number__c
        ,TGT.Street_Name__c
        ,TGT.Subtype__c
        ,TGT.Survey_Diligence_Objection_Date__c
        ,TGT.Tax_Input__c
        ,TGT.Tenanted_Yes_No__c
        ,TGT.Title
        ,TGT.Title_Company__c
        ,TGT.Title_Diligence_Objection_Date__c
        ,TGT.Title_Email__c
        ,TGT.Total_Score__c
        ,TGT.Traffic_Noise__c
        ,TGT.Transit_Score__c
        ,TGT.Type__c
        ,TGT.Unique_ID__c
        ,TGT.Value_Comp_1__c
        ,TGT.Value_Comp_1_Comments__c
        ,TGT.Value_Comp_2__c
        ,TGT.Value_Comp_2_Comments__c
        ,TGT.Value_Comp_3__c
        ,TGT.Value_Comp_3_Comments__c
        ,TGT.Value_Input__c
        ,TGT.Walk_Score__c
        ,TGT.Website
        ,TGT.Year_Built__c
        ,TGT.Zestimate__c
        ,TGT.Zestimate_High__c
        ,TGT.Zestimate_Low__c
        ,TGT.Zillow_ID__c
        ,TGT.Zillow_Link__c
        ,TGT.Zillow_Rent__c
        ,TGT.Zillow_Rent_High__c
        ,TGT.Zillow_Rent_Low__c
        ,TGT.Zillow_Rent_Standard_Deviation__c
        ,TGT.Zillow_Standard_Deviation__c
        ,TGT.Zip__c
        ,TGT.Zipformula__c
        ,TGT.ETL_INSERTED_DATE
        ,TGT.ETL_INSERTED_BY
        ,FALSE                                  AS IS_CURRENT
        ,TGT.ETL_TASK_KEY
        ,TGT.HASH_DIFF_KEY
FROM TGT
JOIN SRC ON SRC.property_key = TGT.property_key AND SRC.contact_key = TGT.contact_key AND SRC.lead_source = TGT.lead_source AND SRC.lead_date = TGT.lead_date 
WHERE TGT.HASH_DIFF_KEY <> SRC.hash_diff_key
;

/*ROLLBACK*/
SELECT 1;