/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_OPPORTUNITY__INSERT AS 
WITH CTE AS (
    SELECT NULLIF(t.$1::STRING,'')                          AS ID 
          ,NULLIF(t.$2::STRING,'')                          AS AccountId
          ,TRY_TO_NUMBER(NULLIF(t.$3::STRING,''),18,2)      AS Acquisition_Fees__c
          ,TRY_TO_NUMBER(NULLIF(t.$4::STRING,''),18,2)      AS Actual_Taxes__c
          ,NULLIF(t.$5::STRING,'')                          AS Additional_Broker_Email__c
          ,NULLIF(t.$6::STRING,'')                          AS Additional_Broker_Phone__c
          ,NULLIF(t.$7::STRING,'')                          AS Additional_Seller__c
          ,NULLIF(t.$8::STRING,'')                          AS Additional_Seller_Email_2__c
          ,NULLIF(t.$9::STRING,'')                          AS Additional_Seller_Email__c
          ,NULLIF(t.$10::STRING,'')                         AS Additional_Seller_Phone_2__c
          ,NULLIF(t.$11::STRING,'')                         AS Additional_Seller_Phone__c
          ,NULLIF(t.$12::STRING,'')                         AS Address__c
          ,TRY_TO_NUMBER(NULLIF(t.$13::STRING,''),18,2)     AS After_Rehab_BPO_Value__c
          ,TRY_TO_NUMBER(NULLIF(t.$14::STRING,''),18,2)     AS Agreed_Credit_at_Closing__c
          ,TRY_TO_NUMBER(NULLIF(t.$15::STRING,''),18,2)     AS Amount
          ,NULLIF(t.$16::STRING,'')                         AS Approval_Comments__c
          ,NULLIF(t.$17::STRING,'')                         AS Approval_Status__c
          ,TRY_TO_NUMBER(NULLIF(t.$18::STRING,''),38,0)     AS As_Is_Broker_Price_Opinion__c
          ,NULLIF(t.$19::STRING,'')                         AS Assigned_Contract_Entity__c
          ,NULLIF(t.$20::STRING,'')                         AS Automated_Communication_Type__c
          ,TRY_TO_NUMBER(NULLIF(t.$21::STRING,''),18,2)     AS Bad_Debt_and_Vacancy__c
          ,TRY_TO_NUMBER(NULLIF(t.$22::STRING,''),17,1)     AS Baths__c
          ,TRY_TO_NUMBER(NULLIF(t.$23::STRING,''),38,0)     AS Beds__c
          ,TRY_TO_NUMBER(NULLIF(t.$24::STRING,''),18,2)     AS Best_and_Final_Price__c
          ,TRY_TO_NUMBER(NULLIF(t.$25::STRING,''),18,2)     AS Blind_House_Canary_AVM__c
          ,NULLIF(t.$26::STRING,'')                         AS BPO_Vendor_Email__c
          ,NULLIF(t.$27::STRING,'')                         AS Broker_Name__c
          ,NULLIF(t.$28::STRING,'')                         AS BrokerUSReal__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$29::STRING,''))         AS Budget_Confirmed__c
          ,NULLIF(t.$30::STRING,'')                         AS Buy_Box__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$31::STRING,''))         AS Buyer_Inspection_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$32::STRING,''))            AS Buyer_Inspection_Date_Stamp__c
          ,NULLIF(t.$33::STRING,'')                         AS Buyer_Inspector_Name__c
          ,TRY_TO_DATE(NULLIF(t.$34::STRING,''))            AS Buyers_Inspection_Date__c
          ,NULLIF(t.$35::STRING,'')                         AS CampaignId
          ,TRY_TO_NUMBER(NULLIF(t.$36::STRING,''),18,2)     AS CapEx__c
          ,TRY_TO_NUMBER(NULLIF(t.$37::STRING,''),18,2)     AS Cap_Rate__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$38::STRING,''))         AS Checked_Out_By_Dialer__c
          ,NULLIF(t.$39::STRING,'')                         AS City__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$40::STRING,''))         AS Closed_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$41::STRING,''))            AS Closed_Date_Stamp__c
          ,TRY_TO_DATE(NULLIF(t.$42::STRING,''))            AS CloseDate
          ,TRY_TO_DATE(NULLIF(t.$43::STRING,''))            AS ClosingDatePDFButler__c 
          ,TRY_TO_BOOLEAN(NULLIF(t.$44::STRING,''))         AS Closing_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$45::STRING,''))            AS Closing_Closing_Date__c
          ,TRY_TO_DATE(NULLIF(t.$46::STRING,''))            AS Closing_Date__c
          ,TRY_TO_DATE(NULLIF(t.$47::STRING,''))            AS Closing_Date_Stamp__c
          ,TRY_TO_DATE(NULLIF(t.$48::STRING,''))            AS Closing_Extension_Sent__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$49::STRING,''))         AS Closing_for_Alerts_and_Tasks__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$50::STRING,''))         AS Closing_Preparation_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$51::STRING,''))            AS Closing_Preparation_Date_Stamp__c
          ,TRY_TO_NUMBER(NULLIF(t.$52::STRING,''),18,2)     AS Closing_Swift_Offer_Fee__c
          ,NULLIF(t.$53::STRING,'')                         AS Closing_Type__c
          ,TRY_TO_DATE(NULLIF(t.$54::STRING,''))            AS Closing_Walkthrough_Date__c
          ,NULLIF(t.$55::STRING,'')                         AS Closing_Wire_Instructions__c
          ,TRY_TO_NUMBER(NULLIF(t.$56::STRING,''),38,0)     AS Construction_Estimate__c
          ,NULLIF(t.$57::STRING,'')                         AS Contract_Amendment__c
          ,NULLIF(t.$58::STRING,'')                         AS Contract_Approved__c
          ,TRY_TO_DATE(NULLIF(t.$59::STRING,''))            AS Contract_Closing_Date__c
          ,TRY_TO_DATE(NULLIF(t.$60::STRING,''))            AS Contract_Contract_Expiration_Date__c
          ,TRY_TO_NUMBER(NULLIF(t.$61::STRING,''),18,2)     AS Contract_Credit_at_Closing__c
          ,TRY_TO_NUMBER(NULLIF(t.$62::STRING,''),18,2)     AS Contract_Earnest_Money__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$63::STRING,''))         AS Contract_Execution_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$64::STRING,''))            AS Contract_Execution_Date_Stamp__c
          ,TRY_TO_DATE(NULLIF(t.$65::STRING,''))            AS Contract_Expiration_Date__c
          ,TRY_TO_DATE(NULLIF(t.$66::STRING,''))            AS Contract_Insp_Diligence_Objection_Date__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$67::STRING,''))         AS Contract_Negotiation_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$68::STRING,''))            AS Contract_Negotiation_Date_Stamp__c
          ,TRY_TO_NUMBER(NULLIF(t.$69::STRING,''),18,2)     AS Contract_Price__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$70::STRING,''))         AS Contract_Review_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$71::STRING,''))            AS Contract_Review_Date_Stamp__c
          ,TRY_TO_DATE(NULLIF(t.$72::STRING,''))            AS Contract_Signed_Date__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$73::STRING,''))         AS Contract_Signing_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$74::STRING,''))            AS Contract_Signing_Date_Stamp__c
          ,TRY_TO_DATE(NULLIF(t.$75::STRING,''))            AS Contract_Surv_Diligence_Objection_Date__c
          ,TRY_TO_DATE(NULLIF(t.$76::STRING,''))            AS Contract_Title_Diligence_Objection_Date__c
          ,TRY_TO_NUMBER(NULLIF(t.$77::STRING,''),18,2)     AS Counter_Offer_Price__c
          ,NULLIF(t.$78::STRING,'')                         AS Counter_Price__c
          ,NULLIF(t.$79::STRING,'')                         AS County__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$80::STRING,''))         AS created_from_Lead__c
          ,NULLIF(t.$81::STRING,'')                         AS CreatedById
          ,TRY_TO_DATE(NULLIF(t.$82::STRING,''))            AS CreatedDate
          ,TRY_TO_NUMBER(NULLIF(t.$83::STRING,''),38,0)     AS Credit_at_Closing__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$84::STRING,''))         AS Credit_Negotiation_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$85::STRING,''))            AS Credit_Negotiation_Date_Stamp__c
          ,TRY_TO_NUMBER(NULLIF(t.$86::STRING,''),38,0)     AS Current_Offer__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$87::STRING,''))         AS Daily_Update__c
          ,TRY_TO_DATE(NULLIF(t.$88::STRING,''))            AS Date_Submitted_to_Fortress_for_Approval__c
          ,TRY_TO_NUMBER(NULLIF(t.$89::STRING,''),38,0)     AS Days_in_Closed__c
          ,TRY_TO_NUMBER(NULLIF(t.$90::STRING,''),38,0)     AS Days_in_Closing__c
          ,TRY_TO_NUMBER(NULLIF(t.$91::STRING,''),38,0)     AS Days_in_Contract_Negotiation__c
          ,TRY_TO_NUMBER(NULLIF(t.$92::STRING,''),38,0)     AS Days_in_Contract_Review__c
          ,TRY_TO_NUMBER(NULLIF(t.$93::STRING,''),38,0)     AS Days_in_Contract_Signing__c
          ,TRY_TO_NUMBER(NULLIF(t.$94::STRING,''),38,0)     AS Days_in_Credit_Negotiation__c
          ,TRY_TO_NUMBER(NULLIF(t.$95::STRING,''),38,0)     AS Days_in_Deal_Lost__c
          ,TRY_TO_NUMBER(NULLIF(t.$96::STRING,''),38,0)     AS Days_in_Due_Diligence__c
          ,TRY_TO_NUMBER(NULLIF(t.$97::STRING,''),38,0)     AS Days_in_Initial_Offer__c
          ,TRY_TO_NUMBER(NULLIF(t.$98::STRING,''),38,0)     AS Days_in_Initial_Underwriting__c
          ,TRY_TO_NUMBER(NULLIF(t.$99::STRING,''),38,0)     AS Days_in_Review_Approval__c
          ,TRY_TO_NUMBER(NULLIF(t.$100::STRING,''),38,0)    AS Days_in_Unassigned__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$101::STRING,''))        AS Deal_Approval_Needed__c
          ,NULLIF(t.$102::STRING,'')                        AS Deal_Approval_Submission_Comments__c
          ,NULLIF(t.$103::STRING,'')                        AS Deal_Color__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$104::STRING,''))        AS Deal_Lost_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$105::STRING,''))           AS Deal_Lost_Date_Stamp__c
          ,NULLIF(t.$106::STRING,'')                        AS Deal_Name_Portfolio_Tag__c
          ,TRY_TO_NUMBER(NULLIF(t.$107::STRING,''),38,0)    AS Debt__c
          ,NULLIF(t.$108::STRING,'')                        AS Deal_Outcome__c
          ,NULLIF(t.$109::STRING,'')                        AS Deal_Type__c
          ,NULLIF(t.$110::STRING,'')                        AS Description
          ,TRY_TO_BOOLEAN(NULLIF(t.$111::STRING,''))        AS Diligence_Approval_Needed__c
          ,NULLIF(t.$112::STRING,'')                        AS Diligence_Approval_Submission_Comments__c
          ,TRY_TO_DATE(NULLIF(t.$113::STRING,''))           AS Diligence_Extension_Sent__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$114::STRING,''))        AS Discovery_Completed__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$115::STRING,''))        AS Dual_Track__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$116::STRING,''))        AS Due_Diligence_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$117::STRING,''))           AS Due_Diligence_Date_Stamp__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$118::STRING,''))        AS Due_Diligence_for_Alerts_and_Tasks__c
          ,TRY_TO_NUMBER(NULLIF(t.$119::STRING,''),18,2)    AS Earnest_Money__c
          ,NULLIF(t.$120::STRING,'')                        AS End_Buyer__c
          ,NULLIF(t.$121::STRING,'')                        AS Entity__c
          ,TRY_TO_NUMBER(NULLIF(t.$122::STRING,''),18,2)    AS Estimated_ARV__c
          ,TRY_TO_NUMBER(NULLIF(t.$123::STRING,''),18,2)    AS Estimated_As_Is_Value__c
          ,TRY_TO_NUMBER(NULLIF(t.$124::STRING,''),18,2)    AS Estimated_HOA_Fees__c
          ,TRY_TO_NUMBER(NULLIF(t.$125::STRING,''),18,2)    AS Estimated_HOA__c
          ,TRY_TO_NUMBER(NULLIF(t.$126::STRING,''),18,2)    AS Estimated_Rent__c
          ,TRY_TO_NUMBER(NULLIF(t.$127::STRING,''),18,2)    AS Estimated_Taxes__c
          ,TRY_TO_NUMBER(NULLIF(t.$128::STRING,''),18,2)    AS ExpectedRevenue
          ,NULLIF(t.$129::STRING,'')                        AS External_ID_1__c
          ,NULLIF(t.$130::STRING,'')                        AS External_ID_2__c
          ,NULLIF(t.$131::STRING,'')                        AS External_ID_3__c
          ,TRY_TO_NUMBER(NULLIF(t.$132::STRING,''),18,2)    AS Final_Rehab_Budget__c
          ,NULLIF(t.$133::STRING,'')                        AS Fiscal 
          ,NULLIF(t.$134::STRING,'')                        AS FiscalQuarter 
          ,NULLIF(t.$135::STRING,'')                        AS FiscalYear 
          ,NULLIF(t.$136::STRING,'')                        AS Flood_Certificate_Yes_No__c
          ,NULLIF(t.$137::STRING,'')                        AS ForecastCategory
          ,NULLIF(t.$138::STRING,'')                        AS ForecastCategoryName
          ,TRY_TO_DATE(NULLIF(t.$139::STRING,''))           AS Fortress_Approval_Date__c
          ,NULLIF(t.$140::STRING,'')                        AS Fortress_Approver__c
          ,NULLIF(t.$141::STRING,'')                        AS Google_Search_Link__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$142::STRING,''))        AS HasOpenActivity
          ,TRY_TO_BOOLEAN(NULLIF(t.$143::STRING,''))        AS HasOpportunityLineItem
          ,TRY_TO_BOOLEAN(NULLIF(t.$144::STRING,''))        AS HasOverdueTask
          ,TRY_TO_NUMBER(NULLIF(t.$145::STRING,''),18,2)    AS HOA_Assessments_Annualized__c
          ,TRY_TO_NUMBER(NULLIF(t.$146::STRING,''),38,0)    AS HOA_Input_Annual__c
          ,NULLIF(t.$147::STRING,'')                        AS HOA_Rental_Rules__c
          ,NULLIF(t.$148::STRING,'')                        AS HOA_Vendor_Email__c
          ,NULLIF(t.$149::STRING,'')                        AS HOA_Yes_No__c
          ,TRY_TO_DATE(NULLIF(t.$150::STRING,''))           AS Hold_Date__c
          ,NULLIF(t.$151::STRING,'')                        AS House_Canary_Link__c
          ,TRY_TO_NUMBER(NULLIF(t.$152::STRING,''),18,2)    AS House_Canary_Rent__c
          ,TRY_TO_NUMBER(NULLIF(t.$153::STRING,''),18,2)    AS House_Canary_Value__c
          ,NULLIF(t.$154::STRING,'')                        AS HS_Primary_Contact_Name__c
          ,NULLIF(t.$155::STRING,'')                        AS HSLatestAction__c
          ,TRY_TO_NUMBER(NULLIF(t.$156::STRING,''),38,0)    AS Initial_Bid_Price__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$157::STRING,''))        AS Initial_Offer_Sent_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$158::STRING,''))           AS Initial_Offer_Sent_Date_Stamp__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$159::STRING,''))        AS Initial_Underwriting_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$160::STRING,''))           AS Initial_Underwriting_Date_Stamp__c
          ,TRY_TO_DATE(NULLIF(t.$161::STRING,''))           AS Inspection_Diligence_Objection_Date__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$162::STRING,''))        AS Inspection_Report__c
          ,NULLIF(t.$163::STRING,'')                        AS Inspection_Report_Link__c
          ,NULLIF(t.$164::STRING,'')                        AS Inspection_Vendor_Email__c
          ,TRY_TO_NUMBER(NULLIF(t.$165::STRING,''),38,0)    AS Insurance__c
          ,TRY_TO_DATE(NULLIF(t.$166::STRING,''))           AS In_Place_Lease_End_Date__c
          ,TRY_TO_NUMBER(NULLIF(t.$167::STRING,''),38,0)    AS In_Place_Rent__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$168::STRING,''))        AS IsClosed
          ,TRY_TO_BOOLEAN(NULLIF(t.$169::STRING,''))        AS IsDeleted
          ,TRY_TO_BOOLEAN(NULLIF(t.$170::STRING,''))        AS isPortfolioOpp__c 
          ,TRY_TO_BOOLEAN(NULLIF(t.$171::STRING,''))        AS IsPrivate
          ,TRY_TO_BOOLEAN(NULLIF(t.$172::STRING,''))        AS IsWon
          ,NULLIF(t.$173::STRING,'')                        AS Items_Left_at_Closing__c
          ,TRY_TO_DATE(NULLIF(t.$174::STRING,''))           AS Kairos_Approval_Date__c
          ,NULLIF(t.$175::STRING,'')                        AS Kairos_Approver__c
          ,NULLIF(t.$176::STRING,'')                        AS Landing_URL__c
          ,TRY_TO_DATE(NULLIF(t.$177::STRING,''))           AS LastActivityDate
          ,NULLIF(t.$178::STRING,'')                        AS LastModifiedById 
          ,TRY_TO_DATE(NULLIF(t.$179::STRING,''))           AS LastModifiedDate
          ,TRY_TO_DATE(NULLIF(t.$180::STRING,''))           AS Last_Inbound_Call__c
          ,TRY_TO_DATE(NULLIF(t.$181::STRING,''))           AS Last_Inbound_Email__c
          ,NULLIF(t.$182::STRING,'')                        AS Lead_Source__c
          ,NULLIF(t.$183::STRING,'')                        AS LeadID__c
          ,NULLIF(t.$184::STRING,'')                        AS Lead_Mapping_Type__c
          ,NULLIF(t.$185::STRING,'')                        AS LeadSource
          ,NULLIF(t.$186::STRING,'')                        AS Leasing_Email__c
          ,TRY_TO_NUMBER(NULLIF(t.$187::STRING,''),18,2)    AS Leasing_Fee__c
          ,NULLIF(t.$188::STRING,'')                        AS Licensing_Requirements__c
          ,NULLIF(t.$189::STRING,'')                        AS Link_to_Underwriting_Tool_UI__c
          ,TRY_TO_NUMBER(NULLIF(t.$190::STRING,''),38,0)    AS List_Price__c
          ,TRY_TO_NUMBER(NULLIF(t.$191::STRING,''),18,2)    AS List_Price_0_90__c
          ,TRY_TO_NUMBER(NULLIF(t.$192::STRING,''),18,2)    AS List_Price_80__c
          ,TRY_TO_NUMBER(NULLIF(t.$193::STRING,''),18,2)    AS List_Price_85__c
          ,TRY_TO_NUMBER(NULLIF(t.$194::STRING,''),18,2)    AS List_Price_95__c
          ,NULLIF(t.$195::STRING,'')                        AS Lockbox_Keys_Instructions__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$196::STRING,''))        AS Lockbox_Ordered__c
          ,TRY_TO_DATE(NULLIF(t.$197::STRING,''))           AS Long_Term_Followup_Date_Stamp__c
          ,NULLIF(t.$198::STRING,'')                        AS Loss_Reason__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$199::STRING,''))        AS Market_Viable__c
          ,TRY_TO_NUMBER(NULLIF(t.$200::STRING,''),18,2)    AS Marketing_and_Tech__c
          ,TRY_TO_NUMBER(NULLIF(t.$201::STRING,''),18,2)    AS Max_Bid_of_List__c
          ,TRY_TO_NUMBER(NULLIF(t.$202::STRING,''),18,2)    AS Max_Flip_Bid_Model__c
          ,TRY_TO_NUMBER(NULLIF(t.$203::STRING,''),38,0)    AS Max_Offer_Price__c
          ,TRY_TO_NUMBER(NULLIF(t.$204::STRING,''),38,0)    AS Max_Rental_Bid__c
          ,TRY_TO_NUMBER(NULLIF(t.$205::STRING,''),38,0)    AS Max_Rental_Bid_Model__c
          ,TRY_TO_NUMBER(NULLIF(t.$206::STRING,''),38,0)    AS Melissa_Value__c
          ,NULLIF(t.$207::STRING,'')                        AS MSA__c
          ,NULLIF(t.$208::STRING,'')                        AS Name
          ,TRY_TO_NUMBER(NULLIF(t.$209::STRING,''),18,2)    AS Net_Operating_Income__c
          ,TRY_TO_NUMBER(NULLIF(t.$210::STRING,''),18,2)    AS Net_Price_Submitted_for_Approval__c
          ,TRY_TO_NUMBER(NULLIF(t.$211::STRING,''),18,2)    AS Net_Purchase_Price__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$212::STRING,''))        AS New_Construction_Fast_Track__c
          ,NULLIF(t.$213::STRING,'')                        AS NextStep
          ,TRY_TO_NUMBER(NULLIF(t.$214::STRING,''),38,0)    AS Off_Market_Zestimate__c
          ,TRY_TO_NUMBER(NULLIF(t.$215::STRING,''),18,2)    AS Offer_ARV__c
          ,NULLIF(t.$216::STRING,'')                        AS Opportunity_Record_Name__c
          ,NULLIF(t.$217::STRING,'')                        AS Original_Contract_Entity__c
          ,NULLIF(t.$218::STRING,'')                        AS Owner_Occupied_Yes_No__c
          ,NULLIF(t.$219::STRING,'')                        AS OwnerId
          ,NULLIF(t.$220::STRING,'')                        AS Parcel_PIN__c
          ,NULLIF(t.$221::STRING,'')                        AS Partner_Name__c
          ,TRY_TO_NUMBER(NULLIF(t.$222::STRING,''),38,0)    AS Partner_Offer_Amount__c
          ,NULLIF(t.$223::STRING,'')                        AS Partner_Offer_Link__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$224::STRING,''))        AS PDFButlerexecuted__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$225::STRING,''))        AS Pending_Offer_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$226::STRING,''))           AS Pending_Offer_Timestamp__c
          ,TRY_TO_NUMBER(NULLIF(t.$227::STRING,''),38,0)    AS Portfolio_Home_Count__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$228::STRING,''))        AS Post_Closing_for_Alerts_and_Tasks_1__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$229::STRING,''))        AS Post_Closing_for_Alerts_and_Tasks_2__c
          ,TRY_TO_DATE(NULLIF(t.$230::STRING,''))           AS Post_Closing_Possession_Expiration_Date__c
          ,TRY_TO_NUMBER(NULLIF(t.$231::STRING,''),38,0)    AS Post_Inspection_Rehab_Estimate__c
          ,TRY_TO_NUMBER(NULLIF(t.$232::STRING,''),38,0)    AS Pre_Opportunity_Offer_Amount__c 
          ,NULLIF(t.$233::STRING,'')                        AS Presenting_Offers_Checkbox__c
          ,NULLIF(t.$234::STRING,'')                        AS Presenting_Offers_Date_Stamp__c
          ,NULLIF(t.$235::STRING,'')                        AS Pricebook2Id
          ,NULLIF(t.$236::STRING,'')                        AS Primary_Contact_Email__c
          ,NULLIF(t.$237::STRING,'')                        AS Primary_Contact_Name__c
          ,NULLIF(t.$238::STRING,'')                        AS Primary_Contact_Phone__c
          ,NULLIF(t.$239::STRING,'')                        AS Probability
          ,NULLIF(t.$240::STRING,'')                        AS Property_Management_Email__c
          ,TRY_TO_NUMBER(NULLIF(t.$241::STRING,''),18,2)    AS Property_Management_Fee__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$242::STRING,''))        AS Ready_To_Order_Title__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$243::STRING,''))        AS Ready_to_Submit_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$244::STRING,''))           AS Ready_to_Submit_Timestamp__c
          ,NULLIF(t.$245::STRING,'')                        AS RecordTypeId
          ,NULLIF(t.$246::STRING,'')                        AS Referral_URL__c
          ,TRY_TO_NUMBER(NULLIF(t.$247::STRING,''),38,0)    AS Rehab_Budget__c
          ,TRY_TO_NUMBER(NULLIF(t.$248::STRING,''),18,2)    AS Rehab_Fee__c
          ,NULLIF(t.$249::STRING,'')                        AS Reject_Reason__c
          ,TRY_TO_NUMBER(NULLIF(t.$250::STRING,''),38,0)    AS Rent_Comp_1__c
          ,NULLIF(t.$251::STRING,'')                        AS Rent_Comp_1_Comments__c
          ,TRY_TO_NUMBER(NULLIF(t.$252::STRING,''),38,0)    AS Rent_Comp_2__c
          ,NULLIF(t.$253::STRING,'')                        AS Rent_Comp_2_Comments__c
          ,TRY_TO_NUMBER(NULLIF(t.$254::STRING,''),38,0)    AS Rent_Comp_3__c
          ,NULLIF(t.$255::STRING,'')                        AS Rent_Comp_3_Comments__c
          ,TRY_TO_NUMBER(NULLIF(t.$256::STRING,''),38,0)    AS Rent_Input__c
          ,NULLIF(t.$257::STRING,'')                        AS Rental_Requirements__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$258::STRING,''))        AS Repair_Credit_Signing_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$259::STRING,''))           AS Repair_Credit_Signing_Date_Stamp__c
          ,TRY_TO_NUMBER(NULLIF(t.$260::STRING,''),38,0)    AS Repairs_and_Maintenance__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$261::STRING,''))        AS Restricted_Source__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$262::STRING,''))        AS Review_Approval_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$263::STRING,''))           AS Review_Approval_Date_Stamp__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$264::STRING,''))        AS ROI_Analysis_Completed__c
          ,NULLIF(t.$265::STRING,'')                        AS Selected_Offer__c
          ,TRY_TO_NUMBER(NULLIF(t.$266::STRING,''),38,0)    AS Seller_Closing_Credit_1__c
          ,TRY_TO_NUMBER(NULLIF(t.$267::STRING,''),38,0)    AS Seller_Closing_Credit_2__c
          ,TRY_TO_DATE(NULLIF(t.$268::STRING,''))           AS Seller_Closing_Date__c
          ,TRY_TO_DATE(NULLIF(t.$269::STRING,''))           AS Seller_Contract_Expiration_Date__c
          ,TRY_TO_NUMBER(NULLIF(t.$270::STRING,''),38,0)    AS Seller_Counter_Offer__c
          ,TRY_TO_NUMBER(NULLIF(t.$271::STRING,''),38,0)    AS Seller_Counter_Offer_2__c
          ,NULLIF(t.$272::STRING,'')                        AS Seller_Disposition__c
          ,NULLIF(t.$273::STRING,'')                        AS Seller_Document_Requirements__c
          ,TRY_TO_NUMBER(NULLIF(t.$274::STRING,''),38,0)    AS Seller_Earnest_Money_Request__c
          ,NULLIF(t.$275::STRING,'')                        AS Seller_First_Name__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$276::STRING,''))        AS Seller_Information_Received__c
          ,TRY_TO_DATE(NULLIF(t.$277::STRING,''))           AS Seller_Insp_Diligence_Objection_Date__c
          ,NULLIF(t.$278::STRING,'')                        AS Seller_Name__c
          ,NULLIF(t.$279::STRING,'')                        AS seller_name_full__c
          ,NULLIF(t.$280::STRING,'')                        AS Seller_Other_Contract_Terms__c
          ,NULLIF(t.$281::STRING,'')                        AS Seller_Photo_Link__c
          ,NULLIF(t.$282::STRING,'')                        AS Seller_Response_Type__c
          ,TRY_TO_DATE(NULLIF(t.$283::STRING,''))           AS Seller_Surv_Diligence_Objection_Date__c
          ,TRY_TO_DATE(NULLIF(t.$284::STRING,''))           AS Seller_Title_Diligence_Objection_Date__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$285::STRING,''))        AS Send_Closing_Emails__c
          ,TRY_TO_NUMBER(NULLIF(t.$286::STRING,''),38,0)    AS Send_SMS_Timing__c
          ,TRY_TO_DATE(NULLIF(t.$287::STRING,''))           AS Send_SMS_Timing_Modified_date__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$288::STRING,''))        AS Send_Title_Instructions__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$289::STRING,''))        AS Sent_Letter_of_Intent_to_Seller__c
          ,NULLIF(t.$290::STRING,'')                        AS Sign2Email__c
          ,NULLIF(t.$291::STRING,'')                        AS Sign2Firstname__c
          ,NULLIF(t.$292::STRING,'')                        AS Sign2ID__c
          ,NULLIF(t.$293::STRING,'')                        AS Sign2LastName__c
          ,NULLIF(t.$294::STRING,'')                        AS SMS__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$295::STRING,''))        AS SMScheckbox__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$296::STRING,''))        AS Soliciting_Offers_Checkbox__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$297::STRING,''))        AS Soliciting_Offers_Post_Contract_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$298::STRING,''))           AS Soliciting_Offers_Post_Contract_Timestam__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$299::STRING,''))        AS Soliciting_Offers_Pre_Contract_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$300::STRING,''))           AS Soliciting_Offers_Pre_Contract_Timestamp__c
          ,TRY_TO_DATE(NULLIF(t.$301::STRING,''))           AS Solicting_Offers_Date_Stamp__c
          ,TRY_TO_NUMBER(NULLIF(t.$302::STRING,''),38,0)    AS Square_Footage__c
          ,NULLIF(t.$303::STRING,'')                        AS StageName
          ,NULLIF(t.$304::STRING,'')                        AS State__c
          ,NULLIF(t.$305::STRING,'')                        AS Substatus__c
          ,NULLIF(t.$306::STRING,'')                        AS Subtype__c
          ,TRY_TO_DATE(NULLIF(t.$307::STRING,''))           AS Survey_Diligence_Objection_Date__c
          ,TRY_TO_NUMBER(NULLIF(t.$308::STRING,''),38,0)    AS Swift_Credit_to_End_Buyer__c
          ,TRY_TO_NUMBER(NULLIF(t.$309::STRING,''),38,0)    AS Swift_Fee__c
          ,TRY_TO_NUMBER(NULLIF(t.$310::STRING,''),38,0)    AS Swift_Net_Offer__c
          ,NULLIF(t.$311::STRING,'')                        AS Swift_Salesperson__c
          ,NULLIF(t.$312::STRING,'')                        AS Swift_Seller_Requirements__c
          ,TRY_TO_NUMBER(NULLIF(t.$313::STRING,''),38,0)    AS Tax_Input__c
          ,NULLIF(t.$314::STRING,'')                        AS Tax_Report_Vendor__c
          ,NULLIF(t.$315::STRING,'')                        AS Tax_Vendor_Email__c
          ,NULLIF(t.$316::STRING,'')                        AS Tenanted_Yes_No__c
          ,TRY_TO_DATE(NULLIF(t.$317::STRING,''))           AS Terms_Agreed_Date__c
          ,NULLIF(t.$318::STRING,'')                        AS Title_Agent_Direct_Number__c
          ,NULLIF(t.$319::STRING,'')                        AS Title_Agent_Name__c
          ,NULLIF(t.$320::STRING,'')                        AS Title_Company__c
          ,TRY_TO_DATE(NULLIF(t.$321::STRING,''))           AS Title_Diligence_Objection_Date__c
          ,NULLIF(t.$322::STRING,'')                        AS Title_Email__c
          ,NULLIF(t.$323::STRING,'')                        AS Title_Email_Contact__c
          ,TRY_TO_NUMBER(NULLIF(t.$324::STRING,''),38,0)    AS Title_Phone_Number__c
          ,NULLIF(t.$325::STRING,'')                        AS Transaction_Coordinator__c
          ,TRY_TO_NUMBER(NULLIF(t.$326::STRING,''),38,0)    AS Turn__c
          ,NULLIF(t.$327::STRING,'')                        AS Type
          ,TRY_TO_BOOLEAN(NULLIF(t.$328::STRING,''))        AS Unassigned_Checkbox__c
          ,TRY_TO_DATE(NULLIF(t.$329::STRING,''))           AS Unassigned_Date_Stamp__c
          ,NULLIF(t.$330::STRING,'')                        AS Underwriting_Decision__c
          ,NULLIF(t.$331::STRING,'')                        AS Unique_ID__c
          ,TRY_TO_DATE(NULLIF(t.$332::STRING,''))           AS Updated_Closing_Date__c
          ,TRY_TO_DATE(NULLIF(t.$333::STRING,''))           AS Updated_Insp_Diligence_Objection_Date__c
          ,TRY_TO_NUMBER(NULLIF(t.$334::STRING,''),18,2)    AS Updated_Offer_Closing_Credit__c
          ,TRY_TO_DATE(NULLIF(t.$335::STRING,''))           AS Updated_Offer_Closing_Date__c
          ,TRY_TO_NUMBER(NULLIF(t.$336::STRING,''),18,2)    AS Updated_Offer_Credit_at_Closing__c
          ,TRY_TO_NUMBER(NULLIF(t.$337::STRING,''),18,2)    AS Updated_Offer_Earnest_Money__c
          ,TRY_TO_DATE(NULLIF(t.$338::STRING,''))           AS Updated_Offer_Expiration_Date__c
          ,TRY_TO_DATE(NULLIF(t.$339::STRING,''))           AS Updated_Offer_Inspection_Diligence__c
          ,NULLIF(t.$340::STRING,'')                        AS Updated_Offer_Other_Contract_Terms__c
          ,TRY_TO_NUMBER(NULLIF(t.$341::STRING,''),38,0)    AS Updated_Offer_Price__c
          ,TRY_TO_DATE(NULLIF(t.$342::STRING,''))           AS Updated_Offer_Survey_Diligence__c
          ,TRY_TO_DATE(NULLIF(t.$343::STRING,''))           AS Updated_Offer_Title_Diligence__c
          ,NULLIF(t.$344::STRING,'')                        AS USRealty__c
          ,NULLIF(t.$345::STRING,'')                        AS USRealtyBroker__c
          ,NULLIF(t.$346::STRING,'')                        AS USRealtyContact__c
          ,TRY_TO_NUMBER(NULLIF(t.$347::STRING,''),38,0)    AS Value_Comp_1__c
          ,NULLIF(t.$348::STRING,'')                        AS Value_Comp_1_Comments__c
          ,TRY_TO_NUMBER(NULLIF(t.$349::STRING,''),38,0)    AS Value_Comp_2__c
          ,NULLIF(t.$350::STRING,'')                        AS Value_Comp_2_Comments__c
          ,TRY_TO_NUMBER(NULLIF(t.$351::STRING,''),38,0)    AS Value_Comp_3__c
          ,NULLIF(t.$352::STRING,'')                        AS Value_Comp_3_Comments__c
          ,TRY_TO_NUMBER(NULLIF(t.$353::STRING,''),38,0)    AS Value_Input__c
          ,NULLIF(t.$354::STRING,'')                        AS Walkthrough_Instructions__c
          ,TRY_TO_DATE(NULLIF(t.$355::STRING,''))           AS X3rd_Party_Appraisal_Date__c
          ,TRY_TO_NUMBER(NULLIF(t.$356::STRING,''),38,0)    AS Year_Built__c
          ,TRY_TO_NUMBER(NULLIF(t.$357::STRING,''),38,0)    AS Zestimate__c
          ,NULLIF(t.$358::STRING,'')                        AS Zillow_Link__c
          ,TRY_TO_NUMBER(NULLIF(t.$359::STRING,''),38,0)    AS Zillow_Rent__c
          ,NULLIF(t.$360::STRING,'')                        AS Zip__c
          --Begin New Fields
          ,NULLIF(t.$361::STRING,'')                        AS Property_Type__c
          ,TRY_TO_NUMBER(NULLIF(t.$362::STRING,''),12,6)    AS Latitude__c
          ,TRY_TO_NUMBER(NULLIF(t.$363::STRING,''),12,6)    AS Longitude__c
          ,TRY_TO_NUMBER(NULLIF(t.$364::STRING,''),38,0)    AS Average_Rent__c
          ,TRY_TO_NUMBER(NULLIF(t.$365::STRING,''),16,2)    AS Occupancy__c
          ,TRY_TO_NUMBER(NULLIF(t.$366::STRING,''),16,2)    AS Gross_Yield_Kairos_Bid__c
          ,TRY_TO_NUMBER(NULLIF(t.$367::STRING,''),16,2)    AS Cap_Rate_Kairos_Bid__c
          ,TRY_TO_NUMBER(NULLIF(t.$368::STRING,''),16,2)    AS Discount_to_Value__c
          ,TRY_TO_NUMBER(NULLIF(t.$369::STRING,''),38,0)    AS Kairos_Bid__c
          ,TRY_TO_NUMBER(NULLIF(t.$370::STRING,''),38,0)    AS Kairos_Bid_vs_Asking_Bid__c
          ,NULLIF(t.$371::STRING,'')                        AS Current_Owner__c
          ,TRY_TO_DATE(NULLIF(t.$372::STRING,''))           AS Call_for_Offers_Date__c
          ,NULLIF(t.$373::STRING,'')                        AS Deal_Status__c
          ,TRY_TO_NUMBER(NULLIF(t.$374::STRING,''),38,0)    AS KL_NOI__c
          ,TRY_TO_NUMBER(NULLIF(t.$375::STRING,''),38,0)    AS Seller_NOI__c
     FROM @STAGE.AZSTAGE/SALESFORCE/OPPORTUNITY/OPPORTUNITY.csv (file_format => 'STAGE.CSV_FORMAT') AS t 
    WHERE ID IS NOT NULL AND Name IS NOT NULL AND RecordTypeId IS NOT NULL
)
SELECT Id
        ,AccountId
        ,Acquisition_Fees__c
        ,Actual_Taxes__c
        ,Additional_Broker_Email__c
        ,Additional_Broker_Phone__c
        ,Additional_Seller__c
        ,Additional_Seller_Email_2__c
        ,Additional_Seller_Email__c
        ,Additional_Seller_Phone_2__c
        ,Additional_Seller_Phone__c
        ,Address__c
        ,After_Rehab_BPO_Value__c
        ,Agreed_Credit_at_Closing__c
        ,Amount
        ,Approval_Comments__c
        ,Approval_Status__c
        ,As_Is_Broker_Price_Opinion__c
        ,Assigned_Contract_Entity__c
        ,Automated_Communication_Type__c
        ,Bad_Debt_and_Vacancy__c
        ,Baths__c
        ,Beds__c
        ,Best_and_Final_Price__c
        ,Blind_House_Canary_AVM__c
        ,BPO_Vendor_Email__c
        ,Broker_Name__c
        ,BrokerUSReal__c
        ,Budget_Confirmed__c
        ,Buy_Box__c
        ,Buyer_Inspection_Checkbox__c
        ,Buyer_Inspection_Date_Stamp__c
        ,Buyer_Inspector_Name__c
        ,Buyers_Inspection_Date__c
        ,CampaignId
        ,CapEx__c
        ,Cap_Rate__c
        ,Checked_Out_By_Dialer__c
        ,City__c
        ,Closed_Checkbox__c
        ,Closed_Date_Stamp__c
        ,CloseDate
        ,ClosingDatePDFButler__c
        ,Closing_Checkbox__c
        ,Closing_Closing_Date__c
        ,Closing_Date__c
        ,Closing_Date_Stamp__c
        ,Closing_Extension_Sent__c
        ,Closing_for_Alerts_and_Tasks__c
        ,Closing_Preparation_Checkbox__c
        ,Closing_Preparation_Date_Stamp__c
        ,Closing_Swift_Offer_Fee__c
        ,Closing_Type__c
        ,Closing_Walkthrough_Date__c
        ,Closing_Wire_Instructions__c
        ,Construction_Estimate__c
        ,Contract_Amendment__c
        ,Contract_Approved__c
        ,Contract_Closing_Date__c
        ,Contract_Contract_Expiration_Date__c
        ,Contract_Credit_at_Closing__c
        ,Contract_Earnest_Money__c
        ,Contract_Execution_Checkbox__c
        ,Contract_Execution_Date_Stamp__c
        ,Contract_Expiration_Date__c
        ,Contract_Insp_Diligence_Objection_Date__c
        ,Contract_Negotiation_Checkbox__c
        ,Contract_Negotiation_Date_Stamp__c
        ,Contract_Price__c
        ,Contract_Review_Checkbox__c
        ,Contract_Review_Date_Stamp__c
        ,Contract_Signed_Date__c
        ,Contract_Signing_Checkbox__c
        ,Contract_Signing_Date_Stamp__c
        ,Contract_Surv_Diligence_Objection_Date__c
        ,Contract_Title_Diligence_Objection_Date__c
        ,Counter_Offer_Price__c
        ,Counter_Price__c
        ,County__c
        ,created_from_Lead__c
        ,CreatedById
        ,CreatedDate
        ,Credit_at_Closing__c
        ,Credit_Negotiation_Checkbox__c
        ,Credit_Negotiation_Date_Stamp__c
        ,Current_Offer__c
        ,Daily_Update__c
        ,Date_Submitted_to_Fortress_for_Approval__c
        ,Days_in_Closed__c
        ,Days_in_Closing__c
        ,Days_in_Contract_Negotiation__c
        ,Days_in_Contract_Review__c
        ,Days_in_Contract_Signing__c
        ,Days_in_Credit_Negotiation__c
        ,Days_in_Deal_Lost__c
        ,Days_in_Due_Diligence__c
        ,Days_in_Initial_Offer__c
        ,Days_in_Initial_Underwriting__c
        ,Days_in_Review_Approval__c
        ,Days_in_Unassigned__c
        ,Deal_Approval_Needed__c
        ,Deal_Approval_Submission_Comments__c
        ,Deal_Color__c
        ,Deal_Lost_Checkbox__c
        ,Deal_Lost_Date_Stamp__c
        ,Deal_Name_Portfolio_Tag__c
        ,Debt__c
        ,Deal_Outcome__c
        ,Deal_Type__c
        ,Description
        ,Diligence_Approval_Needed__c
        ,Diligence_Approval_Submission_Comments__c
        ,Diligence_Extension_Sent__c
        ,Discovery_Completed__c
        ,Dual_Track__c
        ,Due_Diligence_Checkbox__c
        ,Due_Diligence_Date_Stamp__c
        ,Due_Diligence_for_Alerts_and_Tasks__c
        ,Earnest_Money__c
        ,End_Buyer__c
        ,Entity__c
        ,Estimated_ARV__c
        ,Estimated_As_Is_Value__c
        ,Estimated_HOA_Fees__c
        ,Estimated_HOA__c
        ,Estimated_Rent__c
        ,Estimated_Taxes__c
        ,ExpectedRevenue
        ,External_ID_1__c
        ,External_ID_2__c
        ,External_ID_3__c
        ,Final_Rehab_Budget__c
        ,Fiscal
        ,FiscalQuarter
        ,FiscalYear
        ,Flood_Certificate_Yes_No__c
        ,ForecastCategory
        ,ForecastCategoryName
        ,Fortress_Approval_Date__c
        ,Fortress_Approver__c
        ,Google_Search_Link__c
        ,HasOpenActivity
        ,HasOpportunityLineItem
        ,HasOverdueTask
        ,HOA_Assessments_Annualized__c
        ,HOA_Input_Annual__c
        ,HOA_Rental_Rules__c
        ,HOA_Vendor_Email__c
        ,HOA_Yes_No__c
        ,Hold_Date__c
        ,House_Canary_Link__c
        ,House_Canary_Rent__c
        ,House_Canary_Value__c
        ,HS_Primary_Contact_Name__c
        ,HSLatestAction__c
        ,Initial_Bid_Price__c
        ,Initial_Offer_Sent_Checkbox__c
        ,Initial_Offer_Sent_Date_Stamp__c
        ,Initial_Underwriting_Checkbox__c
        ,Initial_Underwriting_Date_Stamp__c
        ,Inspection_Diligence_Objection_Date__c
        ,Inspection_Report__c
        ,Inspection_Report_Link__c
        ,Inspection_Vendor_Email__c
        ,Insurance__c
        ,In_Place_Lease_End_Date__c
        ,In_Place_Rent__c
        ,IsClosed
        ,IsDeleted
        ,isPortfolioOpp__c
        ,IsPrivate
        ,IsWon
        ,Items_Left_at_Closing__c
        ,Kairos_Approval_Date__c
        ,Kairos_Approver__c
        ,Landing_URL__c
        ,LastActivityDate
        ,LastModifiedById
        ,LastModifiedDate
        ,Last_Inbound_Call__c
        ,Last_Inbound_Email__c
        ,Lead_Source__c
        ,LeadID__c
        ,Lead_Mapping_Type__c
        ,LeadSource
        ,Leasing_Email__c
        ,Leasing_Fee__c
        ,Licensing_Requirements__c
        ,Link_to_Underwriting_Tool_UI__c
        ,List_Price__c
        ,List_Price_0_90__c
        ,List_Price_80__c
        ,List_Price_85__c
        ,List_Price_95__c
        ,Lockbox_Keys_Instructions__c
        ,Lockbox_Ordered__c
        ,Long_Term_Followup_Date_Stamp__c
        ,Loss_Reason__c
        ,Market_Viable__c
        ,Marketing_and_Tech__c
        ,Max_Bid_of_List__c
        ,Max_Flip_Bid_Model__c
        ,Max_Offer_Price__c
        ,Max_Rental_Bid__c
        ,Max_Rental_Bid_Model__c
        ,Melissa_Value__c
        ,MSA__c
        ,Name
        ,Net_Operating_Income__c
        ,Net_Price_Submitted_for_Approval__c
        ,Net_Purchase_Price__c
        ,New_Construction_Fast_Track__c
        ,NextStep
        ,Off_Market_Zestimate__c
        ,Offer_ARV__c
        ,Opportunity_Record_Name__c
        ,Original_Contract_Entity__c
        ,Owner_Occupied_Yes_No__c
        ,OwnerId
        ,Parcel_PIN__c
        ,Partner_Name__c
        ,Partner_Offer_Amount__c
        ,Partner_Offer_Link__c
        ,PDFButlerexecuted__c
        ,Pending_Offer_Checkbox__c
        ,Pending_Offer_Timestamp__c
        ,Portfolio_Home_Count__c
        ,Post_Closing_for_Alerts_and_Tasks_1__c
        ,Post_Closing_for_Alerts_and_Tasks_2__c
        ,Post_Closing_Possession_Expiration_Date__c
        ,Post_Inspection_Rehab_Estimate__c
        ,Pre_Opportunity_Offer_Amount__c
        ,Presenting_Offers_Checkbox__c
        ,Presenting_Offers_Date_Stamp__c
        ,Pricebook2Id
        ,Primary_Contact_Email__c
        ,Primary_Contact_Name__c
        ,Primary_Contact_Phone__c
        ,Probability
        ,Property_Management_Email__c
        ,Property_Management_Fee__c
        ,Ready_To_Order_Title__c
        ,Ready_to_Submit_Checkbox__c
        ,Ready_to_Submit_Timestamp__c
        ,RecordTypeId
        ,Referral_URL__c
        ,Rehab_Budget__c
        ,Rehab_Fee__c
        ,Reject_Reason__c
        ,Rent_Comp_1__c
        ,Rent_Comp_1_Comments__c
        ,Rent_Comp_2__c
        ,Rent_Comp_2_Comments__c
        ,Rent_Comp_3__c
        ,Rent_Comp_3_Comments__c
        ,Rent_Input__c
        ,Rental_Requirements__c
        ,Repair_Credit_Signing_Checkbox__c
        ,Repair_Credit_Signing_Date_Stamp__c
        ,Repairs_and_Maintenance__c
        ,Restricted_Source__c
        ,Review_Approval_Checkbox__c
        ,Review_Approval_Date_Stamp__c
        ,ROI_Analysis_Completed__c
        ,Selected_Offer__c
        ,Seller_Closing_Credit_1__c
        ,Seller_Closing_Credit_2__c
        ,Seller_Closing_Date__c
        ,Seller_Contract_Expiration_Date__c
        ,Seller_Counter_Offer__c
        ,Seller_Counter_Offer_2__c
        ,Seller_Disposition__c
        ,Seller_Document_Requirements__c
        ,Seller_Earnest_Money_Request__c
        ,Seller_First_Name__c
        ,Seller_Information_Received__c
        ,Seller_Insp_Diligence_Objection_Date__c
        ,Seller_Name__c
        ,Seller_Name_full__c
        ,Seller_Other_Contract_Terms__c
        ,Seller_Photo_Link__c
        ,Seller_Response_Type__c
        ,Seller_Surv_Diligence_Objection_Date__c
        ,Seller_Title_Diligence_Objection_Date__c
        ,Send_Closing_Emails__c
        ,Send_SMS_Timing__c
        ,Send_SMS_Timing_Modified_date__c
        ,Send_Title_Instructions__c
        ,Sent_Letter_of_Intent_to_Seller__c
        ,Sign2Email__c
        ,Sign2Firstname__c
        ,Sign2ID__c
        ,Sign2LastName__c
        ,SMS__c
        ,SMScheckbox__c
        ,Soliciting_Offers_Checkbox__c
        ,Soliciting_Offers_Post_Contract_Checkbox__c
        ,Soliciting_Offers_Post_Contract_Timestam__c
        ,Soliciting_Offers_Pre_Contract_Checkbox__c
        ,Soliciting_Offers_Pre_Contract_Timestamp__c
        ,Solicting_Offers_Date_Stamp__c
        ,Square_Footage__c
        ,StageName
        ,State__c
        ,Substatus__c
        ,Subtype__c
        ,Survey_Diligence_Objection_Date__c
        ,Swift_Credit_to_End_Buyer__c
        ,Swift_Fee__c
        ,Swift_Net_Offer__c
        ,Swift_Salesperson__c
        ,Swift_Seller_Requirements__c
        ,Tax_Input__c
        ,Tax_Report_Vendor__c
        ,Tax_Vendor_Email__c
        ,Tenanted_Yes_No__c
        ,Terms_Agreed_Date__c
        ,Title_Agent_Direct_Number__c
        ,Title_Agent_Name__c
        ,Title_Company__c
        ,Title_Diligence_Objection_Date__c
        ,Title_Email__c
        ,Title_Email_Contact__c
        ,Title_Phone_Number__c
        ,Transaction_Coordinator__c
        ,Turn__c
        ,Type
        ,Unassigned_Checkbox__c
        ,Unassigned_Date_Stamp__c
        ,Underwriting_Decision__c
        ,Unique_ID__c
        ,Updated_Closing_Date__c
        ,Updated_Insp_Diligence_Objection_Date__c
        ,Updated_Offer_Closing_Credit__c
        ,Updated_Offer_Closing_Date__c
        ,Updated_Offer_Credit_at_Closing__c
        ,Updated_Offer_Earnest_Money__c
        ,Updated_Offer_Expiration_Date__c
        ,Updated_Offer_Inspection_Diligence__c
        ,Updated_Offer_Other_Contract_Terms__c
        ,Updated_Offer_Price__c
        ,Updated_Offer_Survey_Diligence__c
        ,Updated_Offer_Title_Diligence__c
        ,USRealty__c
        ,USRealtyBroker__c
        ,USRealtyContact__c
        ,Value_Comp_1__c
        ,Value_Comp_1_Comments__c
        ,Value_Comp_2__c
        ,Value_Comp_2_Comments__c
        ,Value_Comp_3__c
        ,Value_Comp_3_Comments__c
        ,Value_Input__c
        ,Walkthrough_Instructions__c
        ,X3rd_Party_Appraisal_Date__c
        ,Year_Built__c
        ,Zestimate__c
        ,Zillow_Link__c
        ,Zillow_Rent__c
        ,Zip__c
        --Begin New Fields
        ,Property_Type__c
        ,Latitude__c
        ,Longitude__c
        ,Average_Rent__c
        ,Occupancy__c
        ,Gross_Yield_Kairos_Bid__c
        ,Cap_Rate_Kairos_Bid__c
        ,Discount_to_Value__c
        ,Kairos_Bid__c
        ,Kairos_Bid_vs_Asking_Bid__c
        ,Current_Owner__c
        ,Call_for_Offers_Date__c
        ,Deal_Status__c
        ,KL_NOI__c
        ,Seller_NOI__c
        -- End New Fields         
        ,CURRENT_TIMESTAMP::timestamp_ntz(9)    AS etl_inserted_date
        ,CURRENT_USER()                         AS etl_inserted_by
        ,TRUE                                   AS is_current
FROM CTE 
QUALIFY ROW_NUMBER() OVER (PARTITION BY Name, RecordTypeId ORDER BY ID DESC) = 1
;

/*ROLLBACK*/
SELECT 1;