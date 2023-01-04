/*CHANGE*/ 

CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_HOMES__INSERT AS
WITH CTE AS (
        SELECT NULLIF(t.$1::STRING,'')                                AS Id
		,NULLIF(t.$2::STRING,'')                                AS OwnerId
		,NULLIF(t.$3::STRING,'')                                AS IsDeleted
		,NULLIF(t.$4::STRING,'')                                AS Name
		,NULLIF(t.$5::STRING,'')                                AS RecordTypeId
		,NULLIF(t.$6::STRING,'')                                AS CreatedDate
		,NULLIF(t.$7::STRING,'')                                AS CreatedById
		,NULLIF(t.$8::STRING,'')                                AS LastModifiedDate
		,NULLIF(t.$9::STRING,'')                                AS LastModifiedById
		,NULLIF(t.$10::STRING,'')                                AS SystemModstamp
		,NULLIF(t.$11::STRING,'')                                AS LastActivityDate
		,NULLIF(t.$12::STRING,'')                                AS LastViewedDate
		,NULLIF(t.$13::STRING,'')                                AS LastReferencedDate
		,TRY_TO_NUMBER(NULLIF(t.$14::STRING,''),18,2)                                AS AMI_Rent_Variance__c
		,TRY_TO_NUMBER(NULLIF(t.$15::STRING,''),18,2)                                AS AVM_Standard_Deviation__c
		,NULLIF(t.$16::STRING,'')                                AS AVM_Variance_Check__c
		,TRY_TO_NUMBER(NULLIF(t.$17::STRING,''),18,0)                                AS Acquisition_Fees__c
		,NULLIF(t.$18::STRING,'')                                AS Builder_Completion_Date__c
		,NULLIF(t.$19::STRING,'')                                AS Opportunity_Stage__c
		,NULLIF(t.$20::STRING,'')                                AS Rently_Installer__c
		,NULLIF(t.$21::STRING,'')                                AS Rently_Installation_Status__c
		,NULLIF(t.$22::STRING,'')                                AS Rently_Access_Code__c
		,NULLIF(t.$23::STRING,'')                                AS Access_Information__c
		,NULLIF(t.$24::STRING,'')                                AS Inspection_Coordinator_Name__c
		,NULLIF(t.$25::STRING,'')                                AS Inspection_Coordinator_Contact_Informati__c
		,NULLIF(t.$26::STRING,'')                                AS Report_Contact_Name__c
		,NULLIF(t.$27::STRING,'')                                AS Report_Contact_Information__c
		,NULLIF(t.$28::STRING,'')                                AS Report_Contact_2_Name__c
		,NULLIF(t.$29::STRING,'')                                AS Report_Contact_2_Information__c
		,NULLIF(t.$30::STRING,'')                                AS AddressFormula__c
		,NULLIF(t.$31::STRING,'')                                AS Address__c
		,TRY_TO_NUMBER(NULLIF(t.$32::STRING,''),18,0)                                AS Amortization_Months__c
		,TRY_TO_NUMBER(NULLIF(t.$33::STRING,''),18,0)                                AS Annual_Revenue__c
		,TRY_TO_NUMBER(NULLIF(t.$34::STRING,''),18,2)                                AS Annual_Vacant_Utilities__c
		,TRY_TO_NUMBER(NULLIF(t.$35::STRING,''),18,0)                                AS Annualized_Flip_Return__c
		,NULLIF(t.$36::STRING,'')                                AS Approval_Comments__c
		,TRY_TO_NUMBER(NULLIF(t.$37::STRING,''),18,2)                                AS Area_Median_Income_Rent__c
		,TRY_TO_NUMBER(NULLIF(t.$38::STRING,''),18,2)                                AS Area_Median_Income__c
		,TRY_TO_NUMBER(NULLIF(t.$39::STRING,''),18,0)                                AS Assessed_Value__c
		,TRY_TO_NUMBER(NULLIF(t.$40::STRING,''),18,1)                                AS Assessment_Baths__c
		,TRY_TO_NUMBER(NULLIF(t.$41::STRING,''),18,0)                                AS Assessment_Beds__c
		,TRY_TO_NUMBER(NULLIF(t.$42::STRING,''),18,0)                                AS Assessment_Square_Feet__c
		,TRY_TO_NUMBER(NULLIF(t.$43::STRING,''),18,0)                                AS Assessment_Year_Built__c
		,TRY_TO_NUMBER(NULLIF(t.$44::STRING,''),18,2)                                AS Assumed_Exit_Cap__c
		,TRY_TO_NUMBER(NULLIF(t.$45::STRING,''),18,3)                                AS Bad_Debt_Percent__c
		,TRY_TO_NUMBER(NULLIF(t.$46::STRING,''),18,2)                                AS Bad_Debt_and_Vacancy__c
		,TRY_TO_NUMBER(NULLIF(t.$47::STRING,''),18,0)                                AS Basis__c
		,TRY_TO_NUMBER(NULLIF(t.$48::STRING,''),18,2)                                AS Baths__c
		,TRY_TO_NUMBER(NULLIF(t.$49::STRING,''),18,0)                                AS Beds__c
		,TRY_TO_NUMBER(NULLIF(t.$50::STRING,''),18,0)                                AS Best_and_Final_Price__c
		,TRY_TO_NUMBER(NULLIF(t.$51::STRING,''),18,0)                                AS Blind_House_Canary_AVM__c
		,NULLIF(t.$52::STRING,'')                                AS Report_Contact_3_Name__c
		,NULLIF(t.$53::STRING,'')                                AS Report_Contact_3_Information__c
		,TRY_TO_NUMBER(NULLIF(t.$54::STRING,''),18,0)                                AS CapEx__c
		,TRY_TO_NUMBER(NULLIF(t.$55::STRING,''),18,2)                                AS Cap_Rate__c
		,TRY_TO_NUMBER(NULLIF(t.$56::STRING,''),18,2)                                AS Cash_Flow__c
		,TRY_TO_NUMBER(NULLIF(t.$57::STRING,''),18,2)                                AS Census_Tract_Code__c
		,TRY_TO_NUMBER(NULLIF(t.$58::STRING,''),18,2)                                AS Census_Tract_Income__c
		,TRY_TO_NUMBER(NULLIF(t.$59::STRING,''),18,2)                                AS Census_Tract_Rent__c
		,NULLIF(t.$60::STRING,'')                                AS City__c
		,NULLIF(t.$61::STRING,'')                                AS Closing_Date__c
		,NULLIF(t.$62::STRING,'')                                AS Company__c
		,TRY_TO_NUMBER(NULLIF(t.$63::STRING,''),18,0)                                AS Construction_Estimate__c
		,NULLIF(t.$64::STRING,'')                                AS Contract_Expiration_Date__c
		,TRY_TO_NUMBER(NULLIF(t.$65::STRING,''),18,0)                                AS Cost_Basis_Flip__c
		,TRY_TO_NUMBER(NULLIF(t.$66::STRING,''),18,0)                                AS Cost_Basis_Rent__c
		,TRY_TO_NUMBER(NULLIF(t.$67::STRING,''),18,0)                                AS Counter_Offer_Price__c
		,TRY_TO_NUMBER(NULLIF(t.$68::STRING,''),18,0)                                AS County_Code__c
		,NULLIF(t.$69::STRING,'')                                AS County__c
		,TRY_TO_NUMBER(NULLIF(t.$70::STRING,''),18,2)                                AS Credit_at_Closing__c
		,TRY_TO_NUMBER(NULLIF(t.$71::STRING,''),18,0)                                AS Days_on_Market_Flip__c
		,TRY_TO_NUMBER(NULLIF(t.$72::STRING,''),18,0)                                AS Days_on_Market_Rent__c
		,NULLIF(t.$73::STRING,'')                                AS First_Kairos_Inspection_Completed__c
		,NULLIF(t.$74::STRING,'')                                AS Deal_Name_Portfolio_Tag__c
		,TRY_TO_NUMBER(NULLIF(t.$75::STRING,''),18,0)                                AS Debt__c
		,NULLIF(t.$76::STRING,'')                                AS Description__c
		,TRY_TO_NUMBER(NULLIF(t.$77::STRING,''),18,2)                                AS Discount_at_Max_Bid__c
		,NULLIF(t.$78::STRING,'')                                AS DoNotCall__c
		,NULLIF(t.$79::STRING,'')                                AS Dual_Track__c
		,TRY_TO_NUMBER(NULLIF(t.$80::STRING,''),18,0)                                AS Earnest_Money__c
		,NULLIF(t.$81::STRING,'')                                AS Email__c
		,NULLIF(t.$82::STRING,'')                                AS Inspection_Report_Sent_Date__c
		,NULLIF(t.$83::STRING,'')                                AS Punch_List_Items__c
		,NULLIF(t.$84::STRING,'')                                AS Second_Kairos_Inspection_Notes__c
		,NULLIF(t.$85::STRING,'')                                AS Builder_Complete__c
		,NULLIF(t.$86::STRING,'')                                AS Rently_Tracking_Number__c
		,TRY_TO_NUMBER(NULLIF(t.$87::STRING,''),18,2)                                AS Equity_Contribution__c
		,TRY_TO_NUMBER(NULLIF(t.$88::STRING,''),18,2)                                AS Equity_Multiple__c
		,TRY_TO_NUMBER(NULLIF(t.$89::STRING,''),18,0)                                AS Estimated_ARV__c
		,TRY_TO_NUMBER(NULLIF(t.$90::STRING,''),18,0)                                AS Estimated_As_Is_Value__c
		,TRY_TO_NUMBER(NULLIF(t.$91::STRING,''),18,0)                                AS Estimated_Gross_Income__c
		,TRY_TO_NUMBER(NULLIF(t.$92::STRING,''),18,2)                                AS Estimated_HOA__c
		,TRY_TO_NUMBER(NULLIF(t.$93::STRING,''),18,2)                                AS Estimated_Rent__c
		,TRY_TO_NUMBER(NULLIF(t.$94::STRING,''),18,2)                                AS Estimated_Taxes__c
		,TRY_TO_NUMBER(NULLIF(t.$95::STRING,''),18,2)                                AS Exit_Costs_Flip__c
		,TRY_TO_NUMBER(NULLIF(t.$96::STRING,''),18,2)                                AS Exit_Costs_Rental__c
		,TRY_TO_NUMBER(NULLIF(t.$97::STRING,''),18,2)                                AS Exit_Value_Cap_Rate__c
		,TRY_TO_NUMBER(NULLIF(t.$98::STRING,''),18,2)                                AS Exit_Value_HPA_Adjusted_ARV__c
		,NULLIF(t.$99::STRING,'')                                AS Exit_Value__c
		,TRY_TO_NUMBER(NULLIF(t.$100::STRING,''),18,3)                                AS Expense_Growth__c
		,NULLIF(t.$101::STRING,'')                                AS External_ID_1__c
		,NULLIF(t.$102::STRING,'')                                AS External_ID_2__c
		,NULLIF(t.$103::STRING,'')                                AS External_ID_3__c
		,NULLIF(t.$104::STRING,'')                                AS First_Loan_Payment_Securitization__c
		,NULLIF(t.$105::STRING,'')                                AS First_Loan_Payment_Warehouse__c
		,NULLIF(t.$106::STRING,'')                                AS First_Name__c
		,TRY_TO_NUMBER(NULLIF(t.$107::STRING,''),18,0)                                AS Flip_Project_Return__c
		,TRY_TO_NUMBER(NULLIF(t.$108::STRING,''),18,4)                                AS Flood_Insurance_Rate__c
		,NULLIF(t.$109::STRING,'')                                AS Flood_Zone__c
		,NULLIF(t.$110::STRING,'')                                AS Google_Maps_URL__c
		,NULLIF(t.$111::STRING,'')                                AS Google_Search_Link__c
		,TRY_TO_NUMBER(NULLIF(t.$112::STRING,''),18,0)                                AS Gross_Rent__c
		,TRY_TO_NUMBER(NULLIF(t.$113::STRING,''),18,2)                                AS HOA_Input_Annual__c
		,NULLIF(t.$114::STRING,'')                                AS Rently_Online__c
		,NULLIF(t.$115::STRING,'')                                AS Planomatic_Order_Date__c
		,NULLIF(t.$116::STRING,'')                                AS Hold__c
		,TRY_TO_NUMBER(NULLIF(t.$117::STRING,''),18,0)                                AS Holding_Costs_Flip__c
		,TRY_TO_NUMBER(NULLIF(t.$118::STRING,''),18,0)                                AS Holding_Costs_Rent__c
		,TRY_TO_NUMBER(NULLIF(t.$119::STRING,''),18,1)                                AS House_Canary_Baths__c
		,TRY_TO_NUMBER(NULLIF(t.$120::STRING,''),18,0)                                AS House_Canary_Beds__c
		,TRY_TO_NUMBER(NULLIF(t.$121::STRING,''),18,0)                                AS House_Canary_Census_Tract__c
		,TRY_TO_NUMBER(NULLIF(t.$122::STRING,''),18,0)                                AS House_Canary_Debt__c
		,TRY_TO_NUMBER(NULLIF(t.$123::STRING,''),18,2)                                AS House_Canary_HOA_Fee__c
		,TRY_TO_NUMBER(NULLIF(t.$124::STRING,''),18,0)                                AS House_Canary_HOA_Frequency__c
		,NULLIF(t.$125::STRING,'')                                AS House_Canary_Link__c
		,NULLIF(t.$126::STRING,'')                                AS House_Canary_Rent_CMA_Link__c
		,TRY_TO_NUMBER(NULLIF(t.$127::STRING,''),18,2)                                AS House_Canary_Rent_High__c
		,TRY_TO_NUMBER(NULLIF(t.$128::STRING,''),18,2)                                AS House_Canary_Rent_Low__c
		,TRY_TO_NUMBER(NULLIF(t.$129::STRING,''),18,2)                                AS House_Canary_Rent_Std_Dev__c
		,TRY_TO_NUMBER(NULLIF(t.$130::STRING,''),18,0)                                AS House_Canary_Rent__c
		,TRY_TO_NUMBER(NULLIF(t.$131::STRING,''),18,0)                                AS House_Canary_Square_Feet__c
		,TRY_TO_NUMBER(NULLIF(t.$132::STRING,''),18,2)                                AS House_Canary_Standard_Deviation__c
		,TRY_TO_NUMBER(NULLIF(t.$133::STRING,''),18,0)                                AS House_Canary_Tax_Year__c
		,TRY_TO_NUMBER(NULLIF(t.$134::STRING,''),18,2)                                AS House_Canary_Taxes__c
		,TRY_TO_NUMBER(NULLIF(t.$135::STRING,''),18,0)                                AS House_Canary_Value_High__c
		,TRY_TO_NUMBER(NULLIF(t.$136::STRING,''),18,0)                                AS House_Canary_Value_Low__c
		,TRY_TO_NUMBER(NULLIF(t.$137::STRING,''),18,0)                                AS House_Canary_Value__c
		,TRY_TO_NUMBER(NULLIF(t.$138::STRING,''),18,0)                                AS House_Canary_Year_Built__c
		,TRY_TO_NUMBER(NULLIF(t.$139::STRING,''),18,0)                                AS I_O_Period_Months__c
		,NULLIF(t.$140::STRING,'')                                AS In_Place_Lease_End_Date__c
		,TRY_TO_NUMBER(NULLIF(t.$141::STRING,''),18,2)                                AS In_Place_Rent__c
		,NULLIF(t.$142::STRING,'')                                AS Industry__c
		,TRY_TO_NUMBER(NULLIF(t.$143::STRING,''),18,0)                                AS Initial_Bid_Price__c
		,NULLIF(t.$144::STRING,'')                                AS Initial_Vacancy__c
		,NULLIF(t.$145::STRING,'')                                AS Inspection_Diligence_Objection_Date__c
		,TRY_TO_NUMBER(NULLIF(t.$146::STRING,''),18,0)                                AS Insurance__c
		,TRY_TO_NUMBER(NULLIF(t.$147::STRING,''),18,3)                                AS Interest_Expense_Flip_Percent__c
		,TRY_TO_NUMBER(NULLIF(t.$148::STRING,''),18,3)                                AS Interest_Expense_Rent_Percent__c
		,TRY_TO_NUMBER(NULLIF(t.$149::STRING,''),18,2)                                AS Interest_Expense_Rent__c
		,TRY_TO_NUMBER(NULLIF(t.$150::STRING,''),18,3)                                AS Interest_Rate_Spread__c
		,NULLIF(t.$151::STRING,'')                                AS Jigsaw__c
		,TRY_TO_NUMBER(NULLIF(t.$152::STRING,''),18,3)                                AS LTV_Securitization__c
		,TRY_TO_NUMBER(NULLIF(t.$153::STRING,''),18,3)                                AS LTV_Underwriting__c
		,NULLIF(t.$154::STRING,'')                                AS Landing_URL__c
		,NULLIF(t.$155::STRING,'')                                AS Last_Name__c
		,NULLIF(t.$156::STRING,'')                                AS Last_Transfer_Date__c
		,NULLIF(t.$157::STRING,'')                                AS Punchlist__c
		,NULLIF(t.$158::STRING,'')                                AS Lead_Source__c
		,TRY_TO_NUMBER(NULLIF(t.$159::STRING,''),18,2)                                AS Lease_Days_2020__c
		,TRY_TO_NUMBER(NULLIF(t.$160::STRING,''),18,3)                                AS Leasing_Fee_Percent__c
		,TRY_TO_NUMBER(NULLIF(t.$161::STRING,''),18,2)                                AS Leasing_Fee__c
		,TRY_TO_NUMBER(NULLIF(t.$162::STRING,''),18,2)                                AS Levered_Equity__c
		,TRY_TO_NUMBER(NULLIF(t.$163::STRING,''),18,4)                                AS Libor_Rate__c
		,TRY_TO_NUMBER(NULLIF(t.$164::STRING,''),18,0)                                AS List_Price__c
		,TRY_TO_NUMBER(NULLIF(t.$165::STRING,''),18,2)                                AS Loan_Amount_Securitization__c
		,TRY_TO_NUMBER(NULLIF(t.$166::STRING,''),18,2)                                AS Loan_Amount_Warehouse__c
		,TRY_TO_NUMBER(NULLIF(t.$167::STRING,''),18,0)                                AS Loan_Fees__c
		,TRY_TO_NUMBER(NULLIF(t.$168::STRING,''),18,2)                                AS Loan_Refinance__c
		,TRY_TO_NUMBER(NULLIF(t.$169::STRING,''),18,0)                                AS Lot_Size__c
		,NULLIF(t.$170::STRING,'')                                AS MSA__c
		,TRY_TO_NUMBER(NULLIF(t.$171::STRING,''),18,0)                                AS Marketing_and_Tech__c
		,TRY_TO_NUMBER(NULLIF(t.$172::STRING,''),18,2)                                AS Max_Bid_of_List_Price__c
		,TRY_TO_NUMBER(NULLIF(t.$173::STRING,''),18,0)                                AS Max_Flip_Bid_Model__c
		,TRY_TO_NUMBER(NULLIF(t.$174::STRING,''),18,0)                                AS Max_Offer_Price__c
		,TRY_TO_NUMBER(NULLIF(t.$175::STRING,''),18,2)                                AS Max_Offer_to_List__c
		,TRY_TO_NUMBER(NULLIF(t.$176::STRING,''),18,0)                                AS Max_Rental_Bid_Model__c
		,TRY_TO_NUMBER(NULLIF(t.$177::STRING,''),18,0)                                AS Melissa_Value__c
		,NULLIF(t.$178::STRING,'')                                AS MobilePhone__c
		,TRY_TO_NUMBER(NULLIF(t.$179::STRING,''),18,0)                                AS Net_Operating_Income__c
		,TRY_TO_NUMBER(NULLIF(t.$180::STRING,''),18,0)                                AS NumberOfEmployees__c
		,TRY_TO_NUMBER(NULLIF(t.$181::STRING,''),18,0)                                AS Off_Market_Zestimate__c
		,TRY_TO_NUMBER(NULLIF(t.$182::STRING,''),18,0)                                AS Offer_ARV__c
		,NULLIF(t.$183::STRING,'')                                AS Owner_Occupied_Yes_No__c
		,TRY_TO_NUMBER(NULLIF(t.$184::STRING,''),18,2)                                AS P_I_Payment_Securitization__c
		,TRY_TO_NUMBER(NULLIF(t.$185::STRING,''),18,2)                                AS P_I_Payment_Warehouse__c
		,NULLIF(t.$186::STRING,'')                                AS Parcel_PIN__c
		,NULLIF(t.$187::STRING,'')                                AS Phone__c
		,NULLIF(t.$188::STRING,'')                                AS Portfolio_Opportunity__c
		,TRY_TO_NUMBER(NULLIF(t.$189::STRING,''),18,0)                                AS Pre_Opportunity_Offer_Amount__c
		,NULLIF(t.$190::STRING,'')                                AS Pre_Secur_Period__c
		,NULLIF(t.$191::STRING,'')                                AS Primary_Contact_Email__c
		,NULLIF(t.$192::STRING,'')                                AS Primary_Contact_Phone__c
		,NULLIF(t.$193::STRING,'')                                AS Private_Remarks__c
		,NULLIF(t.$194::STRING,'')                                AS Projected_Acquisition_Date__c
		,TRY_TO_NUMBER(NULLIF(t.$195::STRING,''),18,0)                                AS Projected_Flip_Profit__c
		,TRY_TO_NUMBER(NULLIF(t.$196::STRING,''),18,0)                                AS Projected_HPA__c
		,NULLIF(t.$197::STRING,'')                                AS Projected_Lease_Date__c
		,NULLIF(t.$198::STRING,'')                                AS Projected_List_Date__c
		,NULLIF(t.$199::STRING,'')                                AS Projected_Sale_Date__c
		,TRY_TO_NUMBER(NULLIF(t.$200::STRING,''),18,3)                                AS Property_Management_Fee_Percent__c
		,TRY_TO_NUMBER(NULLIF(t.$201::STRING,''),18,2)                                AS Property_Management_Fee__c
		,NULLIF(t.$202::STRING,'')                                AS Public_Remarks__c
		,NULLIF(t.$203::STRING,'')                                AS Rating__c
		,NULLIF(t.$204::STRING,'')                                AS Raw_Address__c
		,NULLIF(t.$205::STRING,'')                                AS Ready_for_Offer__c
		,NULLIF(t.$206::STRING,'')                                AS Referral_URL__c
		,TRY_TO_NUMBER(NULLIF(t.$207::STRING,''),18,2)                                AS Rehab_Auction_PSF__c
		,TRY_TO_NUMBER(NULLIF(t.$208::STRING,''),18,0)                                AS Rehab_Budget__c
		,TRY_TO_NUMBER(NULLIF(t.$209::STRING,''),18,3)                                AS Rehab_Fee_Percent__c
		,TRY_TO_NUMBER(NULLIF(t.$210::STRING,''),18,0)                                AS Rehab_Fee__c
		,TRY_TO_NUMBER(NULLIF(t.$211::STRING,''),18,2)                                AS Rehab_MLS_PSF__c
		,NULLIF(t.$212::STRING,'')                                AS Reject_Reason__c
		,TRY_TO_NUMBER(NULLIF(t.$213::STRING,''),18,2)                                AS Rent_AVM_Standard_Deviation__c
		,NULLIF(t.$214::STRING,'')                                AS Rent_Comp_1_Comments__c
		,TRY_TO_NUMBER(NULLIF(t.$215::STRING,''),18,0)                                AS Rent_Comp_1__c
		,NULLIF(t.$216::STRING,'')                                AS Rent_Comp_2_Comments__c
		,TRY_TO_NUMBER(NULLIF(t.$217::STRING,''),18,0)                                AS Rent_Comp_2__c
		,NULLIF(t.$218::STRING,'')                                AS Rent_Comp_3_Comments__c
		,TRY_TO_NUMBER(NULLIF(t.$219::STRING,''),18,0)                                AS Rent_Comp_3__c
		,TRY_TO_NUMBER(NULLIF(t.$220::STRING,''),18,3)                                AS Rent_Growth__c
		,TRY_TO_NUMBER(NULLIF(t.$221::STRING,''),18,0)                                AS Rent_Input__c
		,TRY_TO_NUMBER(NULLIF(t.$222::STRING,''),18,0)                                AS Repairs_and_Maintenance__c
		,NULLIF(t.$223::STRING,'')                                AS Reprocess_Date__c
		,TRY_TO_NUMBER(NULLIF(t.$224::STRING,''),18,3)                                AS Required_Cap_Rate_Newer__c
		,TRY_TO_NUMBER(NULLIF(t.$225::STRING,''),14,4)                                AS Required_Cap_Rate_Older__c
		,TRY_TO_NUMBER(NULLIF(t.$226::STRING,''),18,3)                                AS Required_Discount__c
		,TRY_TO_NUMBER(NULLIF(t.$227::STRING,''),18,3)                                AS Required_Flip_Profit__c
		,NULLIF(t.$228::STRING,'')                                AS Restricted_Source__c
		,NULLIF(t.$229::STRING,'')                                AS Seller_Phone__c
		,TRY_TO_NUMBER(NULLIF(t.$230::STRING,''),18,0)                                AS Square_Footage__c
		,NULLIF(t.$231::STRING,'')                                AS Start_Date__c
		,TRY_TO_NUMBER(NULLIF(t.$232::STRING,''),18,0)                                AS State_Code__c
		,TRY_TO_NUMBER(NULLIF(t.$233::STRING,''),18,4)                                AS State_Insurance_Rate__c
		,NULLIF(t.$234::STRING,'')                                AS State__c
		,NULLIF(t.$235::STRING,'')                                AS Status__c
		,NULLIF(t.$236::STRING,'')                                AS Subtype__c
		,NULLIF(t.$237::STRING,'')                                AS Survey_Diligence_Objection_Date__c
		,TRY_TO_NUMBER(NULLIF(t.$238::STRING,''),18,0)                                AS Swift_Fee__c
		,TRY_TO_NUMBER(NULLIF(t.$239::STRING,''),18,2)                                AS Tax_Input__c
		,NULLIF(t.$240::STRING,'')                                AS Tenanted_Yes_No__c
		,NULLIF(t.$241::STRING,'')                                AS Title_Company__c
		,NULLIF(t.$242::STRING,'')                                AS Title_Diligence_Objection_Date__c
		,NULLIF(t.$243::STRING,'')                                AS Title_Email__c
		,NULLIF(t.$244::STRING,'')                                AS Title__c
		,TRY_TO_NUMBER(NULLIF(t.$245::STRING,''),18,2)                                AS Total_Days_2020__c
		,TRY_TO_NUMBER(NULLIF(t.$246::STRING,''),18,0)                                AS Turn__c
		,NULLIF(t.$247::STRING,'')                                AS Type__c
		,NULLIF(t.$248::STRING,'')                                AS Unique_ID__c
		,TRY_TO_NUMBER(NULLIF(t.$249::STRING,''),18,2)                                AS Unlevered_IRR__c
		,TRY_TO_NUMBER(NULLIF(t.$250::STRING,''),18,3)                                AS Vacancy_Loss_Percent__c
		,NULLIF(t.$251::STRING,'')                                AS Value_Comp_1_Comments__c
		,TRY_TO_NUMBER(NULLIF(t.$252::STRING,''),18,0)                                AS Value_Comp_1__c
		,NULLIF(t.$253::STRING,'')                                AS Value_Comp_2_Comments__c
		,TRY_TO_NUMBER(NULLIF(t.$254::STRING,''),18,0)                                AS Value_Comp_2__c
		,NULLIF(t.$255::STRING,'')                                AS Value_Comp_3_Comments__c
		,TRY_TO_NUMBER(NULLIF(t.$256::STRING,''),18,0)                                AS Value_Comp_3__c
		,TRY_TO_NUMBER(NULLIF(t.$257::STRING,''),18,0)                                AS Value_Input__c
		,NULLIF(t.$258::STRING,'')                                AS Website__c
		,NULLIF(t.$259::STRING,'')                                AS X2nd_Floor__c
		,NULLIF(t.$260::STRING,'')                                AS Basement__c
		,NULLIF(t.$261::STRING,'')                                AS Fireplace__c
		,NULLIF(t.$262::STRING,'')                                AS Ceiling_Fans_Bedroom__c
		,NULLIF(t.$263::STRING,'')                                AS Driveway__c
		,NULLIF(t.$264::STRING,'')                                AS Garage__c
		,NULLIF(t.$265::STRING,'')                                AS Smart_Thermostat__c
		,NULLIF(t.$266::STRING,'')                                AS Community_Name__c
		,NULLIF(t.$267::STRING,'')                                AS Range_Type__c
		,NULLIF(t.$268::STRING,'')                                AS Office__c
		,NULLIF(t.$269::STRING,'')                                AS Den__c
		,NULLIF(t.$270::STRING,'')                                AS Shed__c
		,NULLIF(t.$271::STRING,'')                                AS New_Construction_Fast_Track__c
		,NULLIF(t.$272::STRING,'')                                AS HCReport__c
		,NULLIF(t.$273::STRING,'')                                AS Homes_address_Rejected__c
		,NULLIF(t.$274::STRING,'')                                AS Home_address_Issues__c
		,NULLIF(t.$275::STRING,'')                                AS Open_Floor_Plan__c
		,NULLIF(t.$276::STRING,'')                                AS High_Ceilings__c
		,NULLIF(t.$277::STRING,'')                                AS Over_Range_Microwave__c
		,NULLIF(t.$278::STRING,'')                                AS Storm_Shelter__c
		,NULLIF(t.$279::STRING,'')                                AS Backyard_Patio__c
		,NULLIF(t.$280::STRING,'')                                AS Screened_in_Porch__c
		,NULLIF(t.$281::STRING,'')                                AS Ceiling_Fans_Living_Room__c
		,NULLIF(t.$282::STRING,'')                                AS Garbage_Disposal__c
		,NULLIF(t.$283::STRING,'')                                AS Walk_in_Closet__c
		,NULLIF(t.$284::STRING,'')                                AS Master_Suite__c
		,NULLIF(t.$285::STRING,'')                                AS Blinds__c
		,NULLIF(t.$286::STRING,'')                                AS Towel_Bar__c
		,NULLIF(t.$287::STRING,'')                                AS Toilet_Paper_Holder__c
		,NULLIF(t.$288::STRING,'')                                AS Hand_Towel_Ring__c
		,NULLIF(t.$289::STRING,'')                                AS Has_Dishwasher__c
		,NULLIF(t.$290::STRING,'')                                AS Fenced_In_Yard__c
		,NULLIF(t.$291::STRING,'')                                AS Countertop_Type__c
		,NULLIF(t.$292::STRING,'')                                AS Rently_Lockbox__c
		,TRY_TO_NUMBER(NULLIF(t.$293::STRING,''),4,0)                                AS Year_Built__c
		,TRY_TO_NUMBER(NULLIF(t.$294::STRING,''),18,0)                                AS Zestimate_High__c
		,TRY_TO_NUMBER(NULLIF(t.$295::STRING,''),18,0)                                AS Zestimate_Low__c
		,TRY_TO_NUMBER(NULLIF(t.$296::STRING,''),18,0)                                AS Zestimate__c
		,TRY_TO_NUMBER(NULLIF(t.$297::STRING,''),18,0)                                AS Zillow_ID__c
		,NULLIF(t.$298::STRING,'')                                AS Zillow_Link__c
		,TRY_TO_NUMBER(NULLIF(t.$299::STRING,''),18,0)                                AS Zillow_Rent_High__c
		,TRY_TO_NUMBER(NULLIF(t.$300::STRING,''),18,0)                                AS Zillow_Rent_Low__c
		,TRY_TO_NUMBER(NULLIF(t.$301::STRING,''),18,2)                                AS Zillow_Rent_Standard_Deviation__c
		,TRY_TO_NUMBER(NULLIF(t.$302::STRING,''),18,0)                                AS Zillow_Rent__c
		,TRY_TO_NUMBER(NULLIF(t.$303::STRING,''),18,2)                                AS Zillow_Standard_Deviation__c
		,TRY_TO_NUMBER(NULLIF(t.$304::STRING,''),18,0)                                AS Zip__c
		,NULLIF(t.$305::STRING,'')                                AS Zip_formula__c
		,NULLIF(t.$306::STRING,'')                                AS opportunityflag__c
		,NULLIF(t.$307::STRING,'')                                AS stateformula__c
		,TRY_TO_NUMBER(NULLIF(t.$308::STRING,''),18,0)                                AS As_Is_Broker_Price_Opinion__c
		,TRY_TO_NUMBER(NULLIF(t.$309::STRING,''),18,0)                                AS After_Rehab_BPO_Value__c
		,NULLIF(t.$310::STRING,'')                                AS Inspection_Report__c
		,TRY_TO_NUMBER(NULLIF(t.$311::STRING,''),18,0)                                AS Actual_Taxes__c
		,TRY_TO_NUMBER(NULLIF(t.$312::STRING,''),18,0)                                AS Post_Inspection_Rehab_Estimate__c
		,TRY_TO_NUMBER(NULLIF(t.$313::STRING,''),18,0)                                AS HOA_Assessments_Annualized__c
		,NULLIF(t.$314::STRING,'')                                AS HOA_Rental_Rules__c
		,NULLIF(t.$315::STRING,'')                                AS HOA_Yes_No__c
		,NULLIF(t.$316::STRING,'')                                AS Flood_Certificate_Yes_No__c
		,NULLIF(t.$317::STRING,'')                                AS Home_Closing_Date__c
		,NULLIF(t.$318::STRING,'')                                AS Home_Closing_Status__c
		,NULLIF(t.$319::STRING,'')                                AS Planomatic_Scheduled_Date__c
		,NULLIF(t.$320::STRING,'')                                AS Lot_Number__c
		,NULLIF(t.$321::STRING,'')                                AS Floorplan_Model__c
		,NULLIF(t.$322::STRING,'')                                AS Deal_Source__c
		,TRY_TO_NUMBER(NULLIF(t.$323::STRING,''),18,2)                                AS Annualized_In_Place_Rent__c
		,TRY_TO_NUMBER(NULLIF(t.$324::STRING,''),18,2)                                AS Bad_Debt__c
		,NULLIF(t.$325::STRING,'')                                AS Construction_Type__c
		,TRY_TO_NUMBER(NULLIF(t.$326::STRING,''),18,2)                                AS Effective_Rent__c
		,TRY_TO_NUMBER(NULLIF(t.$327::STRING,''),18,2)                                AS Final_Purchase_Price__c
		,TRY_TO_NUMBER(NULLIF(t.$328::STRING,''),15,12)                                AS Geolocation__Latitude__s
		,TRY_TO_NUMBER(NULLIF(t.$329::STRING,''),15,12)                                AS Geolocation__Longitude__s
		,TRY_TO_NUMBER(NULLIF(t.$330::STRING,''),18,2)                                AS Gross_Yield__c
		,NULLIF(t.$331::STRING,'')                                AS Investment_Type__c
		,NULLIF(t.$332::STRING,'')                                AS Number_of_Levels__c
		,NULLIF(t.$333::STRING,'')                                AS Parking__c
		,NULLIF(t.$334::STRING,'')                                AS Pool_Yes_No__c
		,TRY_TO_NUMBER(NULLIF(t.$335::STRING,''),18,2)                                AS Pre_Rehab_Basis__c
		,NULLIF(t.$336::STRING,'')                                AS Property_Type__c
		,NULLIF(t.$337::STRING,'')                                AS Septic_Yes_No__c
		,TRY_TO_NUMBER(NULLIF(t.$338::STRING,''),18,2)                                AS Vacancy__c
		,TRY_TO_NUMBER(NULLIF(t.$339::STRING,''),18,2)                                AS Vacant_Utility_Expense__c
		,NULLIF(t.$340::STRING,'')                                AS X3rd_Party_Appraisal_Date__c
		,TRY_TO_NUMBER(NULLIF(t.$341::STRING,''),18,2)                                AS Annual_Underwritten_Rent__c
		,NULLIF(t.$342::STRING,'')                                AS Needs_Rehab_Yes_No__c
		,NULLIF(t.$343::STRING,'')                                AS Opp_Subtype__c
		,NULLIF(t.$344::STRING,'')                                AS Lead_ID__c
		,NULLIF(t.$345::STRING,'')                                AS isPortfolioOpp__c
		,TRY_TO_NUMBER(NULLIF(t.$346::STRING,''),18,2)                                AS Cold_River_Tax_Estimate_Year_1__c
		,TRY_TO_NUMBER(NULLIF(t.$347::STRING,''),18,2)                                AS Cold_River_Tax_Estimate_Year_2__c
		,TRY_TO_NUMBER(NULLIF(t.$348::STRING,''),18,2)                                AS ARV__c
		,TRY_TO_NUMBER(NULLIF(t.$349::STRING,''),18,2)                                AS Underwritten_Monthly_Rent__c
		,TRY_TO_NUMBER(NULLIF(t.$350::STRING,''),18,2)                                AS Vacant_Utility_Expense_Annual__c
		,TRY_TO_NUMBER(NULLIF(t.$351::STRING,''),18,2)                                AS As_Is_BPO_Value__c
		,TRY_TO_NUMBER(NULLIF(t.$352::STRING,''),18,2)                                AS Repair_BPO_Value__c
		,TRY_TO_NUMBER(NULLIF(t.$353::STRING,''),18,2)                                AS Discount_to_Value__c
		,TRY_TO_NUMBER(NULLIF(t.$354::STRING,''),18,0)                                AS House_Canary_Garage_Car_Count__c
		,NULLIF(t.$355::STRING,'')                                AS House_Canary_Garage_Type__c
		,TRY_TO_NUMBER(NULLIF(t.$356::STRING,''),18,0)                                AS House_Canary_Last_Sale_Amount__c
		,NULLIF(t.$357::STRING,'')                                AS House_Canary_Last_Sale_Date__c
		,NULLIF(t.$358::STRING,'')                                AS House_Canary_Last_Sale_Grantee1_Forename__c
		,NULLIF(t.$359::STRING,'')                                AS House_Canary_Last_Sale_Grantee1__c
		,NULLIF(t.$360::STRING,'')                                AS House_Canary_Last_Sale_Grantee2_Forename__c
		,NULLIF(t.$361::STRING,'')                                AS House_Canary_Last_Sale_Grantee2__c
		,NULLIF(t.$362::STRING,'')                                AS House_Canary_Last_Sale_Grantor1_Forename__c
		,NULLIF(t.$363::STRING,'')                                AS House_Canary_Last_Sale_Grantor1__c
		,NULLIF(t.$364::STRING,'')                                AS House_Canary_Last_Sale_Grantor2_Forename__c
		,NULLIF(t.$365::STRING,'')                                AS House_Canary_Last_Sale_Grantor2__c
		,NULLIF(t.$366::STRING,'')                                AS House_Canary_Last_Sale_Type__c
		,NULLIF(t.$367::STRING,'')                                AS House_Canary_Property_Condition__c
		,NULLIF(t.$368::STRING,'')                                AS House_Canary_Property_Quality__c
		,TRY_TO_NUMBER(NULLIF(t.$369::STRING,''),18,0)                                AS Zillow_Baths__c
		,TRY_TO_NUMBER(NULLIF(t.$370::STRING,''),18,0)                                AS Zillow_Beds__c
		,TRY_TO_NUMBER(NULLIF(t.$371::STRING,''),18,0)                                AS Zillow_Calculated_Square_Feet__c
		,TRY_TO_NUMBER(NULLIF(t.$372::STRING,''),18,0)                                AS Zillow_Full_Baths__c
		,TRY_TO_NUMBER(NULLIF(t.$373::STRING,''),18,0)                                AS Zillow_Garage_Car_Count__c
		,NULLIF(t.$374::STRING,'')                                AS Zillow_Garage_Type__c
		,TRY_TO_NUMBER(NULLIF(t.$375::STRING,''),18,0)                                AS Zillow_Half_Baths__c
		,NULLIF(t.$376::STRING,'')                                AS Zillow_Land_Use__c
		,NULLIF(t.$377::STRING,'')                                AS Zillow_Property_Condition__c
		,NULLIF(t.$378::STRING,'')                                AS Zillow_Property_Quality__c
		,TRY_TO_NUMBER(NULLIF(t.$379::STRING,''),18,0)                                AS Zillow_Quarter_Baths__c
		,NULLIF(t.$380::STRING,'')                                AS Zillow_Sewer_Type__c
		,TRY_TO_NUMBER(NULLIF(t.$381::STRING,''),18,0)                                AS Zillow_Square_Feet__c
		,TRY_TO_NUMBER(NULLIF(t.$382::STRING,''),18,0)                                AS Zillow_Three_Quarter_Baths__c
		,TRY_TO_NUMBER(NULLIF(t.$383::STRING,''),18,0)                                AS Zillow_Year_Built__c
		,TRY_TO_NUMBER(NULLIF(t.$384::STRING,''),18,2)                                AS Annual_Underwritten_Taxes__c
		,TRY_TO_NUMBER(NULLIF(t.$385::STRING,''),13,12)                                AS Underwritten_Cap_Rate__c
		,NULLIF(t.$386::STRING,'')                                AS LeadSource__c
		,NULLIF(t.$387::STRING,'')                                AS Rently__c
		,NULLIF(t.$388::STRING,'')                                AS First_Kairos_Inspection__c
		,NULLIF(t.$389::STRING,'')                                AS Second_Kairos_Inspection__c
		,NULLIF(t.$390::STRING,'')                                AS Buy_Box__c
		,NULLIF(t.$391::STRING,'')                                AS Floor_Plan__c
		,NULLIF(t.$392::STRING,'')                                AS HVAC_Location__c
		,NULLIF(t.$393::STRING,'')                                AS Washing_Machine__c
		,NULLIF(t.$394::STRING,'')                                AS Water_Heater_Location__c
		,NULLIF(t.$395::STRING,'')                                AS Inspectify_Order_ID__c
		,NULLIF(t.$396::STRING,'')                                AS Builder__c
		,NULLIF(t.$397::STRING,'')                                AS Builder_Warranty__c
		,NULLIF(t.$398::STRING,'')                                AS Water_Shutoff_Location__c
		,NULLIF(t.$399::STRING,'')                                AS Dishwasher__c
		,NULLIF(t.$400::STRING,'')                                AS Community__c
		,NULLIF(t.$401::STRING,'')                                AS Countertops_Kitchen__c
		,NULLIF(t.$402::STRING,'')                                AS Countertops_KitchenDimensions__c
		,NULLIF(t.$403::STRING,'')                                AS Countertops_Master_Bathroom__c
		,NULLIF(t.$404::STRING,'')                                AS Countertops_Master_Bathroom_Dimensions__c
		,NULLIF(t.$405::STRING,'')                                AS Countertops_Non_Master__c
		,NULLIF(t.$406::STRING,'')                                AS Countertops_Non_Master_Dimensions__c
		,NULLIF(t.$407::STRING,'')                                AS Large_Backyard__c
		,NULLIF(t.$408::STRING,'')                                AS Filter_Size__c
		,NULLIF(t.$409::STRING,'')                                AS Breaker_Box_Location__c
		,NULLIF(t.$410::STRING,'')                                AS Fence_Type_Material__c
		,NULLIF(t.$411::STRING,'')                                AS HVAC_Type__c
		,NULLIF(t.$412::STRING,'')                                AS Flooring_A__c
		,TRY_TO_NUMBER(NULLIF(t.$413::STRING,''),18,0)                                AS Flooring_Carpet_Count__c
		,NULLIF(t.$414::STRING,'')                                AS Flooring_C__c
		,TRY_TO_NUMBER(NULLIF(t.$415::STRING,''),18,0)                                AS Flooring_LVP_Count__c
		,NULLIF(t.$416::STRING,'')                                AS Filter_Location__c
		,TRY_TO_NUMBER(NULLIF(t.$417::STRING,''),18,0)                                AS Flooring_Tile_Count__c
		,NULLIF(t.$418::STRING,'')                                AS Water_Source_Type__c
		,NULLIF(t.$419::STRING,'')                                AS Garage_Motor__c
		,NULLIF(t.$420::STRING,'')                                AS Dryer__c
		,NULLIF(t.$421::STRING,'')                                AS Dryer_Heat_Source__c
		,NULLIF(t.$422::STRING,'')                                AS Landscaping_Included__c
		,NULLIF(t.$423::STRING,'')                                AS Internet_Included__c
		,NULLIF(t.$424::STRING,'')                                AS HVAC__c
		,NULLIF(t.$425::STRING,'')                                AS Sewage_Source_Tye__c
		,NULLIF(t.$426::STRING,'')                                AS Kitchen_Cabinets__c
		,NULLIF(t.$427::STRING,'')                                AS Trash_Type__c
		,NULLIF(t.$428::STRING,'')                                AS Living_Area_Flooring__c
		,NULLIF(t.$429::STRING,'')                                AS Master_Bath_Cabinets__c
		,NULLIF(t.$430::STRING,'')                                AS Heat_Source_Type__c
		,NULLIF(t.$431::STRING,'')                                AS Master_Bedroom_Flooring__c
		,NULLIF(t.$432::STRING,'')                                AS Exterior_Wall_Type__c
		,NULLIF(t.$433::STRING,'')                                AS Microwave__c
		,NULLIF(t.$434::STRING,'')                                AS Flooring_B__c
		,NULLIF(t.$435::STRING,'')                                AS Inspectify_Order_Status__c
		,NULLIF(t.$436::STRING,'')                                AS Non_Master_Bath_Cabinets__c
		,NULLIF(t.$437::STRING,'')                                AS Flooring_B_Dimensions__c
		,NULLIF(t.$438::STRING,'')                                AS Paint_Exterior_Doors__c
		,NULLIF(t.$439::STRING,'')                                AS Flooring_A_Dimensions__c
		,NULLIF(t.$440::STRING,'')                                AS Paint_Exterior_Trim__c
		,NULLIF(t.$441::STRING,'')                                AS Flooring_C_Dimensions__c
		,NULLIF(t.$442::STRING,'')                                AS Paint_Exterior_Walls_Siding__c
		,NULLIF(t.$443::STRING,'')                                AS Paint_Interior_Ceilings__c
		,NULLIF(t.$444::STRING,'')                                AS Paint_Interior_Doors__c
		,NULLIF(t.$445::STRING,'')                                AS Paint_Interior_Trim__c
		,NULLIF(t.$446::STRING,'')                                AS Paint_Interior_Walls__c
		,NULLIF(t.$447::STRING,'')                                AS Range__c
		,NULLIF(t.$448::STRING,'')                                AS Refrigerator__c
		,NULLIF(t.$449::STRING,'')                                AS Thermostat__c
		,NULLIF(t.$450::STRING,'')                                AS Vent_Hood__c
		,NULLIF(t.$451::STRING,'')                                AS Water_Heater__c
		,NULLIF(t.$452::STRING,'')                                AS Windows_1__c
		,NULLIF(t.$453::STRING,'')                                AS Windows_2__c
		,NULLIF(t.$454::STRING,'')                                AS Windows_3__c
		,NULLIF(t.$455::STRING,'')                                AS Windows_4__c
		,NULLIF(t.$456::STRING,'')                                AS Windows_5__c
		,NULLIF(t.$457::STRING,'')                                AS Smart_Thermostat_Installer__c
		,NULLIF(t.$458::STRING,'')                                AS Planomatic_Completed__c
		,NULLIF(t.$459::STRING,'')                                AS OppRecordtype__c
		,TRY_TO_NUMBER(NULLIF(t.$460::STRING,''),18,2)                                AS HomeClosingdate7__c
		,NULLIF(t.$461::STRING,'')                                AS Homeclosingdate21__c
		,NULLIF(t.$462::STRING,'')                                AS Homeclsoingdate7__c
		,NULLIF(t.$463::STRING,'')                                AS HomeClosingdate3a__c
		,NULLIF(t.$464::STRING,'')                                AS HomeClosingdate3b__c
		,NULLIF(t.$465::STRING,'')                                AS HomeClosingdate3c__c
		,NULLIF(t.$466::STRING,'')                                AS HomeClosingdate3d__c
		,NULLIF(t.$467::STRING,'')                                AS HomeClosingdate3e__c
		,NULLIF(t.$468::STRING,'')                                AS HomeClosingdate3f__c
		,NULLIF(t.$469::STRING,'')                                AS Mailbox_Type__c
		,NULLIF(t.$470::STRING,'')                                AS Mailbox_Key_Location__c
		,NULLIF(t.$471::STRING,'')                                AS House_Key_Location__c
		,NULLIF(t.$472::STRING,'')                                AS House_Key_Mailing_Instuctions__c
		,NULLIF(t.$473::STRING,'')								  AS Mailbox_Number__c
		,NULLIF(t.$474::STRING,'')  							  AS Builder_HomePro__c
		,NULLIF(t.$475::STRING,'') 								  AS Under_HomePro_Warranty__c
		,NULLIF(t.$476::STRING,'')								  AS Entity__c 
	FROM @STAGE.AZSTAGE/SALESFORCE/HOMES/HOMES.csv (file_format => 'STAGE.CSV_FORMAT') AS t
	WHERE Id IS NOT NULL AND Name IS NOT NULL
)


SELECT Id
	,OwnerId
	,IsDeleted
	,Name
	,RecordTypeId
	,CreatedDate
	,CreatedById
	,LastModifiedDate
	,LastModifiedById
	,SystemModstamp
	,LastActivityDate
	,LastViewedDate
	,LastReferencedDate
	,AMI_Rent_Variance__c
	,AVM_Standard_Deviation__c
	,AVM_Variance_Check__c
	,Acquisition_Fees__c
	,Builder_Completion_Date__c
	,Opportunity_Stage__c
	,Rently_Installer__c
	,Rently_Installation_Status__c
	,Rently_Access_Code__c
	,Access_Information__c
	,Inspection_Coordinator_Name__c
	,Inspection_Coordinator_Contact_Informati__c
	,Report_Contact_Name__c
	,Report_Contact_Information__c
	,Report_Contact_2_Name__c
	,Report_Contact_2_Information__c
	,AddressFormula__c
	,Address__c
	,Amortization_Months__c
	,Annual_Revenue__c
	,Annual_Vacant_Utilities__c
	,Annualized_Flip_Return__c
	,Approval_Comments__c
	,Area_Median_Income_Rent__c
	,Area_Median_Income__c
	,Assessed_Value__c
	,Assessment_Baths__c
	,Assessment_Beds__c
	,Assessment_Square_Feet__c
	,Assessment_Year_Built__c
	,Assumed_Exit_Cap__c
	,Bad_Debt_Percent__c
	,Bad_Debt_and_Vacancy__c
	,Basis__c
	,Baths__c
	,Beds__c
	,Best_and_Final_Price__c
	,Blind_House_Canary_AVM__c
	,Report_Contact_3_Name__c
	,Report_Contact_3_Information__c
	,CapEx__c
	,Cap_Rate__c
	,Cash_Flow__c
	,Census_Tract_Code__c
	,Census_Tract_Income__c
	,Census_Tract_Rent__c
	,City__c
	,Closing_Date__c
	,Company__c
	,Construction_Estimate__c
	,Contract_Expiration_Date__c
	,Cost_Basis_Flip__c
	,Cost_Basis_Rent__c
	,Counter_Offer_Price__c
	,County_Code__c
	,County__c
	,Credit_at_Closing__c
	,Days_on_Market_Flip__c
	,Days_on_Market_Rent__c
	,First_Kairos_Inspection_Completed__c
	,Deal_Name_Portfolio_Tag__c
	,Debt__c
	,Description__c
	,Discount_at_Max_Bid__c
	,DoNotCall__c
	,Dual_Track__c
	,Earnest_Money__c
	,Email__c
	,Inspection_Report_Sent_Date__c
	,Punch_List_Items__c
	,Second_Kairos_Inspection_Notes__c
	,Builder_Complete__c
	,Rently_Tracking_Number__c
	,Equity_Contribution__c
	,Equity_Multiple__c
	,Estimated_ARV__c
	,Estimated_As_Is_Value__c
	,Estimated_Gross_Income__c
	,Estimated_HOA__c
	,Estimated_Rent__c
	,Estimated_Taxes__c
	,Exit_Costs_Flip__c
	,Exit_Costs_Rental__c
	,Exit_Value_Cap_Rate__c
	,Exit_Value_HPA_Adjusted_ARV__c
	,Exit_Value__c
	,Expense_Growth__c
	,External_ID_1__c
	,External_ID_2__c
	,External_ID_3__c
	,First_Loan_Payment_Securitization__c
	,First_Loan_Payment_Warehouse__c
	,First_Name__c
	,Flip_Project_Return__c
	,Flood_Insurance_Rate__c
	,Flood_Zone__c
	,Google_Maps_URL__c
	,Google_Search_Link__c
	,Gross_Rent__c
	,HOA_Input_Annual__c
	,Rently_Online__c
	,Planomatic_Order_Date__c
	,Hold__c
	,Holding_Costs_Flip__c
	,Holding_Costs_Rent__c
	,House_Canary_Baths__c
	,House_Canary_Beds__c
	,House_Canary_Census_Tract__c
	,House_Canary_Debt__c
	,House_Canary_HOA_Fee__c
	,House_Canary_HOA_Frequency__c
	,House_Canary_Link__c
	,House_Canary_Rent_CMA_Link__c
	,House_Canary_Rent_High__c
	,House_Canary_Rent_Low__c
	,House_Canary_Rent_Std_Dev__c
	,House_Canary_Rent__c
	,House_Canary_Square_Feet__c
	,House_Canary_Standard_Deviation__c
	,House_Canary_Tax_Year__c
	,House_Canary_Taxes__c
	,House_Canary_Value_High__c
	,House_Canary_Value_Low__c
	,House_Canary_Value__c
	,House_Canary_Year_Built__c
	,I_O_Period_Months__c
	,In_Place_Lease_End_Date__c
	,In_Place_Rent__c
	,Industry__c
	,Initial_Bid_Price__c
	,Initial_Vacancy__c
	,Inspection_Diligence_Objection_Date__c
	,Insurance__c
	,Interest_Expense_Flip_Percent__c
	,Interest_Expense_Rent_Percent__c
	,Interest_Expense_Rent__c
	,Interest_Rate_Spread__c
	,Jigsaw__c
	,LTV_Securitization__c
	,LTV_Underwriting__c
	,Landing_URL__c
	,Last_Name__c
	,Last_Transfer_Date__c
	,Punchlist__c
	,Lead_Source__c
	,Lease_Days_2020__c
	,Leasing_Fee_Percent__c
	,Leasing_Fee__c
	,Levered_Equity__c
	,Libor_Rate__c
	,List_Price__c
	,Loan_Amount_Securitization__c
	,Loan_Amount_Warehouse__c
	,Loan_Fees__c
	,Loan_Refinance__c
	,Lot_Size__c
	,MSA__c
	,Marketing_and_Tech__c
	,Max_Bid_of_List_Price__c
	,Max_Flip_Bid_Model__c
	,Max_Offer_Price__c
	,Max_Offer_to_List__c
	,Max_Rental_Bid_Model__c
	,Melissa_Value__c
	,MobilePhone__c
	,Net_Operating_Income__c
	,NumberOfEmployees__c
	,Off_Market_Zestimate__c
	,Offer_ARV__c
	,Owner_Occupied_Yes_No__c
	,P_I_Payment_Securitization__c
	,P_I_Payment_Warehouse__c
	,Parcel_PIN__c
	,Phone__c
	,Portfolio_Opportunity__c
	,Pre_Opportunity_Offer_Amount__c
	,Pre_Secur_Period__c
	,Primary_Contact_Email__c
	,Primary_Contact_Phone__c
	,Private_Remarks__c
	,Projected_Acquisition_Date__c
	,Projected_Flip_Profit__c
	,Projected_HPA__c
	,Projected_Lease_Date__c
	,Projected_List_Date__c
	,Projected_Sale_Date__c
	,Property_Management_Fee_Percent__c
	,Property_Management_Fee__c
	,Public_Remarks__c
	,Rating__c
	,Raw_Address__c
	,Ready_for_Offer__c
	,Referral_URL__c
	,Rehab_Auction_PSF__c
	,Rehab_Budget__c
	,Rehab_Fee_Percent__c
	,Rehab_Fee__c
	,Rehab_MLS_PSF__c
	,Reject_Reason__c
	,Rent_AVM_Standard_Deviation__c
	,Rent_Comp_1_Comments__c
	,Rent_Comp_1__c
	,Rent_Comp_2_Comments__c
	,Rent_Comp_2__c
	,Rent_Comp_3_Comments__c
	,Rent_Comp_3__c
	,Rent_Growth__c
	,Rent_Input__c
	,Repairs_and_Maintenance__c
	,Reprocess_Date__c
	,Required_Cap_Rate_Newer__c
	,Required_Cap_Rate_Older__c
	,Required_Discount__c
	,Required_Flip_Profit__c
	,Restricted_Source__c
	,Seller_Phone__c
	,Square_Footage__c
	,Start_Date__c
	,State_Code__c
	,State_Insurance_Rate__c
	,State__c
	,Status__c
	,Subtype__c
	,Survey_Diligence_Objection_Date__c
	,Swift_Fee__c
	,Tax_Input__c
	,Tenanted_Yes_No__c
	,Title_Company__c
	,Title_Diligence_Objection_Date__c
	,Title_Email__c
	,Title__c
	,Total_Days_2020__c
	,Turn__c
	,Type__c
	,Unique_ID__c
	,Unlevered_IRR__c
	,Vacancy_Loss_Percent__c
	,Value_Comp_1_Comments__c
	,Value_Comp_1__c
	,Value_Comp_2_Comments__c
	,Value_Comp_2__c
	,Value_Comp_3_Comments__c
	,Value_Comp_3__c
	,Value_Input__c
	,Website__c
	,X2nd_Floor__c
	,Basement__c
	,Fireplace__c
	,Ceiling_Fans_Bedroom__c
	,Driveway__c
	,Garage__c
	,Smart_Thermostat__c
	,Community_Name__c
	,Range_Type__c
	,Office__c
	,Den__c
	,Shed__c
	,New_Construction_Fast_Track__c
	,HCReport__c
	,Homes_address_Rejected__c
	,Home_address_Issues__c
	,Open_Floor_Plan__c
	,High_Ceilings__c
	,Over_Range_Microwave__c
	,Storm_Shelter__c
	,Backyard_Patio__c
	,Screened_in_Porch__c
	,Ceiling_Fans_Living_Room__c
	,Garbage_Disposal__c
	,Walk_in_Closet__c
	,Master_Suite__c
	,Blinds__c
	,Towel_Bar__c
	,Toilet_Paper_Holder__c
	,Hand_Towel_Ring__c
	,Has_Dishwasher__c
	,Fenced_In_Yard__c
	,Countertop_Type__c
	,Rently_Lockbox__c
	,Year_Built__c
	,Zestimate_High__c
	,Zestimate_Low__c
	,Zestimate__c
	,Zillow_ID__c
	,Zillow_Link__c
	,Zillow_Rent_High__c
	,Zillow_Rent_Low__c
	,Zillow_Rent_Standard_Deviation__c
	,Zillow_Rent__c
	,Zillow_Standard_Deviation__c
	,Zip__c
	,Zip_formula__c
	,opportunityflag__c
	,stateformula__c
	,As_Is_Broker_Price_Opinion__c
	,After_Rehab_BPO_Value__c
	,Inspection_Report__c
	,Actual_Taxes__c
	,Post_Inspection_Rehab_Estimate__c
	,HOA_Assessments_Annualized__c
	,HOA_Rental_Rules__c
	,HOA_Yes_No__c
	,Flood_Certificate_Yes_No__c
	,Home_Closing_Date__c
	,Home_Closing_Status__c
	,Planomatic_Scheduled_Date__c
	,Lot_Number__c
	,Floorplan_Model__c
	,Deal_Source__c
	,Annualized_In_Place_Rent__c
	,Bad_Debt__c
	,Construction_Type__c
	,Effective_Rent__c
	,Final_Purchase_Price__c
	,Geolocation__Latitude__s
	,Geolocation__Longitude__s
	,Gross_Yield__c
	,Investment_Type__c
	,Number_of_Levels__c
	,Parking__c
	,Pool_Yes_No__c
	,Pre_Rehab_Basis__c
	,Property_Type__c
	,Septic_Yes_No__c
	,Vacancy__c
	,Vacant_Utility_Expense__c
	,X3rd_Party_Appraisal_Date__c
	,Annual_Underwritten_Rent__c
	,Needs_Rehab_Yes_No__c
	,Opp_Subtype__c
	,Lead_ID__c
	,isPortfolioOpp__c
	,Cold_River_Tax_Estimate_Year_1__c
	,Cold_River_Tax_Estimate_Year_2__c
	,ARV__c
	,Underwritten_Monthly_Rent__c
	,Vacant_Utility_Expense_Annual__c
	,As_Is_BPO_Value__c
	,Repair_BPO_Value__c
	,Discount_to_Value__c
	,House_Canary_Garage_Car_Count__c
	,House_Canary_Garage_Type__c
	,House_Canary_Last_Sale_Amount__c
	,House_Canary_Last_Sale_Date__c
	,House_Canary_Last_Sale_Grantee1_Forename__c
	,House_Canary_Last_Sale_Grantee1__c
	,House_Canary_Last_Sale_Grantee2_Forename__c
	,House_Canary_Last_Sale_Grantee2__c
	,House_Canary_Last_Sale_Grantor1_Forename__c
	,House_Canary_Last_Sale_Grantor1__c
	,House_Canary_Last_Sale_Grantor2_Forename__c
	,House_Canary_Last_Sale_Grantor2__c
	,House_Canary_Last_Sale_Type__c
	,House_Canary_Property_Condition__c
	,House_Canary_Property_Quality__c
	,Zillow_Baths__c
	,Zillow_Beds__c
	,Zillow_Calculated_Square_Feet__c
	,Zillow_Full_Baths__c
	,Zillow_Garage_Car_Count__c
	,Zillow_Garage_Type__c
	,Zillow_Half_Baths__c
	,Zillow_Land_Use__c
	,Zillow_Property_Condition__c
	,Zillow_Property_Quality__c
	,Zillow_Quarter_Baths__c
	,Zillow_Sewer_Type__c
	,Zillow_Square_Feet__c
	,Zillow_Three_Quarter_Baths__c
	,Zillow_Year_Built__c
	,Annual_Underwritten_Taxes__c
	,Underwritten_Cap_Rate__c
	,LeadSource__c
	,Rently__c
	,First_Kairos_Inspection__c
	,Second_Kairos_Inspection__c
	,Buy_Box__c
	,Floor_Plan__c
	,HVAC_Location__c
	,Washing_Machine__c
	,Water_Heater_Location__c
	,Inspectify_Order_ID__c
	,Builder__c
	,Builder_Warranty__c
	,Water_Shutoff_Location__c
	,Dishwasher__c
	,Community__c
	,Countertops_Kitchen__c
	,Countertops_KitchenDimensions__c
	,Countertops_Master_Bathroom__c
	,Countertops_Master_Bathroom_Dimensions__c
	,Countertops_Non_Master__c
	,Countertops_Non_Master_Dimensions__c
	,Large_Backyard__c
	,Filter_Size__c
	,Breaker_Box_Location__c
	,Fence_Type_Material__c
	,HVAC_Type__c
	,Flooring_A__c
	,Flooring_Carpet_Count__c
	,Flooring_C__c
	,Flooring_LVP_Count__c
	,Filter_Location__c
	,Flooring_Tile_Count__c
	,Water_Source_Type__c
	,Garage_Motor__c
	,Dryer__c
	,Dryer_Heat_Source__c
	,Landscaping_Included__c
	,Internet_Included__c
	,HVAC__c
	,Sewage_Source_Tye__c
	,Kitchen_Cabinets__c
	,Trash_Type__c
	,Living_Area_Flooring__c
	,Master_Bath_Cabinets__c
	,Heat_Source_Type__c
	,Master_Bedroom_Flooring__c
	,Exterior_Wall_Type__c
	,Microwave__c
	,Flooring_B__c
	,Inspectify_Order_Status__c
	,Non_Master_Bath_Cabinets__c
	,Flooring_B_Dimensions__c
	,Paint_Exterior_Doors__c
	,Flooring_A_Dimensions__c
	,Paint_Exterior_Trim__c
	,Flooring_C_Dimensions__c
	,Paint_Exterior_Walls_Siding__c
	,Paint_Interior_Ceilings__c
	,Paint_Interior_Doors__c
	,Paint_Interior_Trim__c
	,Paint_Interior_Walls__c
	,Range__c
	,Refrigerator__c
	,Thermostat__c
	,Vent_Hood__c
	,Water_Heater__c
	,Windows_1__c
	,Windows_2__c
	,Windows_3__c
	,Windows_4__c
	,Windows_5__c
	,Smart_Thermostat_Installer__c
	,Planomatic_Completed__c
	,OppRecordtype__c
	,HomeClosingdate7__c
	,Homeclosingdate21__c
	,Homeclsoingdate7__c
	,HomeClosingdate3a__c
	,HomeClosingdate3b__c
	,HomeClosingdate3c__c
	,HomeClosingdate3d__c
	,HomeClosingdate3e__c
	,HomeClosingdate3f__c
	,Mailbox_Type__c
	,Mailbox_Key_Location__c
	,House_Key_Location__c
	,House_Key_Mailing_Instuctions__c
	,CURRENT_TIMESTAMP::timestamp_ntz(9)         AS etl_inserted_date
	,CURRENT_USER()                              AS etl_inserted_by
	,TRUE              AS is_current
    FROM CTE
QUALIFY ROW_NUMBER() OVER (PARTITION BY Name ORDER BY ID DESC) = 1
;

/*ROLLBACK*/
SELECT 1;