/*CHANGE*/
DROP TABLE IF EXISTS DV.SAT_LEAD;
DROP TABLE IF EXISTS DV.SAT_SALESFORCE_LEAD; 

CREATE OR REPLACE TABLE DV.SAT_LEAD_SALESFORCE( 
	TABLE_KEY 								VARCHAR(50) NOT NULL 
	,LEAD_KEY								VARCHAR(50) NOT NULL 
	,EFFECTIVE_FROM_DATE 					TIMESTAMP_NTZ(9) NOT NULL 
	,EFFECTIVE_TO_DATE 						TIMESTAMP_NTZ(9) NOT NULL 

	,PROPERTY_KEY							VARCHAR(50) NOT NULL 
	,CONTACT_KEY							VARCHAR(50) NOT NULL 
    ,LEAD_SOURCE                            VARCHAR(50) NOT NULL 
	,LEAD_DATE								DATE NOT NULL 
	,ID 									VARCHAR(50) NOT NULL 

    ,Additional_Broker_Email__c	            VARCHAR(500)
    ,Additional_Broker_First_Name__c        VARCHAR(255)
    ,Additional_Broker_Last_Name__c	        VARCHAR(255)
    ,Additional_Broker_Phone__c	            VARCHAR(50)
    ,Additional_Seller_Email__c	            VARCHAR(255)
    ,Additional_Seller_Email_2__c	        VARCHAR(255)
    ,Additional_Seller_First_Name__c	    VARCHAR(255)
    ,Additional_Seller_First_Name_2__c	    VARCHAR(255)
    ,Additional_Seller_Last_Name__c	        VARCHAR(255)
    ,Additional_Seller_Last_Name_2__c	    VARCHAR(255)
    ,Additional_Seller_Phone__c	            VARCHAR(50)
    ,Additional_Seller_Phone_2__c	        VARCHAR(50)
    ,Address__c	                            VARCHAR(255)
    ,AddressFormula__c	                    VARCHAR
    ,Airport_Noise__c	                    VARCHAR(255)
    ,AMI_Rent_Variance__c	                NUMBER(18,2)
    ,Approval_Comments__c	                VARCHAR(255)
    ,Area_Median_Income__c	                NUMBER(18,2)
    ,Area_Median_Income_Rent__c	            NUMBER(18,2)
    ,Assessed_Value__c	                    NUMBER(38,0)
    ,Assessment_Baths__c	                NUMBER(18,1)
    ,Assessment_Beds__c	                    NUMBER(38,0)
    ,Assessment_Square_Feet__c	            NUMBER(38,0)
    ,Assessment_Year_Built__c	            NUMBER(38,0)
    ,AVM_Standard_Deviation__c	            NUMBER(18,2)
    ,AVM_Variance_Check__c	                BOOLEAN
    ,Baths__c	                            NUMBER(18,2)
    ,Beds__c	                            NUMBER(38,0)
    ,Best_and_Final_Price__c	            NUMBER(38,0)
    ,Blind_House_Canary_AVM__c	            NUMBER(38,0)
    ,Broker_Company__c	                    VARCHAR(100)
    ,Broker_Name__c	                        VARCHAR(255)
    ,Broker_Phone__c	                    VARCHAR(50)
    ,Census_Tract_Code__c	                NUMBER(18,2)
    ,Census_Tract_Income__c	                NUMBER(18,2)
    ,Census_Tract_Rent__c	                NUMBER(18,2)
    ,City	                                VARCHAR(255)
    ,City__c	                            VARCHAR(255)
    ,City_Formula__c	                    VARCHAR(255)
    ,Closing_Date__c	                    DATE
    ,Closing_date_formula__c	            VARCHAR(500)
    ,Collateral_analytics__c	            NUMBER(18,2)
    ,Community_Name__c	                    VARCHAR(255)
    ,Company	                            VARCHAR(255)
    ,Construction_Estimate__c	            NUMBER(38,0)
    ,Contract_Expiration_Date__c	        DATE
    ,Core_logic__c	                        NUMBER(18,2)
    ,Counter_Offer_Price__c	                NUMBER(38,0)
    ,Country	                            VARCHAR(255)
    ,County__c	                            VARCHAR(255)
    ,County_Code__c	                        NUMBER(38,0)
    ,CreatedById	                        VARCHAR(255)
    ,Credit_at_Closing__c	                NUMBER(18,2)
    ,Deal_Name_Portfolio_Tag__c	            VARCHAR(100)
    ,Deal_Source__c	                        VARCHAR(255)
    ,Debt__c	                            NUMBER(38,0)
    ,Discount_at_Max_Bid__c	                NUMBER(18,2)
    ,Dual_Track__c	                        BOOLEAN
    ,Email	                                VARCHAR(255)
    ,Estimated_ARV__c	                    NUMBER(38,0)
    ,Estimated_As_Is_Value__c	            NUMBER(38,0)
    ,Estimated_HOA__c	                    NUMBER(18,2)
    ,Estimated_Rent__c	                    NUMBER(18,2)
    ,Estimated_Taxes__c	                    NUMBER(18,2)
    ,External_ID_1__c	                    VARCHAR(255)
    ,External_ID_2__c	                    VARCHAR(255)
    ,External_ID_3__c	                    VARCHAR(255)
    ,External_lead_id__c	                VARCHAR(255)
    ,Fema_Zone__c	                        VARCHAR(255)
    ,FirstName	                            VARCHAR(255)
    ,Flood_Factor_Score__c	                NUMBER(18,2)
    ,Flood_Insurance_Rate__c	            NUMBER(18,4)
    ,Flood_Zone__c	                        VARCHAR(50)
    ,Floorplan_Model__c	                    VARCHAR(255)
    ,GeocodeAccuracy	                    VARCHAR(255)
    ,Google_Maps_URL__c	                    VARCHAR(255)
    ,Google_Search_Link__c	                VARCHAR(255)
    ,Has_backyard_patio__c	                BOOLEAN
    ,Has_carpet__c	                        BOOLEAN
    ,Has_ceiling_fans__c	                BOOLEAN
    ,Has_fenced_in_yard__c	                BOOLEAN
    ,Has_finished_basement__c	            BOOLEAN
    ,Has_fireplace__c	                    BOOLEAN
    ,Has_garbage_disposal__c	            BOOLEAN
    ,Has_granite_countertops__c	            BOOLEAN
    ,Has_hardwood_floors__c	                BOOLEAN
    ,Has_high_ceilings__c	                BOOLEAN
    ,Has_large_backyard__c	                BOOLEAN
    ,Has_master_suite__c	                BOOLEAN
    ,Has_open_layout_floorplan__c	        BOOLEAN
    ,Has_screened_in_porch__c	            BOOLEAN
    ,Has_stainless_steel_appliances__c	    BOOLEAN
    ,Has_storm_shelter__c	                BOOLEAN
    ,Has_unfinished_basement__c	            BOOLEAN
    ,Has_walk_in_closets__c	                BOOLEAN
    ,HOA_Frequency__c	                    VARCHAR(255)
    ,HOA_Input_Annual__c	                NUMBER(18,2)
    ,Home_Warranty_Duration__c	            VARCHAR(255)
    ,Home_Warranty_Type__c	                VARCHAR(255)
    ,House_Canary_Baths__c	                NUMBER(18,1)
    ,House_Canary_Beds__c	                NUMBER(38,0)
    ,House_Canary_Census_Tract__c	        NUMBER(38,0)
    ,House_Canary_Debt__c	                NUMBER(38,0)
    ,House_Canary_HOA_Fee__c	            NUMBER(18,2)
    ,House_Canary_HOA_Frequency__c	        NUMBER(38,0)
    ,House_Canary_Link__c	                VARCHAR(255)
    ,House_Canary_Rent__c	                NUMBER(38,0)
    ,House_Canary_Rent_CMA_Link__c	        VARCHAR(255)
    ,House_Canary_Rent_High__c	            NUMBER(18,2)
    ,House_Canary_Rent_Low__c	            NUMBER(18,2)
    ,House_Canary_Rent_Std_Dev__c	        NUMBER(18,2)
    ,House_Canary_Square_Feet__c	        NUMBER(38,0)
    ,House_Canary_Standard_Deviation__c	    NUMBER(18,2)
    ,House_Canary_Tax_Year__c	            NUMBER(38,0)
    ,House_Canary_Taxes__c	                NUMBER(18,2)
    ,House_Canary_Value__c	                NUMBER(38,0)
    ,House_Canary_Value_High__c	            NUMBER(38,0)
    ,House_Canary_Value_Low__c	            NUMBER(38,0)
    ,House_Canary_Year_Built__c	            NUMBER(38,0)
    ,iBuyer_Comment__c	                    VARCHAR
    ,In_Place_Lease_End_Date__c	            DATE
    ,In_Place_Rent__c	                    NUMBER(18,2)
    ,Inspection_Diligence_Objection_Date__c	DATE
	,IsDeleted 								BOOLEAN 
    ,isPortfolioLead__c	                    BOOLEAN
    ,Jigsaw	                                VARCHAR(20)
    ,Landing_URL__c	                        VARCHAR(255)
    ,LastModifiedById	                    VARCHAR(255)
    ,LastName	                            VARCHAR(255)
    ,Latitude	                            VARCHAR(255)
    ,Lead_Date__c	                        DATE
    ,Lead_Source__c	                        VARCHAR(255)
    ,LeadID__c	                            VARCHAR(255)
    ,LeadSource	                            VARCHAR(255)
    ,Libor_Rate__c	                        NUMBER(18,4)
    ,List_Price__c	                        NUMBER(38,0)
    ,Local_Noise_Score__c	                VARCHAR(255)
    ,Longitude	                            VARCHAR(255)
    ,Lot_Number__c	                        VARCHAR(255)
    ,Lot_Size__c	                        NUMBER(38,0)
    ,Melissa_Value__c	                    NUMBER(38,0)
    ,MSA__c	                                VARCHAR(100)
    ,Name	                                VARCHAR(255)
    ,NumberOfEmployees	                    NUMBER(8,0)
    ,Off_Market_Zestimate__c	            NUMBER(38,0)
    ,Opportunityflag__c	                    BOOLEAN
    ,Owner_Occupied_Yes_No__c	            VARCHAR(255)
    ,OwnerId	                            VARCHAR(255)
    ,Parcel_PIN__c	                        VARCHAR(255)
    ,Phone	                                VARCHAR(50)
    ,PhotoUrl	                            VARCHAR(255)
    ,Portfolio__c	                        VARCHAR(255)
    ,PostalCode	                            VARCHAR(255)
    ,Pre_Opportunity_Offer_Amount__c	    NUMBER(38,0)
    ,Primary_Contact_Email__c	            VARCHAR(255)
    ,Primary_Contact_Phone__c	            VARCHAR(50)
    ,Private_Remarks__c	                    VARCHAR
    ,Property_Type__c	                    VARCHAR(255)
    ,Public_Remarks__c	                    VARCHAR
    ,Quantarium__c	                        NUMBER(18,2)
    ,Rating	                                VARCHAR(255)
    ,Raw_Address__c	                        VARCHAR(255)
	,Raw_Street_Number__c					VARCHAR(255)
    ,Ready_for_Offer__c	                    BOOLEAN
    ,Realtor_URL__c	                        VARCHAR(255)
    ,RecordTypeId	                        VARCHAR(255)
    ,Referral_URL__c	                    VARCHAR(255)
    ,Rehab_Budget__c	                    NUMBER(38,0)
    ,Rent_AVM_Standard_Deviation__c	        NUMBER(18,2)
    ,Rent_Comp_1__c	                        NUMBER(38,0)
    ,Rent_Comp_1_Comments__c	            VARCHAR(255)
    ,Rent_Comp_2__c	                        NUMBER(38,0)
    ,Rent_Comp_2_Comments__c	            VARCHAR(255)
    ,Rent_Comp_3__c	                        NUMBER(38,0)
    ,Rent_Comp_3_Comments__c	            VARCHAR(255)
    ,Rent_Input__c	                        NUMBER(38,0)
    ,Reprocess_Date__c	                    DATE
    ,Restricted_Source__c	                BOOLEAN
    ,Score_Text__c	                        VARCHAR(255)
    ,Seller_Name__c	                        VARCHAR(255)
    ,seller_name_full__c	                VARCHAR(255)
    ,Seller_Phone__c	                    VARCHAR(50)
    ,smagicinteract__SMSOptOut__c	        BOOLEAN
    ,Square_Footage__c	                    NUMBER(38,0)
    ,Start_Date__c	                        VARCHAR(500)
    ,State	                                VARCHAR(255)
    ,State__c	                            VARCHAR(255)
    ,State_Code__c	                        NUMBER(38,0)
    ,State_Insurance_Rate__c	            NUMBER(18,4)
    ,stateformula__c	                    VARCHAR(255)
    ,Status	                                VARCHAR(255)
    ,Street	                                VARCHAR(255)
    ,Street_Number__c	                    VARCHAR(255)
    ,Street_Name__c	                        VARCHAR(255)
    ,Subtype__c	                            VARCHAR(255)
    ,Survey_Diligence_Objection_Date__c	    DATE
    ,Tax_Input__c	                        NUMBER(18,2)
    ,Tenanted_Yes_No__c	                    VARCHAR(255)
    ,Title	                                VARCHAR(128)
    ,Title_Company__c	                    VARCHAR(255)
    ,Title_Diligence_Objection_Date__c	    DATE
    ,Title_Email__c	                        VARCHAR(255)
    ,Total_Score__c	                        NUMBER(18,2)
    ,Traffic_Noise__c	                    VARCHAR(255)
    ,Transit_Score__c	                    NUMBER(18,2)
    ,Type__c	                            VARCHAR(255)
    ,Unique_ID__c	                        VARCHAR(255)
    ,Value_Comp_1__c	                    NUMBER(38,0)
    ,Value_Comp_1_Comments__c	            VARCHAR(255)
    ,Value_Comp_2__c	                    NUMBER(38,0)
    ,Value_Comp_2_Comments__c	            VARCHAR(255)
    ,Value_Comp_3__c	                    NUMBER(38,0)
    ,Value_Comp_3_Comments__c	            VARCHAR(255)
    ,Value_Input__c	                        NUMBER(38,0)
    ,Walk_Score__c	                        NUMBER(18,2)
    ,Website	                            VARCHAR(255)
    ,Year_Built__c	                        NUMBER(4,0)
    ,Zestimate__c	                        NUMBER(38,0)
    ,Zestimate_High__c	                    NUMBER(38,0)
    ,Zestimate_Low__c	                    NUMBER(38,0)
    ,Zillow_ID__c	                        NUMBER(38,0)
    ,Zillow_Link__c	                        VARCHAR(255)
    ,Zillow_Rent__c	                        NUMBER(38,0)
    ,Zillow_Rent_High__c	                NUMBER(38,0)
    ,Zillow_Rent_Low__c	                    NUMBER(38,0)
    ,Zillow_Rent_Standard_Deviation__c      NUMBER(18,2)
    ,Zillow_Standard_Deviation__c	        NUMBER(18,2)
    ,Zip__c	                                NUMBER(38,0)
    ,Zipformula__c	                        VARCHAR(255)
	,SOURCE_NAME							VARCHAR(50)	NOT NULL
	,HASH_DIFF_KEY							VARCHAR(40) NOT NULL
	,ETL_INSERTED_DATE                      TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY                        VARCHAR(100) NOT NULL
	,IS_CURRENT                             BOOLEAN NOT NULL
	,ETL_TASK_KEY                           NUMBER(38,0) NOT NULL

    ,CONSTRAINT PK_SAT_LEAD_SALESFORCE PRIMARY KEY(TABLE_KEY)
    ,CONSTRAINT AK_SAT_LEAD_SALESFORCE UNIQUE(PROPERTY_KEY, CONTACT_KEY, LEAD_SOURCE, LEAD_DATE, EFFECTIVE_FROM_DATE)
);


/*ROLLBACK*/
CREATE OR REPLACE TABLE dv.sat_salesforce_lead (

    table_key                           VARCHAR(40) NOT NULL,
	lead_key                            VARCHAR(40) NOT NULL,
    effective_from_date                 TIMESTAMP_NTZ(9),
	effective_to_date                   TIMESTAMP_NTZ(9),
    property_key                        VARCHAR(40) NOT NULL,
    contact_key                         VARCHAR(40) NOT NULL,
	lead_date 							TIMESTAMP_NTZ(9), 

	id 									VARCHAR(50) NOT NULL,
	name 								VARCHAR(121),
	record_type_id 						VARCHAR(50),
	title 								VARCHAR(128),
	company 							VARCHAR(255),
	street 								VARCHAR(100),
	city 								VARCHAR(75),
	state 								VARCHAR(50),
	postal_code 						VARCHAR(25),
	country 							VARCHAR(75),
	latitude 							NUMBER(12,9),
	longitude 							NUMBER(12,9),
	phone 								VARCHAR(40),
	email 								VARCHAR(80),
	website 							VARCHAR(255),
	photo_url 							VARCHAR(255),
	lead_source 						VARCHAR(40),
	status 								VARCHAR(40),
	rating 								VARCHAR(40),
	number_of_employees 				NUMBER(38,0),
	owner_id 							VARCHAR(50),
	created_by_id 						VARCHAR(50),
	last_modified_by_id 				VARCHAR(50),
	jigsaw 								VARCHAR(20),
	type_c 								VARCHAR(255),
	subtype_c 							VARCHAR(255),
	unique_id_c 						VARCHAR(255),
	beds_c 								NUMBER(18,0),
	baths_c 							NUMBER(18,2),
	additional_seller_first_name_c 		VARCHAR(255),
	additional_seller_last_name_c 		VARCHAR(255),
	additional_seller_first_name_2_c 	VARCHAR(255),
	additional_seller_last_name_2_c 	VARCHAR(255),
	additional_broker_first_name_c 		VARCHAR(255),
	additional_broker_last_name_c 		VARCHAR(255),
	lead_source_c 						VARCHAR(255),
	estimated_arv_c 					NUMBER(18,0),
	estimated_as_is_value_c 			NUMBER(18,0),
	estimated_taxes_c 					NUMBER(18,2),
	estimated_hoa_c 					NUMBER(18,2),
	counter_offer_price_c 				NUMBER(18,0),
	best_and_final_price_c 				NUMBER(18,0),
	title_company_c 					VARCHAR(255),
	parcel_pin_c 						VARCHAR(255),
	square_footage_c 					NUMBER(18,0),
	tenanted_yes_no_c 					VARCHAR(255),
	owner_occupied_yes_no_c 			VARCHAR(255),
	title_diligence_objection_date_c 	DATE,
	inspection_diligence_objection_date_c DATE,
	survey_diligence_objection_date_c 	DATE,
	contract_expiration_date_c 			DATE,
	closing_date_c 						DATE,
	pre_opportunity_offer_amount_c 		NUMBER(18,0),
	landing_url_c 						VARCHAR(255),
	referral_url_c 						VARCHAR(255),
	debt_c 								NUMBER(18,0),
	rent_comp_1_c 						NUMBER(18,0),
	rent_comp_1_comments_c 				VARCHAR(255),
	rent_comp_2_c 						NUMBER(18,0),
	rent_comp_2_comments_c 				VARCHAR(255),
	rent_comp_3_c 						NUMBER(18,0),
	rent_comp_3_comments_c 				VARCHAR(255),
	rent_input_c 						NUMBER(18,0),
	value_comp_1_c 						NUMBER(18,0),
	value_comp_1_comments_c 			VARCHAR(255),
	value_comp_2_c 						NUMBER(18,0),
	value_comp_2_comments_c 			VARCHAR(255),
	value_comp_3_c 						NUMBER(18,0),
	value_comp_3_comments_c 			VARCHAR(255),
	value_input_c 						NUMBER(18,0),
	zestimate_c 						NUMBER(18,0),
	house_canary_value_c 				NUMBER(18,0),
	melissa_value_c 					NUMBER(18,0),
	zillow_rent_c 						NUMBER(18,0),
	house_canary_rent_c 				NUMBER(18,0),
	construction_estimate_c 			NUMBER(18,0),
	list_price_c 						NUMBER(18,0),
	approval_comments_c 				VARCHAR(255),
	zillow_link_c 						VARCHAR(255),
	house_canary_link_c 				VARCHAR(255),
	google_search_link_c 				VARCHAR(255),
	dual_track_c 						BOOLEAN,
	restricted_source_c 				BOOLEAN,
	area_median_income_c 				NUMBER(18,2),
	area_median_income_rent_c 			NUMBER(18,2),
	portfolio_c 						VARCHAR(50),
	additional_broker_email_c 			VARCHAR(80),
	additional_seller_email_c 			VARCHAR(80),
	additional_seller_email_2_c 		VARCHAR(80),
	primary_contact_email_c 			VARCHAR(80),
	title_email_c 						VARCHAR(80),
	additional_broker_phone_c 			VARCHAR(40),
	additional_seller_phone_c 			VARCHAR(40),
	additional_seller_phone_2_c 		VARCHAR(40),
	primary_contact_phone_c 			VARCHAR(40),
	ready_for_offer_c 					BOOLEAN,
	county_c 							VARCHAR(255),
	opportunityflag_c 					BOOLEAN,
	state_c 							VARCHAR(255),
	address_c 							VARCHAR(255),
	zip_c 								VARCHAR(255),
	city_c 								VARCHAR(255),
	stateformula_c 						VARCHAR(1300),
	zipformula_c 						VARCHAR(1300),
	city_formula_c 						VARCHAR(1300),
	msa_c 								VARCHAR(100),
	in_place_lease_end_date_c 			DATE,
	in_place_rent_c 					NUMBER(18,2),
	rehab_budget_c 						NUMBER(18,0),
	zillow_id_c 						NUMBER(18,0),
	house_canary_taxes_c	 			NUMBER(18,2),
	off_market_zestimate_c 				NUMBER(18,0),
	blind_house_canary_avm_c 			NUMBER(18,0),
	zestimate_low_c 					NUMBER(18,0),
	zestimate_high_c 					NUMBER(18,0),
	house_canary_value_low_c 			NUMBER(18,0),
	house_canary_value_high_c 			NUMBER(18,0),
	zillow_rent_low_c 					NUMBER(18,2),
	zillow_rent_high_c 					NUMBER(18,2),
	house_canary_rent_low_c 			NUMBER(18,2),
	house_canary_rent_high_c 			NUMBER(18,2),
	tax_input_c 						NUMBER(18,2),
	hoa_input_annual_c 					NUMBER(18,2),
	public_remarks_c 					VARCHAR(5000),
	private_remarks_c 					VARCHAR(5000),
	broker_company_c 					VARCHAR(100),
	broker_phone_c 						VARCHAR(40),
	seller_phone_c 						VARCHAR(40),
	deal_name_portfolio_tag_c 			VARCHAR(100),
	ami_rent_variance_c 				NUMBER(18,2),
	census_tract_income_c 				NUMBER(18,2),
	census_tract_rent_c 				NUMBER(18,2),
	zillow_standard_deviation_c 		NUMBER(18,2),
	house_canary_standard_deviation_c 	NUMBER(18,2),
	zillow_rent_standard_deviation_c 	NUMBER(18,2),
	house_canary_rent_std_dev_c 		NUMBER(18,2),
	flood_zone_c 						VARCHAR(10),
	house_canary_beds_c 				NUMBER(18,0),
	house_canary_baths_c 				NUMBER(18,1),
	house_canary_square_feet_c 			NUMBER(18,0),
	house_canary_year_built_c 			NUMBER(18,0),
	house_canary_census_tract_c 		NUMBER(18,0),
	state_code_c 						NUMBER(18,0),
	county_code_c 						NUMBER(18,0),
	census_tract_code_c 				NUMBER(18,2),
	house_canary_debt_c 				NUMBER(18,0),
	lot_size_c 							NUMBER(18,0),
	assessed_value_c 					NUMBER(18,0),
	addressformula_c 					VARCHAR(1300),
	external_id_1_c 					VARCHAR(255),
	external_id_2_c 					VARCHAR(255),
	external_id_3_c 					VARCHAR(255),
	google_maps_url_c 					VARCHAR(255),
	house_canary_rent_cma_link_c 		VARCHAR(255),
	house_canary_hoa_fee_c 				NUMBER(18,2),
	house_canary_hoa_frequency_c 		NUMBER(18,0),
	estimated_rent_c 					NUMBER(18,2),
	assessment_baths_c 					NUMBER(18,1),
	assessment_beds_c 					NUMBER(18,0),
	assessment_square_feet_c 			NUMBER(18,0),
	assessment_year_built_c 			NUMBER(18,0),
	raw_address_c 						VARCHAR(255),
	year_built_c 						NUMBER(4,0),
	libor_rate_c 						NUMBER(18,4),
	reprocess_date_c 					TIMESTAMP_NTZ(9),

	source_name							VARCHAR(50)			NOT NULL,
	hash_diff_key                       VARCHAR(40),

	etl_inserted_date 					TIMESTAMP_NTZ(9) NOT NULL,
	etl_inserted_by 					VARCHAR(100) NOT NULL,
	is_current 							BOOLEAN NOT NULL,
	etl_task_key 						NUMBER(38,0) NOT NULL,

    CONSTRAINT PK_SAT_SALESFORCE_LEAD   PRIMARY KEY(table_key),
    CONSTRAINT AK1_SAT_SALESFORCE_LEAD  UNIQUE(property_key, contact_key, lead_date, effective_from_date)
);
