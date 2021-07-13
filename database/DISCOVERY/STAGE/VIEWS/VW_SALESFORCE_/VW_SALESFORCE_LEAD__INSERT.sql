/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_LEAD__INSERT AS 
WITH CTE AS (
        SELECT NULLIF(t.$1::STRING,'')                          AS ID 
                ,NULLIF(t.$2::STRING,'')                        AS Additional_Broker_Email__c
                ,NULLIF(t.$3::STRING,'')                        AS Additional_Broker_First_Name__c
                ,NULLIF(t.$4::STRING,'')                        AS Additional_Broker_Last_Name__c
                ,NULLIF(t.$5::STRING,'')                        AS Additional_Broker_Phone__c
                ,NULLIF(t.$6::STRING,'')                        AS Additional_Seller_Email__c
                ,NULLIF(t.$7::STRING,'')                        AS Additional_Seller_Email_2__c
                ,NULLIF(t.$8::STRING,'')                        AS Additional_Seller_First_Name__c
                ,NULLIF(t.$9::STRING,'')                        AS Additional_Seller_First_Name_2__c
                ,NULLIF(t.$10::STRING,'')                       AS Additional_Seller_Last_Name__c
                ,NULLIF(t.$11::STRING,'')                       AS Additional_Seller_Last_Name_2__c
                ,NULLIF(t.$12::STRING,'')                       AS Additional_Seller_Phone__c
                ,NULLIF(t.$13::STRING,'')                       AS Additional_Seller_Phone_2__c
                ,NULLIF(t.$14::STRING,'')                       AS Address__c
                ,NULLIF(t.$15::STRING,'')                       AS AddressFormula__c
                ,NULLIF(t.$16::STRING,'')                       AS Airport_Noise__c
                ,NULLIF(t.$17::STRING,'')::NUMBER(18,2)         AS AMI_Rent_Variance__c
                ,NULLIF(t.$18::STRING,'')                       AS Approval_Comments__c
                ,NULLIF(t.$19::STRING,'')::NUMBER(18,2)         AS Area_Median_Income__c
                ,NULLIF(t.$20::STRING,'')::NUMBER(18,2)	        AS Area_Median_Income_Rent__c
                ,NULLIF(t.$21::STRING,'')::NUMBER(38,0)	        AS Assessed_Value__c
                ,NULLIF(t.$22::STRING,'')::NUMBER(18,1)	        AS Assessment_Baths__c
                ,NULLIF(t.$23::STRING,'')::NUMBER(38,0)	        AS Assessment_Beds__c
                ,NULLIF(t.$24::STRING,'')::NUMBER(38,0)	        AS Assessment_Square_Feet__c
                ,NULLIF(t.$25::STRING,'')::NUMBER(38,0)	        AS Assessment_Year_Built__c
                ,NULLIF(t.$26::STRING,'')::NUMBER(18,2)	        AS AVM_Standard_Deviation__c
                ,NULLIF(t.$27::STRING,'')                       AS AVM_Variance_Check__c
                ,NULLIF(t.$28::STRING,'')::NUMBER(18,2)	        AS Baths__c
                ,NULLIF(t.$29::STRING,'')::NUMBER(38,0)	        AS Beds__c
                ,NULLIF(t.$30::STRING,'')::NUMBER(38,0)	        AS Best_and_Final_Price__c
                ,NULLIF(t.$31::STRING,'')::NUMBER(38,0)	        AS Blind_House_Canary_AVM__c
                ,NULLIF(t.$32::STRING,'')                       AS Broker_Company__c
                ,NULLIF(t.$33::STRING,'')                       AS Broker_Name__c
                ,NULLIF(t.$34::STRING,'')                       AS Broker_Phone__c
                ,NULLIF(t.$35::STRING,'')::NUMBER(18,2)	        AS Census_Tract_Code__c
                ,NULLIF(t.$36::STRING,'')::NUMBER(18,2)	        AS Census_Tract_Income__c
                ,NULLIF(t.$37::STRING,'')::NUMBER(18,2)	        AS Census_Tract_Rent__c
                ,NULLIF(t.$38::STRING,'')                       AS City
                ,NULLIF(t.$39::STRING,'')                       AS City__c
                ,NULLIF(t.$40::STRING,'')                       AS City_Formula__c
                ,NULLIF(t.$41::STRING,'')                       AS Closing_Date__c
                ,NULLIF(t.$42::STRING,'')                       AS Closing_date_formula__c
                ,NULLIF(t.$43::STRING,'')::NUMBER(18,2)	        AS Collateral_analytics__c
                ,NULLIF(t.$44::STRING,'')                       AS Community_Name__c
                ,NULLIF(t.$45::STRING,'')                       AS Company
                ,NULLIF(t.$46::STRING,'')::NUMBER(38,0)	        AS Construction_Estimate__c
                ,NULLIF(t.$47::STRING,'')                       AS Contract_Expiration_Date__c
                ,NULLIF(t.$48::STRING,'')::NUMBER(18,2)	        AS core_logic__c
                ,NULLIF(t.$49::STRING,'')::NUMBER(38,0)	        AS Counter_Offer_Price__c
                ,NULLIF(t.$50::STRING,'')                       AS Country
                ,NULLIF(t.$51::STRING,'')                       AS County__c
                ,NULLIF(t.$52::STRING,'')::NUMBER(38,0)	        AS County_Code__c
                ,NULLIF(t.$53::STRING,'')                       AS CreatedById
                ,NULLIF(t.$54::STRING,'')::NUMBER(18,2)	        AS Credit_at_Closing__c
                ,NULLIF(t.$55::STRING,'')                       AS Deal_Name_Portfolio_Tag__c
                ,NULLIF(t.$56::STRING,'')                       AS Deal_Source__c
                ,NULLIF(t.$57::STRING,'')::NUMBER(38,0)	        AS Debt__c
                ,NULLIF(t.$58::STRING,'')::NUMBER(18,2)	        AS Discount_at_Max_Bid__c
                ,NULLIF(t.$59::STRING,'')                       AS Dual_Track__c
                ,NULLIF(t.$60::STRING,'')                       AS Email
                ,NULLIF(t.$61::STRING,'')::NUMBER(38,0)	        AS Estimated_ARV__c
                ,NULLIF(t.$62::STRING,'')::NUMBER(38,0)	        AS Estimated_As_Is_Value__c
                ,NULLIF(t.$63::STRING,'')::NUMBER(18,2)	        AS Estimated_HOA__c
                ,NULLIF(t.$64::STRING,'')::NUMBER(18,2)	        AS Estimated_Rent__c
                ,NULLIF(t.$65::STRING,'')::NUMBER(18,2)	        AS Estimated_Taxes__c
                ,NULLIF(t.$66::STRING,'')                       AS External_ID_1__c
                ,NULLIF(t.$67::STRING,'')                       AS External_ID_2__c
                ,NULLIF(t.$68::STRING,'')                       AS External_ID_3__c
                ,NULLIF(t.$69::STRING,'')                       AS External_Lead_ID__c          -- also LEAD_KEY 
                ,NULLIF(t.$70::STRING,'')                       AS Fema_Zone__c
                ,NULLIF(t.$71::STRING,'')                       AS FirstName
                ,NULLIF(t.$72::STRING,'')::NUMBER(18,2)	        AS Flood_Factor_Score__c
                ,NULLIF(t.$73::STRING,'')::NUMBER(18,4)	        AS Flood_Insurance_Rate__c
                ,NULLIF(t.$74::STRING,'')                       AS Flood_Zone__c
                ,NULLIF(t.$75::STRING,'')                       AS Floorplan_Model__c
                ,NULLIF(t.$76::STRING,'')                       AS GeocodeAccuracy
                ,NULLIF(t.$77::STRING,'')                       AS Google_Maps_URL__c
                ,NULLIF(t.$78::STRING,'')                       AS Google_Search_Link__c
                ,NULLIF(t.$79::STRING,'')                       AS Has_backyard_patio__c
                ,NULLIF(t.$80::STRING,'')                       AS Has_carpet__c
                ,NULLIF(t.$81::STRING,'')                       AS Has_ceiling_fans__c
                ,NULLIF(t.$82::STRING,'')                       AS Has_fenced_in_yard__c
                ,NULLIF(t.$83::STRING,'')                       AS Has_finished_basement__c
                ,NULLIF(t.$84::STRING,'')                       AS Has_fireplace__c
                ,NULLIF(t.$85::STRING,'')                       AS Has_garbage_disposal__c
                ,NULLIF(t.$86::STRING,'')                       AS Has_granite_countertops__c
                ,NULLIF(t.$87::STRING,'')                       AS Has_hardwood_floors__c
                ,NULLIF(t.$88::STRING,'')                       AS Has_high_ceilings__c
                ,NULLIF(t.$89::STRING,'')                       AS Has_large_backyard__c
                ,NULLIF(t.$90::STRING,'')                       AS Has_master_suite__c
                ,NULLIF(t.$91::STRING,'')                       AS Has_open_layout_floorplan__c
                ,NULLIF(t.$92::STRING,'')                       AS Has_screened_in_porch__c
                ,NULLIF(t.$93::STRING,'')                       AS Has_stainless_steel_appliances__c
                ,NULLIF(t.$94::STRING,'')                       AS Has_storm_shelter__c
                ,NULLIF(t.$95::STRING,'')                       AS Has_unfinished_basement__c
                ,NULLIF(t.$96::STRING,'')                       AS Has_walk_in_closets__c
                ,NULLIF(t.$97::STRING,'')                       AS HOA_Frequency__c
                ,NULLIF(t.$98::STRING,'')::NUMBER(18,2)	        AS HOA_Input_Annual__c
                ,NULLIF(t.$99::STRING,'')                       AS Home_Warranty_Duration__c
                ,NULLIF(t.$100::STRING,'')                      AS Home_Warranty_Type__c
                ,NULLIF(t.$101::STRING,'')::NUMBER(18,1)        AS House_Canary_Baths__c
                ,NULLIF(t.$102::STRING,'')::NUMBER(38,0)        AS House_Canary_Beds__c
                ,NULLIF(t.$103::STRING,'')::NUMBER(38,0)        AS House_Canary_Census_Tract__c
                ,NULLIF(t.$104::STRING,'')::NUMBER(38,0)        AS House_Canary_Debt__c
                ,NULLIF(t.$105::STRING,'')::NUMBER(18,2)        AS House_Canary_HOA_Fee__c
                ,NULLIF(t.$106::STRING,'')::NUMBER(4,0)         AS House_Canary_HOA_Frequency__c
                ,NULLIF(t.$107::STRING,'')                      AS House_Canary_Link__c
                ,NULLIF(t.$108::STRING,'')::NUMBER(38,0)        AS House_Canary_Rent__c
                ,NULLIF(t.$109::STRING,'')                      AS House_Canary_Rent_CMA_Link__c
                ,NULLIF(t.$110::STRING,'')::NUMBER(18,2)        AS House_Canary_Rent_High__c
                ,NULLIF(t.$111::STRING,'')::NUMBER(18,2)        AS House_Canary_Rent_Low__c
                ,NULLIF(t.$112::STRING,'')::NUMBER(18,2)        AS House_Canary_Rent_Std_Dev__c
                ,NULLIF(t.$113::STRING,'')::NUMBER(38,0)        AS House_Canary_Square_Feet__c
                ,NULLIF(t.$114::STRING,'')::NUMBER(18,2)        AS House_Canary_Standard_Deviation__c
                ,NULLIF(t.$115::STRING,'')::NUMBER(38,0)        AS House_Canary_Tax_Year__c
                ,NULLIF(t.$116::STRING,'')::NUMBER(18,2)        AS House_Canary_Taxes__c
                ,NULLIF(t.$117::STRING,'')::NUMBER(38,0)        AS House_Canary_Value__c
                ,NULLIF(t.$118::STRING,'')::NUMBER(38,0)        AS House_Canary_Value_High__c
                ,NULLIF(t.$119::STRING,'')::NUMBER(38,0)        AS House_Canary_Value_Low__c
                ,NULLIF(t.$120::STRING,'')::NUMBER(38,0)        AS House_Canary_Year_Built__c
                ,NULLIF(t.$121::STRING,'')                      AS iBuyer_Comment__c
                ,NULLIF(t.$122::STRING,'')                      AS In_Place_Lease_End_Date__c
                ,NULLIF(t.$123::STRING,'')::NUMBER(18,2)        AS In_Place_Rent__c
                ,NULLIF(t.$124::STRING,'')                      AS Inspection_Diligence_Objection_Date__c
                ,NULLIF(t.$125::STRING,'')                      AS isPortfolioLead__c
                ,NULLIF(t.$126::STRING,'')                      AS Jigsaw
                ,NULLIF(t.$127::STRING,'')                      AS Landing_URL__c
                ,NULLIF(t.$128::STRING,'')                      AS LastModifiedById
                ,NULLIF(t.$129::STRING,'')                      AS LastName
                ,NULLIF(t.$130::STRING,'')                      AS Latitude
                ,NULLIF(t.$131::STRING,'')::DATE                AS Lead_Date__c                     --also LEAD_DATE 
                ,NULLIF(t.$132::STRING,'')                      AS Lead_Source__c                   --also LEAD_SOURCE                       
                ,NULLIF(t.$133::STRING,'')                      AS LeadID__c
                ,NULLIF(t.$134::STRING,'')                      AS LeadSource
                ,NULLIF(t.$135::STRING,'')::NUMBER(18,4)        AS Libor_Rate__c
                ,NULLIF(t.$136::STRING,'')::NUMBER(38,0)        AS List_Price__c
                ,NULLIF(t.$137::STRING,'')                      AS Local_Noise_Score__c
                ,NULLIF(t.$138::STRING,'')                      AS Longitude
                ,NULLIF(t.$139::STRING,'')                      AS Lot_Number__c
                ,NULLIF(t.$140::STRING,'')::NUMBER(38,0)        AS Lot_Size__c
                ,NULLIF(t.$141::STRING,'')::NUMBER(38,0)        AS Melissa_Value__c
                ,NULLIF(t.$142::STRING,'')                      AS MSA__c
                ,NULLIF(t.$143::STRING,'')                      AS Name
                ,NULLIF(t.$144::STRING,'')::NUMBER(8,0)	        AS NumberOfEmployees
                ,NULLIF(t.$145::STRING,'')::NUMBER(38,0)        AS Off_Market_Zestimate__c
                ,NULLIF(t.$146::STRING,'')                      AS opportunityflag__c
                ,NULLIF(t.$147::STRING,'')                      AS Owner_Occupied_Yes_No__c
                ,NULLIF(t.$148::STRING,'')                      AS OwnerId
                ,NULLIF(t.$149::STRING,'')                      AS Parcel_PIN__c
                ,NULLIF(t.$150::STRING,'')                      AS Phone
                ,NULLIF(t.$151::STRING,'')                      AS PhotoUrl
                ,NULLIF(t.$152::STRING,'')                      AS Portfolio__c
                ,NULLIF(t.$153::STRING,'')                      AS PostalCode
                ,NULLIF(t.$154::STRING,'')::NUMBER(38,0)        AS Pre_Opportunity_Offer_Amount__c
                ,NULLIF(t.$155::STRING,'')                      AS Primary_Contact_Email__c
                ,NULLIF(t.$156::STRING,'')                      AS Primary_Contact_Phone__c
                ,NULLIF(t.$157::STRING,'')                      AS Private_Remarks__c
                ,NULLIF(t.$158::STRING,'')                      AS Property_Type__c
                ,NULLIF(t.$159::STRING,'')                      AS Public_Remarks__c
                ,NULLIF(t.$160::STRING,'')::NUMBER(18,2)        AS quantarium__c
                ,NULLIF(t.$161::STRING,'')                      AS Rating
                ,NULLIF(t.$162::STRING,'')                      AS Raw_Address__c
                ,NULLIF(t.$163::STRING,'')                      AS Ready_for_Offer__c
                ,NULLIF(t.$164::STRING,'')                      AS realtor_url__c
                ,NULLIF(t.$165::STRING,'')                      AS RecordTypeId
                ,NULLIF(t.$166::STRING,'')                      AS Referral_URL__c
                ,NULLIF(t.$167::STRING,'')::NUMBER(38,0)        AS Rehab_Budget__c
                ,NULLIF(t.$168::STRING,'')::NUMBER(18,2)        AS Rent_AVM_Standard_Deviation__c
                ,NULLIF(t.$169::STRING,'')::NUMBER(38,0)        AS Rent_Comp_1__c
                ,NULLIF(t.$170::STRING,'')                      AS Rent_Comp_1_Comments__c
                ,NULLIF(t.$171::STRING,'')::NUMBER(38,0)        AS Rent_Comp_2__c
                ,NULLIF(t.$172::STRING,'')                      AS Rent_Comp_2_Comments__c
                ,NULLIF(t.$173::STRING,'')::NUMBER(38,0)        AS Rent_Comp_3__c
                ,NULLIF(t.$174::STRING,'')                      AS Rent_Comp_3_Comments__c
                ,NULLIF(t.$175::STRING,'')::NUMBER(38,0)        AS Rent_Input__c
                ,NULLIF(t.$176::STRING,'')                      AS Reprocess_Date__c
                ,NULLIF(t.$177::STRING,'')                      AS Restricted_Source__c
                ,NULLIF(t.$178::STRING,'')                      AS Score_Text__c
                ,NULLIF(t.$179::STRING,'')                      AS Seller_Name__c
                ,NULLIF(t.$180::STRING,'')                      AS seller_name_full__c
                ,NULLIF(t.$181::STRING,'')                      AS Seller_Phone__c
                ,NULLIF(t.$182::STRING,'')                      AS smagicinteract__SMSOptOut__c
                ,NULLIF(t.$183::STRING,'')::NUMBER(38,0)        AS Square_Footage__c
                ,NULLIF(t.$184::STRING,'')                      AS Start_Date__c
                ,NULLIF(t.$185::STRING,'')                      AS State
                ,NULLIF(t.$186::STRING,'')                      AS State__c
                ,NULLIF(t.$187::STRING,'')::NUMBER(38,0)        AS State_Code__c
                ,NULLIF(t.$188::STRING,'')::NUMBER(18,4)        AS State_Insurance_Rate__c
                ,NULLIF(t.$189::STRING,'')                      AS stateformula__c
                ,NULLIF(t.$190::STRING,'')                      AS Status
                ,NULLIF(t.$191::STRING,'')                      AS Street
                ,NULLIF(t.$192::STRING,'')                      AS Street_Number__c
                ,NULLIF(t.$193::STRING,'')                      AS Street_Name__c
                ,NULLIF(t.$194::STRING,'')                      AS Subtype__c
                ,NULLIF(t.$195::STRING,'')                      AS Survey_Diligence_Objection_Date__c
                ,NULLIF(t.$196::STRING,'')::NUMBER(18,2)        AS Tax_Input__c
                ,NULLIF(t.$197::STRING,'')                      AS Tenanted_Yes_No__c
                ,NULLIF(t.$198::STRING,'')                      AS Title
                ,NULLIF(t.$199::STRING,'')                      AS Title_Company__c
                ,NULLIF(t.$200::STRING,'')                      AS Title_Diligence_Objection_Date__c
                ,NULLIF(t.$201::STRING,'')                      AS Title_Email__c
                ,NULLIF(t.$202::STRING,'')::NUMBER(18,2)        AS Total_Score__c
                ,NULLIF(t.$203::STRING,'')                      AS Traffic_Noise__c
                ,NULLIF(t.$204::STRING,'')::NUMBER(18,2)        AS Transit_Score__c
                ,NULLIF(t.$205::STRING,'')                      AS Type__c
                ,NULLIF(t.$206::STRING,'')                      AS Unique_ID__c                 --also PROPERTY_KEY 
                ,NULLIF(t.$207::STRING,'')::NUMBER(38,0)        AS Value_Comp_1__c
                ,NULLIF(t.$208::STRING,'')                      AS Value_Comp_1_Comments__c
                ,NULLIF(t.$209::STRING,'')::NUMBER(38,0)        AS Value_Comp_2__c
                ,NULLIF(t.$210::STRING,'')                      AS Value_Comp_2_Comments__c
                ,NULLIF(t.$211::STRING,'')::NUMBER(38,0)        AS Value_Comp_3__c
                ,NULLIF(t.$212::STRING,'')                      AS Value_Comp_3_Comments__c
                ,NULLIF(t.$213::STRING,'')::NUMBER(38,0)        AS Value_Input__c
                ,NULLIF(t.$214::STRING,'')::NUMBER(18,2)        AS Walk_Score__c
                ,NULLIF(t.$215::STRING,'')                      AS Website
                ,NULLIF(t.$216::STRING,'')::NUMBER(4,0)	        AS Year_Built__c
                ,NULLIF(t.$217::STRING,'')::NUMBER(38,0)        AS Zestimate__c
                ,NULLIF(t.$218::STRING,'')::NUMBER(38,0)        AS Zestimate_High__c
                ,NULLIF(t.$219::STRING,'')::NUMBER(38,0)        AS Zestimate_Low__c
                ,NULLIF(t.$220::STRING,'')::NUMBER(38,0)        AS Zillow_ID__c
                ,NULLIF(t.$221::STRING,'')                      AS Zillow_Link__c
                ,NULLIF(t.$222::STRING,'')::NUMBER(38,0)        AS Zillow_Rent__c
                ,NULLIF(t.$223::STRING,'')::NUMBER(38,0)        AS Zillow_Rent_High__c
                ,NULLIF(t.$224::STRING,'')::NUMBER(38,0)        AS Zillow_Rent_Low__c
                ,NULLIF(t.$225::STRING,'')::NUMBER(18,2)        AS Zillow_Rent_Standard_Deviation__c
                ,NULLIF(t.$226::STRING,'')::NUMBER(18,2)        AS Zillow_Standard_Deviation__c
                ,NULLIF(t.$227::STRING,'')::NUMBER(38,0)        AS Zip__c
                ,NULLIF(t.$228::STRING,'')                      AS Zipformula__c
                ,NULLIF(t.$229::STRING,'')::BOOLEAN             AS IsDeleted  
                ,NULLIF(t.$230::STRING,'')                      AS Raw_Street_Number__c 
                --,NVL(NULLIF(t.$231::STRING,''),UTILITY.FN_BUILD_CONTACT_KEY(Broker_Company__c, CONCAT(FirstName, ' ', LastName), Phone, Email)) 
                ,NULLIF(t.$231::STRING,'')
                                                                AS Snowflake_Contact_Key__c
    FROM @STAGE.AZSTAGE/SALESFORCE/LEAD/LEAD.csv (file_format => 'STAGE.CSV_FORMAT') AS t 
    WHERE ID IS NOT NULL AND External_Lead_ID__c IS NOT NULL AND Unique_ID__c IS NOT NULL AND Lead_date__c IS NOT NULL AND Deal_Source__c IS NOT NULL AND Snowflake_Contact_Key__c IS NOT NULL  
)
SELECT ID 
        ,External_Lead_ID__c                                    AS LEAD_KEY 
        ,Unique_ID__c                                           AS PROPERTY_KEY
        ,Snowflake_Contact_Key__c                               AS CONTACT_KEY 
        ,Lead_Source__c                                         AS LEAD_SOURCE 
        ,Lead_Date__c                                           AS LEAD_DATE 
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
        ,core_logic__c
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
        ,External_Lead_ID__c       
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
        ,opportunityflag__c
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
        ,quantarium__c
        ,Rating
        ,Raw_Address__c
        ,Raw_Street_Number__c    
        ,Ready_for_Offer__c
        ,realtor_url__c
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
        ,Snowflake_Contact_Key__c 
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
        ,CURRENT_TIMESTAMP::timestamp_ntz(9)            AS etl_inserted_date
        ,CURRENT_USER()                                 AS etl_inserted_by
        ,TRUE                                           AS is_current
FROM CTE 
QUALIFY ROW_NUMBER() OVER (PARTITION BY PROPERTY_KEY, CONTACT_KEY, LEAD_DATE ORDER BY ID DESC) = 1
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW stage.vw_salesforce_lead__insert 
AS
SELECT NULLIF(t.$1, '')                    AS id,
       NULLIF(t.$2, '')                    AS isdeleted,
       NULLIF(t.$3, '')                    AS masterrecordid,
       NULLIF(t.$4, '')                    AS NAME,
       NULLIF(t.$5, '')                    AS recordtypeid,
       NULLIF(t.$6, '')                    AS title,
       NULLIF(t.$7, '')                    AS company,
       NULLIF(t.$8, '')                    AS street,
       NULLIF(t.$9, '')                    AS city,
       NULLIF(t.$10, '')                   AS state,
       NULLIF(t.$11, '')                   AS postalcode,
       NULLIF(t.$12, '')                   AS country,
       NULLIF(t.$13, '')                   AS latitude,
       NULLIF(t.$14, '')                   AS longitude,
       NULLIF(t.$15, '')                   AS phone,
       NULLIF(t.$16, '')                   AS mobilephone,
       NULLIF(t.$17, '')                   AS email,
       NULLIF(t.$18, '')                   AS website,
       NULLIF(t.$19, '')                   AS photourl,
       NULLIF(t.$20, '')                   AS leadsource,
       NULLIF(t.$21, '')                   AS status,
       NULLIF(t.$22, '')                   AS industry,
       NULLIF(t.$23, '')                   AS rating,
       NULLIF(t.$24, '')                   AS numberofemployees,
       NULLIF(t.$25, '')                   AS ownerid,
       NULLIF(t.$26, '')                   AS isconverted,
       NULLIF(t.$27, '')                   AS converteddate,
       NULLIF(t.$28, '')                   AS convertedaccountid,
       NULLIF(t.$29, '')                   AS convertedcontactid,
       NULLIF(t.$30, '')                   AS convertedopportunityid,
       NULLIF(t.$31, '')                   AS isunreadbyowner,
       NULLIF(t.$32, '')                   AS createddate,
       NULLIF(t.$33, '')                   AS createdbyid,
       NULLIF(t.$34, '')                   AS lastmodifieddate,
       NULLIF(t.$35, '')                   AS lastmodifiedbyid,
       NULLIF(t.$36, '')                   AS systemmodstamp,
       NULLIF(t.$37, '')                   AS lastactivitydate,
       NULLIF(t.$38, '')                   AS lastvieweddate,
       NULLIF(t.$39, '')                   AS lastreferenceddate,
       NULLIF(t.$40, '')                   AS jigsaw,
       NULLIF(t.$41, '')                   AS jigsawcontactid,
       NULLIF(t.$42, '')                   AS emailbouncedreason,
       NULLIF(t.$43, '')                   AS emailbounceddate,
       NULLIF(t.$44, '')                   AS individualid,
       NULLIF(t.$45, '')                   AS type__c,
       NULLIF(t.$46, '')                   AS subtype__c,
       NULLIF(t.$47, '')                   AS unique_id__c,
       NULLIF(t.$48, '')                   AS beds__c,
       NULLIF(t.$49, '')                   AS baths__c,
       NULLIF(t.$50, '')                   AS additional_seller_first_name__c,
       NULLIF(t.$51, '')                   AS additional_seller_last_name__c,
       NULLIF(t.$52, '')                   AS deal_color__c,
       NULLIF(t.$53, '')                   AS additional_seller_first_name_2__c,
       NULLIF(t.$54, '')                   AS additional_seller_last_name_2__c,
       NULLIF(t.$55, '')                   AS additional_broker_first_name__c,
       NULLIF(t.$56, '')                   AS additional_broker_last_name__c,
       NULLIF(t.$57, '')                   AS lead_source__c,
       NULLIF(t.$58, '')                   AS estimated_arv__c,
       NULLIF(t.$59, '')                   AS estimated_as_is_value__c,
       NULLIF(t.$60, '')                   AS estimated_taxes__c,
       NULLIF(t.$61, '')                   AS estimated_hoa__c,
       NULLIF(t.$62, '')                   AS initial_bid_price__c,
       NULLIF(t.$63, '')                   AS counter_offer_price__c,
       NULLIF(t.$64, '')                   AS best_and_final_price__c,
       NULLIF(t.$65, '')                   AS title_company__c,
       NULLIF(t.$66, '')                   AS parcel_pin__c,
       NULLIF(t.$67, '')                   AS square_footage__c,
       NULLIF(t.$68, '')                   AS tenanted_yes_no__c,
       NULLIF(t.$69, '')                   AS owner_occupied_yes_no__c,
       NULLIF(t.$70, '')                   AS earnest_money__c,
       NULLIF(t.$71, '')                   AS credit_at_closing__c,
       NULLIF(t.$72, '')                   AS title_diligence_objection_date__c,
       NULLIF(t.$73, '')                   AS inspection_diligence_objection_date__c,
       NULLIF(t.$74, '')                   AS survey_diligence_objection_date__c,
       NULLIF(t.$75, '')                   AS contract_expiration_date__c,
       NULLIF(t.$76, '')                   AS closing_date__c,
       NULLIF(t.$77, '')                   AS pre_opportunity_offer_amount__c,
       NULLIF(t.$78, '')                   AS landing_url__c,
       NULLIF(t.$79, '')                   AS referral_url__c,
       NULLIF(t.$80, '')                   AS swift_fee__c,
       NULLIF(t.$81, '')                   AS debt__c,
       NULLIF(t.$82, '')                   AS rent_comp_1__c,
       NULLIF(t.$83, '')                   AS rent_comp_1_comments__c,
       NULLIF(t.$84, '')                   AS rent_comp_2__c,
       NULLIF(t.$85, '')                   AS rent_comp_2_comments__c,
       NULLIF(t.$86, '')                   AS rent_comp_3__c,
       NULLIF(t.$87, '')                   AS rent_comp_3_comments__c,
       NULLIF(t.$88, '')                   AS rent_input__c,
       NULLIF(t.$89, '')                   AS value_comp_1__c,
       NULLIF(t.$90, '')                   AS value_comp_1_comments__c,
       NULLIF(t.$91, '')                   AS value_comp_2__c,
       NULLIF(t.$92, '')                   AS value_comp_2_comments__c,
       NULLIF(t.$93, '')                   AS value_comp_3__c,
       NULLIF(t.$94, '')                   AS value_comp_3_comments__c,
       NULLIF(t.$95, '')                   AS value_input__c,
       NULLIF(t.$96, '')                   AS zestimate__c,
       NULLIF(t.$97, '')                   AS house_canary_value__c,
       NULLIF(t.$98, '')                   AS melissa_value__c,
       NULLIF(t.$99, '')                   AS zillow_rent__c,
       NULLIF(t.$100, '')                  AS house_canary_rent__c,
       NULLIF(t.$101, '')                  AS construction_estimate__c,
       NULLIF(t.$102, '')                  AS list_price__c,
       NULLIF(t.$103, '')                  AS approval_comments__c,
       NULLIF(t.$104, '')                  AS reject_reason__c,
       NULLIF(t.$105, '')                  AS zillow_link__c,
       NULLIF(t.$106, '')                  AS house_canary_link__c,
       NULLIF(t.$107, '')                  AS google_search_link__c,
       NULLIF(t.$108, '')                  AS offer_arv__c,
       NULLIF(t.$109, '')                  AS dual_track__c,
       NULLIF(t.$110, '')                  AS restricted_source__c,
       NULLIF(t.$111, '')                  AS max_offer_price__c,
       NULLIF(t.$112, '')                  AS area_median_income__c,
       NULLIF(t.$113, '')                  AS area_median_income_rent__c,
       NULLIF(t.$114, '')                  AS cap_rate__c,
       NULLIF(t.$115, '')                  AS portfolio__c,
       NULLIF(t.$116, '')                  AS additional_broker_email__c,
       NULLIF(t.$117, '')                  AS additional_seller_email__c,
       NULLIF(t.$118, '')                  AS additional_seller_email_2__c,
       NULLIF(t.$119, '')                  AS primary_contact_email__c,
       NULLIF(t.$120, '')                  AS title_email__c,
       NULLIF(t.$121, '')                  AS additional_broker_phone__c,
       NULLIF(t.$122, '')                  AS additional_seller_phone__c,
       NULLIF(t.$123, '')                  AS additional_seller_phone_2__c,
       NULLIF(t.$124, '')                  AS primary_contact_phone__c,
       NULLIF(t.$125, '')                  AS ready_for_offer__c,
       NULLIF(t.$126, '')                  AS county__c,
       NULLIF(t.$127, '')                  AS opportunityflag__c,
       NULLIF(t.$128, '')                  AS state__c,
       NULLIF(t.$129, '')                  AS address__c,
       NULLIF(t.$130, '')                  AS zip__c,
       NULLIF(t.$131, '')                  AS city__c,
       NULLIF(t.$132, '')                  AS stateformula__c,
       NULLIF(t.$133, '')                  AS zipformula__c,
       NULLIF(t.$134, '')                  AS city_formula__c,
       NULLIF(t.$135, '')                  AS msa__c,
       NULLIF(t.$136, '')                  AS in_place_lease_end_date__c,
       NULLIF(t.$137, '')                  AS in_place_rent__c,
       NULLIF(t.$138, '')                  AS projected_acquisition_date__c,
       NULLIF(t.$139, '')                  AS projected_list_date__c,
       NULLIF(t.$140, '')                  AS days_on_market_flip__c,
       NULLIF(t.$141, '')                  AS days_on_market_rent__c,
       NULLIF(t.$142, '')                  AS marketing_and_tech__c,
       NULLIF(t.$143, '')                  AS acquisition_fees__c,
       NULLIF(t.$144, '')                  AS rehab_budget__c,
       NULLIF(t.$145, '')                  AS zillow_id__c,
       NULLIF(t.$146, '')                  AS house_canary_taxes__c,
       NULLIF(t.$147, '')                  AS off_market_zestimate__c,
       NULLIF(t.$148, '')                  AS blind_house_canary_avm__c,
       NULLIF(t.$149, '')                  AS zestimate_low__c,
       NULLIF(t.$150, '')                  AS zestimate_high__c,
       NULLIF(t.$151, '')                  AS house_canary_value_low__c,
       NULLIF(t.$152, '')                  AS house_canary_value_high__c,
       NULLIF(t.$153, '')                  AS zillow_rent_low__c,
       NULLIF(t.$154, '')                  AS zillow_rent_high__c,
       NULLIF(t.$155, '')                  AS house_canary_rent_low__c,
       NULLIF(t.$156, '')                  AS house_canary_rent_high__c,
       NULLIF(t.$157, '')                  AS repairs_and_maintenance__c,
       NULLIF(t.$158, '')                  AS turn__c,
       NULLIF(t.$159, '')                  AS capex__c,
       NULLIF(t.$160, '')                  AS tax_input__c,
       NULLIF(t.$161, '')                  AS hoa_input_annual__c,
       NULLIF(t.$162, '')                  AS max_rental_bid_model__c,
       NULLIF(t.$163, '')                  AS max_flip_bid_model__c,
       NULLIF(t.$164, '')                  AS public_remarks__c,
       NULLIF(t.$165, '')                  AS private_remarks__c,
       NULLIF(t.$166, '')                  AS broker_company__c,
       NULLIF(t.$167, '')                  AS broker_phone__c,
       NULLIF(t.$168, '')                  AS seller_phone__c,
       NULLIF(t.$169, '')                  AS deal_name_portfolio_tag__c,
       NULLIF(t.$170, '')                  AS projected_sale_date__c,
       NULLIF(t.$171, '')                  AS projected_lease_date__c,
       NULLIF(t.$172, '')                  AS max_bid_of_list_price__c,
       NULLIF(t.$173, '')                  AS unlevered_irr__c,
       NULLIF(t.$174, '')                  AS ami_rent_variance__c,
       NULLIF(t.$175, '')                  AS census_tract_income__c,
       NULLIF(t.$176, '')                  AS census_tract_rent__c,
       NULLIF(t.$177, '')                  AS zillow_standard_deviation__c,
       NULLIF(t.$178, '')                  AS house_canary_standard_deviation__c,
       NULLIF(t.$179, '')                  AS avm_standard_deviation__c,
       NULLIF(t.$180, '')                  AS zillow_rent_standard_deviation__c,
       NULLIF(t.$181, '')                  AS house_canary_rent_std_dev__c,
       NULLIF(t.$182, '')                  AS rent_avm_standard_deviation__c,
       NULLIF(t.$183, '')                  AS avm_variance_check__c,
       NULLIF(t.$184, '')                  AS flood_zone__c,
       NULLIF(t.$185, '')                  AS house_canary_beds__c,
       NULLIF(t.$186, '')                  AS house_canary_baths__c,
       NULLIF(t.$187, '')                  AS house_canary_square_feet__c,
       NULLIF(t.$188, '')                  AS house_canary_year_built__c,
       NULLIF(t.$189, '')                  AS house_canary_census_tract__c,
       NULLIF(t.$190, '')                  AS state_code__c,
       NULLIF(t.$191, '')                  AS county_code__c,
       NULLIF(t.$192, '')                  AS census_tract_code__c,
       NULLIF(t.$193, '')                  AS house_canary_debt__c,
       NULLIF(t.$194, '')                  AS lot_size__c,
       NULLIF(t.$195, '')                  AS equity_contribution__c,
       NULLIF(t.$196, '')                  AS loan_amount_warehouse__c,
       NULLIF(t.$197, '')                  AS loan_amount_securitization__c,
       NULLIF(t.$198, '')                  AS loan_refinance__c,
       NULLIF(t.$199, '')                  AS interest_expense_rent__c,
       NULLIF(t.$200, '')                  AS cash_flow__c,
       NULLIF(t.$201, '')                  AS total_days_2020__c,
       NULLIF(t.$202, '')                  AS lease_days_2020__c,
       NULLIF(t.$203, '')                  AS first_loan_payment_warehouse__c,
       NULLIF(t.$204, '')                  AS first_loan_payment_securitization__c,
       NULLIF(t.$205, '')                  AS exit_value__c,
       NULLIF(t.$206, '')                  AS year_1_taxes__c,
       NULLIF(t.$207, '')                  AS year_2_taxes__c,
       NULLIF(t.$208, '')                  AS year_3_taxes__c,
       NULLIF(t.$209, '')                  AS year_4_taxes__c,
       NULLIF(t.$210, '')                  AS year_5_taxes__c,
       NULLIF(t.$211, '')                  AS year_6_taxes__c,
       NULLIF(t.$212, '')                  AS year_1_revenue__c,
       NULLIF(t.$213, '')                  AS year_2_revenue__c,
       NULLIF(t.$214, '')                  AS year_3_revenue__c,
       NULLIF(t.$215, '')                  AS year_4_revenue__c,
       NULLIF(t.$216, '')                  AS year_5_revenue__c,
       NULLIF(t.$217, '')                  AS year_1_expenses__c,
       NULLIF(t.$218, '')                  AS year_2_expenses__c,
       NULLIF(t.$219, '')                  AS year_3_expenses__c,
       NULLIF(t.$220, '')                  AS year_4_expenses__c,
       NULLIF(t.$221, '')                  AS year_5_expenses__c,
       NULLIF(t.$222, '')                  AS year_1_unlevered_cash_flow__c,
       NULLIF(t.$223, '')                  AS year_2_unlevered_cash_flow__c,
       NULLIF(t.$224, '')                  AS year_3_unlevered_cash_flow__c,
       NULLIF(t.$225, '')                  AS year_4_unlevered_cash_flow__c,
       NULLIF(t.$226, '')                  AS year_5_unlevered_cash_flow__c,
       NULLIF(t.$227, '')                  AS year_1_interest_warehouse__c,
       NULLIF(t.$228, '')                  AS year_2_interest_warehouse__c,
       NULLIF(t.$229, '')                  AS year_3_interest_warehouse__c,
       NULLIF(t.$230, '')                  AS year_4_interest_warehouse__c,
       NULLIF(t.$231, '')                  AS year_5_interest_warehouse__c,
       NULLIF(t.$232, '')                  AS year_1_interest_securitization__c,
       NULLIF(t.$233, '')                  AS year_2_interest_securitization__c,
       NULLIF(t.$234, '')                  AS year_3_interest_securitization__c,
       NULLIF(t.$235, '')                  AS year_4_interest_securitization__c,
       NULLIF(t.$236, '')                  AS year_5_interest_securitization__c,
       NULLIF(t.$237, '')                  AS levered_equity__c,
       NULLIF(t.$238, '')                  AS year_1_levered_cash_flow__c,
       NULLIF(t.$239, '')                  AS year_2_levered_cash_flow__c,
       NULLIF(t.$240, '')                  AS year_3_levered_cash_flow__c,
       NULLIF(t.$241, '')                  AS year_4_levered_cash_flow__c,
       NULLIF(t.$242, '')                  AS year_5_levered_cash_flow__c,
       NULLIF(t.$243, '')                  AS exit_value_cap_rate__c,
       NULLIF(t.$244, '')                  AS p_i_payment_warehouse__c,
       NULLIF(t.$245, '')                  AS p_i_payment_securitization__c,
       NULLIF(t.$246, '')                  AS equity_multiple__c,
       NULLIF(t.$247, '')                  AS start_date__c,
       NULLIF(t.$248, '')                  AS end_of_period_1__c,
       NULLIF(t.$249, '')                  AS end_of_period_2__c,
       NULLIF(t.$250, '')                  AS end_of_period_3__c,
       NULLIF(t.$251, '')                  AS end_of_period_4__c,
       NULLIF(t.$252, '')                  AS end_of_period_5__c,
       NULLIF(t.$253, '')                  AS assessed_value__c,
       NULLIF(t.$254, '')                  AS addressformula__c,
       NULLIF(t.$255, '')                  AS external_id_1__c,
       NULLIF(t.$256, '')                  AS external_id_2__c,
       NULLIF(t.$257, '')                  AS external_id_3__c,
       NULLIF(t.$258, '')                  AS google_maps_url__c,
       NULLIF(t.$259, '')                  AS house_canary_rent_cma_link__c,
       NULLIF(t.$260, '')                  AS house_canary_hoa_fee__c,
       NULLIF(t.$261, '')                  AS house_canary_hoa_frequency__c,
       NULLIF(t.$262, '')                  AS estimated_rent__c,
       NULLIF(t.$263, '')                  AS bad_debt_and_vacancy__c,
       NULLIF(t.$264, '')                  AS net_operating_income__c,
       NULLIF(t.$265, '')                  AS discount_at_max_bid__c,
       NULLIF(t.$266, '')                  AS basis__c,
       NULLIF(t.$267, '')                  AS annualized_flip_return__c,
       NULLIF(t.$268, '')                  AS flip_project_return__c,
       NULLIF(t.$269, '')                  AS projected_flip_profit__c,
       NULLIF(t.$270, '')                  AS cost_basis_flip__c,
       NULLIF(t.$271, '')                  AS cost_basis_rent__c,
       NULLIF(t.$272, '')                  AS holding_costs_rent__c,
       NULLIF(t.$273, '')                  AS holding_costs_flip__c,
       NULLIF(t.$274, '')                  AS rehab_fee__c,
       NULLIF(t.$275, '')                  AS insurance__c,
       NULLIF(t.$276, '')                  AS gross_rent__c,
       NULLIF(t.$277, '')                  AS estimated_gross_income__c,
       NULLIF(t.$278, '')                  AS property_management_fee__c,
       NULLIF(t.$279, '')                  AS leasing_fee__c,
       NULLIF(t.$280, '')                  AS assessment_baths__c,
       NULLIF(t.$281, '')                  AS assessment_beds__c,
       NULLIF(t.$282, '')                  AS assessment_square_feet__c,
       NULLIF(t.$283, '')                  AS assessment_year_built__c,
       NULLIF(t.$284, '')                  AS raw_address__c,
       NULLIF(t.$285, '')                  AS year_built__c,
       NULLIF(t.$286, '')                  AS rehab_fee_percent__c,
       NULLIF(t.$287, '')                  AS annual_vacant_utilities__c,
       NULLIF(t.$288, '')                  AS interest_expense_flip_percent__c,
       NULLIF(t.$289, '')                  AS interest_expense_rent_percent__c,
       NULLIF(t.$290, '')                  AS required_flip_profit__c,
       NULLIF(t.$291, '')                  AS vacancy_loss_percent__c,
       NULLIF(t.$292, '')                  AS bad_debt_percent__c,
       NULLIF(t.$293, '')                  AS property_management_fee_percent__c,
       NULLIF(t.$294, '')                  AS leasing_fee_percent__c,
       NULLIF(t.$295, '')                  AS max_offer_to_list__c,
       NULLIF(t.$296, '')                  AS expense_growth__c,
       NULLIF(t.$297, '')                  AS rent_growth__c,
       NULLIF(t.$298, '')                  AS projected_hpa__c,
       NULLIF(t.$299, '')                  AS interest_rate_spread__c,
       NULLIF(t.$300, '')                  AS ltv_underwriting__c,
       NULLIF(t.$301, '')                  AS required_cap_rate_newer__c,
       NULLIF(t.$302, '')                  AS required_cap_rate_older__c,
       NULLIF(t.$303, '')                  AS assumed_exit_cap__c,
       NULLIF(t.$304, '')                  AS required_discount__c,
       NULLIF(t.$305, '')                  AS exit_costs_flip__c,
       NULLIF(t.$306, '')                  AS exit_costs_rental__c,
       NULLIF(t.$307, '')                  AS ltv_securitization__c,
       NULLIF(t.$308, '')                  AS loan_fees__c,
       NULLIF(t.$309, '')                  AS i_o_period_months__c,
       NULLIF(t.$310, '')                  AS amortization_months__c,
       NULLIF(t.$311, '')                  AS initial_vacancy__c,
       NULLIF(t.$312, '')                  AS hold__c,
       NULLIF(t.$313, '')                  AS pre_secur_period__c,
       NULLIF(t.$314, '')                  AS libor_rate__c,
       NULLIF(t.$315, '')                  AS reprocess_date__c,
       CURRENT_TIMESTAMP::timestamp_ntz(9) AS etl_inserted_date,
       CURRENT_USER()                      AS etl_inserted_by,
       TRUE                                AS is_current
FROM   @STAGE.AZSTAGE/SALESFORCE/LEAD/LEAD.csv (file_format => 'STAGE.CSV_FORMAT') AS t 
WHERE ID IS NOT NULL 
;