/*CHANGE*/
DELETE FROM etl_mgmt.etl_config WHERE area = 'TIER1';

INSERT INTO etl_mgmt.etl_config (area,config_order,configuration) 
SELECT Column1 AS area, Column2 AS config_order, PARSE_JSON(Column3) AS configuration
FROM VALUES 
('TIER1',1,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ADMIN.BUYER_FILTER_CRITERIA"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ADMIN"
,"PRIMARY_SOURCE_TABLE_NAME":"BUYER_FILTER_CRITERIA"
,"PRIMARY_SOURCE_JOIN_KEYS":"ON a.BUYER = ct.BUYER"
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ADMIN_BUYER_FILTER_CRITERIA"
,"DESTINATION_VIEW_NAME":"VW_ADMIN_BUYER_FILTER_CRITERIA"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_BUYER_FILTER_CRITERIA_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1aF8A7_nV-pNNMC_NDk-n6A0HfCFDwqmzWqAnFLKFTfs"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',2,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ADMIN.BUYER_GLOBAL_ASSUMPTIONS"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ADMIN"
,"PRIMARY_SOURCE_TABLE_NAME":"BUYER_GLOBAL_ASSUMPTIONS"
,"PRIMARY_SOURCE_JOIN_KEYS":"ON a.BUYER = ct.BUYER AND a.TYPE = ct.TYPE"
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ADMIN_BUYER_GLOBAL_ASSUMPTIONS"
,"DESTINATION_VIEW_NAME":"VW_ADMIN_BUYER_GLOBAL_ASSUMPTIONS"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_BUYER_GLOBAL_ASSUMPTIONS_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1Mp6jgy4nGbk_LY8-3nmtq1iMTOL5tmuDvFjd8oGT-Y0"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',3,
'{
"SourceType":"GOOGLE_MULTISHEETS"
,"TaskName":"Load ADMIN.BUYER_ZIP_FILTER"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ADMIN"
,"PRIMARY_SOURCE_TABLE_NAME":"BUYER_ZIP_FILTER"
,"PRIMARY_SOURCE_JOIN_KEYS":"ON a.BUYER = ct.BUYER"
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ADMIN_BUYER_ZIP_FILTER"
,"DESTINATION_VIEW_NAME":"VW_ADMIN_BUYER_ZIP_FILTER"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_BUYER_ZIP_FILTER_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1QPvjvqYFolkBnvt0KsPrzFKqj_7o6fVf_y1-7xIRrNM"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',4,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ADMIN.GLOBAL_ASSUMPTIONS"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ADMIN"
,"PRIMARY_SOURCE_TABLE_NAME":"GLOBAL_ASSUMPTIONS"
,"PRIMARY_SOURCE_JOIN_KEYS":"ON a.ASSUMPTION = ct.ASSUMPTION"
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ADMIN_GLOBAL_ASSUMPTIONS"
,"DESTINATION_VIEW_NAME":"VW_ADMIN_GLOBAL_ASSUMPTIONS"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_ADMIN_GLOBAL_ASSUMPTIONS_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1zkEKq60-ftA5PTv25RgbumB5igA-DHjBca0Q3dgMjhc"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',5,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ADMIN.STATE"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ADMIN"
,"PRIMARY_SOURCE_TABLE_NAME":"STATE"
,"PRIMARY_SOURCE_JOIN_KEYS":"ON a.STATE_CODE = ct.STATE_CODE AND a.INSURANCE_RATE = ct.INSURANCE_RATE"
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ADMIN_STATE"
,"DESTINATION_VIEW_NAME":"VW_ADMIN_STATE"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_ADMIN_STATE_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1xOyolFxBRARkscQe3b-Lup72zyCQFrblBaFZ7tCOwHY"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',6,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ADMIN.REHAB_MATRIX"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ADMIN"
,"PRIMARY_SOURCE_TABLE_NAME":"REHAB_MATRIX"
,"PRIMARY_SOURCE_JOIN_KEYS":"ON a.YEAR_BUILT = ct.YEAR_BUILT AND a.MLS_PSF = ct.MLS_PSF"
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ADMIN_REHAB_MATRIX"
,"DESTINATION_VIEW_NAME":"VW_ADMIN_REHAB_MATRIX"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_ADMIN_REHAB_MATRIX_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"19gfTG33r66c2la26aomy9HZ36J3bfCcJeNr9Xw2lTKo"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',7,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ADMIN.HOA"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ADMIN"
,"PRIMARY_SOURCE_TABLE_NAME":"HOA"
,"PRIMARY_SOURCE_JOIN_KEYS":"ON a.FREQUENCY = ct.FREQUENCY"
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ADMIN_HOA"
,"DESTINATION_VIEW_NAME":"VW_ADMIN_HOA"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_ADMIN_HOA_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1mbu75kGLgG_bxzJbWNkw-qt5eWg9TwZBF7Qzw3Dl1Vk"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',8,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ADMIN.ZIP_CODE_AMI"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ADMIN"
,"PRIMARY_SOURCE_TABLE_NAME":"ZIP_CODE_AMI"
,"PRIMARY_SOURCE_JOIN_KEYS":"ON a.ZIP_CODE = ct.ZIP_CODE"
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ADMIN_ZIP_CODE_AMI"
,"DESTINATION_VIEW_NAME":"VW_ADMIN_ZIP_CODE_AMI"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_ADMIN_ZIP_CODE_AMI_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1QCUb2inHX1doRl613EVfx3DhOpdPFrZ2r53YaBGsjtE"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',9,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ADMIN.ZIP_CODE_AMI"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ADMIN"
,"PRIMARY_SOURCE_TABLE_NAME":"ZIP_CODE_AMI"
,"PRIMARY_SOURCE_JOIN_KEYS":"ON a.ZIP_CODE = ct.ZIP_CODE"
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ADMIN_ZIP_CODE_AMI"
,"DESTINATION_VIEW_NAME":"VW_ADMIN_ZIP_CODE_AMI"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_ADMIN_ZIP_CODE_AMI_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1dMqVl7RMPOgAG-tHwAdtFEsulAk5M1cTLCpvLxRcxnk"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',10,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ADMIN.FLOOD_INSURANCE"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ADMIN"
,"PRIMARY_SOURCE_TABLE_NAME":"FLOOD_INSURANCE"
,"PRIMARY_SOURCE_JOIN_KEYS":"ON a.FLOOD_ZONE = ct.FLOOD_ZONE"
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ADMIN_FLOOD_INSURANCE"
,"DESTINATION_VIEW_NAME":"VW_ADMIN_FLOOD_INSURANCE"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_ADMIN_FLOOD_INSURANCE_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1PIUzL7V14yLT7LFRcjqPTLGeUH93pf_S2VRLqISZbqk"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',11,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ADMIN.FILTER_CRITERIA"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ADMIN"
,"PRIMARY_SOURCE_TABLE_NAME":"FILTER_CRITERIA"
,"PRIMARY_SOURCE_JOIN_KEYS":"ON a.METRIC = ct.METRIC"
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ADMIN_FILTER_CRITERIA"
,"DESTINATION_VIEW_NAME":"VW_ADMIN_FILTER_CRITERIA"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_ADMIN_FILTER_CRITERIA_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1sdJ4pVCBjZcNJ4eu0rtJAZ61CsX8EV-smm6lE8SOENU"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',12,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ADMIN.GLOBAL_ASSUMPTIONS"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ADMIN"
,"PRIMARY_SOURCE_TABLE_NAME":"GLOBAL_ASSUMPTIONS"
,"PRIMARY_SOURCE_JOIN_KEYS":"ON a.ASSUMPTION = ct.ASSUMPTION"
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ADMIN_GLOBAL_ASSUMPTIONS"
,"DESTINATION_VIEW_NAME":"VW_ADMIN_GLOBAL_ASSUMPTIONS"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_ADMIN_GLOBAL_ASSUMPTIONS_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1zkEKq60-ftA5PTv25RgbumB5igA-DHjBca0Q3dgMjhc"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
 ('TIER1',13,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ADMIN.MSA"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ADMIN"
,"PRIMARY_SOURCE_TABLE_NAME":"MSA"
,"PRIMARY_SOURCE_JOIN_KEYS":""
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ADMIN_MSA"
,"DESTINATION_VIEW_NAME":"VW_ADMIN_MSA"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_ADMIN_MSA_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1VCi6NcGbku3c7sJT5M4zeLlizOi6sUGGNnWGaSqmDgY"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',14,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ADMIN.COUNTY_TAX"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ADMIN"
,"PRIMARY_SOURCE_TABLE_NAME":"COUNTY_TAX"
,"PRIMARY_SOURCE_JOIN_KEYS":""
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ADMIN_COUNTY_TAX"
,"DESTINATION_VIEW_NAME":"VW_ADMIN_COUNTY_TAX"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_ADMIN_COUNTY_TAX_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1ypC9jmkn_p1atCr6TIKeddVIAAEn0jc-fayR964UNYg"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',15,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ADMIN.ZIP_FILTER"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ADMIN"
,"PRIMARY_SOURCE_TABLE_NAME":"ZIP_FILTER"
,"PRIMARY_SOURCE_JOIN_KEYS":""
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ADMIN_ZIP_FILTER"
,"DESTINATION_VIEW_NAME":"VW_ADMIN_ZIP_FILTER"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_ADMIN_ZIP_FILTER_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1Ve38MBALV0xAmwAS2ls8oNmyWbAuEFs2iekyea4_aMg"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',16,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ONE_OFF.ADDRESS_VALIDATOR"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ONE_OFF"
,"PRIMARY_SOURCE_TABLE_NAME":"ADDRESS_VALIDATOR"
,"PRIMARY_SOURCE_JOIN_KEYS":""
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ONE_OFF_ADDRESS_VALIDATOR"
,"DESTINATION_VIEW_NAME":"VW_ONE_OFF_ADDRESS_VALIDATOR"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_ONE_OFF_ADDRESS_VALIDATOR_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1o7xai5eS23hn8QPZfF8_uj9OrgJUDFHZfiqz3pCxHSY"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',17,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ONE_OFF.DEAL_UPLOAD"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ONE_OFF"
,"PRIMARY_SOURCE_TABLE_NAME":"DEAL_UPLOAD"
,"PRIMARY_SOURCE_JOIN_KEYS":""
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ONE_OFF_DEAL_UPLOAD"
,"DESTINATION_VIEW_NAME":"VW_ONE_OFF_DEAL_UPLOAD"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_ONE_OFF_DEAL_UPLOAD_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1Q_FIyjo9gtH1NoJULSk0GN8zG01eaCesyHiIQ7Ph4sM"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',18,
'{
"SourceType":"GOOGLE_SHEETS"
,"TaskName":"Load ONE_OFF.BUSTOFFER"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"ONE_OFF"
,"PRIMARY_SOURCE_TABLE_NAME":"BUSTOFFER"
,"PRIMARY_SOURCE_JOIN_KEYS":""
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_SCHEMA_NAME":"STAGE"
,"DESTINATION_TABLE_NAME":"ONE_OFF_BUSTOFFER"
,"DESTINATION_VIEW_NAME":"VW_ONE_OFF_BUSTOFFER"
,"CDCType":"0"
,"SQLContainer":"etl-management"
,"SQLDirectory":"sql-queries"
,"SQLInsertFileName":"DISCOVERY_ONE_OFF_BUSTOFFER_query.json"
,"BlobContainer":"source"
,"GoogleSheetID":"1qhI1niVqjHm9U3Wps74KNzoJDk8gb5Hq9FiOVTkGNf4"
,"RelativeURL":"nan"
,"BaseURL":"nan"
}')
,
('TIER1',50,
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
,"SelectColumnSQL":"SELECT id, Additional_Broker_Email__c, Additional_Broker_First_Name__c, Additional_Broker_Last_Name__c, Additional_Broker_Phone__c, Additional_Seller_Email__c, Additional_Seller_Email_2__c, Additional_Seller_First_Name__c, Additional_Seller_First_Name_2__c, Additional_Seller_Last_Name__c, Additional_Seller_Last_Name_2__c, Additional_Seller_Phone__c, Additional_Seller_Phone_2__c, Address__c, AddressFormula__c, Airport_Noise__c, AMI_Rent_Variance__c, Approval_Comments__c, Area_Median_Income__c, Area_Median_Income_Rent__c, Assessed_Value__c, Assessment_Baths__c, Assessment_Beds__c, Assessment_Square_Feet__c, Assessment_Year_Built__c, AVM_Standard_Deviation__c, AVM_Variance_Check__c, Baths__c, Beds__c, Best_and_Final_Price__c, Blind_House_Canary_AVM__c, Broker_Company__c, Broker_Name__c, Broker_Phone__c, Census_Tract_Code__c, Census_Tract_Income__c, Census_Tract_Rent__c, City, City__c, City_Formula__c, Closing_Date__c, Closing_date_formula__c, Collateral_analytics__c, Community_Name__c, Company, Construction_Estimate__c, Contract_Expiration_Date__c, Core_logic__c, Counter_Offer_Price__c, Country, County__c, County_Code__c, CreatedById, Credit_at_Closing__c, Deal_Name_Portfolio_Tag__c, Deal_Source__c, Debt__c, Discount_at_Max_Bid__c, Dual_Track__c, Email, Estimated_ARV__c, Estimated_As_Is_Value__c, Estimated_HOA__c, Estimated_Rent__c, Estimated_Taxes__c, External_ID_1__c, External_ID_2__c, External_ID_3__c, External_lead_id__c, Fema_Zone__c, FirstName, Flood_Factor_Score__c, Flood_Insurance_Rate__c, Flood_Zone__c, Floorplan_Model__c, GeocodeAccuracy, Google_Maps_URL__c, Google_Search_Link__c, has_backyard_patio__c, has_carpet__c, has_ceiling_fans__c, has_fenced_in_yard__c, has_finished_basement__c, has_fireplace__c, has_garbage_disposal__c, has_granite_countertops__c, has_hardwood_floors__c, has_high_ceilings__c, has_large_backyard__c, has_master_suite__c, has_open_layout_floorplan__c, has_screened_in_porch__c, has_stainless_steel_appliances__c, has_storm_shelter__c, has_unfinished_basement__c, has_walk_in_closets__c, HOA_Frequency__c, HOA_Input_Annual__c, Home_Warranty_Duration__c, Home_Warranty_Type__c, House_Canary_Baths__c, House_Canary_Beds__c, House_Canary_Census_Tract__c, House_Canary_Debt__c, House_Canary_HOA_Fee__c, House_Canary_HOA_Frequency__c, House_Canary_Link__c, House_Canary_Rent__c, House_Canary_Rent_CMA_Link__c, House_Canary_Rent_High__c, House_Canary_Rent_Low__c, House_Canary_Rent_Std_Dev__c, House_Canary_Square_Feet__c, House_Canary_Standard_Deviation__c, House_Canary_Tax_Year__c, House_Canary_Taxes__c, House_Canary_Value__c, House_Canary_Value_High__c, House_Canary_Value_Low__c, House_Canary_Year_Built__c, iBuyer_Comment__c, In_Place_Lease_End_Date__c, In_Place_Rent__c, Inspection_Diligence_Objection_Date__c, isPortfolioLead__c, Jigsaw, Landing_URL__c, LastModifiedById, LastName, Latitude, Lead_Date__c, Lead_Source__c, LeadID__c, LeadSource, Libor_Rate__c, List_Price__c, Local_Noise_Score__c, Longitude, Lot_Number__c, Lot_Size__c, Melissa_Value__c, MSA__c, Name, NumberOfEmployees, Off_Market_Zestimate__c, Opportunityflag__c, Owner_Occupied_Yes_No__c, OwnerId, Parcel_PIN__c, Phone, PhotoUrl, Portfolio__c, PostalCode, Pre_Opportunity_Offer_Amount__c, Primary_Contact_Email__c, Primary_Contact_Phone__c, Private_Remarks__c, Property_Type__c, Public_Remarks__c, Quantarium__c, Rating, Raw_Address__c, Ready_for_Offer__c, Realtor_URL__c, RecordTypeId, Referral_URL__c, Rehab_Budget__c, Rent_AVM_Standard_Deviation__c, Rent_Comp_1__c, Rent_Comp_1_Comments__c, Rent_Comp_2__c, Rent_Comp_2_Comments__c, Rent_Comp_3__c, Rent_Comp_3_Comments__c, Rent_Input__c, Reprocess_Date__c, Restricted_Source__c, Score_Text__c, Seller_Name__c, seller_name_full__c, Seller_Phone__c, smagicinteract__SMSOptOut__c, Square_Footage__c, Start_Date__c, State, State__c, State_Code__c, State_Insurance_Rate__c, stateformula__c, Status, Street, Street_Number__c, Street_Name__c, Subtype__c, Survey_Diligence_Objection_Date__c, Tax_Input__c, Tenanted_Yes_No__c, Title, Title_Company__c, Title_Diligence_Objection_Date__c, Title_Email__c, Total_Score__c, Traffic_Noise__c, Transit_Score__c, Type__c, Unique_ID__c, Value_Comp_1__c, Value_Comp_1_Comments__c, Value_Comp_2__c, Value_Comp_2_Comments__c, Value_Comp_3__c, Value_Comp_3_Comments__c, Value_Input__c, Walk_Score__c, Website, Year_Built__c, Zestimate__c, Zestimate_High__c, Zestimate_Low__c, Zillow_ID__c, Zillow_Link__c, Zillow_Rent__c, Zillow_Rent_High__c, Zillow_Rent_Low__c, Zillow_Rent_Standard_Deviation__c, Zillow_Standard_Deviation__c, Zip__c, Zipformula__c, isDeleted, Raw_Street_Number__c, Snowflake_Contact_Key__c FROM Lead WHERE LastModifiedDate >= @CDCDATE"
,"CDCType":"0"
,"SYS_CHANGE_VERSION_START":"0"
,"DESTINATION_VIEW_NAME":""
,"PRIMARY_SOURCE_JOIN_KEYS":""
,"SQLContainer":""
,"SQLDirectory":""
,"SQLInsertFileName":""
}')
,
('TIER1',51,
'{
"SourceType":"SALESFORCE"
,"TaskName":"Load SALESFORCE.OFFER"
,"TaskGroup":"Load Discovery"
,"PRIMARY_SOURCE_SCHEMA_NAME":"STAGE"
,"PRIMARY_SOURCE_TABLE_NAME":"SALESFORCE_OFFER"
,"DESTINATION_SCHEMA_NAME":"SALESFORCE"
,"DESTINATION_TABLE_NAME":"OFFER"
,"MergeType":"TYPE2"
,"BlobContainer":"source"
,"SelectColumnSQL":"SELECT Id,Buyer__c,Lead_ID__c,Acquisition_Fees__c,Actual_Buyer_Offer__c,Amoritization_Months__c,Annual_Vacant_Utilities__c,Annualized_Return__c,Assumed_Exit_Cap__c,Bad_Debt__c,Bad_Debt_And_Vacancy__c,Bad_Debt_Percent__c,Best_And_Final_Price__c,Cap_Rate__c,Cap_Rate_Max_Bid__c,Capex__c,Cash_Flow__c,Cost_Basis__c,Counter_Offer_Price__c,CreatedById,CreatedDate,Days_on_Market__c,Discount_at_Max_Bid__c,Discount_Max_Bid__c,Earnest_Money__c,Equity_Contribution__c,Equity_Multiple__c,Estimated_ARV__c,Estimated_Gross_Income__c,Exit_Costs__c,Exit_Value_Cap_Rate__c,EXIT_VALUE_HPA_ADJUSTED_ARV__c,Expense_Growth__c,First_Loan_Payment_Securitization__c,First_Loan_Payment_Warehouse__c,Gross_Rent__c,Hold__c,Holding_Costs__c,Holding_Costs_Flip__c,Holding_Costs_Rent__c,Homes_ID__c,I_O_Period_Months__c,Initial_Bid_Price__c,Initial_Vacancy__c,Insurance__c,Interest_Expense__c,Interest_Expense_Percent__c,Interest_Rate_Spread__c,IsDeleted,LastActivityDate,LastModifiedById,LastModifiedDate,LastReferencedDate,LastViewedDate,Lease_Days__c,Leasing_Fee__c,Leasing_Fee_Percent__c,Levered_Equity__c,List_Price__c,Loan_Amount_Securitization__c,Loan_Amount_Warehouse__c,Loan_Fees__c,Loan_Refinance__c,LTV_Securitization__c,LTV_Underwriting__c,Marketing_and_Tech__c,Max_Bid_of_List_Price__c,Max_Offer_Price__c,Max_Offer_to_List__c,Meets_BuyBox__c,Name,Net_Operating_Income__c,Offer_ARV__c,Offer_Status__c,Offercalculation__c,Opportunity__c,OwnerId,P_I_Payment_Securitization__c,P_I_Payment_Warehouse__c,Partner__c,portfolio__c,Pre_Contract_Buyer__c,Pre_Secur_Period__c,Project_Return__c,Projected_Acquisition_Date__c,Projected_Disposition_Date__c,Projected_HPA__c,Projected_List_Date__c,Projected_Profit__c,Property_Management_Fee__c,Property_Management_Fee_Percent__c,Rehab_Auction_PSF__c,Rehab_Budget__c,Rehab_Estimate_PSF__c,Rehab_Fee__c,Rehab_Fee_Percent__c,Reject_Reason__c,Rent_Growth__c,Repairs_and_Maintenance__c,Required_Annual_Return__c,Required_Cap_Rate__c,Required_Cap_Rate_Newer__c,Required_Discount__c,Required_Flip_Profit__c,Required_Profit__c,Start_Date__c,Swift_Fee__c,SystemModstamp,Total_Days__c,Turn__c,Unlevered_IRR__c,Vacancy__c,Vacancy_Loss_Percent__c,Year_1_Expenses__c,Year_1_Interest_Securitization__c,Year_1_Interest_Warehouse__c,Year_1_Levered_Cash_Flow__c,Year_1_Revenue__c,Year_1_Taxes__c,Year_1_Unlevered_Cash_Flow__c,Year_2_Expenses__c,Year_2_Interest_Securitization__c,Year_2_Interest_Warehouse__c,Year_2_Levered_Cash_Flow__c,Year_2_Revenue__c,Year_2_Taxes__c,Year_2_Unlevered_Cash_Flow__c,Year_3_Expenses__c,Year_3_Interest_Securitization__c,Year_3_Interest_Warehouse__c,Year_3_Levered_Cash_Flow__c,Year_3_Revenue__c,Year_3_Taxes__c,Year_3_Unlevered_Cash_Flow__c,Year_4_Expenses__c,Year_4_Interest_Securitization__c,Year_4_Interest_Warehouse__c,Year_4_Levered_Cash_Flow__c,Year_4_Revenue__c,Year_4_Taxes__c,Year_4_Unlevered_Cash_Flow__c,Year_5_Expenses__c,Year_5_Interest_Securitization__c,Year_5_Interest_Warehouse__c,Year_5_Levered_Cash_Flow__c,Year_5_Revenue__c,Year_5_Taxes__c,Year_5_Unlevered_Cash_Flow__c,Year_6_Taxes__c, External_Offer_ID__c, Snowflake_Buyer_Key__c, Snowflake_Lead_Key__c FROM Offer__c WHERE LastModifiedDate >= @CDCDATE" 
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