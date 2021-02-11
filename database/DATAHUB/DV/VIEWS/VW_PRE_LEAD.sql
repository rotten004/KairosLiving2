/*CHANGE*/
CREATE OR REPLACE VIEW DV.VW_PRE_LEAD as (
/***********************************************************************************************
VIEW:            VW_PRE_LEAD


DESCRIPTION:     This view will be used to load data into the lead object in SFDC

NOTES: 

DATE             AUTHOR              DESCRIPTION
----------       --------------      --------------------------------------------------------
07/25/2020       APTITIVE            INITIAL VERSION
09/25/2020       Aptitive            Changed Filter Criteria to only filter HC
10/02/2020       KAIROS LIVING       Updated Max Rental Bid to take MIN instead of MAX
12/2/2020        KAIROS LIVING       Filtering out all RED deals from the HC pre-lead, do not want them in SF
12/10/2020		 KAIROS LIVING		 Updating the Estimated_Rent__c for ALL deals; Updating Estimated_ARV__c for MLS Deals
12/14/2020       KAIROS LIVING       Updated earnest money for MLS deals to default to 1500. Updated Swift and Deal Upload to INNER JOIN on property assumptions to prevent insert into salesforce errors.
***********************************************************************************************/

--We do not want to send data to SF.com if the record already exists
--in SFDC and it does not pass the rerun rules.


  --**************** 
  -- Primary select where additional 
  -- calculations are done using fields 
  -- in the inner select
  --**************** 
SELECT 
      LEAD.salesforce_lead_ID AS "Id",
      PRELEAD."MasterRecordId", 
      PRELEAD."LastName",
      PRELEAD."FirstName",
      PRELEAD."Salutation", 
      PRELEAD."MiddleName", 
      PRELEAD."Suffix", 
      PRELEAD."RecordTypeId", 
      PRELEAD."Title", 
      PRELEAD."Company",
      PRELEAD."Street", 
      PRELEAD."City", 
      PRELEAD."State", 
      PRELEAD."PostalCode",
      PRELEAD."Country",
      PRELEAD."Latitude", 
      PRELEAD."Longitude",
      PRELEAD."GeocodeAccuracy", 
      PRELEAD."Phone", 
      PRELEAD."MobilePhone", 
      PRELEAD."Email", 
      PRELEAD."Website", 
      PRELEAD."PhotoUrl", 
      PRELEAD."LeadSource", 
      PRELEAD."Status", 
      PRELEAD."Industry",
      PRELEAD."Rating",
      PRELEAD."NumberOfEmployees", 
      PRELEAD."OwnerId", 
      PRELEAD."IsConverted", --FALSE
      PRELEAD."ConvertedDate", 
      PRELEAD."ConvertedAccountId", 
      PRELEAD."ConvertedContactId", 
      PRELEAD."ConvertedOpportunityId", 
      PRELEAD."IsUnreadByOwner", --TRUE
      PRELEAD."SystemModstamp", 
      PRELEAD."LastActivityDate", 
      PRELEAD."Jigsaw", 
      PRELEAD."JigsawContactId", 
      PRELEAD."EmailBouncedReason", 
      PRELEAD."EmailBouncedDate", 
      PRELEAD."Type__c", --Traditional and MLS (Failing in SFDC)
      PRELEAD."Subtype__c", 
      PRELEAD."Unique_ID__c",
      PRELEAD."Beds__c",
      PRELEAD."Baths__c",
      PRELEAD."Additional_Seller_First_Name__c",
      PRELEAD."Additional_Seller_Last_Name__c",  
      PRELEAD."Additional_Seller_First_Name_2__c",
      PRELEAD."Additional_Seller_Last_Name_2__c",
      PRELEAD."Additional_Broker_First_Name__c",
      PRELEAD."Additional_Broker_Last_Name__c",
      PRELEAD."Lead_Source__c",
      PRELEAD."Estimated_ARV__c",
      PRELEAD."Estimated_As_Is_Value__c",
      PRELEAD."Estimated_Taxes__c",
      PRELEAD."Estimated_HOA__c",
      PRELEAD."Initial_Bid_Price__c",
      PRELEAD."Counter_Offer_Price__c",
      PRELEAD."Best_and_Final_Price__c",
      PRELEAD."Title_Company__c",
      PRELEAD."Parcel_PIN__c",
      PRELEAD."Year_Built__c",
      PRELEAD."Square_Footage__c",
      PRELEAD."Tenanted_Yes_No__c",
      PRELEAD."Owner_Occupied_Yes_No__c",
      PRELEAD."Earnest_Money__c",
      PRELEAD."Credit_at_Closing__c",
      PRELEAD."Title_Diligence_Objection_Date__c",
      PRELEAD."Inspection_Diligence_Objection_Date__c",
      PRELEAD."Survey_Diligence_Objection_Date__c",
      PRELEAD."Contract_Expiration_Date__c",
      PRELEAD."Closing_Date__c",
      PRELEAD."Pre_Opportunity_Offer_Amount__c",
      PRELEAD."Landing_URL__c",
      PRELEAD."Referral_URL__c",
      PRELEAD."Swift_Fee__c",
      PRELEAD."Debt__c",
      PRELEAD."Rent_Comp_1__c",
      PRELEAD."Rent_Comp_1_Comments__c",
      PRELEAD."Rent_Comp_2__c",
      PRELEAD."Rent_Comp_2_Comments__c",
      PRELEAD."Rent_Comp_3__c",
      PRELEAD."Rent_Comp_3_Comments__c",
      PRELEAD."Rent_Input__c",
      PRELEAD."Value_Comp_1__c",
      PRELEAD."Value_Comp_1_Comments__c",
      PRELEAD."Value_Comp_2__c",
      PRELEAD."Value_Comp_2_Comments__c",
      PRELEAD."Value_Comp_3__c",
      PRELEAD."Value_Comp_3_Comments__c",
      PRELEAD."Value_Input__c",
      PRELEAD."Zestimate__c",
      PRELEAD."House_Canary_Value__c",
      PRELEAD."Melissa_Value__c",
      PRELEAD."Zillow_Rent__c",
      PRELEAD."House_Canary_Rent__c",
      PRELEAD."Construction_Estimate__c",
      PRELEAD."List_Price__c",
      PRELEAD."Approval_Comments__c",
      PRELEAD."Reject_Reason__c",
      PRELEAD."Zillow_Link__c",
      PRELEAD."House_Canary_Link__c",
      PRELEAD."Google_Search_Link__c",
      PRELEAD."Offer_ARV__c",
      PRELEAD."Dual_Track__c",
      PRELEAD."Restricted_Source__c",
      PRELEAD."Estimated_Rent__c",      
      PRELEAD."Gross_Rent__c",
      PRELEAD."Bad_Debt_and_Vacancy__c",
      PRELEAD."Estimated_Gross_Income__c",
      PRELEAD."Property_Management_Fee__c",
      PRELEAD."Leasing_Fee__c",
      PRELEAD."Insurance__c",
      PRELEAD."Net_Operating_Income__c",
      PRELEAD."Basis__c",
      PRELEAD."Cap_Rate__c",
      PRELEAD."Discount_at_Max_Bid__c",
      PRELEAD."Portfolio__c",
      PRELEAD."Additional_Broker_Email__c",
      PRELEAD."Additional_Seller_Email__c",
      PRELEAD."Additional_Seller_Email_2__c",
      PRELEAD."Primary_Contact_Email__c",
      PRELEAD."Title_Email__c",
      PRELEAD."Additional_Broker_Phone__c",
      PRELEAD."Additional_Seller_Phone__c",
      PRELEAD."Additional_Seller_Phone_2__c",
      PRELEAD."Primary_Contact_Phone__c",
      PRELEAD."Ready_for_Offer__c",
      PRELEAD."opportunityflag__c",
      PRELEAD."State__c", 
      PRELEAD."Address__c", 
      PRELEAD."Zip__c", 
      PRELEAD."City__c", 
      PRELEAD."stateformula__c",
      PRELEAD."Zipformula__c",
      PRELEAD."City_Formula__c",
      PRELEAD."MSA__c",
      PRELEAD."In_Place_Lease_End_Date__c",
      PRELEAD."In_Place_Rent__c",
      PRELEAD."Projected_Acquisition_Date__c",
      PRELEAD."Projected_List_Date__c",
      PRELEAD."Days_on_Market_Flip__c",
      PRELEAD."Days_on_Market_Rent__c",
      PRELEAD."Marketing_And_Tech__c",
      PRELEAD."Acquisition_Fees__c",
      PRELEAD."Rehab_Budget__c",
      PRELEAD."Zillow_ID__c",
      PRELEAD."House_Canary_Taxes__c",
      PRELEAD."Off_Market_Zestimate__c",
      PRELEAD."Blind_House_Canary_AVM__c",
      PRELEAD."Zestimate_Low__c",
      PRELEAD."Zestimate_High__c",
      PRELEAD."House_Canary_Value_Low__c",
      PRELEAD."House_Canary_Value_High__c",
      PRELEAD."Zillow_Rent_Low__c",
      PRELEAD."Zillow_Rent_High__c",
      PRELEAD."House_Canary_Rent_Low__c", --Rental Value Price Lower
      PRELEAD."House_Canary_Rent_High__c",--Rental Value Price Upper
      PRELEAD."Repairs_and_Maintenance__c",
      PRELEAD."Turn__c",
      PRELEAD."CapEx__c",
      PRELEAD."Tax_Input__c",
      PRELEAD."HOA_Input_Annual__c",
      PRELEAD."Max_Rental_Bid_Model__c",
      PRELEAD."Max_Flip_Bid_Model__c",
      PRELEAD."Public_Remarks__c",
      PRELEAD."Private_Remarks__c",
      PRELEAD."Broker_Company__c",
      PRELEAD."Broker_Phone__c",
      PRELEAD."Seller_Phone__c",
      PRELEAD."Deal_Name_Portfolio_Tag__c",
      PRELEAD."Rehab_Fee__c", 
      PRELEAD."Projected_Sale_Date__c",
      PRELEAD."Projected_Lease_Date__c",
      PRELEAD."Holding_Costs_Flip__c",
      PRELEAD."Holding_Costs_Rent__c",
      PRELEAD."Cost_Basis_Flip__c",
      PRELEAD."Cost_Basis_Rent__c",
      PRELEAD."Projected_Flip_Profit__c",
      PRELEAD."Flip_Project_Return__c",
      PRELEAD."Annualized_Flip_Return__c",
      PRELEAD."Max_Bid_of_List_Price__c",
      PRELEAD."Unlevered_IRR__c",
      PRELEAD."Area_Median_Income__c",
      PRELEAD."Area_Median_Income_Rent__c", 
      PRELEAD."AMI_Rent_Variance__c",
      PRELEAD."Census_Tract_Income__c",
      PRELEAD."Census_Tract_Rent__c",
      PRELEAD."Zillow_Standard_Deviation__c",
      PRELEAD."House_Canary_Standard_Deviation__c",-- 7/24 took out sat_hc_ltv."fsd because it is a calculated field."
      PRELEAD."AVM_Standard_Deviation__c",
      PRELEAD."Zillow_Rent_Standard_Deviation__c",
      PRELEAD."House_Canary_Rent_Std_Dev__c", --7/24 took out sat_hc_details."rv_fsd because it is a calculated field??
      PRELEAD."Rent_AVM_Standard_Deviation__c",
      PRELEAD."AVM_Variance_Check__c",
      PRELEAD."Flood_Zone__c",
      PRELEAD."House_Canary_Beds__c",
      PRELEAD."House_Canary_Baths__c",
      PRELEAD."House_Canary_Square_Feet__c",
      PRELEAD."House_Canary_Year_Built__c",
      PRELEAD."Assessment_Beds__c",
      PRELEAD."Assessment_Baths__c",
      PRELEAD."Assessment_Square_Feet__c",
      PRELEAD."Assessment_Year_Built__c",
      PRELEAD."House_Canary_Census_Tract__c",
      PRELEAD."State_Code__c",
      PRELEAD."County_Code__c",
      PRELEAD."Census_Tract_Code__c",
      PRELEAD."House_Canary_Debt__c",
      PRELEAD."Lot_Size__c",
      PRELEAD."Equity_Contribution__c",
      PRELEAD."Loan_Amount_Warehouse__c",
      PRELEAD."Loan_Amount_Securitization__c",
      PRELEAD."Loan_Refinance__c",
      PRELEAD."Interest_Expense_Rent__c",
      PRELEAD."Cash_Flow__c",
      PRELEAD."Total_Days_2020__c",--DATEDIFF(DAY", dateadd(day", 30", TO_DATE('2020-07-21'))", LAST_DAY(TO_DATE('2020-01-01')", 'year')) AS Total_Days_2020__c",
      PRELEAD."Lease_Days_2020__c",
      PRELEAD."First_Loan_Payment_Warehouse__c",
      PRELEAD."First_Loan_Payment_Securitization__c",
      PRELEAD."Exit_Value__c",
      PRELEAD."Year_1_Taxes__c",
      PRELEAD."Year_2_Taxes__c",
      PRELEAD."Year_3_Taxes__c",
      PRELEAD."Year_4_Taxes__c",
      PRELEAD."Year_5_Taxes__c",
      PRELEAD."Year_6_Taxes__c",
      PRELEAD."Year_1_Revenue__c",
      PRELEAD."Year_2_Revenue__c",
      PRELEAD."Year_3_Revenue__c",
      PRELEAD."Year_4_Revenue__c",
      PRELEAD."Year_5_Revenue__c",
      PRELEAD."Year_1_Expenses__c",
      PRELEAD."Year_2_Expenses__c",
      PRELEAD."Year_3_Expenses__c",
      PRELEAD."Year_4_Expenses__c",
      PRELEAD."Year_5_Expenses__c",
      PRELEAD."Year_1_Unlevered_Cash_Flow__c",
      PRELEAD."Year_2_Unlevered_Cash_Flow__c",
      PRELEAD."Year_3_Unlevered_Cash_Flow__c",
      PRELEAD."Year_4_Unlevered_Cash_Flow__c",
      PRELEAD."Year_5_Unlevered_Cash_Flow__c",
      PRELEAD."Year_1_Interest_Warehouse__c",
      PRELEAD."Year_2_Interest_Warehouse__c",
      PRELEAD."Year_3_Interest_Warehouse__c",
      PRELEAD."Year_4_Interest_Warehouse__c",
      PRELEAD."Year_5_Interest_Warehouse__c",
      PRELEAD."Year_1_Interest_Securitization__c",
      PRELEAD."Year_2_Interest_Securitization__c",
      PRELEAD."Year_3_Interest_Securitization__c",
      PRELEAD."Year_4_Interest_Securitization__c",
      PRELEAD."Year_5_Interest_Securitization__c",
      PRELEAD."Levered_Equity__c",
      PRELEAD."Year_1_Levered_Cash_Flow__c",
      PRELEAD."Year_2_Levered_Cash_Flow__c",
      PRELEAD."Year_3_Levered_Cash_Flow__c",
      PRELEAD."Year_4_Levered_Cash_Flow__c",
      PRELEAD."Year_5_Levered_Cash_Flow__c",
      PRELEAD."Exit_Value_HPA_Adjusted_ARV__c",
      PRELEAD."Exit_Value_Cap_Rate__c",
      PRELEAD."P_I_Payment_Warehouse__c",
      PRELEAD."P_I_Payment_Securitization__c",
      PRELEAD."Equity_Multiple__c",
      PRELEAD."Start_Date__c",
      PRELEAD."End_of_Period_1__c",
      PRELEAD."End_of_Period_2__c",
      PRELEAD."End_of_Period_3__c",
      PRELEAD."End_of_Period_4__c",
      PRELEAD."End_of_Period_5__c",
      PRELEAD."Assessed_Value__c", 
      PRELEAD."AddressFormula__c",
      PRELEAD."External_ID_1__c",
      PRELEAD."County__c",
      PRELEAD."External_ID_2__c",
      PRELEAD."External_ID_3__c",
      PRELEAD."Raw_Address__c",
      PRELEAD."Rehab_Fee_Percent__c",
      PRELEAD."Annual_Vacant_Utilities__c",
      PRELEAD."Interest_Expense_Flip_Percent__c",
      PRELEAD."Interest_Expense_Rent_Percent__c",
      PRELEAD."Required_Flip_Profit__c",
      PRELEAD."Max_Offer_To_List__c",
      PRELEAD."Expense_Growth__c",
      PRELEAD."Rent_Growth__c",
      PRELEAD."Projected_HPA__c",
      PRELEAD."Interest_Rate_Spread__c",
      PRELEAD."Vacancy_Loss_Percent__c",
      PRELEAD."Bad_Debt_Percent__c",
      PRELEAD."Property_Management_Fee_Percent__c",
      PRELEAD."Leasing_Fee_Percent__c",
      PRELEAD."LTV_Underwriting__c",
      PRELEAD."LTV_Securitization__c",
      PRELEAD."Initial_Vacancy__c",
      PRELEAD."Hold__c",
      PRELEAD."Assumed_Exit_Cap__c",
      PRELEAD."Required_Cap_Rate_Newer__c",
      PRELEAD."Required_Cap_Rate_Older__c",
      PRELEAD."Required_Discount__c",
      PRELEAD."Exit_Costs_Flip__c",
      PRELEAD."Exit_Costs_Rental__c",
      PRELEAD."Loan_Fees__c",
      PRELEAD."Pre_Secur_Period__c",
      PRELEAD."I_O_Period_Months__c",
      PRELEAD."Amortization_Months__c",  
      PRELEAD."Deal_Color__c",  
      PRELEAD."Max_Offer_Price__c",     
      PRELEAD."Libor_Rate__c",
      CASE WHEN 1=1 THEN CURRENT_DATE() ELSE NULL END AS "Reprocess_Date__c",
      PRELEAD."Rehab_MLS_PSF__c",
      PRELEAD."Rehab_Auction_PSF__c",
      PRELEAD."State_Insurance_Rate__c",
      PRELEAD."Flood_Insurance_Rate__c",
      PRELEAD."ETL_INSERTED_DATE"      
FROM (

      --****************  
      -- house canary
      --****************  
  SELECT DISTINCT
        NULL AS "Id", --We will have two processes. This one will only insert so you do not pass the id.
        --false AS "IsDeleted", --DO NOT SEND COLUMN TO SF
        NULL AS "MasterRecordId", --NULL           
        CASE WHEN NVL(sat_agent.LISTING_AGENT_NAME,'UNKNOWN') <> 'UNKNOWN' THEN
            CASE WHEN RTRIM(LTRIM(REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1)))) = '' THEN
                sat_agent.LISTING_AGENT_NAME
            ELSE
                REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1))
            END
        ELSE
            COALESCE(sat_hc_lead.source_name, 'UNKNOWN')
        END AS "LastName",
        CASE WHEN NVL(sat_agent.LISTING_AGENT_NAME,'UNKNOWN') <> 'UNKNOWN' AND RTRIM(LTRIM(REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1)))) <> '' THEN
            SUBSTRING(sat_agent.LISTING_AGENT_NAME, 1, CHARINDEX(' ', sat_agent.LISTING_AGENT_NAME) - 1)
        ELSE
            NULL
        END AS "FirstName",              
        NULL AS "Salutation", --null
        NULL AS "MiddleName", --null
        NULL AS "Suffix", --null
        --'ETL Process Test' AS "Name",
        '0123h000000roX2AAI' AS "RecordTypeId", --Record Type Id Standard for One Off and HC
        NULL AS "Title", --NULL
        LTRIM(RTRIM(sat_hc_lead.street_number)) || ' ' || LTRIM(RTRIM(sat_hc_lead.street_name)) || ' ' || sat_hc_lead.city || ' ' || sat_hc_lead.state || ' ' || LEFT(CAST(sat_hc_lead.zip AS STRING), 5)  AS "Company",--concat with space the full address
        sat_hc_lead.street_number || ' ' || sat_hc_lead.street_name  AS "Street", --address of lead
        sat_hc_lead.city AS "City", --city of lead
        sat_hc_lead.state AS "State", --state of lead
        LEFT(sat_hc_lead.zip, 5) AS "PostalCode", -- zip of lead
        'USA' AS "Country", --Set to USA
        sat_hc_lead.lat AS "Latitude", --TODO need to coalesce this with the google lat 
        sat_hc_lead.long AS "Longitude",--TODO need to coalesce this with the google long 
        NULL AS "GeocodeAccuracy", --NULL
        CASE WHEN UPPER(sat_agent.listing_agent_phone) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_phone END AS "Phone", --NULL
        NULL AS "MobilePhone", --NULL
        IFF(UPPER(sat_agent.listing_agent_email) = 'VERONICA.VICSPICKSREALTY@GMAIL',NULL,(IFF(RLIKE(CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, NULL))) AS "Email", --NULL
        NULL AS "Website", --NULL
        NULL AS "PhotoUrl", --NULL
        NULL AS "LeadSource", --NULL
        'Underwriting' AS "Status", -- Status should be set to Underwriting
        NULL AS "Industry",--NULL
        NULL AS "Rating",--NULL
        NULL AS "NumberOfEmployees", --NULL
        '0053h000001nRi9AAE' AS "OwnerId", --SF SERVICE ACCOUNT OWNER ID
        NULL AS "IsConverted", --FALSE
        NULL AS "ConvertedDate", --NULL
        NULL AS "ConvertedAccountId", --NULL
        NULL AS "ConvertedContactId", --NULL
        NULL AS "ConvertedOpportunityId", --NULL
        true AS "IsUnreadByOwner", --TRUE
        --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "CreatedDate",--DO NOT SEND COLUMN TO SF
        --'0053h000001nRi9AAE' AS "CreatedById",--DO NOT SEND COLUMN TO SF
        --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastModifiedDate",--DO NOT SEND COLUMN TO SF
        --'0053h000001nRi9AAE' AS "LastModifiedById",--DO NOT SEND COLUMN TO SF
        NULL AS "SystemModstamp", --NULL
        NULL AS "LastActivityDate", --NULL
        --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastViewedDate",--DO NOT SEND COLUMN TO SF
        --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastReferencedDate",--DO NOT SEND COLUMN TO SF
        NULL AS "Jigsaw", --NULL
        NULL AS "JigsawContactId", --NULL
        NULL AS "EmailBouncedReason", --NULL
        NULL AS "EmailBouncedDate", --NULL
        'MLS' AS "Type__c", --MLS for House Canary
        'Single Property' AS "Subtype__c", -- sat_hc_details.property_type
        hub.property_key AS "Unique_ID__c",
        sat_hc_lead.beds AS "Beds__c",
        sat_hc_lead.baths AS "Baths__c",
        SUBSTRING(sat_hc_lead.OWNER, 1, CHARINDEX(' ', sat_hc_lead.OWNER) - 1) AS "Additional_Seller_First_Name__c",
        REVERSE(SUBSTRING(REVERSE(sat_hc_lead.OWNER), 1, CHARINDEX(' ', REVERSE(sat_hc_lead.OWNER)) - 1)) AS "Additional_Seller_Last_Name__c",  
        NULL AS "Additional_Seller_First_Name_2__c",
        NULL AS "Additional_Seller_Last_Name_2__c",
        NVL(SUBSTRING(sat_agent.LISTING_AGENT_NAME, 1, CHARINDEX(' ', sat_agent.LISTING_AGENT_NAME) - 1), 'Unknown') AS "Additional_Broker_First_Name__c", 
        NVL(REVERSE(SUBSTRING(REVERSE(sat_agent.LISTING_AGENT_NAME), 1, CHARINDEX(' ', REVERSE(sat_agent.LISTING_AGENT_NAME)) - 1)), 'Unknown') AS "Additional_Broker_Last_Name__c",
        sat_hc_lead.source_name AS "Lead_Source__c", 
		    (NVL(sat_zillow.offmarket_zestimate, 0) + NVL(sat_hc_lead.LIST_BLIND_AVM, 0)) / CASE WHEN (NVL(sat_hc_lead.LIST_BLIND_AVM, 0) + NVL(sat_hc_lead.LIST_BLIND_AVM, 0) = 0) THEN 1 else (iff(sat_zillow.offmarket_zestimate > 0, 1, 0) + iff(sat_hc_lead.LIST_BLIND_AVM > 0, 1, 0)) END AS "Estimated_ARV__c",
        NULL AS "Estimated_As_Is_Value__c",
        NVL(sat_hc_lead.hoa_fee, 0) * NVL(sat_assumptions.HOA_MULTIPLIER, 0) AS "Estimated_HOA__c",
        NULL AS "Initial_Bid_Price__c",
        NULL AS "Counter_Offer_Price__c",
        NULL AS "Best_and_Final_Price__c",
        NULL AS "Title_Company__c",
        sat_hc_lead.APN AS "Parcel_PIN__c",
        sat_hc_lead.year_built AS "Year_Built__c",
        NVL(REPLACE(sat_hc_details.property_sqft, ',', ''), 900) AS "Square_Footage__c",
        NULL AS "Tenanted_Yes_No__c",
        'Vacant' AS "Owner_Occupied_Yes_No__c", --Assume Vacant
        1500 AS "Earnest_Money__c",
        0 AS "Credit_at_Closing__c",
        NULL AS "Title_Diligence_Objection_Date__c",
        NULL AS "Inspection_Diligence_Objection_Date__c",
        NULL AS "Survey_Diligence_Objection_Date__c",
        NULL AS "Contract_Expiration_Date__c",
        NULL AS "Closing_Date__c",
        NULL AS "Pre_Opportunity_Offer_Amount__c",
        NULL AS "Landing_URL__c",
        NULL AS "Referral_URL__c",
        NULL AS "Swift_Fee__c",
        sat_hc_ltv.TOTAL_LIEN AS "Debt__c",
        NULL AS "Rent_Comp_1__c",
        NULL AS "Rent_Comp_1_Comments__c",
        NULL AS "Rent_Comp_2__c",
        NULL AS "Rent_Comp_2_Comments__c",
        NULL AS "Rent_Comp_3__c",
        NULL AS "Rent_Comp_3_Comments__c",
        NULL AS "Rent_Input__c",
        NULL AS "Value_Comp_1__c",
        NULL AS "Value_Comp_1_Comments__c",
        NULL AS "Value_Comp_2__c",
        NULL AS "Value_Comp_2_Comments__c",
        NULL AS "Value_Comp_3__c",
        NULL AS "Value_Comp_3_Comments__c",
        NULL AS "Value_Input__c",
        sat_zillow.zestimate AS "Zestimate__c",
        sat_hc_details.V_PRICE_MEAN AS "House_Canary_Value__c", --ltv property_value_mean
        sat_melissa.estimatedvalue_estimatedvalue AS "Melissa_Value__c",
        sat_zillow.rental_zestimate AS "Zillow_Rent__c",
        sat_hc_details.rv_price_mean AS "House_Canary_Rent__c",
        NULL AS "Construction_Estimate__c",
        sat_hc_lead.list_price AS "List_Price__c",
        CASE WHEN NVL("List_Price__c", 0) * 0.9 > NVL("Melissa_Value__c", 0) then 
           NVL("List_Price__c", 0) * 0.9
        ELSE 
           NVL("Melissa_Value__c", 0) * 0.9
        END * NVL(sat_assumptions.county_avg, sat_assumptions.state_tax_rate) AS "Estimated_Taxes__c",          
        NULL AS "Approval_Comments__c",
        NULL AS "Reject_Reason__c",
        sat_zillow.zillowurl AS "Zillow_Link__c",
        sat_hc_lead.URL AS "House_Canary_Link__c",
        CONCAT('https://www.google.com/maps/place/', sat_hc_lead.formatted_address || ' ' || sat_hc_lead.city || ' ' || sat_hc_lead.state || ' ' || CAST(sat_hc_lead.zip AS STRING)) AS "Google_Search_Link__c",
        NULL AS "Offer_ARV__c",
        NULL AS "Dual_Track__c",
        NULL AS "Restricted_Source__c",
        CASE WHEN (NVL(sat_zillow.rental_zestimate,0) = 0 AND (NVL(sat_hc_details.rv_price_mean,0) > 0)) THEN -- No Zillow, yes HC
			  CASE WHEN (NVL(sat_hc_details.rv_price_mean,0) / (sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME / 3)) <= 1 THEN sat_hc_details.rv_price_mean -- Compare HC Rent to AMI Rent. If less, use it.
			  ELSE sat_hc_details.rv_price_lwr END -- If HC Rent > AMI Rent, use HC Rent Lower.
		    WHEN (NVL(sat_zillow.rental_zestimate,0) > 0 AND (NVL(sat_hc_details.rv_price_mean,0) > 0)) -- Both populated
			  THEN (sat_zillow.rental_zestimate + sat_hc_details.rv_price_mean) / 2 -- The logic here is to try and compare the two numbers and see if they are within the HC Z Rent Basis number (15%). Because if not then it just goes to the 'Use Zillow'
        WHEN (NVL(sat_zillow.rental_zestimate,0) > 0 AND (NVL(sat_hc_details.rv_price_mean,0) = 0)) THEN-- Yes Zillow, no HC
          CASE WHEN ((sat_zillow.rental_zestimate * (1 + sat_assumptions.ZILLOW_PREMIUM)) > (sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME / 3)) THEN sat_zillow.rental_zestimate -- compare z rent with premium to census tract
          ELSE (sat_zillow.rental_zestimate * (1 + sat_assumptions.ZILLOW_PREMIUM)) END
        ELSE 950 -- default to 950
        END AS "Estimated_Rent__c",
        "Estimated_Rent__c" * 12 AS "Gross_Rent__c",
        "Gross_Rent__c" * (NVL(sat_assumptions.vacancy, .04) + nvl(sat_assumptions.bad_debt, .01)) AS "Bad_Debt_and_Vacancy__c",         
        "Gross_Rent__c" - "Bad_Debt_and_Vacancy__c" AS "Estimated_Gross_Income__c",
        "Estimated_Gross_Income__c" * sat_assumptions.prop_mgmt AS "Property_Management_Fee__c",
        "Estimated_Rent__c" * (sat_assumptions.lease_fee) + 250 * (sat_assumptions.lease_fee) + 250 AS "Leasing_Fee__c",
        ((CASE WHEN 900 > NVL("Square_Footage__c", 0) THEN 900 ELSE "Square_Footage__c" end * 75) + "Estimated_Gross_Income__c") * (COALESCE(sat_assumptions.MSA_RATE,sat_assumptions.state_insurance_rate, 0) + NVL(sat_assumptions.FLOOD_INSURANCE_RATE,0)) / 100 + 125 AS "Insurance__c",
        NULL AS "Cap_Rate__c",   
        NULL AS "Portfolio__c",
        IFF(UPPER(sat_agent.listing_agent_email) = 'VERONICA.VICSPICKSREALTY@GMAIL',NULL,(IFF(RLIKE(CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, NULL))) AS "Additional_Broker_Email__c",
        NULL AS "Additional_Seller_Email__c",
        NULL AS "Additional_Seller_Email_2__c",
        IFF(UPPER(sat_agent.listing_agent_email) = 'VERONICA.VICSPICKSREALTY@GMAIL',NULL,(IFF(RLIKE(CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, NULL))) AS "Primary_Contact_Email__c",      
        NULL AS "Title_Email__c",
        sat_agent.listing_agent_phone AS "Additional_Broker_Phone__c",
        NULL AS "Additional_Seller_Phone__c",
        NULL AS "Additional_Seller_Phone_2__c",
        CASE WHEN UPPER(sat_agent.listing_agent_phone) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_phone END AS "Primary_Contact_Phone__c",
        NULL AS "Ready_for_Offer__c",
        sat_hc_lead.county AS "County__c",
        NULL AS "opportunityflag__c",
        NULL AS "State__c", --Set to null per Anand via 7/23
        NULL AS "Address__c", --Set to null per Anand via 7/23
        NULL AS "Zip__c", --Set to null per Anand via 7/23
        NULL AS "City__c", --Set to null per Anand via 7/23
        NULL AS "stateformula__c",
        NULL AS "Zipformula__c",
        NULL AS "City_Formula__c",
        sat_hc_details.census_msa_name AS "MSA__c",
        NULL AS "In_Place_Lease_End_Date__c", -- NULL for house canary
        NULL AS "In_Place_Rent__c", -- NULL for HOUSE Canary
        dateadd(day, 30, CURRENT_DATE) AS "Projected_Acquisition_Date__c", --30 days after the lead date
        sat_assumptions.dom_flip AS "Days_on_Market_Flip__c",
        sat_assumptions.dom_rent AS "Days_on_Market_Rent__c",
        sat_assumptions.m_t AS "Marketing_And_Tech__c",
        sat_assumptions.Traditional AS "Acquisition_Fees__c",
        "Square_Footage__c" * (CASE WHEN "Type__c" like 'Auction' then NVL(sat_assumptions.REHAB_AUCTION_PSF, 30) ELSE NVL(sat_assumptions.REHAB_MLS_PSF, 20) END) AS "Rehab_Budget__c",
        CASE WHEN (("Rehab_Budget__c" / 1000) + 7) >= 21 THEN
            DATEADD(DAY, 21, "Projected_Acquisition_Date__c")
        ELSE
            DATEADD(DAY, TO_NUMBER((("Rehab_Budget__c" / 1000) + 7)), "Projected_Acquisition_Date__c")
        END AS "Projected_List_Date__c",     
        sat_zillow.zpid AS "Zillow_ID__c",
        sat_hc_lead.tax_amount AS "House_Canary_Taxes__c",
        sat_zillow.offmarket_zestimate AS "Off_Market_Zestimate__c",
        sat_hc_lead.LIST_BLIND_AVM AS "Blind_House_Canary_AVM__c",
        sat_zillow.lower AS "Zestimate_Low__c",
        sat_zillow.upper AS "Zestimate_High__c",
        sat_hc_details.v_price_lower AS "House_Canary_Value_Low__c",
        sat_hc_details.v_price_upper AS "House_Canary_Value_High__c",
        sat_zillow.rental_lower AS "Zillow_Rent_Low__c",
        sat_zillow.rental_upper AS "Zillow_Rent_High__c",
        sat_hc_details.rv_price_lwr AS "House_Canary_Rent_Low__c", --Rental Value Price Lower
        sat_hc_details.rv_price_upr AS "House_Canary_Rent_High__c",--Rental Value Price Upper
        sat_assumptions.r_m AS "Repairs_and_Maintenance__c",
        sat_assumptions.turn AS "Turn__c",
        sat_assumptions.capex AS "CapEx__c",
        NULL AS "Tax_Input__c",
        NULL AS "HOA_Input_Annual__c",
        sat_hc_lead.public_remarks AS "Public_Remarks__c",
        sat_hc_lead.private_remarks AS "Private_Remarks__c",
        sat_agent.LISTING_OFFICE_NAME AS "Broker_Company__c",
        sat_agent.listing_agent_phone AS "Broker_Phone__c",
        NULL AS "Seller_Phone__c",
        NULL AS "Deal_Name_Portfolio_Tag__c",
        "Rehab_Budget__c" * sat_assumptions.rehab_fee AS "Rehab_Fee__c", 
        NULL AS "Projected_Sale_Date__c",
        NULL AS "Projected_Lease_Date__c",
        (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c") / 365 * (sat_assumptions.ANNUAL_VACANT_UTILITIES + "Insurance__c" + "Estimated_HOA__c" + "Estimated_Taxes__c") AS "Holding_Costs_Flip__c",        
        (("Projected_List_Date__c" + "Days_on_Market_Rent__c") - "Projected_Acquisition_Date__c") / 365 * (sat_assumptions.ANNUAL_VACANT_UTILITIES + "Insurance__c" + "Estimated_HOA__c" + "Estimated_Taxes__c") AS "Holding_Costs_Rent__c",
        "Holding_Costs_Flip__c" + "Rehab_Budget__c" + "Acquisition_Fees__c" + "List_Price__c" AS "Cost_Basis_Flip__c",        
        "List_Price__c" + "Marketing_And_Tech__c" + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c" AS "Cost_Basis_Rent__c",
        NULL AS "Max_Bid_of_List_Price__c",
        NULL AS "Unlevered_IRR__c",
        sat_assumptions.ami_median_income_households AS "Area_Median_Income__c",
        TRY_TO_NUMERIC("Area_Median_Income__c") / 36 AS "Area_Median_Income_Rent__c",
        NULL AS "AMI_Rent_Variance__c",
        sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME AS "Census_Tract_Income__c",
        ("Census_Tract_Income__c"/3) / 12 AS "Census_Tract_Rent__c",
        NULL AS "Zillow_Standard_Deviation__c",
        NULL AS "House_Canary_Standard_Deviation__c",-- 7/24 took out sat_hc_ltv.fsd because it is a calculated field.
        NULL AS "AVM_Standard_Deviation__c",
        NULL AS "Zillow_Rent_Standard_Deviation__c",
        NULL AS "House_Canary_Rent_Std_Dev__c", --7/24 took out sat_hc_details.rv_fsd because it is a calculated field??
        NULL AS "Rent_AVM_Standard_Deviation__c",
        NULL AS "AVM_Variance_Check__c",
        sat_hc_lead.flood_zone AS "Flood_Zone__c",
        sat_hc_lead.beds AS "House_Canary_Beds__c",
        sat_hc_lead.baths AS "House_Canary_Baths__c",
        sat_hc_details.property_sqft AS "House_Canary_Square_Feet__c",
        sat_hc_lead.year_built AS "House_Canary_Year_Built__c",
        sat_melissa.INTROOMINFO_BEDROOMSCOUNT AS "Assessment_Beds__c",
        sat_melissa.INTROOMINFO_BATHCOUNT + (sat_melissa.INTROOMINFO_PARTIALBATHCOUNT * .5) AS "Assessment_Baths__c",
        sat_melissa.propertysize_areabuilding AS "Assessment_Square_Feet__c",
        sat_melissa.PROPERTYUSEINFO_YEARBUILT AS "Assessment_Year_Built__c",
        sat_hc_details.census_tract AS "House_Canary_Census_Tract__c",
        SUBSTR(sat_hc_details.census_tract, 1, 2) AS "State_Code__c",
        SUBSTR(sat_hc_details.census_tract, 3, 3) AS "County_Code__c",
        SUBSTR(sat_hc_details.census_tract, 6) AS "Census_Tract_Code__c",
        sat_hc_ltv.total_lien AS "House_Canary_Debt__c",
        sat_hc_lead.lot_area AS "Lot_Size__c",
        NULL AS "Equity_Contribution__c",
        NULL AS "Loan_Amount_Warehouse__c",
        NULL AS "Loan_Amount_Securitization__c",
        NULL AS "Loan_Refinance__c",
        NULL AS "Interest_Expense_Rent__c",
        NULL AS "Cash_Flow__c",
        NULL AS "Total_Days_2020__c",--DATEDIFF(DAY, dateadd(day, 30, TO_DATE('2020-07-21')), LAST_DAY(TO_DATE('2020-01-01'), 'year')) AS "Total_Days_2020__c",
        NULL AS "Lease_Days_2020__c",
        NULL AS "First_Loan_Payment_Warehouse__c",
        NULL AS "First_Loan_Payment_Securitization__c",
        NULL AS "Exit_Value__c",
        NULL AS "Year_1_Taxes__c",
        NULL AS "Year_2_Taxes__c",
        NULL AS "Year_3_Taxes__c",
        NULL AS "Year_4_Taxes__c",
        NULL AS "Year_5_Taxes__c",
        NULL AS "Year_6_Taxes__c",
        NULL AS "Year_1_Revenue__c",
        NULL AS "Year_2_Revenue__c",
        NULL AS "Year_3_Revenue__c",
        NULL AS "Year_4_Revenue__c",
        NULL AS "Year_5_Revenue__c",
        NULL AS "Year_1_Expenses__c",
        NULL AS "Year_2_Expenses__c",
        NULL AS "Year_3_Expenses__c",
        NULL AS "Year_4_Expenses__c",
        NULL AS "Year_5_Expenses__c",
        NULL AS "Year_1_Unlevered_Cash_Flow__c",
        NULL AS "Year_2_Unlevered_Cash_Flow__c",
        NULL AS "Year_3_Unlevered_Cash_Flow__c",
        NULL AS "Year_4_Unlevered_Cash_Flow__c",
        NULL AS "Year_5_Unlevered_Cash_Flow__c",
        NULL AS "Year_1_Interest_Warehouse__c",
        NULL AS "Year_2_Interest_Warehouse__c",
        NULL AS "Year_3_Interest_Warehouse__c",
        NULL AS "Year_4_Interest_Warehouse__c",
        NULL AS "Year_5_Interest_Warehouse__c",
        NULL AS "Year_1_Interest_Securitization__c",
        NULL AS "Year_2_Interest_Securitization__c",
        NULL AS "Year_3_Interest_Securitization__c",
        NULL AS "Year_4_Interest_Securitization__c",
        NULL AS "Year_5_Interest_Securitization__c",
        NULL AS "Levered_Equity__c",
        NULL AS "Year_1_Levered_Cash_Flow__c",
        NULL AS "Year_2_Levered_Cash_Flow__c",
        NULL AS "Year_3_Levered_Cash_Flow__c",
        NULL AS "Year_4_Levered_Cash_Flow__c",
        NULL AS "Year_5_Levered_Cash_Flow__c",
        NULL AS "Exit_Value_HPA_Adjusted_ARV__c",
        NULL AS "Exit_Value_Cap_Rate__c",
        NULL AS "P_I_Payment_Warehouse__c",
        NULL AS "P_I_Payment_Securitization__c",
        NULL AS "Equity_Multiple__c",
        NULL AS "Start_Date__c",
        NULL AS "End_of_Period_1__c",
        NULL AS "End_of_Period_2__c",
        NULL AS "End_of_Period_3__c",
        NULL AS "End_of_Period_4__c",
        NULL AS "End_of_Period_5__c",
        sat_melissa.TAX_ASSESSEDVALUETOTAL AS "Assessed_Value__c",
        NULL AS "AddressFormula__c",
        NULL AS "External_ID_1__c",
        NULL AS "External_ID_2__c",
        NULL AS "External_ID_3__c",
        REPLACE(sat_hc_lead.original_address_id, '-', ' ') AS "Raw_Address__c",
        sat_assumptions.rehab_fee AS "Rehab_Fee_Percent__c",
        sat_assumptions.annual_vacant_utilities AS "Annual_Vacant_Utilities__c",
        sat_assumptions.interest_expense_flip AS "Interest_Expense_Flip_Percent__c",
        sat_assumptions.interest_expense_rent AS "Interest_Expense_Rent_Percent__c",
        sat_assumptions.required_flip_profit AS "Required_Flip_Profit__c",
        sat_assumptions.max_offer_to_list AS "Max_Offer_To_List__c",
        sat_assumptions.expense_growth AS "Expense_Growth__c",
        sat_assumptions.rent_growth AS "Rent_Growth__c",
        sat_assumptions.projected_hpa AS "Projected_HPA__c",
        sat_assumptions.interest_rate_spread AS "Interest_Rate_Spread__c",
        sat_assumptions.vacancy AS "Vacancy_Loss_Percent__c",
        sat_assumptions.bad_debt AS "Bad_Debt_Percent__c",
        sat_assumptions.prop_mgmt AS "Property_Management_Fee_Percent__c",
        sat_assumptions.lease_fee AS "Leasing_Fee_Percent__c",
        sat_assumptions.ltv_underwriting AS "LTV_Underwriting__c",
        sat_assumptions.ltv_securitization AS "LTV_Securitization__c",
        sat_assumptions.initial_vac AS "Initial_Vacancy__c",
        sat_assumptions.hold AS "Hold__c",
        sat_assumptions.exit_cap AS "Assumed_Exit_Cap__c",
        sat_assumptions.req_cap_rate AS "Required_Cap_Rate_Newer__c",
        NULL AS "Required_Cap_Rate_Older__c",
        sat_assumptions.req_discount AS "Required_Discount__c",
        sat_assumptions.exit_costs_flip AS "Exit_Costs_Flip__c",
        sat_assumptions.exit_costs_rent AS "Exit_Costs_Rental__c",
        sat_assumptions.loan_fees AS "Loan_Fees__c",
        sat_assumptions.pre_secur_period AS "Pre_Secur_Period__c",
        sat_assumptions.i_o_period_mnths AS "I_O_Period_Months__c",
        sat_assumptions.amortization_mths AS "Amortization_Months__c",
        "Estimated_Gross_Income__c" - ("Property_Management_Fee__c" + "Leasing_Fee__c" + "Insurance__c" + "Estimated_Taxes__c" + "Estimated_HOA__c" + "Repairs_and_Maintenance__c" + "CapEx__c" + "Turn__c") AS "Net_Operating_Income__c", 
        "List_Price__c" + 800 + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c" AS "Basis__c", 
        CASE WHEN ("Net_Operating_Income__c" / "Required_Cap_Rate_Newer__c"   - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") ) < ("Estimated_ARV__c" * (1 - "Required_Discount__c" ) - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") ) THEN          
            ("Net_Operating_Income__c" / "Required_Cap_Rate_Newer__c"   - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") )
        ELSE 
            ("Estimated_ARV__c" * (1 - "Required_Discount__c" ) - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") )
        END AS "Max_Rental_Bid_Model__c",
        1 - (("Max_Rental_Bid_Model__c" + 800 + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c"  ) / (CASE WHEN "Estimated_ARV__c" = 0 THEN NULL ELSE "Estimated_ARV__c" END) ) AS "Discount_at_Max_Bid__c",
        CASE WHEN ("Estimated_ARV__c" * (1 - 0.05)) /(1 + ((0.20 / 365) * (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" )) ) - ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c") > ("Estimated_ARV__c" * (1 - 0.05)) -  ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c" + "Required_Flip_Profit__c" ) THEN
            ("Estimated_ARV__c" * (1 - 0.05)) /(1 + ((0.20 / 365) * (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" ))) - ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c")           
        ELSE
            ("Estimated_ARV__c" * (1 - 0.05)) -  ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c" + "Required_Flip_Profit__c" )
        END AS "Max_Flip_Bid_Model__c",   
        ("Estimated_ARV__c" * (1 - sat_assumptions.exit_costs_flip )) - ("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Rehab_Budget__c" + "Acquisition_Fees__c") AS "Projected_Flip_Profit__c",                                            
        "Projected_Flip_Profit__c" / IFF(("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Acquisition_Fees__c" + "Rehab_Budget__c") = 0, 1,("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Acquisition_Fees__c" + "Rehab_Budget__c") ) AS "Flip_Project_Return__c",
        "Flip_Project_Return__c" / ((("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" ) / 365) AS "Annualized_Flip_Return__c", 
        CASE WHEN "Max_Rental_Bid_Model__c" >= ("List_Price__c" * 0.90) THEN 
          'Green' 
        WHEN "Max_Rental_Bid_Model__c" >= ("List_Price__c" * 0.70) THEN -- 12.10.20 @ Noon, changed to 70% for Yellow
          'Yellow'
        ELSE 
          'Red'
        END AS "Deal_Color__c",  
        CASE WHEN "Max_Flip_Bid_Model__c" > "Max_Rental_Bid_Model__c" THEN
          "Max_Flip_Bid_Model__c"
        ELSE
          "Max_Rental_Bid_Model__c"
        END AS "Max_Offer_Price__c",      
        NULL AS "Libor_Rate__c",
        NULL AS "Reprocess_Date__c",
        NVL(sat_assumptions.REHAB_MLS_PSF, 20) AS "Rehab_MLS_PSF__c",
        NVL(sat_assumptions.REHAB_AUCTION_PSF, 30) AS "Rehab_Auction_PSF__c",
        sat_assumptions.STATE_INSURANCE_RATE AS "State_Insurance_Rate__c",
        NVL(sat_assumptions.FLOOD_INSURANCE_RATE,0.0000) AS "Flood_Insurance_Rate__c",
        GREATEST(NVL(sat_hc_lead.ETL_INSERTED_DATE, '01/01/1900'),NVL(sat_agent.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_hc_details.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_hc_ltv.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_assumptions.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_melissa.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_zillow.ETL_INSERTED_DATE, '01/01/1900')) AS "ETL_INSERTED_DATE"            
  FROM dv.hub_property                        AS hub
    JOIN dv.sat_property_hc_lead_feed           AS sat_hc_lead      ON sat_hc_lead.property_key = hub.property_key AND sat_hc_lead.is_current = TRUE
    LEFT JOIN dv.link_agent_property            AS link             ON link.PROPERTY_KEY = sat_hc_lead.PROPERTY_KEY 
    LEFT JOIN dv.HUB_AGENT                      AS hub_agent        ON hub_agent.AGENT_KEY = link.AGENT_KEY      
    LEFT JOIN dv.SAT_AGENT_HC                   AS sat_agent        ON sat_agent.AGENT_KEY = hub_agent.AGENT_KEY AND sat_agent.is_current = TRUE 
    LEFT JOIN dv.sat_property_hc_details        AS sat_hc_details   ON sat_hc_details.property_key = hub.property_key AND sat_hc_details.is_current = TRUE 
    LEFT JOIN dv.sat_property_hc_ltv            AS sat_hc_ltv       ON sat_hc_ltv.property_key = hub.property_key AND sat_hc_ltv.is_current = TRUE 
    LEFT JOIN dv.sat_property_assumptions       AS sat_assumptions  ON sat_assumptions.property_key = hub.property_key AND sat_assumptions.is_current = TRUE 
    LEFT JOIN dv.sat_property_melissa_details   AS sat_melissa      ON sat_melissa.property_key = hub.property_key AND sat_melissa.is_current = TRUE 
    LEFT JOIN dv.sat_property_zillow_details    AS sat_zillow       ON sat_zillow.property_key = hub.property_key AND sat_zillow.is_current = TRUE 

  --FILTER LOGIC - JM-9/25: Moved logic to filter at the HC level vs all properties.
  --***************************************
  -- Start Property Filter: These filters are applied to filter out properties that do not meet Kairos Living's criteria
  --***************************************
  WHERE 1 = 1
    AND "List_Price__c" BETWEEN sat_assumptions.FILT_MIN_PURCHASE_PRICE AND sat_assumptions.FILT_MAX_PURCHASE_PRICE
    AND "Zestimate__c" BETWEEN sat_assumptions.FILT_MIN_ZESTIMATE AND sat_assumptions.FILT_MAX_ZESTIMATE
    AND "Estimated_ARV__c" BETWEEN sat_assumptions.FILT_MIN_AVG_AVM AND sat_assumptions.FILT_MAX_AVG_AVM
    AND "Zillow_Rent__c" BETWEEN sat_assumptions.FILT_MIN_Z_RENT AND sat_assumptions.FILT_MAX_Z_RENT
    AND "Estimated_Rent__c" BETWEEN sat_assumptions.FILT_MIN_AVG_AVM_RENT AND sat_assumptions.FILT_MAX_AVG_AVM_RENT
    AND "Area_Median_Income__c" BETWEEN sat_assumptions.FILT_MIN_AMI AND sat_assumptions.FILT_MAX_AMI
    --AND "Max_Bid_of_List_Price__c" BETWEEN sat_assumptions.FILT_MIN_MAX_BID_LIST_PRICE AND sat_assumptions.FILT_MAX_MAX_BID_LIST_PRICE
    AND "House_Canary_Rent__c" BETWEEN sat_assumptions.FILT_MIN_HC_RENT AND sat_assumptions.FILT_MAX_HC_RENT
    AND "House_Canary_Value__c" BETWEEN sat_assumptions.FILT_MIN_HC_VALUE AND sat_assumptions.FILT_MAX_HC_VALUE
    AND "Square_Footage__c" BETWEEN sat_assumptions.FILT_MIN_SQFT AND sat_assumptions.FILT_MAX_SQFT
    AND "Lot_Size__c" BETWEEN sat_assumptions.FILT_MIN_LOT_SIZE AND sat_assumptions.FILT_MAX_LOT_SIZE
    AND "Beds__c" BETWEEN sat_assumptions.FILT_MIN_BEDS AND sat_assumptions.FILT_MAX_BEDS
    AND "Baths__c" BETWEEN sat_assumptions.FILT_MIN_BATHS AND sat_assumptions.FILT_MAX_BATHS
    AND "Year_Built__c" BETWEEN sat_assumptions.FILT_MIN_YEAR_BUILT AND sat_assumptions.FILT_MAX_YEAR_BUILT
    AND "Deal_Color__c" NOT LIKE 'Red'
        --AND "?Garage" BETWEEN sat_assumptions.FILT_MIN_GARAGE_SPOTS AND sat_assumptions.FILT_MAX_GARAGE_SPOTS
        --AND "?Pool" BETWEEN sat_assumptions.FILT_MIN_POOL AND sat_assumptions.FILT_MAX_POOL      
      --***************************************
      -- END Property Filter
      --***************************************      
      
    --   UNION ALL

    --   --****************  
    --   -- SWIFT
    --   --****************    
    --   SELECT DISTINCT
    --     NULL AS "Id", --We will have two processes. This one will only insert so you do not pass the id.
    --     --false AS "IsDeleted", --DO NOT SEND COLUMN TO SF
    --     NULL AS "MasterRecordId", --NULL
    --     --For swift we want to use the Agent unless there is no agent. Then use the Seller 
    --     CASE WHEN NVL(sat_agent.LISTING_AGENT_NAME,'UNKNOWN') <> 'UNKNOWN' THEN
    --         CASE WHEN RTRIM(LTRIM(REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1)))) = '' THEN
    --             sat_agent.LISTING_AGENT_NAME
    --         ELSE
    --             REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1))
    --         END
    --     WHEN NVL(sat_swift.SELLER_NAME_1,'UNKNOWN') <> 'UNKNOWN' THEN
    --         CASE WHEN REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1)))) - 1)) = '' THEN
    --             sat_swift.SELLER_NAME_1
    --         ELSE
    --             REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1)))) - 1))
    --         END        
    --     ELSE
    --         COALESCE(sat_swift.kl_source_name, 'UNKNOWN')
    --     END AS "LastName",
    --     CASE WHEN NVL(sat_agent.LISTING_AGENT_NAME,'UNKNOWN') <> 'UNKNOWN' and RTRIM(LTRIM(REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1)))) <> '' THEN
    --         SUBSTRING(sat_agent.LISTING_AGENT_NAME, 1, CHARINDEX(' ', sat_agent.LISTING_AGENT_NAME) - 1)
    --     WHEN NVL(sat_swift.SELLER_NAME_1,'UNKNOWN') <> 'UNKNOWN' AND REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1)))) - 1)) <> '' THEN
    --         SUBSTRING(sat_swift.SELLER_NAME_1, 1, CHARINDEX(' ', sat_swift.SELLER_NAME_1) - 1)
    --     ELSE
    --         NULL
    --     END AS "FirstName",   
    --     NULL AS "Salutation", --null
    --     NULL AS "MiddleName", --null
    --     NULL AS "Suffix", --null
    --     --'ETL Process Test' AS "Name",
    --     '0123h000000roXCAAY' AS "RecordTypeId", --Swift 
    --     NULL AS "Title", --NULL
    --     trim(sat_swift.address_1 || ' ' || NVL(sat_swift.address_2, '')) || ' ' || sat_swift.city || ' ' || sat_swift.state_code || ' ' || CAST(sat_swift.zip AS STRING)  AS "Company",--concat with space the full address
    --     trim(sat_swift.address_1 || ' ' || NVL(sat_swift.address_2, '')) AS "Street", --address of lead
    --     sat_swift.city AS "City", --city of lead
    --     sat_swift.state_code AS "State", --state of lead
    --     sat_swift.zip AS "PostalCode", -- zip of lead
    --     'USA' AS "Country", --Set to USA
    --     NULL AS "Latitude", --TODO need to coalesce this with the google lat 
    --     NULL AS "Longitude",--TODO need to coalesce this with the google long 
    --     NULL AS "GeocodeAccuracy", --NULL
    --     CASE WHEN NVL(sat_agent.listing_agent_phone,'UNKNOWN') <> 'UNKNOWN' THEN
    --         sat_agent.listing_agent_phone
    --     WHEN NVL(sat_swift.seller_phone_1,'UNKNOWN') <> 'UNKNOWN' THEN
    --         sat_swift.seller_phone_1
    --     ELSE
    --         NULL
    --     END AS "Phone", 
    --     NULL AS "MobilePhone", --NULL
    --     IFF(RLIKE(CASE WHEN NVL(sat_agent.listing_agent_email,'UNKNOWN') <> 'UNKNOWN' THEN sat_agent.listing_agent_email WHEN NVL(sat_swift.seller_email_1,'UNKNOWN') <> 'UNKNOWN' THEN sat_swift.seller_email_1 ELSE NULL END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN NVL(sat_agent.listing_agent_email,'UNKNOWN') <> 'UNKNOWN' THEN sat_agent.listing_agent_email WHEN NVL(sat_swift.seller_email_1,'UNKNOWN') <> 'UNKNOWN' THEN sat_swift.seller_email_1 ELSE NULL END, NULL) AS "Email", 
    --     NULL AS "Website", --NULL
    --     sat_swift.pictures_link AS "PhotoUrl", --NULL
    --     NULL AS "LeadSource", --NULL
    --     'Underwriting' AS "Status", -- Status should be set to Underwriting
    --     NULL AS "Industry",--NULL
    --     NULL AS "Rating",--NULL
    --     NULL AS "NumberOfEmployees", --NULL
    --     '0053h000001nRi9AAE' AS "OwnerId", --SF SERVICE ACCOUNT OWNER ID
    --     NULL AS "IsConverted", --FALSE
    --     NULL AS "ConvertedDate", --NULL
    --     NULL AS "ConvertedAccountId", --NULL
    --     NULL AS "ConvertedContactId", --NULL
    --     NULL AS "ConvertedOpportunityId", --NULL
    --     true AS "IsUnreadByOwner", --TRUE
    --     --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "CreatedDate",--DO NOT SEND COLUMN TO SF
    --     --'0053h000001nRi9AAE' AS "CreatedById",--DO NOT SEND COLUMN TO SF
    --     --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastModifiedDate",--DO NOT SEND COLUMN TO SF
    --     --'0053h000001nRi9AAE' AS "LastModifiedById",--DO NOT SEND COLUMN TO SF
    --     NULL AS "SystemModstamp", --NULL
    --     NULL AS "LastActivityDate", --NULL
    --     --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastViewedDate",--DO NOT SEND COLUMN TO SF
    --     --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastReferencedDate",--DO NOT SEND COLUMN TO SF
    --     NULL AS "Jigsaw", --NULL
    --     NULL AS "JigsawContactId", --NULL
    --     NULL AS "EmailBouncedReason", --NULL
    --     NULL AS "EmailBouncedDate", --NULL
    --     'Swift' AS "Type__c", --TODO MLS OR SWIFT DEPENDING ON HUB SOURCE
    --     'Single Property' AS "Subtype__c", --???
    --     hub.property_key AS "Unique_ID__c",
    --     sat_swift.bedrooms AS "Beds__c",
    --     sat_swift.bathrooms AS "Baths__c",
    --     SUBSTRING(sat_swift.SELLER_NAME_1, 1, CHARINDEX(' ', sat_swift.SELLER_NAME_1) - 1) AS "Additional_Seller_First_Name__c",
    --     REVERSE(SUBSTRING(REVERSE(sat_swift.SELLER_NAME_1), 1, CHARINDEX(' ', REVERSE(sat_swift.SELLER_NAME_1)) - 1)) AS "Additional_Seller_Last_Name__c",
    --     SUBSTRING(sat_swift.SELLER_NAME_2, 1, CHARINDEX(' ', sat_swift.SELLER_NAME_2) - 1) AS "Additional_Seller_First_Name_2__c",
    --     REVERSE(SUBSTRING(REVERSE(sat_swift.SELLER_NAME_2), 1, CHARINDEX(' ', REVERSE(sat_swift.SELLER_NAME_2)) - 1)) AS "Additional_Seller_Last_Name_2__c",
    --     NVL(SUBSTRING(sat_agent.LISTING_AGENT_NAME, 1, CHARINDEX(' ', sat_agent.LISTING_AGENT_NAME) - 1), 'Unknown') AS "Additional_Broker_First_Name__c", 
    --     NVL(REVERSE(SUBSTRING(REVERSE(sat_agent.LISTING_AGENT_NAME), 1, CHARINDEX(' ', REVERSE(sat_agent.LISTING_AGENT_NAME)) - 1)), 'Unknown') AS "Additional_Broker_Last_Name__c",
    --     sat_swift.kl_source_name AS "Lead_Source__c",
    --     (NVL(sat_hc_details.V_PRICE_MEAN, 0) + NVL(sat_zillow.zestimate, 0) + NVL(sat_melissa.estimatedvalue_estimatedvalue,0)) / CASE WHEN (NVL(sat_hc_details.V_PRICE_MEAN, 0) + NVL(sat_zillow.zestimate, 0) + NVL(sat_melissa.estimatedvalue_estimatedvalue,0)) = 0 THEN 1 ELSE (iff(sat_melissa.estimatedvalue_estimatedvalue > 0, 1, 0) + iff(sat_hc_details.V_PRICE_MEAN > 0, 1, 0) + iff(sat_zillow.zestimate > 0, 1, 0)) END AS "Estimated_ARV__c",
    --     NULL AS "Estimated_As_Is_Value__c",
    --     NVL(sat_swift.hoa_fee, 0)  * NVL(sat_assumptions.HOA_MULTIPLIER, 0) AS "Estimated_HOA__c",
    --     NULL AS "Initial_Bid_Price__c",
    --     NULL AS "Counter_Offer_Price__c",
    --     NULL AS "Best_and_Final_Price__c",
    --     NULL AS "Title_Company__c",
    --     NULL AS "Parcel_PIN__c",
    --     sat_swift.year_built AS "Year_Built__c",
    --     NVL(REPLACE(sat_swift.square_footage, ',', ''), 900) AS "Square_Footage__c",
    --     sat_swift.occupancy_v_o AS "Tenanted_Yes_No__c",
    --     'Vacant' AS "Owner_Occupied_Yes_No__c", --Assume Vacant
    --     0 AS "Earnest_Money__c",
    --     0 AS "Credit_at_Closing__c",
    --     NULL AS "Title_Diligence_Objection_Date__c",
    --     NULL AS "Inspection_Diligence_Objection_Date__c",
    --     NULL AS "Survey_Diligence_Objection_Date__c",
    --     NULL AS "Contract_Expiration_Date__c",
    --     NULL AS "Closing_Date__c",
    --     NULL AS "Pre_Opportunity_Offer_Amount__c",
    --     NULL AS "Landing_URL__c",
    --     NULL AS "Referral_URL__c",
    --     NULL AS "Swift_Fee__c",
    --     NULL AS "Debt__c",
    --     NULL AS "Rent_Comp_1__c",
    --     NULL AS "Rent_Comp_1_Comments__c",
    --     NULL AS "Rent_Comp_2__c",
    --     NULL AS "Rent_Comp_2_Comments__c",
    --     NULL AS "Rent_Comp_3__c",
    --     NULL AS "Rent_Comp_3_Comments__c",
    --     NULL AS "Rent_Input__c",
    --     NULL AS "Value_Comp_1__c",
    --     NULL AS "Value_Comp_1_Comments__c",
    --     NULL AS "Value_Comp_2__c",
    --     NULL AS "Value_Comp_2_Comments__c",
    --     NULL AS "Value_Comp_3__c",
    --     NULL AS "Value_Comp_3_Comments__c",
    --     NULL AS "Value_Input__c",
    --     sat_zillow.zestimate AS "Zestimate__c",
    --     sat_hc_ltv.property_value_mean AS "House_Canary_Value__c", --ltv property_value_mean
    --     sat_melissa.estimatedvalue_estimatedvalue AS "Melissa_Value__c",
    --     sat_zillow.rental_zestimate AS "Zillow_Rent__c",
    --     sat_hc_details.rv_price_mean AS "House_Canary_Rent__c",
    --     NULL AS "Construction_Estimate__c",
    --     REPLACE(REPLACE(sat_swift.asking_price, '$', ''), ',', '') AS "List_Price__c",
    --     CASE WHEN NVL("List_Price__c", 0) * 0.9 > NVL("Melissa_Value__c", 0) then 
    --        NVL("List_Price__c", 0) * 0.9
    --     ELSE 
    --        NVL("Melissa_Value__c", 0) * 0.9
    --     END * NVL(sat_assumptions.county_avg, sat_assumptions.state_tax_rate) AS "Estimated_Taxes__c",             
    --     NULL AS "Approval_Comments__c",
    --     NULL AS "Reject_Reason__c",
    --     sat_zillow.zillowurl AS "Zillow_Link__c",
    --     REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(CONCAT('https://pexp.housecanary.com/search?address_slug=', REPLACE(trim(sat_swift.address_1 || ' ' || NVL(sat_swift.address_2, '')) || ' ' || sat_swift.city || ' ' || sat_swift.state_code || ' ' || CAST(sat_swift.zip AS STRING), ' ', '-'), '&street_address=', REPLACE(trim(sat_swift.address_1 || ' ' || NVL(sat_swift.address_2, '')), ' ', '%20'), '&zipcode=', CAST(sat_swift.zip AS STRING) ), 'Road', 'Rd'), 'Avenue', 'Ave'), 'Street', 'St'), 'Lane', 'LN'), 'Trail', 'Trl'), 'Circle', 'Cir'), 'Place', 'PL'), 'Court', 'Ct'), 'Drive', 'Dr'),'Northeast', 'NE'), 'Northwest', 'NW'), 'Southeast', 'SE'), 'southwest', 'southwest'), 'North', 'N'), 'South', 'S'), 'West', 'W'), 'East', 'E')  AS "House_Canary_Link__c", --235%20Krause%20Ave%20W/55328/Delano/MN/45.027752/-93.801094?listing_id=5620196&listing_source=385)
    --     CONCAT('https://www.google.com/maps/place/', trim(sat_swift.address_1 || ' ' || NVL(sat_swift.address_2, '')) || ' ' || sat_swift.city || ' ' || sat_swift.state_code || ' ' || CAST(sat_swift.zip AS STRING)) AS "Google_Search_Link__c",
    --     NULL AS "Offer_ARV__c",
    --     NULL AS "Dual_Track__c",
    --     NULL AS "Restricted_Source__c",
    --     CASE WHEN (NVL(sat_zillow.rental_zestimate,0) = 0 AND (NVL(sat_hc_details.rv_price_mean,0) > 0)) THEN -- No Zillow, yes HC
	-- 		CASE WHEN (NVL(sat_hc_details.rv_price_mean,0) / (sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME / 3)) <= 1 THEN sat_hc_details.rv_price_mean -- Compare HC Rent to AMI Rent. If less, use it.
	-- 		ELSE sat_hc_details.rv_price_lwr END -- If HC Rent > AMI Rent, use HC Rent Lower.
	-- 	WHEN (NVL(sat_zillow.rental_zestimate,0) > 0 AND (NVL(sat_hc_details.rv_price_mean,0) > 0)) -- Both populated
	-- 		THEN (sat_zillow.rental_zestimate + sat_hc_details.rv_price_mean) / 2 -- The logic here is to try and compare the two numbers and see if they are within the HC Z Rent Basis number (15%). Because if not then it just goes to the 'Use Zillow'
	-- 	WHEN (NVL(sat_zillow.rental_zestimate,0) > 0 AND (NVL(sat_hc_details.rv_price_mean,0) = 0)) THEN-- Yes Zillow, no HC
	-- 		CASE WHEN ((sat_zillow.rental_zestimate * (1 + sat_assumptions.ZILLOW_PREMIUM)) > (sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME / 3)) THEN sat_zillow.rental_zestimate -- compare z rent with premium to census tract
	-- 		ELSE (sat_zillow.rental_zestimate * (1 + sat_assumptions.ZILLOW_PREMIUM)) END
	-- 	ELSE 950 -- default to 950
	-- 	END AS "Estimated_Rent__c",     
    --     "Estimated_Rent__c" * 12 AS "Gross_Rent__c",
    --     "Gross_Rent__c" * (NVL(sat_assumptions.vacancy, .04) + nvl(sat_assumptions.bad_debt, .01)) AS "Bad_Debt_and_Vacancy__c",        
    --     "Gross_Rent__c" - "Bad_Debt_and_Vacancy__c" AS "Estimated_Gross_Income__c",
    --     "Estimated_Gross_Income__c" * sat_assumptions.prop_mgmt AS "Property_Management_Fee__c",
    --     "Estimated_Rent__c" * (sat_assumptions.lease_fee) + 250 * (sat_assumptions.lease_fee) + 250 AS "Leasing_Fee__c",
    --     ((CASE WHEN 900 > NVL("Square_Footage__c", 0) THEN 900 ELSE "Square_Footage__c" end * 75) + "Estimated_Gross_Income__c") * (COALESCE(sat_assumptions.MSA_RATE,sat_assumptions.state_insurance_rate, 0) + NVL(sat_assumptions.FLOOD_INSURANCE_RATE,0)) / 100 + 125 AS "Insurance__c",
    --     NULL AS "Cap_Rate__c",     
    --     NULL AS "Portfolio__c",
    --     IFF(RLIKE(CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, NULL) AS "Additional_Broker_Email__c",
    --     IFF(RLIKE(sat_swift.seller_email_1, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), sat_swift.seller_email_1, NULL) AS "Additional_Seller_Email__c",
    --     IFF(RLIKE(sat_swift.seller_email_2, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), sat_swift.seller_email_2, NULL) AS "Additional_Seller_Email_2__c",
    --     IFF(RLIKE(CASE WHEN NVL(sat_agent.listing_agent_email,'UNKNOWN') <> 'UNKNOWN' THEN sat_agent.listing_agent_email WHEN NVL(sat_swift.seller_email_1,'UNKNOWN') <> 'UNKNOWN' THEN sat_swift.seller_email_1 ELSE NULL END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN NVL(sat_agent.listing_agent_email,'UNKNOWN') <> 'UNKNOWN' THEN sat_agent.listing_agent_email WHEN NVL(sat_swift.seller_email_1,'UNKNOWN') <> 'UNKNOWN' THEN sat_swift.seller_email_1 ELSE NULL END, NULL) AS "Primary_Contact_Email__c",      
    --     NULL AS "Title_Email__c",
    --     sat_agent.listing_agent_phone AS "Additional_Broker_Phone__c",
    --     sat_swift.seller_phone_1 AS "Additional_Seller_Phone__c",
    --     sat_swift.seller_phone_2 AS "Additional_Seller_Phone_2__c",
      
    --     CASE WHEN NVL(sat_agent.listing_agent_phone,'UNKNOWN') <> 'UNKNOWN' THEN
    --         sat_agent.listing_agent_phone
    --     WHEN NVL(sat_swift.seller_phone_1,'UNKNOWN') <> 'UNKNOWN' THEN
    --         sat_swift.seller_phone_1
    --     ELSE
    --         NULL
    --     END AS "Primary_Contact_Phone__c",      
    --     NULL AS "Ready_for_Offer__c",
    --     NULL AS "County__c",
    --     NULL AS "opportunityflag__c",
    --     NULL AS "State__c", --Set to null per Anand via 7/23
    --     NULL AS "Address__c", --Set to null per Anand via 7/23
    --     NULL AS "Zip__c", --Set to null per Anand via 7/23
    --     NULL AS "City__c", --Set to null per Anand via 7/23
    --     NULL AS "stateformula__c",
    --     NULL AS "Zipformula__c",
    --     NULL AS "City_Formula__c",
    --     sat_hc_details.CENSUS_MSA_NAME AS "MSA__c",
    --     TRY_TO_DATE(sat_swift.lease_end_date) AS "In_Place_Lease_End_Date__c",
    --     TRY_TO_NUMBER(sat_swift.rent_monthly_in_place) AS "In_Place_Rent__c",
    --     dateadd(day, 30, CURRENT_DATE) AS "Projected_Acquisition_Date__c", --30 days after the lead date
    --     sat_assumptions.dom_flip AS "Days_on_Market_Flip__c",
    --     sat_assumptions.dom_rent AS "Days_on_Market_Rent__c",
    --     sat_assumptions.m_t AS "Marketing_And_Tech__c",
    --     sat_assumptions.Traditional AS "Acquisition_Fees__c",
    --     "Square_Footage__c" * (CASE WHEN "Type__c" like 'Auction' then NVL(sat_assumptions.REHAB_AUCTION_PSF, 30) ELSE NVL(sat_assumptions.REHAB_MLS_PSF, 20) END) AS "Rehab_Budget__c",
    --     CASE WHEN (("Rehab_Budget__c" / 1000) + 7) >= 21 THEN
    --         DATEADD(DAY, 21, "Projected_Acquisition_Date__c")
    --     ELSE
    --         DATEADD(DAY, TO_NUMBER((("Rehab_Budget__c" / 1000) + 7)), "Projected_Acquisition_Date__c")
    --     END AS "Projected_List_Date__c",      
    --     sat_zillow.zpid AS "Zillow_ID__c",
    --     sat_hc_details.assessment_tax_amount AS "House_Canary_Taxes__c",
    --     sat_zillow.offmarket_zestimate AS "Off_Market_Zestimate__c",
    --     NULL AS "Blind_House_Canary_AVM__c",
    --     sat_zillow.lower AS "Zestimate_Low__c",
    --     sat_zillow.upper AS "Zestimate_High__c",
    --     sat_hc_details.v_price_lower AS "House_Canary_Value_Low__c",
    --     sat_hc_details.v_price_upper AS "House_Canary_Value_High__c",
    --     sat_zillow.rental_lower AS "Zillow_Rent_Low__c",
    --     sat_zillow.rental_upper AS "Zillow_Rent_High__c",
    --     sat_hc_details.rv_price_lwr AS "House_Canary_Rent_Low__c", --Rental Value Price Lower
    --     sat_hc_details.rv_price_upr AS "House_Canary_Rent_High__c",--Rental Value Price Upper
    --     sat_assumptions.r_m AS "Repairs_and_Maintenance__c",
    --     sat_assumptions.turn AS "Turn__c",
    --     sat_assumptions.capex AS "CapEx__c",
    --     NULL AS "Tax_Input__c",
    --     NULL AS "HOA_Input_Annual__c",
    --     NULL AS "Public_Remarks__c",
    --     NULL AS "Private_Remarks__c",
    --     NULL AS "Broker_Company__c",--NULL for Swift
    --     sat_agent.listing_agent_phone AS "Broker_Phone__c",
    --     sat_swift.seller_phone_1 AS "Seller_Phone__c",
    --     NULL AS "Deal_Name_Portfolio_Tag__c",
    --     "Rehab_Budget__c" * sat_assumptions.rehab_fee AS "Rehab_Fee__c", 
    --     NULL AS "Projected_Sale_Date__c",
    --     NULL AS "Projected_Lease_Date__c",
    --     (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c") / 365 * (sat_assumptions.ANNUAL_VACANT_UTILITIES + "Insurance__c" + "Estimated_HOA__c" + "Estimated_Taxes__c") AS "Holding_Costs_Flip__c",        
    --     (("Projected_List_Date__c" + "Days_on_Market_Rent__c") - "Projected_Acquisition_Date__c") / 365 * (sat_assumptions.ANNUAL_VACANT_UTILITIES + "Insurance__c" + "Estimated_HOA__c" + "Estimated_Taxes__c") AS "Holding_Costs_Rent__c",
    --     "Holding_Costs_Flip__c" + "Rehab_Budget__c" + "Acquisition_Fees__c" + "List_Price__c" AS "Cost_Basis_Flip__c",        
    --     "List_Price__c" + "Marketing_And_Tech__c" + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c" AS "Cost_Basis_Rent__c",
    --     NULL AS "Max_Bid_of_List_Price__c",
    --     NULL AS "Unlevered_IRR__c",
    --     sat_assumptions.ami_median_income_households AS "Area_Median_Income__c",
    --     TRY_TO_NUMERIC("Area_Median_Income__c") / 36 AS "Area_Median_Income_Rent__c",
    --     NULL AS "AMI_Rent_Variance__c",
    --     sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME AS "Census_Tract_Income__c",
    --     ("Census_Tract_Income__c"/3) / 12 AS "Census_Tract_Rent__c",
    --     NULL AS "Zillow_Standard_Deviation__c",
    --     NULL AS "House_Canary_Standard_Deviation__c",-- 7/24 took out sat_hc_ltv.fsd because it is a calculated field.
    --     NULL AS "AVM_Standard_Deviation__c",
    --     NULL AS "Zillow_Rent_Standard_Deviation__c",
    --     NULL AS "House_Canary_Rent_Std_Dev__c", --7/24 took out sat_hc_details.rv_fsd because it is a calculated field??
    --     NULL AS "Rent_AVM_Standard_Deviation__c",
    --     NULL AS "AVM_Variance_Check__c",
    --     sat_hc_details.flood_zone AS "Flood_Zone__c",
    --     sat_hc_details.property_number_of_bedrooms AS "House_Canary_Beds__c",
    --     sat_hc_details.property_total_bath_count AS "House_Canary_Baths__c",
    --     sat_hc_details.property_sqft AS "House_Canary_Square_Feet__c",
    --     sat_hc_details.property_year_built AS "House_Canary_Year_Built__c",
    --     sat_melissa.INTROOMINFO_BEDROOMSCOUNT AS "Assessment_Beds__c",
    --     sat_melissa.INTROOMINFO_BATHCOUNT + (sat_melissa.INTROOMINFO_PARTIALBATHCOUNT * .5) AS "Assessment_Baths__c",
    --     sat_melissa.propertysize_areabuilding AS "Assessment_Square_Feet__c",
    --     sat_melissa.PROPERTYUSEINFO_YEARBUILT AS "Assessment_Year_Built__c",
    --     sat_hc_details.census_tract AS "House_Canary_Census_Tract__c",
    --     SUBSTR(sat_hc_details.census_tract, 1, 2) AS "State_Code__c",
    --     SUBSTR(sat_hc_details.census_tract, 3, 3) AS "County_Code__c",
    --     SUBSTR(sat_hc_details.census_tract, 6) AS "Census_Tract_Code__c",
    --     sat_hc_ltv.total_lien AS "House_Canary_Debt__c",
    --     REPLACE(sat_swift.lot_size, ',', '') AS "Lot_Size__c",
    --     NULL AS "Equity_Contribution__c",
    --     NULL AS "Loan_Amount_Warehouse__c",
    --     NULL AS "Loan_Amount_Securitization__c",
    --     NULL AS "Loan_Refinance__c",
    --     NULL AS "Interest_Expense_Rent__c",
    --     NULL AS "Cash_Flow__c",
    --     NULL AS "Total_Days_2020__c",--DATEDIFF(DAY, dateadd(day, 30, TO_DATE('2020-07-21')), LAST_DAY(TO_DATE('2020-01-01'), 'year')) AS "Total_Days_2020__c",
    --     NULL AS "Lease_Days_2020__c",
    --     NULL AS "First_Loan_Payment_Warehouse__c",
    --     NULL AS "First_Loan_Payment_Securitization__c",
    --     NULL AS "Exit_Value__c",
    --     NULL AS "Year_1_Taxes__c",
    --     NULL AS "Year_2_Taxes__c",
    --     NULL AS "Year_3_Taxes__c",
    --     NULL AS "Year_4_Taxes__c",
    --     NULL AS "Year_5_Taxes__c",
    --     NULL AS "Year_6_Taxes__c",
    --     NULL AS "Year_1_Revenue__c",
    --     NULL AS "Year_2_Revenue__c",
    --     NULL AS "Year_3_Revenue__c",
    --     NULL AS "Year_4_Revenue__c",
    --     NULL AS "Year_5_Revenue__c",
    --     NULL AS "Year_1_Expenses__c",
    --     NULL AS "Year_2_Expenses__c",
    --     NULL AS "Year_3_Expenses__c",
    --     NULL AS "Year_4_Expenses__c",
    --     NULL AS "Year_5_Expenses__c",
    --     NULL AS "Year_1_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_2_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_3_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_4_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_5_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_1_Interest_Warehouse__c",
    --     NULL AS "Year_2_Interest_Warehouse__c",
    --     NULL AS "Year_3_Interest_Warehouse__c",
    --     NULL AS "Year_4_Interest_Warehouse__c",
    --     NULL AS "Year_5_Interest_Warehouse__c",
    --     NULL AS "Year_1_Interest_Securitization__c",
    --     NULL AS "Year_2_Interest_Securitization__c",
    --     NULL AS "Year_3_Interest_Securitization__c",
    --     NULL AS "Year_4_Interest_Securitization__c",
    --     NULL AS "Year_5_Interest_Securitization__c",
    --     NULL AS "Levered_Equity__c",
    --     NULL AS "Year_1_Levered_Cash_Flow__c",
    --     NULL AS "Year_2_Levered_Cash_Flow__c",
    --     NULL AS "Year_3_Levered_Cash_Flow__c",
    --     NULL AS "Year_4_Levered_Cash_Flow__c",
    --     NULL AS "Year_5_Levered_Cash_Flow__c",
    --     NULL AS "Exit_Value_HPA_Adjusted_ARV__c",
    --     NULL AS "Exit_Value_Cap_Rate__c",
    --     NULL AS "P_I_Payment_Warehouse__c",
    --     NULL AS "P_I_Payment_Securitization__c",
    --     NULL AS "Equity_Multiple__c",
    --     NULL AS "Start_Date__c",
    --     NULL AS "End_of_Period_1__c",
    --     NULL AS "End_of_Period_2__c",
    --     NULL AS "End_of_Period_3__c",
    --     NULL AS "End_of_Period_4__c",
    --     NULL AS "End_of_Period_5__c",
    --     sat_melissa.TAX_ASSESSEDVALUETOTAL AS "Assessed_Value__c", 
    --     NULL AS "AddressFormula__c",
    --     NULL AS "External_ID_1__c",
    --     NULL AS "External_ID_2__c",
    --     NULL AS "External_ID_3__c",
    --     REPLACE(sat_swift.original_address, '-', ' ') AS "Raw_Address__c",
    --     sat_assumptions.rehab_fee AS "Rehab_Fee_Percent__c",
    --     sat_assumptions.annual_vacant_utilities AS "Annual_Vacant_Utilities__c",
    --     sat_assumptions.interest_expense_flip AS "Interest_Expense_Flip_Percent__c",
    --     sat_assumptions.interest_expense_rent AS "Interest_Expense_Rent_Percent__c",
    --     sat_assumptions.required_flip_profit AS "Required_Flip_Profit__c",
    --     sat_assumptions.max_offer_to_list AS "Max_Offer_To_List__c",
    --     sat_assumptions.expense_growth AS "Expense_Growth__c",
    --     sat_assumptions.rent_growth AS "Rent_Growth__c",
    --     sat_assumptions.projected_hpa AS "Projected_HPA__c",
    --     sat_assumptions.interest_rate_spread AS "Interest_Rate_Spread__c",
    --     sat_assumptions.vacancy AS "Vacancy_Loss_Percent__c",
    --     sat_assumptions.bad_debt AS "Bad_Debt_Percent__c",
    --     sat_assumptions.prop_mgmt AS "Property_Management_Fee_Percent__c",
    --     sat_assumptions.lease_fee AS "Leasing_Fee_Percent__c",
    --     sat_assumptions.ltv_underwriting AS "LTV_Underwriting__c",
    --     sat_assumptions.ltv_securitization AS "LTV_Securitization__c",
    --     sat_assumptions.initial_vac AS "Initial_Vacancy__c",
    --     sat_assumptions.hold AS "Hold__c",
    --     sat_assumptions.exit_cap AS "Assumed_Exit_Cap__c",
    --     sat_assumptions.req_cap_rate AS "Required_Cap_Rate_Newer__c",
    --     NULL AS "Required_Cap_Rate_Older__c",
    --     sat_assumptions.req_discount AS "Required_Discount__c",
    --     sat_assumptions.exit_costs_flip AS "Exit_Costs_Flip__c",
    --     sat_assumptions.exit_costs_rent AS "Exit_Costs_Rental__c",
    --     sat_assumptions.loan_fees AS "Loan_Fees__c",
    --     sat_assumptions.pre_secur_period AS "Pre_Secur_Period__c",
    --     sat_assumptions.i_o_period_mnths AS "I_O_Period_Months__c",
    --     sat_assumptions.amortization_mths AS "Amortization_Months__c",
    --     "Estimated_Gross_Income__c" - ("Property_Management_Fee__c" + "Leasing_Fee__c" + "Insurance__c" + "Estimated_Taxes__c" + "Estimated_HOA__c" + "Repairs_and_Maintenance__c" + "CapEx__c" + "Turn__c") AS "Net_Operating_Income__c", 
    --     "List_Price__c" + 800 + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c" AS "Basis__c",
    --     CASE WHEN ("Net_Operating_Income__c" / "Required_Cap_Rate_Newer__c"   - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") ) < ("Estimated_ARV__c" * (1 - "Required_Discount__c" ) - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") ) THEN          
    --         ("Net_Operating_Income__c" / "Required_Cap_Rate_Newer__c"   - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") )
    --     ELSE 
    --         ("Estimated_ARV__c" * (1 - "Required_Discount__c" ) - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") )
    --     END AS "Max_Rental_Bid_Model__c",
    --     1 - (("Max_Rental_Bid_Model__c" + 800 + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c"  ) / (CASE WHEN "Estimated_ARV__c" = 0 THEN NULL ELSE "Estimated_ARV__c" END) ) AS "Discount_at_Max_Bid__c",
    --     CASE WHEN ("Estimated_ARV__c" * (1 - 0.05)) /(1 + ((0.20 / 365) * (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" )) ) - ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c") > ("Estimated_ARV__c" * (1 - 0.05)) -  ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c" + "Required_Flip_Profit__c" ) THEN
    --         ("Estimated_ARV__c" * (1 - 0.05)) /(1 + ((0.20 / 365) * (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" ))) - ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c")           
    --     ELSE
    --         ("Estimated_ARV__c" * (1 - 0.05)) -  ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c" + "Required_Flip_Profit__c" )
    --     END AS "Max_Flip_Bid_Model__c",  
    --     ("Estimated_ARV__c" * (1 - sat_assumptions.exit_costs_flip )) - ("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Rehab_Budget__c" + "Acquisition_Fees__c") AS "Projected_Flip_Profit__c",                                            
    --     "Projected_Flip_Profit__c" / IFF(("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Acquisition_Fees__c" + "Rehab_Budget__c") = 0, 1,("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Acquisition_Fees__c" + "Rehab_Budget__c") ) AS "Flip_Project_Return__c",
    --     "Flip_Project_Return__c" / ((("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" ) / 365) AS "Annualized_Flip_Return__c",   
      
    --     CASE WHEN "Max_Rental_Bid_Model__c" >= ("List_Price__c" * 0.90) THEN 
    --       'Green' 
    --     WHEN "Max_Rental_Bid_Model__c" >= ("List_Price__c" * 0.80) THEN 
    --       'Yellow'
    --     ELSE 
    --       'Red'
    --     END AS "Deal_Color__c",  
    --     CASE WHEN "Max_Flip_Bid_Model__c" > "Max_Rental_Bid_Model__c" THEN
    --       "Max_Flip_Bid_Model__c"
    --     ELSE
    --       "Max_Rental_Bid_Model__c"
    --     END AS "Max_Offer_Price__c",          
    --     NULL AS "Libor_Rate__c",
    --     NULL AS "Reprocess_Date__c",
    --     NVL(sat_assumptions.REHAB_MLS_PSF, 20) AS "Rehab_MLS_PSF__c",
    --     NVL(sat_assumptions.REHAB_AUCTION_PSF, 30) AS "Rehab_Auction_PSF__c",
    --     sat_assumptions.STATE_INSURANCE_RATE AS "State_Insurance_Rate__c",
    --     NVL(sat_assumptions.FLOOD_INSURANCE_RATE,0.0000) AS "Flood_Insurance_Rate__c",
    --     GREATEST(NVL(sat_swift.ETL_INSERTED_DATE, '01/01/1900'),NVL(sat_agent.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_hc_details.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_hc_ltv.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_assumptions.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_melissa.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_zillow.ETL_INSERTED_DATE, '01/01/1900')) AS "ETL_INSERTED_DATE"            
    --   FROM dv.hub_property hub
    --   JOIN dv.sat_property_swift sat_swift 
    --        ON hub.property_key = sat_swift.property_key
    --        AND sat_swift.is_current = true
    --   LEFT JOIN dv.link_agent_property link 
    --        ON sat_swift.PROPERTY_KEY = link.PROPERTY_KEY
    --   LEFT JOIN dv.HUB_AGENT hub_agent 
    --        ON hub_agent.AGENT_KEY = link.AGENT_KEY      
    --   LEFT JOIN dv.SAT_AGENT_SWIFT sat_agent 
    --        ON hub_agent.AGENT_KEY = sat_agent.AGENT_KEY      
    --        AND sat_agent.is_current = true        
    --   JOIN dv.sat_property_assumptions sat_assumptions 
    --        ON hub.property_key = sat_assumptions.property_key
    --        AND sat_assumptions.source_name = sat_swift.kl_source_name      
    --        AND sat_assumptions.is_current = true
    --   LEFT JOIN dv.sat_property_hc_details sat_hc_details 
    --        ON hub.property_key = sat_hc_details.property_key
    --        AND sat_hc_details.is_current = true
    --   LEFT JOIN dv.sat_property_hc_ltv sat_hc_ltv 
    --        ON hub.property_key = sat_hc_ltv.property_key
    --        AND sat_hc_ltv.is_current = true
    --   LEFT JOIN dv.sat_property_melissa_details sat_melissa 
    --        ON hub.property_key = sat_melissa.property_key
    --        AND sat_melissa.is_current = true
    --   LEFT JOIN dv.sat_property_zillow_details sat_zillow 
    --        ON hub.property_key = sat_zillow.property_key
    --        AND sat_zillow.is_current = true
      
    --   UNION ALL

    --   --****************  
    --   -- ONE OFF
    --   --****************  
    --   SELECT DISTINCT
    --     NULL AS "Id", --We will have two processes. This one will only insert so you do not pass the id.
    --     --false AS "IsDeleted", --DO NOT SEND COLUMN TO SF
    --     NULL AS "MasterRecordId", --NULL
    --     CASE WHEN NVL(sat_agent.LISTING_AGENT_NAME,'UNKNOWN') <> 'UNKNOWN' THEN
    --         CASE WHEN RTRIM(LTRIM(REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1)))) = '' THEN
    --             sat_agent.LISTING_AGENT_NAME
    --         ELSE
    --             REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1))
    --         END
    --     ELSE
    --         COALESCE(one_off.source_name, 'UNKNOWN')
    --     END AS "LastName",
    --     CASE WHEN NVL(sat_agent.LISTING_AGENT_NAME,'UNKNOWN') <> 'UNKNOWN' AND RTRIM(LTRIM(REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1)))) <> '' THEN
    --         SUBSTRING(sat_agent.LISTING_AGENT_NAME, 1, CHARINDEX(' ', sat_agent.LISTING_AGENT_NAME) - 1)
    --     ELSE
    --         NULL
    --     END AS "FirstName",           
    --     NULL AS "Salutation", --null
    --     NULL AS "MiddleName", --null
    --     NULL AS "Suffix", --null
    --     --'ETL Process Test' AS "Name",
    --     '0123h000000roX2AAI' AS "RecordTypeId", --Record Type Id Standard for One Off and HC
    --     NULL AS "Title", --NULL
    --     one_off.address || ' ' || one_off.city || ' ' || one_off.state_code || ' ' || CAST(one_off.zip AS STRING)  AS "Company",--concat with space the full address
    --     one_off.address AS "Street", --address of lead
    --     one_off.city AS "City", --city of lead
    --     one_off.state_code AS "State", --state of lead
    --     one_off.zip AS "PostalCode", -- zip of lead
    --     'USA' AS "Country", --Set to USA
    --     one_off.lat AS "Latitude", --TODO need to coalesce this with the google lat 
    --     one_off.long AS "Longitude",--TODO need to coalesce this with the google long 
    --     NULL AS "GeocodeAccuracy", --NULL
    --     CASE WHEN UPPER(sat_agent.listing_agent_phone) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_phone END AS "Phone", --NULL
    --     NULL AS "MobilePhone", --NULL
    --     IFF(RLIKE(CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, NULL) AS "Email",
    --     NULL AS "Website", --NULL
    --     NULL AS "PhotoUrl", --NULL
    --     NULL AS "LeadSource", --NULL
    --     'Underwriting' AS "Status", -- Status should be set to Underwriting
    --     NULL AS "Industry",--NULL
    --     NULL AS "Rating",--NULL
    --     NULL AS "NumberOfEmployees", --NULL
    --     '0053h000001nRi9AAE' AS "OwnerId", --SF SERVICE ACCOUNT OWNER ID
    --     NULL AS "IsConverted", --FALSE
    --     NULL AS "ConvertedDate", --NULL
    --     NULL AS "ConvertedAccountId", --NULL
    --     NULL AS "ConvertedContactId", --NULL
    --     NULL AS "ConvertedOpportunityId", --NULL
    --     true AS "IsUnreadByOwner", --TRUE
    --     --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "CreatedDate",--DO NOT SEND COLUMN TO SF
    --     --'0053h000001nRi9AAE' AS "CreatedById",--DO NOT SEND COLUMN TO SF
    --     --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastModifiedDate",--DO NOT SEND COLUMN TO SF
    --     --'0053h000001nRi9AAE' AS "LastModifiedById",--DO NOT SEND COLUMN TO SF
    --     NULL AS "SystemModstamp", --NULL
    --     NULL AS "LastActivityDate", --NULL
    --     --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastViewedDate",--DO NOT SEND COLUMN TO SF
    --     --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastReferencedDate",--DO NOT SEND COLUMN TO SF
    --     NULL AS "Jigsaw", --NULL
    --     NULL AS "JigsawContactId", --NULL
    --     NULL AS "EmailBouncedReason", --NULL
    --     NULL AS "EmailBouncedDate", --NULL
    --     one_off.source_type AS "Type__c", --one_off.source_type AS "Type__c", 
    --     one_off.deal_type AS "Subtype__c", 
    --     hub.property_key AS "Unique_ID__c",
    --     one_off.bedrooms AS "Beds__c",
    --     one_off.bathrooms AS "Baths__c",
    --     NULL AS "Additional_Seller_First_Name__c", --ONE OFF is null
    --     NULL AS "Additional_Seller_Last_Name__c",  
    --     NULL AS "Additional_Seller_First_Name_2__c",
    --     NULL AS "Additional_Seller_Last_Name_2__c",
    --     NVL(SUBSTRING(sat_agent.LISTING_AGENT_NAME, 1, CHARINDEX(' ', sat_agent.LISTING_AGENT_NAME) - 1), 'Unknown') AS "Additional_Broker_First_Name__c", 
    --     NVL(REVERSE(SUBSTRING(REVERSE(sat_agent.LISTING_AGENT_NAME), 1, CHARINDEX(' ', REVERSE(sat_agent.LISTING_AGENT_NAME)) - 1)), 'Unknown') AS "Additional_Broker_Last_Name__c",
    --     one_off.kl_source AS "Lead_Source__c",
    --     (NVL(sat_hc_details.V_PRICE_MEAN, 0) + NVL(sat_zillow.zestimate, 0) + NVL(sat_melissa.estimatedvalue_estimatedvalue,0)) / CASE WHEN (NVL(sat_hc_details.V_PRICE_MEAN, 0) + NVL(sat_zillow.zestimate, 0) + NVL(sat_melissa.estimatedvalue_estimatedvalue,0)) = 0 THEN 1 ELSE (iff(sat_melissa.estimatedvalue_estimatedvalue > 0, 1, 0) + iff(sat_hc_details.V_PRICE_MEAN > 0, 1, 0) + iff(sat_zillow.zestimate > 0, 1, 0)) END AS "Estimated_ARV__c",
    --     NULL AS "Estimated_As_Is_Value__c",   
    --     NVL(REPLACE(REPLACE(one_off.hoa_fee, '$', ''), ',', ''), 0) * NVL(sat_assumptions.HOA_MULTIPLIER, 0) AS "Estimated_HOA__c",
    --     NULL AS "Initial_Bid_Price__c",
    --     NULL AS "Counter_Offer_Price__c",
    --     NULL AS "Best_and_Final_Price__c",
    --     NULL AS "Title_Company__c",
    --     one_off.pin AS "Parcel_PIN__c",
    --     one_off.year_built AS "Year_Built__c",
    --     NVL(REPLACE(one_off.square_footage, ',', ''), 900) AS "Square_Footage__c",   
    --     one_off.occupancy_v_o AS "Tenanted_Yes_No__c",
    --     'Vacant' AS "Owner_Occupied_Yes_No__c", --Assume Vacant
    --     0 AS "Earnest_Money__c",
    --     0 AS "Credit_at_Closing__c",
    --     NULL AS "Title_Diligence_Objection_Date__c",
    --     NULL AS "Inspection_Diligence_Objection_Date__c",
    --     NULL AS "Survey_Diligence_Objection_Date__c",
    --     NULL AS "Contract_Expiration_Date__c",
    --     NULL AS "Closing_Date__c",
    --     NULL AS "Pre_Opportunity_Offer_Amount__c",
    --     NULL AS "Landing_URL__c",
    --     NULL AS "Referral_URL__c",
    --     NULL AS "Swift_Fee__c",
    --     sat_hc_ltv.TOTAL_LIEN AS "Debt__c",
    --     NULL AS "Rent_Comp_1__c",
    --     NULL AS "Rent_Comp_1_Comments__c",
    --     NULL AS "Rent_Comp_2__c",
    --     NULL AS "Rent_Comp_2_Comments__c",
    --     NULL AS "Rent_Comp_3__c",
    --     NULL AS "Rent_Comp_3_Comments__c",
    --     NULL AS "Rent_Input__c",
    --     NULL AS "Value_Comp_1__c",
    --     NULL AS "Value_Comp_1_Comments__c",
    --     NULL AS "Value_Comp_2__c",
    --     NULL AS "Value_Comp_2_Comments__c",
    --     NULL AS "Value_Comp_3__c",
    --     NULL AS "Value_Comp_3_Comments__c",
    --     NULL AS "Value_Input__c",
    --     sat_zillow.zestimate AS "Zestimate__c",
    --     sat_hc_details.V_PRICE_MEAN AS "House_Canary_Value__c", --ltv property_value_mean
    --     sat_melissa.estimatedvalue_estimatedvalue AS "Melissa_Value__c",
    --     sat_zillow.rental_zestimate AS "Zillow_Rent__c",
    --     sat_hc_details.rv_price_mean AS "House_Canary_Rent__c",
    --     NULL AS "Construction_Estimate__c",
    --     REPLACE(REPLACE(one_off.list_price, '$', ''), ',', '') AS "List_Price__c",
    --     CASE WHEN NVL("List_Price__c", 0) * 0.9 > NVL("Melissa_Value__c", 0) then 
    --        NVL("List_Price__c", 0) * 0.9
    --     ELSE 
    --        NVL("Melissa_Value__c", 0) * 0.9
    --     END * NVL(sat_assumptions.county_avg, sat_assumptions.state_tax_rate) AS "Estimated_Taxes__c",    
    --     NULL AS "Approval_Comments__c",
    --     NULL AS "Reject_Reason__c",
    --     sat_zillow.zillowurl AS "Zillow_Link__c",
    --     REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(CONCAT('https://pexp.housecanary.com/search?address_slug=', REPLACE(one_off.street_number || ' ' || one_off.street_name || ' ' || one_off.city || ' ' || one_off.state_code || ' ' || CAST(one_off.zip AS STRING), ' ', '-'), '&street_address=', REPLACE(one_off.street_number || ' ' || one_off.street_name, ' ', '%20'), '&zipcode=', CAST(one_off.zip AS STRING) ), 'Road', 'Rd'), 'Avenue', 'Ave'), 'Street', 'St'),'Lane', 'LN'), 'Trail', 'Trl'), 'Circle', 'Cir'), 'Place', 'PL'), 'Court', 'Ct'), 'Drive', 'Dr'), 'Northeast', 'NE'), 'Northwest', 'NW'), 'Southeast', 'SE'), 'southwest', 'southwest'), 'North', 'N'), 'South', 'S'), 'West', 'W'), 'East', 'E'), ',', '')  AS "House_Canary_Link__c", --235%20Krause%20Ave%20W/55328/Delano/MN/45.027752/-93.801094?listing_id=5620196&listing_source=385)
    --     CONCAT('https://www.google.com/maps/place/', one_off.address || ' ' || one_off.city || ' ' || one_off.state_code || ' ' || CAST(one_off.zip AS STRING)) AS "Google_Search_Link__c",
    --     NULL AS "Offer_ARV__c",
    --     NULL AS "Dual_Track__c",
    --     NULL AS "Restricted_Source__c",
    --     CASE WHEN (NVL(sat_zillow.rental_zestimate,0) = 0 AND (NVL(sat_hc_details.rv_price_mean,0) > 0)) THEN -- No Zillow, yes HC
	-- 		CASE WHEN (NVL(sat_hc_details.rv_price_mean,0) / (sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME / 3)) <= 1 THEN sat_hc_details.rv_price_mean -- Compare HC Rent to AMI Rent. If less, use it.
	-- 		ELSE sat_hc_details.rv_price_lwr END -- If HC Rent > AMI Rent, use HC Rent Lower.
	-- 	WHEN (NVL(sat_zillow.rental_zestimate,0) > 0 AND (NVL(sat_hc_details.rv_price_mean,0) > 0)) -- Both populated
	-- 		THEN (sat_zillow.rental_zestimate + sat_hc_details.rv_price_mean) / 2 -- The logic here is to try and compare the two numbers and see if they are within the HC Z Rent Basis number (15%). Because if not then it just goes to the 'Use Zillow'
	-- 	WHEN (NVL(sat_zillow.rental_zestimate,0) > 0 AND (NVL(sat_hc_details.rv_price_mean,0) = 0)) THEN-- Yes Zillow, no HC
	-- 		CASE WHEN ((sat_zillow.rental_zestimate * (1 + sat_assumptions.ZILLOW_PREMIUM)) > (sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME / 3)) THEN sat_zillow.rental_zestimate -- compare z rent with premium to census tract
	-- 		ELSE (sat_zillow.rental_zestimate * (1 + sat_assumptions.ZILLOW_PREMIUM)) END
	-- 	ELSE 950 -- default to 950
	-- 	END AS "Estimated_Rent__c",      
    --      "Estimated_Rent__c" * 12 AS "Gross_Rent__c",
    --     "Gross_Rent__c" * (NVL(sat_assumptions.vacancy, .04) + nvl(sat_assumptions.bad_debt, .01)) AS "Bad_Debt_and_Vacancy__c",         
    --     "Gross_Rent__c" - "Bad_Debt_and_Vacancy__c" AS "Estimated_Gross_Income__c",
    --     "Estimated_Gross_Income__c" * sat_assumptions.prop_mgmt AS "Property_Management_Fee__c",
    --     "Estimated_Rent__c" * (sat_assumptions.lease_fee) + 250 * (sat_assumptions.lease_fee) + 250 AS "Leasing_Fee__c",
    --     ((CASE WHEN 900 > NVL("Square_Footage__c", 0) THEN 900 ELSE "Square_Footage__c" end * 75) + "Estimated_Gross_Income__c") * (COALESCE(sat_assumptions.MSA_RATE,sat_assumptions.state_insurance_rate, 0) + NVL(sat_assumptions.FLOOD_INSURANCE_RATE,0)) / 100 + 125 AS "Insurance__c",
    --     NULL AS "Cap_Rate__c",    
    --     NULL AS "Portfolio__c",
    --     IFF(RLIKE(CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, NULL) AS "Additional_Broker_Email__c",
    --     NULL AS "Additional_Seller_Email__c",
    --     NULL AS "Additional_Seller_Email_2__c",
    --     IFF(RLIKE(CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, NULL) AS "Primary_Contact_Email__c",      
    --     NULL AS "Title_Email__c",
    --     sat_agent.listing_agent_phone AS "Additional_Broker_Phone__c",
    --     NULL AS "Additional_Seller_Phone__c",
    --     NULL AS "Additional_Seller_Phone_2__c",
    --     CASE WHEN UPPER(sat_agent.listing_agent_phone) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_phone END AS "Primary_Contact_Phone__c",
    --     NULL AS "Ready_for_Offer__c",
    --     one_off.county AS "County__c",
    --     NULL AS "opportunityflag__c",
    --     NULL AS "State__c", --Set to null per Anand via 7/23
    --     NULL AS "Address__c", --Set to null per Anand via 7/23
    --     NULL AS "Zip__c", --Set to null per Anand via 7/23
    --     NULL AS "City__c", --Set to null per Anand via 7/23
    --     NULL AS "stateformula__c",
    --     NULL AS "Zipformula__c",
    --     NULL AS "City_Formula__c",
    --     NVL(one_off.msa, sat_hc_details.CENSUS_MSA_NAME) AS "MSA__c", ----one_off.msa is a string for one off. need to see if this is the right mapping
    --     TRY_TO_DATE(one_off.lease_end_date) AS "In_Place_Lease_End_Date__c",
    --     TRY_TO_NUMBER(REPLACE(REPLACE(one_off.rent_monthly_in_place, ',', ''), '$', '')) AS "In_Place_Rent__c",      
    --     dateadd(day, 30, CURRENT_DATE) AS "Projected_Acquisition_Date__c", --30 days after the lead date
    --     sat_assumptions.dom_flip AS "Days_on_Market_Flip__c",
    --     sat_assumptions.dom_rent AS "Days_on_Market_Rent__c",
    --     sat_assumptions.m_t AS "Marketing_And_Tech__c",
    --     CASE WHEN one_off.source_type like '%Auction%' THEN 
    --         sat_assumptions.Auction
    --     ELSE 
    --         sat_assumptions.Traditional      
    --     END AS "Acquisition_Fees__c",
    --     "Square_Footage__c" * (CASE WHEN "Type__c" like 'Auction' then NVL(sat_assumptions.REHAB_AUCTION_PSF, 30) ELSE NVL(sat_assumptions.REHAB_MLS_PSF, 20) END) AS "Rehab_Budget__c",
    --     CASE WHEN (("Rehab_Budget__c" / 1000) + 7) >= 21 THEN
    --         DATEADD(DAY, 21, "Projected_Acquisition_Date__c")
    --     ELSE
    --         DATEADD(DAY, TO_NUMBER((("Rehab_Budget__c" / 1000) + 7)), "Projected_Acquisition_Date__c")
    --     END AS "Projected_List_Date__c",       
    --     sat_zillow.zpid AS "Zillow_ID__c",
    --     sat_hc_details.assessment_tax_amount AS "House_Canary_Taxes__c",
    --     sat_zillow.offmarket_zestimate AS "Off_Market_Zestimate__c", 
    --     NULL AS "Blind_House_Canary_AVM__c",
    --     sat_zillow.lower AS "Zestimate_Low__c",
    --     sat_zillow.upper AS "Zestimate_High__c",
    --     sat_hc_details.v_price_lower AS "House_Canary_Value_Low__c",
    --     sat_hc_details.v_price_upper AS "House_Canary_Value_High__c",
    --     sat_zillow.rental_lower AS "Zillow_Rent_Low__c",
    --     sat_zillow.rental_upper AS "Zillow_Rent_High__c",
    --     sat_hc_details.rv_price_lwr AS "House_Canary_Rent_Low__c", --Rental Value Price Lower
    --     sat_hc_details.rv_price_upr AS "House_Canary_Rent_High__c",--Rental Value Price Upper
    --     sat_assumptions.r_m AS "Repairs_and_Maintenance__c",
    --     sat_assumptions.turn AS "Turn__c",
    --     sat_assumptions.capex AS "CapEx__c",
    --     NULL AS "Tax_Input__c",
    --     NULL AS "HOA_Input_Annual__c",
    --     NULL AS "Public_Remarks__c",
    --     NULL AS "Private_Remarks__c",
    --     sat_agent.listing_office_name AS "Broker_Company__c", --NULL
    --     sat_agent.listing_agent_phone AS "Broker_Phone__c",
    --     NULL AS "Seller_Phone__c", --null for one off
    --     one_off.portfolio_tag AS "Deal_Name_Portfolio_Tag__c",
    --     "Rehab_Budget__c" * sat_assumptions.rehab_fee AS "Rehab_Fee__c", 
    --     NULL AS "Projected_Sale_Date__c",
    --     NULL AS "Projected_Lease_Date__c",
    --     (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c") / 365 * (sat_assumptions.ANNUAL_VACANT_UTILITIES + "Insurance__c" + "Estimated_HOA__c" + "Estimated_Taxes__c") AS "Holding_Costs_Flip__c",        
    --     (("Projected_List_Date__c" + "Days_on_Market_Rent__c") - "Projected_Acquisition_Date__c") / 365 * (sat_assumptions.ANNUAL_VACANT_UTILITIES + "Insurance__c" + "Estimated_HOA__c" + "Estimated_Taxes__c") AS "Holding_Costs_Rent__c",
    --     "Holding_Costs_Flip__c" + "Rehab_Budget__c" + "Acquisition_Fees__c" + "List_Price__c" AS "Cost_Basis_Flip__c",        
    --     "List_Price__c" + "Marketing_And_Tech__c" + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c" AS "Cost_Basis_Rent__c",
    --     NULL AS "Max_Bid_of_List_Price__c",
    --     NULL AS "Unlevered_IRR__c",
    --     sat_assumptions.ami_median_income_households AS "Area_Median_Income__c",
    --     TRY_TO_NUMERIC("Area_Median_Income__c") / 36 AS "Area_Median_Income_Rent__c",
    --     NULL AS "AMI_Rent_Variance__c",
    --     sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME AS "Census_Tract_Income__c",
    --     ("Census_Tract_Income__c"/3) / 12 AS "Census_Tract_Rent__c",
    --     NULL AS "Zillow_Standard_Deviation__c",
    --     NULL AS "House_Canary_Standard_Deviation__c",-- 7/24 took out sat_hc_ltv.fsd because it is a calculated field.
    --     NULL AS "AVM_Standard_Deviation__c",
    --     NULL AS "Zillow_Rent_Standard_Deviation__c",
    --     NULL AS "House_Canary_Rent_Std_Dev__c", --7/24 took out sat_hc_details.rv_fsd because it is a calculated field??
    --     NULL AS "Rent_AVM_Standard_Deviation__c",
    --     NULL AS "AVM_Variance_Check__c",
    --     sat_hc_details.flood_zone AS "Flood_Zone__c",
    --     sat_hc_details.property_number_of_bedrooms AS "House_Canary_Beds__c",
    --     sat_hc_details.property_total_bath_count AS "House_Canary_Baths__c",
    --     sat_hc_details.property_sqft AS "House_Canary_Square_Feet__c",
    --     sat_hc_details.property_year_built AS "House_Canary_Year_Built__c",
    --     sat_melissa.INTROOMINFO_BEDROOMSCOUNT AS "Assessment_Beds__c",
    --     sat_melissa.INTROOMINFO_BATHCOUNT + (sat_melissa.INTROOMINFO_PARTIALBATHCOUNT * .5) AS "Assessment_Baths__c",
    --     sat_melissa.propertysize_areabuilding AS "Assessment_Square_Feet__c",
    --     sat_melissa.PROPERTYUSEINFO_YEARBUILT AS "Assessment_Year_Built__c",
    --     sat_hc_details.census_tract AS "House_Canary_Census_Tract__c",
    --     SUBSTR(sat_hc_details.census_tract, 1, 2) AS "State_Code__c",
    --     SUBSTR(sat_hc_details.census_tract, 3, 3) AS "County_Code__c",
    --     SUBSTR(sat_hc_details.census_tract, 6) AS "Census_Tract_Code__c",
    --     sat_hc_ltv.total_lien AS "House_Canary_Debt__c",
    --     sat_hc_details.property_site_area_acres AS "Lot_Size__c",
    --     NULL AS "Equity_Contribution__c",
    --     NULL AS "Loan_Amount_Warehouse__c",
    --     NULL AS "Loan_Amount_Securitization__c",
    --     NULL AS "Loan_Refinance__c",
    --     NULL AS "Interest_Expense_Rent__c",
    --     NULL AS "Cash_Flow__c",
    --     NULL AS "Total_Days_2020__c",--DATEDIFF(DAY, dateadd(day, 30, TO_DATE('2020-07-21')), LAST_DAY(TO_DATE('2020-01-01'), 'year')) AS "Total_Days_2020__c",
    --     NULL AS "Lease_Days_2020__c",
    --     NULL AS "First_Loan_Payment_Warehouse__c",
    --     NULL AS "First_Loan_Payment_Securitization__c",
    --     NULL AS "Exit_Value__c",
    --     NULL AS "Year_1_Taxes__c",
    --     NULL AS "Year_2_Taxes__c",
    --     NULL AS "Year_3_Taxes__c",
    --     NULL AS "Year_4_Taxes__c",
    --     NULL AS "Year_5_Taxes__c",
    --     NULL AS "Year_6_Taxes__c",
    --     NULL AS "Year_1_Revenue__c",
    --     NULL AS "Year_2_Revenue__c",
    --     NULL AS "Year_3_Revenue__c",
    --     NULL AS "Year_4_Revenue__c",
    --     NULL AS "Year_5_Revenue__c",
    --     NULL AS "Year_1_Expenses__c",
    --     NULL AS "Year_2_Expenses__c",
    --     NULL AS "Year_3_Expenses__c",
    --     NULL AS "Year_4_Expenses__c",
    --     NULL AS "Year_5_Expenses__c",
    --     NULL AS "Year_1_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_2_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_3_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_4_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_5_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_1_Interest_Warehouse__c",
    --     NULL AS "Year_2_Interest_Warehouse__c",
    --     NULL AS "Year_3_Interest_Warehouse__c",
    --     NULL AS "Year_4_Interest_Warehouse__c",
    --     NULL AS "Year_5_Interest_Warehouse__c",
    --     NULL AS "Year_1_Interest_Securitization__c",
    --     NULL AS "Year_2_Interest_Securitization__c",
    --     NULL AS "Year_3_Interest_Securitization__c",
    --     NULL AS "Year_4_Interest_Securitization__c",
    --     NULL AS "Year_5_Interest_Securitization__c",
    --     NULL AS "Levered_Equity__c",
    --     NULL AS "Year_1_Levered_Cash_Flow__c",
    --     NULL AS "Year_2_Levered_Cash_Flow__c",
    --     NULL AS "Year_3_Levered_Cash_Flow__c",
    --     NULL AS "Year_4_Levered_Cash_Flow__c",
    --     NULL AS "Year_5_Levered_Cash_Flow__c",
    --     NULL AS "Exit_Value_HPA_Adjusted_ARV__c",
    --     NULL AS "Exit_Value_Cap_Rate__c",
    --     NULL AS "P_I_Payment_Warehouse__c",
    --     NULL AS "P_I_Payment_Securitization__c",
    --     NULL AS "Equity_Multiple__c",
    --     NULL AS "Start_Date__c",
    --     NULL AS "End_of_Period_1__c",
    --     NULL AS "End_of_Period_2__c",
    --     NULL AS "End_of_Period_3__c",
    --     NULL AS "End_of_Period_4__c",
    --     NULL AS "End_of_Period_5__c",
    --     sat_melissa.TAX_ASSESSEDVALUETOTAL AS "Assessed_Value__c",
    --     NULL AS "AddressFormula__c",
    --     NULL AS "External_ID_1__c",
    --     NULL AS "External_ID_2__c",
    --     NULL AS "External_ID_3__c",
    --     REPLACE(one_off.original_address, '-', ' ') AS "Raw_Address__c",
    --     sat_assumptions.rehab_fee AS "Rehab_Fee_Percent__c",
    --     sat_assumptions.annual_vacant_utilities AS "Annual_Vacant_Utilities__c",
    --     sat_assumptions.interest_expense_flip AS "Interest_Expense_Flip_Percent__c",
    --     sat_assumptions.interest_expense_rent AS "Interest_Expense_Rent_Percent__c",
    --     sat_assumptions.required_flip_profit AS "Required_Flip_Profit__c",
    --     sat_assumptions.max_offer_to_list AS "Max_Offer_To_List__c",
    --     sat_assumptions.expense_growth AS "Expense_Growth__c",
    --     sat_assumptions.rent_growth AS "Rent_Growth__c",
    --     sat_assumptions.projected_hpa AS "Projected_HPA__c",
    --     sat_assumptions.interest_rate_spread AS "Interest_Rate_Spread__c",
    --     sat_assumptions.vacancy AS "Vacancy_Loss_Percent__c",
    --     sat_assumptions.bad_debt AS "Bad_Debt_Percent__c",
    --     sat_assumptions.prop_mgmt AS "Property_Management_Fee_Percent__c",
    --     sat_assumptions.lease_fee AS "Leasing_Fee_Percent__c",
    --     sat_assumptions.ltv_underwriting AS "LTV_Underwriting__c",
    --     sat_assumptions.ltv_securitization AS "LTV_Securitization__c",
    --     sat_assumptions.initial_vac AS "Initial_Vacancy__c",
    --     sat_assumptions.hold AS "Hold__c",
    --     sat_assumptions.exit_cap AS "Assumed_Exit_Cap__c",
    --     sat_assumptions.req_cap_rate AS "Required_Cap_Rate_Newer__c",
    --     NULL AS "Required_Cap_Rate_Older__c",
    --     sat_assumptions.req_discount AS "Required_Discount__c",
    --     sat_assumptions.exit_costs_flip AS "Exit_Costs_Flip__c",
    --     sat_assumptions.exit_costs_rent AS "Exit_Costs_Rental__c",
    --     sat_assumptions.loan_fees AS "Loan_Fees__c",
    --     sat_assumptions.pre_secur_period AS "Pre_Secur_Period__c",
    --     sat_assumptions.i_o_period_mnths AS "I_O_Period_Months__c",
    --     sat_assumptions.amortization_mths AS "Amortization_Months__c",
    --     "Estimated_Gross_Income__c" - ("Property_Management_Fee__c" + "Leasing_Fee__c" + "Insurance__c" + "Estimated_Taxes__c" + "Estimated_HOA__c" + "Repairs_and_Maintenance__c" + "CapEx__c" + "Turn__c") AS "Net_Operating_Income__c", 
    --     "List_Price__c" + 800 + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c" AS "Basis__c", 
    --     CASE WHEN ("Net_Operating_Income__c" / "Required_Cap_Rate_Newer__c"   - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") ) < ("Estimated_ARV__c" * (1 - "Required_Discount__c" ) - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") ) THEN          
    --         ("Net_Operating_Income__c" / "Required_Cap_Rate_Newer__c"   - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") )
    --     ELSE 
    --         ("Estimated_ARV__c" * (1 - "Required_Discount__c" ) - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") )
    --     END AS "Max_Rental_Bid_Model__c",
    --     1 - (("Max_Rental_Bid_Model__c" + 800 + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c"  ) / (CASE WHEN "Estimated_ARV__c" = 0 THEN NULL ELSE "Estimated_ARV__c" END) ) AS "Discount_at_Max_Bid__c",
    --     CASE WHEN ("Estimated_ARV__c" * (1 - 0.05)) /(1 + ((0.20 / 365) * (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" )) ) - ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c") > ("Estimated_ARV__c" * (1 - 0.05)) -  ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c" + "Required_Flip_Profit__c" ) THEN
    --         ("Estimated_ARV__c" * (1 - 0.05)) /(1 + ((0.20 / 365) * (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" ))) - ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c")           
    --     ELSE
    --         ("Estimated_ARV__c" * (1 - 0.05)) -  ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c" + "Required_Flip_Profit__c" )
    --     END AS "Max_Flip_Bid_Model__c",  
    --     ("Estimated_ARV__c" * (1 - sat_assumptions.exit_costs_flip )) - ("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Rehab_Budget__c" + "Acquisition_Fees__c") AS "Projected_Flip_Profit__c",                                            
    --     "Projected_Flip_Profit__c" / IFF(("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Acquisition_Fees__c" + "Rehab_Budget__c") = 0, 1,("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Acquisition_Fees__c" + "Rehab_Budget__c") ) AS "Flip_Project_Return__c",
    --     "Flip_Project_Return__c" / ((("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" ) / 365) AS "Annualized_Flip_Return__c", 
    --     CASE WHEN "Max_Rental_Bid_Model__c" >= ("List_Price__c" * 0.90) THEN 
    --       'Green' 
    --     WHEN "Max_Rental_Bid_Model__c" >= ("List_Price__c" * 0.80) THEN 
    --       'Yellow'
    --     ELSE 
    --       'Red'
    --     END AS "Deal_Color__c",  
    --     CASE WHEN "Max_Flip_Bid_Model__c" > "Max_Rental_Bid_Model__c" THEN
    --       "Max_Flip_Bid_Model__c"
    --     ELSE
    --       "Max_Rental_Bid_Model__c"
    --     END AS "Max_Offer_Price__c",          
    --     NULL AS "Libor_Rate__c",
    --     NULL AS "Reprocess_Date__c",
    --     NVL(sat_assumptions.REHAB_MLS_PSF, 20) AS "Rehab_MLS_PSF__c",
    --     NVL(sat_assumptions.REHAB_AUCTION_PSF, 30) AS "Rehab_Auction_PSF__c",
    --     sat_assumptions.STATE_INSURANCE_RATE AS "State_Insurance_Rate__c",
    --     NVL(sat_assumptions.FLOOD_INSURANCE_RATE,0.0000) AS "Flood_Insurance_Rate__c",
    --     GREATEST(NVL(one_off.ETL_INSERTED_DATE, '01/01/1900'),NVL(sat_agent.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_hc_details.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_hc_ltv.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_assumptions.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_melissa.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_zillow.ETL_INSERTED_DATE, '01/01/1900')) AS "ETL_INSERTED_DATE"            
    --   FROM dv.hub_property hub
    --   JOIN dv.sat_property_one_off one_off 
    --        ON hub.property_key = one_off.property_key
    --        AND one_off.is_current = true
    --   LEFT JOIN dv.link_agent_property link 
    --        ON one_off.PROPERTY_KEY = link.PROPERTY_KEY
    --   LEFT JOIN dv.HUB_AGENT hub_agent 
    --        ON hub_agent.AGENT_KEY = link.AGENT_KEY      
    --   LEFT JOIN dv.SAT_AGENT_ONE_OFF sat_agent 
    --        ON hub_agent.AGENT_KEY = sat_agent.AGENT_KEY      
    --        AND sat_agent.is_current = true         
    --   LEFT JOIN dv.sat_property_hc_details sat_hc_details 
    --        ON hub.property_key = sat_hc_details.property_key
    --        AND sat_hc_details.is_current = true   
    --   LEFT JOIN dv.sat_property_hc_ltv sat_hc_ltv 
    --        ON hub.property_key = sat_hc_ltv.property_key
    --        AND sat_hc_ltv.is_current = true
    --   JOIN dv.sat_property_assumptions sat_assumptions 
    --        ON hub.property_key = sat_assumptions.property_key
    --        AND sat_assumptions.is_current = true
    --   LEFT JOIN dv.sat_property_melissa_details sat_melissa 
    --        ON hub.property_key = sat_melissa.property_key
    --        AND sat_melissa.is_current = true
    --   LEFT JOIN dv.sat_property_zillow_details sat_zillow 
    --        ON hub.property_key = sat_zillow.property_key
    --        AND sat_zillow.is_current = true
      
      --DUMMY ROW to get around upsert issue
      UNION ALL   
      
      SELECT 
        NULL AS "Id", 
        NULL AS "MasterRecordId", --NULL           
        'SVC_DATASERVICES (DO NOT DELETE)' AS "LastName",
        NULL AS "FirstName",             
        NULL AS "Salutation", --null
        NULL AS "MiddleName", --null
        NULL AS "Suffix", --null
        --'ETL Process Test' AS "Name",
        '0123h000000roX2AAI' AS "RecordTypeId", --Record Type Id Standard for One Off and HC
        NULL AS "Title", --NULL
        'SVC_DATASERVICES (DO NOT DELETE)'  AS "Company",--concat with space the full address
        'N/A'  AS "Street", --address of lead
        'N/A' AS "City", --city of lead
        'N/A' AS "State", --state of lead
        '00000' AS "PostalCode", -- zip of lead
        'USA' AS "Country", --Set to USA
        '-1' AS "Latitude", --TODO need to coalesce this with the google lat 
        '-1' AS "Longitude",--TODO need to coalesce this with the google long 
        NULL AS "GeocodeAccuracy", --NULL
        NULL AS "Phone", --NULL
        NULL AS "MobilePhone", --NULL
        NULL AS "Email", --NULL
        NULL AS "Website", --NULL
        NULL AS "PhotoUrl", --NULL
        NULL AS "LeadSource", --NULL
        'Underwriting' AS "Status", -- Status should be set to Underwriting
        NULL AS "Industry",--NULL
        NULL AS "Rating",--NULL
        NULL AS "NumberOfEmployees", --NULL
        '0053h000001nRi9AAE' AS "OwnerId", --SF SERVICE ACCOUNT OWNER ID
        NULL AS "IsConverted", --FALSE
        NULL AS "ConvertedDate", --NULL
        NULL AS "ConvertedAccountId", --NULL
        NULL AS "ConvertedContactId", --NULL
        NULL AS "ConvertedOpportunityId", --NULL
        true AS "IsUnreadByOwner", --TRUE
        NULL AS "SystemModstamp", --NULL
        NULL AS "LastActivityDate", --NULL
        NULL AS "Jigsaw", --NULL
        NULL AS "JigsawContactId", --NULL
        NULL AS "EmailBouncedReason", --NULL
        NULL AS "EmailBouncedDate", --NULL
        'MLS' AS "Type__c", --MLS for House Canary
        'Single Property' AS "Subtype__c", -- sat_hc_details.property_type
        '-1' AS "Unique_ID__c",
        NULL AS "Beds__c",
        NULL AS "Baths__c",
        NULL AS "Additional_Seller_First_Name__c",
        NULL AS "Additional_Seller_Last_Name__c",  
        NULL AS "Additional_Seller_First_Name_2__c",
        NULL AS "Additional_Seller_Last_Name_2__c",
        NULL AS "Additional_Broker_First_Name__c", 
        NULL AS "Additional_Broker_Last_Name__c",
        'N/A' AS "Lead_Source__c",     
        '-1' AS "Estimated_ARV__c",
        NULL AS "Estimated_As_Is_Value__c",
        '-1' AS "Estimated_HOA__c",
        NULL AS "Initial_Bid_Price__c",
        NULL AS "Counter_Offer_Price__c",
        NULL AS "Best_and_Final_Price__c",
        NULL AS "Title_Company__c",
        NULL AS "Parcel_PIN__c",
        NULL AS "Year_Built__c",
        900 AS "Square_Footage__c",
        NULL AS "Tenanted_Yes_No__c",
        'Vacant' AS "Owner_Occupied_Yes_No__c", --Assume Vacant
        '-1' AS "Earnest_Money__c",
        '-1' AS "Credit_at_Closing__c",
        NULL AS "Title_Diligence_Objection_Date__c",
        NULL AS "Inspection_Diligence_Objection_Date__c",
        NULL AS "Survey_Diligence_Objection_Date__c",
        NULL AS "Contract_Expiration_Date__c",
        NULL AS "Closing_Date__c",
        NULL AS "Pre_Opportunity_Offer_Amount__c",
        NULL AS "Landing_URL__c",
        NULL AS "Referral_URL__c",
        NULL AS "Swift_Fee__c",
        NULL AS "Debt__c",
        NULL AS "Rent_Comp_1__c",
        NULL AS "Rent_Comp_1_Comments__c",
        NULL AS "Rent_Comp_2__c",
        NULL AS "Rent_Comp_2_Comments__c",
        NULL AS "Rent_Comp_3__c",
        NULL AS "Rent_Comp_3_Comments__c",
        NULL AS "Rent_Input__c",
        NULL AS "Value_Comp_1__c",
        NULL AS "Value_Comp_1_Comments__c",
        NULL AS "Value_Comp_2__c",
        NULL AS "Value_Comp_2_Comments__c",
        NULL AS "Value_Comp_3__c",
        NULL AS "Value_Comp_3_Comments__c",
        NULL AS "Value_Input__c",       
        '-1' AS "Zestimate__c",
        '-1' AS "House_Canary_Value__c", --ltv property_value_mean
        '-1' AS "Melissa_Value__c",
        '-1' AS "Zillow_Rent__c",
        '-1' AS "House_Canary_Rent__c",
        NULL AS "Construction_Estimate__c",
        '-1' AS "List_Price__c",
        '-1' AS "Estimated_Taxes__c",          
        NULL AS "Approval_Comments__c",
        NULL AS "Reject_Reason__c",
        NULL AS "Zillow_Link__c",
        NULL AS "House_Canary_Link__c",
        NULL AS "Google_Search_Link__c",
        NULL AS "Offer_ARV__c",
        NULL AS "Dual_Track__c",
        NULL AS "Restricted_Source__c",
        '-1' AS "Estimated_Rent__c",      
        '-1' AS "Gross_Rent__c",
        '-1' AS "Bad_Debt_and_Vacancy__c",         
        '-1' AS "Estimated_Gross_Income__c",
        '-1' AS "Property_Management_Fee__c",
        '-1' AS "Leasing_Fee__c",
        '-1' AS "Insurance__c",
        NULL AS "Cap_Rate__c",   
        NULL AS "Portfolio__c",
        NULL AS "Additional_Broker_Email__c",
        NULL AS "Additional_Seller_Email__c",
        NULL AS "Additional_Seller_Email_2__c",
        NULL AS "Primary_Contact_Email__c",      
        NULL AS "Title_Email__c",
        NULL AS "Additional_Broker_Phone__c",
        NULL AS "Additional_Seller_Phone__c",
        NULL AS "Additional_Seller_Phone_2__c",
        NULL AS "Primary_Contact_Phone__c",
        NULL AS "Ready_for_Offer__c",
        NULL AS "County__c",
        NULL AS "opportunityflag__c",
        NULL AS "State__c", --Set to null per Anand via 7/23
        NULL AS "Address__c", --Set to null per Anand via 7/23
        NULL AS "Zip__c", --Set to null per Anand via 7/23
        NULL AS "City__c", --Set to null per Anand via 7/23
        NULL AS "stateformula__c",
        NULL AS "Zipformula__c",
        NULL AS "City_Formula__c",
        NULL AS "MSA__c",
        NULL AS "In_Place_Lease_End_Date__c", -- NULL for house canary
        NULL AS "In_Place_Rent__c", -- NULL for HOUSE Canary            
        dateadd(day, 30, CURRENT_DATE) AS "Projected_Acquisition_Date__c", --30 days after the lead date
        '-1' AS "Days_on_Market_Flip__c",
        '-1' AS "Days_on_Market_Rent__c",
        '-1' AS "Marketing_And_Tech__c",
        '-1' AS "Acquisition_Fees__c",
        '-1' AS "Rehab_Budget__c",
        NULL AS "Projected_List_Date__c",     
        '-1' AS "Zillow_ID__c",
        '-1' AS "House_Canary_Taxes__c",
        '-1' AS "Off_Market_Zestimate__c",
        '-1' AS "Blind_House_Canary_AVM__c",
        '-1' AS "Zestimate_Low__c",
        '-1' AS "Zestimate_High__c",
        '-1' AS "House_Canary_Value_Low__c",
        '-1' AS "House_Canary_Value_High__c",
        '-1' AS "Zillow_Rent_Low__c",
        '-1' AS "Zillow_Rent_High__c",
        '-1' AS "House_Canary_Rent_Low__c", --Rental Value Price Lower
        '-1' AS "House_Canary_Rent_High__c",--Rental Value Price Upper
        '-1' AS "Repairs_and_Maintenance__c",
        '-1' AS "Turn__c",
        '-1' AS "CapEx__c",
        NULL AS "Tax_Input__c",
        NULL AS "HOA_Input_Annual__c",
        'N/A' AS "Public_Remarks__c",
        'N/A' AS "Private_Remarks__c",      
        'N/A' AS "Broker_Company__c",
        NULL AS "Broker_Phone__c",
        NULL AS "Seller_Phone__c",
        NULL AS "Deal_Name_Portfolio_Tag__c",
        '-1' AS "Rehab_Fee__c", 
        NULL AS "Projected_Sale_Date__c",
        NULL AS "Projected_Lease_Date__c",
        '-1' AS "Holding_Costs_Flip__c",        
        '-1' AS "Holding_Costs_Rent__c",
        '-1' AS "Cost_Basis_Flip__c",        
        '-1' AS "Cost_Basis_Rent__c",
        NULL AS "Max_Bid_of_List_Price__c",
        NULL AS "Unlevered_IRR__c",
        '-1' AS "Area_Median_Income__c",
        '-1' AS "Area_Median_Income_Rent__c",
        NULL AS "AMI_Rent_Variance__c",
        '-1' AS "Census_Tract_Income__c",
        '-1' AS "Census_Tract_Rent__c",
        NULL AS "Zillow_Standard_Deviation__c",
        NULL AS "House_Canary_Standard_Deviation__c",-- 7/24 took out sat_hc_ltv.fsd because it is a calculated field.
        NULL AS "AVM_Standard_Deviation__c",
        NULL AS "Zillow_Rent_Standard_Deviation__c",
        NULL AS "House_Canary_Rent_Std_Dev__c", --7/24 took out sat_hc_details.rv_fsd because it is a calculated field??
        NULL AS "Rent_AVM_Standard_Deviation__c",
        NULL AS "AVM_Variance_Check__c",
        '-1' AS "Flood_Zone__c",
        '-1' AS "House_Canary_Beds__c",
        '-1' AS "House_Canary_Baths__c",
        '-1' AS "House_Canary_Square_Feet__c",
        '-1' AS "House_Canary_Year_Built__c",
        '-1' AS "Assessment_Beds__c",
        '-1' AS "Assessment_Baths__c",
        '-1' AS "Assessment_Square_Feet__c",
        '-1' AS "Assessment_Year_Built__c",
        '-1' AS "House_Canary_Census_Tract__c",
        '-1' AS "State_Code__c",
        '-1' AS "County_Code__c",
        '-1' AS "Census_Tract_Code__c",
        '-1' AS "House_Canary_Debt__c",
        '-1' AS "Lot_Size__c",
        NULL AS "Equity_Contribution__c",
        NULL AS "Loan_Amount_Warehouse__c",
        NULL AS "Loan_Amount_Securitization__c",
        NULL AS "Loan_Refinance__c",
        NULL AS "Interest_Expense_Rent__c",
        NULL AS "Cash_Flow__c",
        NULL AS "Total_Days_2020__c",--DATEDIFF(DAY, dateadd(day, 30, TO_DATE('2020-07-21')), LAST_DAY(TO_DATE('2020-01-01'), 'year')) AS "Total_Days_2020__c",
        NULL AS "Lease_Days_2020__c",
        NULL AS "First_Loan_Payment_Warehouse__c",
        NULL AS "First_Loan_Payment_Securitization__c",
        NULL AS "Exit_Value__c",
        NULL AS "Year_1_Taxes__c",
        NULL AS "Year_2_Taxes__c",
        NULL AS "Year_3_Taxes__c",
        NULL AS "Year_4_Taxes__c",
        NULL AS "Year_5_Taxes__c",
        NULL AS "Year_6_Taxes__c",
        NULL AS "Year_1_Revenue__c",
        NULL AS "Year_2_Revenue__c",
        NULL AS "Year_3_Revenue__c",
        NULL AS "Year_4_Revenue__c",
        NULL AS "Year_5_Revenue__c",
        NULL AS "Year_1_Expenses__c",
        NULL AS "Year_2_Expenses__c",
        NULL AS "Year_3_Expenses__c",
        NULL AS "Year_4_Expenses__c",
        NULL AS "Year_5_Expenses__c",
        NULL AS "Year_1_Unlevered_Cash_Flow__c",
        NULL AS "Year_2_Unlevered_Cash_Flow__c",
        NULL AS "Year_3_Unlevered_Cash_Flow__c",
        NULL AS "Year_4_Unlevered_Cash_Flow__c",
        NULL AS "Year_5_Unlevered_Cash_Flow__c",
        NULL AS "Year_1_Interest_Warehouse__c",
        NULL AS "Year_2_Interest_Warehouse__c",
        NULL AS "Year_3_Interest_Warehouse__c",
        NULL AS "Year_4_Interest_Warehouse__c",
        NULL AS "Year_5_Interest_Warehouse__c",
        NULL AS "Year_1_Interest_Securitization__c",
        NULL AS "Year_2_Interest_Securitization__c",
        NULL AS "Year_3_Interest_Securitization__c",
        NULL AS "Year_4_Interest_Securitization__c",
        NULL AS "Year_5_Interest_Securitization__c",
        NULL AS "Levered_Equity__c",
        NULL AS "Year_1_Levered_Cash_Flow__c",
        NULL AS "Year_2_Levered_Cash_Flow__c",
        NULL AS "Year_3_Levered_Cash_Flow__c",
        NULL AS "Year_4_Levered_Cash_Flow__c",
        NULL AS "Year_5_Levered_Cash_Flow__c",
        NULL AS "Exit_Value_HPA_Adjusted_ARV__c",
        NULL AS "Exit_Value_Cap_Rate__c",
        NULL AS "P_I_Payment_Warehouse__c",
        NULL AS "P_I_Payment_Securitization__c",
        NULL AS "Equity_Multiple__c",
        NULL AS "Start_Date__c",
        NULL AS "End_of_Period_1__c",
        NULL AS "End_of_Period_2__c",
        NULL AS "End_of_Period_3__c",
        NULL AS "End_of_Period_4__c",
        NULL AS "End_of_Period_5__c",
        '-1' AS "Assessed_Value__c",
        NULL AS "AddressFormula__c",
        NULL AS "External_ID_1__c",
        NULL AS "External_ID_2__c",
        NULL AS "External_ID_3__c",
        'N/A' AS "Raw_Address__c",
        '-1' AS "Rehab_Fee_Percent__c",
        '-1' AS "Annual_Vacant_Utilities__c",
        '-1' AS "Interest_Expense_Flip_Percent__c",
        '-1' AS "Interest_Expense_Rent_Percent__c",
        '-1' AS "Required_Flip_Profit__c",
        '-1' AS "Max_Offer_To_List__c",
        '-1' AS "Expense_Growth__c",
        '-1' AS "Rent_Growth__c",
        '-1' AS "Projected_HPA__c",
        '-1' AS "Interest_Rate_Spread__c",
        '-1' AS "Vacancy_Loss_Percent__c",
        '-1' AS "Bad_Debt_Percent__c",
        '-1' AS "Property_Management_Fee_Percent__c",
        '-1' AS "Leasing_Fee_Percent__c",
        '-1' AS "LTV_Underwriting__c",
        '-1' AS "LTV_Securitization__c",
        '-1' AS "Initial_Vacancy__c",
        '-1' AS "Hold__c",
        '-1' AS "Assumed_Exit_Cap__c",
        '-1' AS "Required_Cap_Rate_Newer__c",
        NULL AS "Required_Cap_Rate_Older__c",
        '-1' AS "Required_Discount__c",
        '-1' AS "Exit_Costs_Flip__c",
        '-1' AS "Exit_Costs_Rental__c",
        '-1' AS "Loan_Fees__c",
        '-1' AS "Pre_Secur_Period__c",
        '-1' AS "I_O_Period_Months__c",
        '-1' AS "Amortization_Months__c",
        '-1' AS "Net_Operating_Income__c", 
        '-1' AS "Basis__c", 
        '-1' AS "Max_Rental_Bid_Model__c",
        '-1' AS "Discount_at_Max_Bid__c",
        '-1' AS "Max_Flip_Bid_Model__c",   
        '-1' AS "Projected_Flip_Profit__c",                                            
        '-1' AS "Flip_Project_Return__c",
        '-1' AS "Annualized_Flip_Return__c", 
        'Red' AS "Deal_Color__c",  
        '-1' AS "Max_Offer_Price__c",      
        NULL AS "Libor_Rate__c",
        NULL AS "Reprocess_Date__c",
        '-1' AS "Rehab_MLS_PSF__c",
        '-1' AS "Rehab_Auction_PSF__c",
        '-1' AS "State_Insurance_Rate__c",
        0.0000 AS "Flood_Insurance_Rate__c",        
        '12/31/9999' AS "ETL_INSERTED_DATE"         
      
    ) AS PRELEAD --end outer select

   LEFT JOIN dv.hub_lead lead 
        ON lead.property_key = PRELEAD."Unique_ID__c"
        AND lead.lead_source = PRELEAD."Lead_Source__c"
          
  --  LEFT JOIN dv.SAT_LEAD_SALESFORCE LEAD 
  --       ON LEAD.UNIQUE_ID_C = PRELEAD."Unique_ID__c"
  --       AND LEAD.Lead_Source_c = PRELEAD."Lead_Source__c"
  --       AND LEAD.IS_CURRENT = TRUE
  --       AND LEAD.IS_DELETED = FALSE  

   WHERE 1 = 1
   
   --******************************************
   -- Start Re-process Logic 
   --
   --1. STATUS = Re-Process
   --2. STATUS = Rejected AND Rejected Reason not in ('HOA Restrictions', 'Proximity to Powerlines', 'Proximity to Heavily Trafficked Road', 'Proximity to Adverse Use', 'Undeveloped Roads or Entry', 'General Curb Appeal', 'Functional Obsolescence') 
   --   AND (Lead date is 3 months old OR list price has changed)
   --******************************************
     AND (lead.current_status IN ('New','Re-Process')   --new status or reprocess
          OR lead.current_status IS NULL                --new records
          OR prelead."Unique_ID__c" = '-1')             --dummy row
     AND LEN(REPLACE(prelead."PostalCode",'.','')) = 5  --temporary due to issue where zip code is numeric

  --  AND 1 = (CASE WHEN NVL(LEAD.STATUS, 'New') = 'New' THEN
  --               1
  --           WHEN PRELEAD."Unique_ID__c" = '-1' THEN --ALWAYS INSERT THE DUMMY RECORD
  --               1
  --           WHEN LEAD.STATUS = 'Re-Process' THEN
  --               1
  --           --WHEN LEAD.STATUS = 'Rejected' 
  --           --AND NVL(LEAD.reject_reason_c, 'N/A') NOT IN ('HOA Restrictions', 'Proximity to Powerlines', 'Proximity to Heavily Trafficked Road', 'Proximity to Adverse Use', 'Undeveloped Roads or Entry', 'General Curb Appeal', 'Functional Obsolescence') 
  --           --AND (LEAD.LAST_MODIFIED_DATE > DATEADD(MONTH, -3, CURRENT_DATE) OR LEAD.List_Price_c > PRELEAD."List_Price__c") THEN
  --           --    1            
  --           ELSE 
  --               0
  --           END)
  
   --*****************************************
   -- End Re-process Logic
   --*****************************************

  

    --SPECIFIC PROPERTY FILTER - for debugging purposes   
  /* and (prelead."Company" in (
     --HC
        '25 Milton St N Saint Paul MN 55104'
        ,'46 Ocean Way Dr Ponce Inlet FL 32127'
        ,'5604 Wharfside Pl Denton TX 76208'
        ,'12557 Granite Falls Trl Frisco TX 75035'
        ,'6109 NW 104th Ter Kansas City MO 64154'
        ,'277 Coralwood Ct Kissimmee FL 34743'
        ,'1328 Lake Shore Dr Crowley TX 76036'
        ,'21413 Pinecrest Pl Cornelius NC 28031'
        ,'1872 Westminster Way NE Atlanta GA 30307'
     
     --SWIFT
       -- ,'12113 Camelot Drive Oklahoma City OK 73120' 
       -- ,'305 Wink Circle Northeast Center Point AL 35215'
     
        ,'1031 Blanchard Rd Memphis TN 38116'
        ,'1095 Daytona Dr NE Palm Bay FL 32905'
        ,'1945 Croydon Cir Birmingham AL 35235'
        ,'417 S 11th Ave Wauchula FL 33873'
        ,'4020 Sun Harbour Dr San Antonio TX 78244'
        ,'2233 Weiss Dr Columbia SC 29209'   
     --DEAL UPLOAD                        
      ) 
      */

      
  
);

/*ROLLBACK*/
CREATE OR REPLACE VIEW DV.VW_PRE_LEAD as (
/***********************************************************************************************
VIEW:            VW_PRE_LEAD


DESCRIPTION:     This view will be used to load data into the lead object in SFDC

NOTES: 

DATE             AUTHOR              DESCRIPTION
----------       --------------      --------------------------------------------------------
07/25/2020       APTITIVE            INITIAL VERSION
09/25/2020       Aptitive            Changed Filter Criteria to only filter HC
10/02/2020       KAIROS LIVING       Updated Max Rental Bid to take MIN instead of MAX
12/2/2020        KAIROS LIVING       Filtering out all RED deals from the HC pre-lead, do not want them in SF
12/10/2020		 KAIROS LIVING		 Updating the Estimated_Rent__c for ALL deals; Updating Estimated_ARV__c for MLS Deals
12/14/2020       KAIROS LIVING       Updated earnest money for MLS deals to default to 1500. Updated Swift and Deal Upload to INNER JOIN on property assumptions to prevent insert into salesforce errors.
***********************************************************************************************/

--We do not want to send data to SF.com if the record already exists
--in SFDC and it does not pass the rerun rules.


  --**************** 
  -- Primary select where additional 
  -- calculations are done using fields 
  -- in the inner select
  --**************** 
SELECT 
      LEAD.ID AS "Id",
      PRELEAD."MasterRecordId", 
      PRELEAD."LastName",
      PRELEAD."FirstName",
      PRELEAD."Salutation", 
      PRELEAD."MiddleName", 
      PRELEAD."Suffix", 
      PRELEAD."RecordTypeId", 
      PRELEAD."Title", 
      PRELEAD."Company",
      PRELEAD."Street", 
      PRELEAD."City", 
      PRELEAD."State", 
      PRELEAD."PostalCode",
      PRELEAD."Country",
      PRELEAD."Latitude", 
      PRELEAD."Longitude",
      PRELEAD."GeocodeAccuracy", 
      PRELEAD."Phone", 
      PRELEAD."MobilePhone", 
      PRELEAD."Email", 
      PRELEAD."Website", 
      PRELEAD."PhotoUrl", 
      PRELEAD."LeadSource", 
      PRELEAD."Status", 
      PRELEAD."Industry",
      PRELEAD."Rating",
      PRELEAD."NumberOfEmployees", 
      PRELEAD."OwnerId", 
      PRELEAD."IsConverted", --FALSE
      PRELEAD."ConvertedDate", 
      PRELEAD."ConvertedAccountId", 
      PRELEAD."ConvertedContactId", 
      PRELEAD."ConvertedOpportunityId", 
      PRELEAD."IsUnreadByOwner", --TRUE
      PRELEAD."SystemModstamp", 
      PRELEAD."LastActivityDate", 
      PRELEAD."Jigsaw", 
      PRELEAD."JigsawContactId", 
      PRELEAD."EmailBouncedReason", 
      PRELEAD."EmailBouncedDate", 
      PRELEAD."Type__c", --Traditional and MLS (Failing in SFDC)
      PRELEAD."Subtype__c", 
      PRELEAD."Unique_ID__c",
      PRELEAD."Beds__c",
      PRELEAD."Baths__c",
      PRELEAD."Additional_Seller_First_Name__c",
      PRELEAD."Additional_Seller_Last_Name__c",  
      PRELEAD."Additional_Seller_First_Name_2__c",
      PRELEAD."Additional_Seller_Last_Name_2__c",
      PRELEAD."Additional_Broker_First_Name__c",
      PRELEAD."Additional_Broker_Last_Name__c",
      PRELEAD."Lead_Source__c",
      PRELEAD."Estimated_ARV__c",
      PRELEAD."Estimated_As_Is_Value__c",
      PRELEAD."Estimated_Taxes__c",
      PRELEAD."Estimated_HOA__c",
      PRELEAD."Initial_Bid_Price__c",
      PRELEAD."Counter_Offer_Price__c",
      PRELEAD."Best_and_Final_Price__c",
      PRELEAD."Title_Company__c",
      PRELEAD."Parcel_PIN__c",
      PRELEAD."Year_Built__c",
      PRELEAD."Square_Footage__c",
      PRELEAD."Tenanted_Yes_No__c",
      PRELEAD."Owner_Occupied_Yes_No__c",
      PRELEAD."Earnest_Money__c",
      PRELEAD."Credit_at_Closing__c",
      PRELEAD."Title_Diligence_Objection_Date__c",
      PRELEAD."Inspection_Diligence_Objection_Date__c",
      PRELEAD."Survey_Diligence_Objection_Date__c",
      PRELEAD."Contract_Expiration_Date__c",
      PRELEAD."Closing_Date__c",
      PRELEAD."Pre_Opportunity_Offer_Amount__c",
      PRELEAD."Landing_URL__c",
      PRELEAD."Referral_URL__c",
      PRELEAD."Swift_Fee__c",
      PRELEAD."Debt__c",
      PRELEAD."Rent_Comp_1__c",
      PRELEAD."Rent_Comp_1_Comments__c",
      PRELEAD."Rent_Comp_2__c",
      PRELEAD."Rent_Comp_2_Comments__c",
      PRELEAD."Rent_Comp_3__c",
      PRELEAD."Rent_Comp_3_Comments__c",
      PRELEAD."Rent_Input__c",
      PRELEAD."Value_Comp_1__c",
      PRELEAD."Value_Comp_1_Comments__c",
      PRELEAD."Value_Comp_2__c",
      PRELEAD."Value_Comp_2_Comments__c",
      PRELEAD."Value_Comp_3__c",
      PRELEAD."Value_Comp_3_Comments__c",
      PRELEAD."Value_Input__c",
      PRELEAD."Zestimate__c",
      PRELEAD."House_Canary_Value__c",
      PRELEAD."Melissa_Value__c",
      PRELEAD."Zillow_Rent__c",
      PRELEAD."House_Canary_Rent__c",
      PRELEAD."Construction_Estimate__c",
      PRELEAD."List_Price__c",
      PRELEAD."Approval_Comments__c",
      PRELEAD."Reject_Reason__c",
      PRELEAD."Zillow_Link__c",
      PRELEAD."House_Canary_Link__c",
      PRELEAD."Google_Search_Link__c",
      PRELEAD."Offer_ARV__c",
      PRELEAD."Dual_Track__c",
      PRELEAD."Restricted_Source__c",
      PRELEAD."Estimated_Rent__c",      
      PRELEAD."Gross_Rent__c",
      PRELEAD."Bad_Debt_and_Vacancy__c",
      PRELEAD."Estimated_Gross_Income__c",
      PRELEAD."Property_Management_Fee__c",
      PRELEAD."Leasing_Fee__c",
      PRELEAD."Insurance__c",
      PRELEAD."Net_Operating_Income__c",
      PRELEAD."Basis__c",
      PRELEAD."Cap_Rate__c",
      PRELEAD."Discount_at_Max_Bid__c",
      PRELEAD."Portfolio__c",
      PRELEAD."Additional_Broker_Email__c",
      PRELEAD."Additional_Seller_Email__c",
      PRELEAD."Additional_Seller_Email_2__c",
      PRELEAD."Primary_Contact_Email__c",
      PRELEAD."Title_Email__c",
      PRELEAD."Additional_Broker_Phone__c",
      PRELEAD."Additional_Seller_Phone__c",
      PRELEAD."Additional_Seller_Phone_2__c",
      PRELEAD."Primary_Contact_Phone__c",
      PRELEAD."Ready_for_Offer__c",
      PRELEAD."opportunityflag__c",
      PRELEAD."State__c", 
      PRELEAD."Address__c", 
      PRELEAD."Zip__c", 
      PRELEAD."City__c", 
      PRELEAD."stateformula__c",
      PRELEAD."Zipformula__c",
      PRELEAD."City_Formula__c",
      PRELEAD."MSA__c",
      PRELEAD."In_Place_Lease_End_Date__c",
      PRELEAD."In_Place_Rent__c",
      PRELEAD."Projected_Acquisition_Date__c",
      PRELEAD."Projected_List_Date__c",
      PRELEAD."Days_on_Market_Flip__c",
      PRELEAD."Days_on_Market_Rent__c",
      PRELEAD."Marketing_And_Tech__c",
      PRELEAD."Acquisition_Fees__c",
      PRELEAD."Rehab_Budget__c",
      PRELEAD."Zillow_ID__c",
      PRELEAD."House_Canary_Taxes__c",
      PRELEAD."Off_Market_Zestimate__c",
      PRELEAD."Blind_House_Canary_AVM__c",
      PRELEAD."Zestimate_Low__c",
      PRELEAD."Zestimate_High__c",
      PRELEAD."House_Canary_Value_Low__c",
      PRELEAD."House_Canary_Value_High__c",
      PRELEAD."Zillow_Rent_Low__c",
      PRELEAD."Zillow_Rent_High__c",
      PRELEAD."House_Canary_Rent_Low__c", --Rental Value Price Lower
      PRELEAD."House_Canary_Rent_High__c",--Rental Value Price Upper
      PRELEAD."Repairs_and_Maintenance__c",
      PRELEAD."Turn__c",
      PRELEAD."CapEx__c",
      PRELEAD."Tax_Input__c",
      PRELEAD."HOA_Input_Annual__c",
      PRELEAD."Max_Rental_Bid_Model__c",
      PRELEAD."Max_Flip_Bid_Model__c",
      PRELEAD."Public_Remarks__c",
      PRELEAD."Private_Remarks__c",
      PRELEAD."Broker_Company__c",
      PRELEAD."Broker_Phone__c",
      PRELEAD."Seller_Phone__c",
      PRELEAD."Deal_Name_Portfolio_Tag__c",
      PRELEAD."Rehab_Fee__c", 
      PRELEAD."Projected_Sale_Date__c",
      PRELEAD."Projected_Lease_Date__c",
      PRELEAD."Holding_Costs_Flip__c",
      PRELEAD."Holding_Costs_Rent__c",
      PRELEAD."Cost_Basis_Flip__c",
      PRELEAD."Cost_Basis_Rent__c",
      PRELEAD."Projected_Flip_Profit__c",
      PRELEAD."Flip_Project_Return__c",
      PRELEAD."Annualized_Flip_Return__c",
      PRELEAD."Max_Bid_of_List_Price__c",
      PRELEAD."Unlevered_IRR__c",
      PRELEAD."Area_Median_Income__c",
      PRELEAD."Area_Median_Income_Rent__c", 
      PRELEAD."AMI_Rent_Variance__c",
      PRELEAD."Census_Tract_Income__c",
      PRELEAD."Census_Tract_Rent__c",
      PRELEAD."Zillow_Standard_Deviation__c",
      PRELEAD."House_Canary_Standard_Deviation__c",-- 7/24 took out sat_hc_ltv."fsd because it is a calculated field."
      PRELEAD."AVM_Standard_Deviation__c",
      PRELEAD."Zillow_Rent_Standard_Deviation__c",
      PRELEAD."House_Canary_Rent_Std_Dev__c", --7/24 took out sat_hc_details."rv_fsd because it is a calculated field??
      PRELEAD."Rent_AVM_Standard_Deviation__c",
      PRELEAD."AVM_Variance_Check__c",
      PRELEAD."Flood_Zone__c",
      PRELEAD."House_Canary_Beds__c",
      PRELEAD."House_Canary_Baths__c",
      PRELEAD."House_Canary_Square_Feet__c",
      PRELEAD."House_Canary_Year_Built__c",
      PRELEAD."Assessment_Beds__c",
      PRELEAD."Assessment_Baths__c",
      PRELEAD."Assessment_Square_Feet__c",
      PRELEAD."Assessment_Year_Built__c",
      PRELEAD."House_Canary_Census_Tract__c",
      PRELEAD."State_Code__c",
      PRELEAD."County_Code__c",
      PRELEAD."Census_Tract_Code__c",
      PRELEAD."House_Canary_Debt__c",
      PRELEAD."Lot_Size__c",
      PRELEAD."Equity_Contribution__c",
      PRELEAD."Loan_Amount_Warehouse__c",
      PRELEAD."Loan_Amount_Securitization__c",
      PRELEAD."Loan_Refinance__c",
      PRELEAD."Interest_Expense_Rent__c",
      PRELEAD."Cash_Flow__c",
      PRELEAD."Total_Days_2020__c",--DATEDIFF(DAY", dateadd(day", 30", TO_DATE('2020-07-21'))", LAST_DAY(TO_DATE('2020-01-01')", 'year')) AS Total_Days_2020__c",
      PRELEAD."Lease_Days_2020__c",
      PRELEAD."First_Loan_Payment_Warehouse__c",
      PRELEAD."First_Loan_Payment_Securitization__c",
      PRELEAD."Exit_Value__c",
      PRELEAD."Year_1_Taxes__c",
      PRELEAD."Year_2_Taxes__c",
      PRELEAD."Year_3_Taxes__c",
      PRELEAD."Year_4_Taxes__c",
      PRELEAD."Year_5_Taxes__c",
      PRELEAD."Year_6_Taxes__c",
      PRELEAD."Year_1_Revenue__c",
      PRELEAD."Year_2_Revenue__c",
      PRELEAD."Year_3_Revenue__c",
      PRELEAD."Year_4_Revenue__c",
      PRELEAD."Year_5_Revenue__c",
      PRELEAD."Year_1_Expenses__c",
      PRELEAD."Year_2_Expenses__c",
      PRELEAD."Year_3_Expenses__c",
      PRELEAD."Year_4_Expenses__c",
      PRELEAD."Year_5_Expenses__c",
      PRELEAD."Year_1_Unlevered_Cash_Flow__c",
      PRELEAD."Year_2_Unlevered_Cash_Flow__c",
      PRELEAD."Year_3_Unlevered_Cash_Flow__c",
      PRELEAD."Year_4_Unlevered_Cash_Flow__c",
      PRELEAD."Year_5_Unlevered_Cash_Flow__c",
      PRELEAD."Year_1_Interest_Warehouse__c",
      PRELEAD."Year_2_Interest_Warehouse__c",
      PRELEAD."Year_3_Interest_Warehouse__c",
      PRELEAD."Year_4_Interest_Warehouse__c",
      PRELEAD."Year_5_Interest_Warehouse__c",
      PRELEAD."Year_1_Interest_Securitization__c",
      PRELEAD."Year_2_Interest_Securitization__c",
      PRELEAD."Year_3_Interest_Securitization__c",
      PRELEAD."Year_4_Interest_Securitization__c",
      PRELEAD."Year_5_Interest_Securitization__c",
      PRELEAD."Levered_Equity__c",
      PRELEAD."Year_1_Levered_Cash_Flow__c",
      PRELEAD."Year_2_Levered_Cash_Flow__c",
      PRELEAD."Year_3_Levered_Cash_Flow__c",
      PRELEAD."Year_4_Levered_Cash_Flow__c",
      PRELEAD."Year_5_Levered_Cash_Flow__c",
      PRELEAD."Exit_Value_HPA_Adjusted_ARV__c",
      PRELEAD."Exit_Value_Cap_Rate__c",
      PRELEAD."P_I_Payment_Warehouse__c",
      PRELEAD."P_I_Payment_Securitization__c",
      PRELEAD."Equity_Multiple__c",
      PRELEAD."Start_Date__c",
      PRELEAD."End_of_Period_1__c",
      PRELEAD."End_of_Period_2__c",
      PRELEAD."End_of_Period_3__c",
      PRELEAD."End_of_Period_4__c",
      PRELEAD."End_of_Period_5__c",
      PRELEAD."Assessed_Value__c", 
      PRELEAD."AddressFormula__c",
      PRELEAD."External_ID_1__c",
      PRELEAD."County__c",
      PRELEAD."External_ID_2__c",
      PRELEAD."External_ID_3__c",
      PRELEAD."Raw_Address__c",
      PRELEAD."Rehab_Fee_Percent__c",
      PRELEAD."Annual_Vacant_Utilities__c",
      PRELEAD."Interest_Expense_Flip_Percent__c",
      PRELEAD."Interest_Expense_Rent_Percent__c",
      PRELEAD."Required_Flip_Profit__c",
      PRELEAD."Max_Offer_To_List__c",
      PRELEAD."Expense_Growth__c",
      PRELEAD."Rent_Growth__c",
      PRELEAD."Projected_HPA__c",
      PRELEAD."Interest_Rate_Spread__c",
      PRELEAD."Vacancy_Loss_Percent__c",
      PRELEAD."Bad_Debt_Percent__c",
      PRELEAD."Property_Management_Fee_Percent__c",
      PRELEAD."Leasing_Fee_Percent__c",
      PRELEAD."LTV_Underwriting__c",
      PRELEAD."LTV_Securitization__c",
      PRELEAD."Initial_Vacancy__c",
      PRELEAD."Hold__c",
      PRELEAD."Assumed_Exit_Cap__c",
      PRELEAD."Required_Cap_Rate_Newer__c",
      PRELEAD."Required_Cap_Rate_Older__c",
      PRELEAD."Required_Discount__c",
      PRELEAD."Exit_Costs_Flip__c",
      PRELEAD."Exit_Costs_Rental__c",
      PRELEAD."Loan_Fees__c",
      PRELEAD."Pre_Secur_Period__c",
      PRELEAD."I_O_Period_Months__c",
      PRELEAD."Amortization_Months__c",  
      PRELEAD."Deal_Color__c",  
      PRELEAD."Max_Offer_Price__c",     
      PRELEAD."Libor_Rate__c",
      CASE WHEN 1=1 THEN CURRENT_DATE() ELSE NULL END AS "Reprocess_Date__c",
      PRELEAD."Rehab_MLS_PSF__c",
      PRELEAD."Rehab_Auction_PSF__c",
      PRELEAD."State_Insurance_Rate__c",
      PRELEAD."Flood_Insurance_Rate__c",
      PRELEAD."ETL_INSERTED_DATE"      
FROM (

      --****************  
      -- house canary
      --****************  
      SELECT DISTINCT
        NULL AS "Id", --We will have two processes. This one will only insert so you do not pass the id.
        --false AS "IsDeleted", --DO NOT SEND COLUMN TO SF
        NULL AS "MasterRecordId", --NULL           
        CASE WHEN NVL(sat_agent.LISTING_AGENT_NAME,'UNKNOWN') <> 'UNKNOWN' THEN
            CASE WHEN RTRIM(LTRIM(REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1)))) = '' THEN
                sat_agent.LISTING_AGENT_NAME
            ELSE
                REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1))
            END
        ELSE
            COALESCE(sat_hc_lead.source_name, 'UNKNOWN')
        END AS "LastName",
        CASE WHEN NVL(sat_agent.LISTING_AGENT_NAME,'UNKNOWN') <> 'UNKNOWN' AND RTRIM(LTRIM(REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1)))) <> '' THEN
            SUBSTRING(sat_agent.LISTING_AGENT_NAME, 1, CHARINDEX(' ', sat_agent.LISTING_AGENT_NAME) - 1)
        ELSE
            NULL
        END AS "FirstName",              
        NULL AS "Salutation", --null
        NULL AS "MiddleName", --null
        NULL AS "Suffix", --null
        --'ETL Process Test' AS "Name",
        '0123h000000roX2AAI' AS "RecordTypeId", --Record Type Id Standard for One Off and HC
        NULL AS "Title", --NULL
        LTRIM(RTRIM(sat_hc_lead.street_number)) || ' ' || LTRIM(RTRIM(sat_hc_lead.street_name)) || ' ' || sat_hc_lead.city || ' ' || sat_hc_lead.state || ' ' || LEFT(CAST(sat_hc_lead.zip AS STRING), 5)  AS "Company",--concat with space the full address
        sat_hc_lead.street_number || ' ' || sat_hc_lead.street_name  AS "Street", --address of lead
        sat_hc_lead.city AS "City", --city of lead
        sat_hc_lead.state AS "State", --state of lead
        LEFT(sat_hc_lead.zip, 5) AS "PostalCode", -- zip of lead
        'USA' AS "Country", --Set to USA
        sat_hc_lead.lat AS "Latitude", --TODO need to coalesce this with the google lat 
        sat_hc_lead.long AS "Longitude",--TODO need to coalesce this with the google long 
        NULL AS "GeocodeAccuracy", --NULL
        CASE WHEN UPPER(sat_agent.listing_agent_phone) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_phone END AS "Phone", --NULL
        NULL AS "MobilePhone", --NULL
        IFF(UPPER(sat_agent.listing_agent_email) = 'VERONICA.VICSPICKSREALTY@GMAIL',NULL,(IFF(RLIKE(CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, NULL))) AS "Email", --NULL
        NULL AS "Website", --NULL
        NULL AS "PhotoUrl", --NULL
        NULL AS "LeadSource", --NULL
        'Underwriting' AS "Status", -- Status should be set to Underwriting
        NULL AS "Industry",--NULL
        NULL AS "Rating",--NULL
        NULL AS "NumberOfEmployees", --NULL
        '0053h000001nRi9AAE' AS "OwnerId", --SF SERVICE ACCOUNT OWNER ID
        NULL AS "IsConverted", --FALSE
        NULL AS "ConvertedDate", --NULL
        NULL AS "ConvertedAccountId", --NULL
        NULL AS "ConvertedContactId", --NULL
        NULL AS "ConvertedOpportunityId", --NULL
        true AS "IsUnreadByOwner", --TRUE
        --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "CreatedDate",--DO NOT SEND COLUMN TO SF
        --'0053h000001nRi9AAE' AS "CreatedById",--DO NOT SEND COLUMN TO SF
        --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastModifiedDate",--DO NOT SEND COLUMN TO SF
        --'0053h000001nRi9AAE' AS "LastModifiedById",--DO NOT SEND COLUMN TO SF
        NULL AS "SystemModstamp", --NULL
        NULL AS "LastActivityDate", --NULL
        --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastViewedDate",--DO NOT SEND COLUMN TO SF
        --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastReferencedDate",--DO NOT SEND COLUMN TO SF
        NULL AS "Jigsaw", --NULL
        NULL AS "JigsawContactId", --NULL
        NULL AS "EmailBouncedReason", --NULL
        NULL AS "EmailBouncedDate", --NULL
        'MLS' AS "Type__c", --MLS for House Canary
        'Single Property' AS "Subtype__c", -- sat_hc_details.property_type
        hub.property_key AS "Unique_ID__c",
        sat_hc_lead.beds AS "Beds__c",
        sat_hc_lead.baths AS "Baths__c",
        SUBSTRING(sat_hc_lead.OWNER, 1, CHARINDEX(' ', sat_hc_lead.OWNER) - 1) AS "Additional_Seller_First_Name__c",
        REVERSE(SUBSTRING(REVERSE(sat_hc_lead.OWNER), 1, CHARINDEX(' ', REVERSE(sat_hc_lead.OWNER)) - 1)) AS "Additional_Seller_Last_Name__c",  
        NULL AS "Additional_Seller_First_Name_2__c",
        NULL AS "Additional_Seller_Last_Name_2__c",
        NVL(SUBSTRING(sat_agent.LISTING_AGENT_NAME, 1, CHARINDEX(' ', sat_agent.LISTING_AGENT_NAME) - 1), 'Unknown') AS "Additional_Broker_First_Name__c", 
        NVL(REVERSE(SUBSTRING(REVERSE(sat_agent.LISTING_AGENT_NAME), 1, CHARINDEX(' ', REVERSE(sat_agent.LISTING_AGENT_NAME)) - 1)), 'Unknown') AS "Additional_Broker_Last_Name__c",
        sat_hc_lead.source_name AS "Lead_Source__c", 
		(NVL(sat_zillow.offmarket_zestimate, 0) + NVL(sat_hc_lead.LIST_BLIND_AVM, 0)) / CASE WHEN (NVL(sat_hc_lead.LIST_BLIND_AVM, 0) + NVL(sat_hc_lead.LIST_BLIND_AVM, 0) = 0) THEN 1 else (iff(sat_zillow.offmarket_zestimate > 0, 1, 0) + iff(sat_hc_lead.LIST_BLIND_AVM > 0, 1, 0)) END AS "Estimated_ARV__c",
        NULL AS "Estimated_As_Is_Value__c",
        NVL(sat_hc_lead.hoa_fee, 0) * NVL(sat_assumptions.HOA_MULTIPLIER, 0) AS "Estimated_HOA__c",
        NULL AS "Initial_Bid_Price__c",
        NULL AS "Counter_Offer_Price__c",
        NULL AS "Best_and_Final_Price__c",
        NULL AS "Title_Company__c",
        sat_hc_lead.APN AS "Parcel_PIN__c",
        sat_hc_lead.year_built AS "Year_Built__c",
        NVL(REPLACE(sat_hc_details.property_sqft, ',', ''), 900) AS "Square_Footage__c",
        NULL AS "Tenanted_Yes_No__c",
        'Vacant' AS "Owner_Occupied_Yes_No__c", --Assume Vacant
        1500 AS "Earnest_Money__c",
        0 AS "Credit_at_Closing__c",
        NULL AS "Title_Diligence_Objection_Date__c",
        NULL AS "Inspection_Diligence_Objection_Date__c",
        NULL AS "Survey_Diligence_Objection_Date__c",
        NULL AS "Contract_Expiration_Date__c",
        NULL AS "Closing_Date__c",
        NULL AS "Pre_Opportunity_Offer_Amount__c",
        NULL AS "Landing_URL__c",
        NULL AS "Referral_URL__c",
        NULL AS "Swift_Fee__c",
        sat_hc_ltv.TOTAL_LIEN AS "Debt__c",
        NULL AS "Rent_Comp_1__c",
        NULL AS "Rent_Comp_1_Comments__c",
        NULL AS "Rent_Comp_2__c",
        NULL AS "Rent_Comp_2_Comments__c",
        NULL AS "Rent_Comp_3__c",
        NULL AS "Rent_Comp_3_Comments__c",
        NULL AS "Rent_Input__c",
        NULL AS "Value_Comp_1__c",
        NULL AS "Value_Comp_1_Comments__c",
        NULL AS "Value_Comp_2__c",
        NULL AS "Value_Comp_2_Comments__c",
        NULL AS "Value_Comp_3__c",
        NULL AS "Value_Comp_3_Comments__c",
        NULL AS "Value_Input__c",
        sat_zillow.zestimate AS "Zestimate__c",
        sat_hc_details.V_PRICE_MEAN AS "House_Canary_Value__c", --ltv property_value_mean
        sat_melissa.estimatedvalue_estimatedvalue AS "Melissa_Value__c",
        sat_zillow.rental_zestimate AS "Zillow_Rent__c",
        sat_hc_details.rv_price_mean AS "House_Canary_Rent__c",
        NULL AS "Construction_Estimate__c",
        sat_hc_lead.list_price AS "List_Price__c",
        CASE WHEN NVL("List_Price__c", 0) * 0.9 > NVL("Melissa_Value__c", 0) then 
           NVL("List_Price__c", 0) * 0.9
        ELSE 
           NVL("Melissa_Value__c", 0) * 0.9
        END * NVL(sat_assumptions.county_avg, sat_assumptions.state_tax_rate) AS "Estimated_Taxes__c",          
        NULL AS "Approval_Comments__c",
        NULL AS "Reject_Reason__c",
        sat_zillow.zillowurl AS "Zillow_Link__c",
        sat_hc_lead.URL AS "House_Canary_Link__c",
        CONCAT('https://www.google.com/maps/place/', sat_hc_lead.address || ' ' || sat_hc_lead.city || ' ' || sat_hc_lead.state || ' ' || CAST(sat_hc_lead.zip AS STRING)) AS "Google_Search_Link__c",
        NULL AS "Offer_ARV__c",
        NULL AS "Dual_Track__c",
        NULL AS "Restricted_Source__c",
        CASE WHEN (NVL(sat_zillow.rental_zestimate,0) = 0 AND (NVL(sat_hc_details.rv_price_mean,0) > 0)) THEN -- No Zillow, yes HC
			CASE WHEN (NVL(sat_hc_details.rv_price_mean,0) / (sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME / 3)) <= 1 THEN sat_hc_details.rv_price_mean -- Compare HC Rent to AMI Rent. If less, use it.
			ELSE sat_hc_details.rv_price_lwr END -- If HC Rent > AMI Rent, use HC Rent Lower.
		WHEN (NVL(sat_zillow.rental_zestimate,0) > 0 AND (NVL(sat_hc_details.rv_price_mean,0) > 0)) -- Both populated
			THEN (sat_zillow.rental_zestimate + sat_hc_details.rv_price_mean) / 2 -- The logic here is to try and compare the two numbers and see if they are within the HC Z Rent Basis number (15%). Because if not then it just goes to the 'Use Zillow'
		WHEN (NVL(sat_zillow.rental_zestimate,0) > 0 AND (NVL(sat_hc_details.rv_price_mean,0) = 0)) THEN-- Yes Zillow, no HC
			CASE WHEN ((sat_zillow.rental_zestimate * (1 + sat_assumptions.ZILLOW_PREMIUM)) > (sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME / 3)) THEN sat_zillow.rental_zestimate -- compare z rent with premium to census tract
			ELSE (sat_zillow.rental_zestimate * (1 + sat_assumptions.ZILLOW_PREMIUM)) END
		ELSE 950 -- default to 950
		END AS "Estimated_Rent__c",
        "Estimated_Rent__c" * 12 AS "Gross_Rent__c",
        "Gross_Rent__c" * (NVL(sat_assumptions.vacancy, .04) + nvl(sat_assumptions.bad_debt, .01)) AS "Bad_Debt_and_Vacancy__c",         
        "Gross_Rent__c" - "Bad_Debt_and_Vacancy__c" AS "Estimated_Gross_Income__c",
        "Estimated_Gross_Income__c" * sat_assumptions.prop_mgmt AS "Property_Management_Fee__c",
        "Estimated_Rent__c" * (sat_assumptions.lease_fee) + 250 * (sat_assumptions.lease_fee) + 250 AS "Leasing_Fee__c",
        ((CASE WHEN 900 > NVL("Square_Footage__c", 0) THEN 900 ELSE "Square_Footage__c" end * 75) + "Estimated_Gross_Income__c") * (COALESCE(sat_assumptions.MSA_RATE,sat_assumptions.state_insurance_rate, 0) + NVL(sat_assumptions.FLOOD_INSURANCE_RATE,0)) / 100 + 125 AS "Insurance__c",
        NULL AS "Cap_Rate__c",   
        NULL AS "Portfolio__c",
        IFF(UPPER(sat_agent.listing_agent_email) = 'VERONICA.VICSPICKSREALTY@GMAIL',NULL,(IFF(RLIKE(CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, NULL))) AS "Additional_Broker_Email__c",
        NULL AS "Additional_Seller_Email__c",
        NULL AS "Additional_Seller_Email_2__c",
        IFF(UPPER(sat_agent.listing_agent_email) = 'VERONICA.VICSPICKSREALTY@GMAIL',NULL,(IFF(RLIKE(CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, NULL))) AS "Primary_Contact_Email__c",      
        NULL AS "Title_Email__c",
        sat_agent.listing_agent_phone AS "Additional_Broker_Phone__c",
        NULL AS "Additional_Seller_Phone__c",
        NULL AS "Additional_Seller_Phone_2__c",
        CASE WHEN UPPER(sat_agent.listing_agent_phone) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_phone END AS "Primary_Contact_Phone__c",
        NULL AS "Ready_for_Offer__c",
        sat_hc_lead.county AS "County__c",
        NULL AS "opportunityflag__c",
        NULL AS "State__c", --Set to null per Anand via 7/23
        NULL AS "Address__c", --Set to null per Anand via 7/23
        NULL AS "Zip__c", --Set to null per Anand via 7/23
        NULL AS "City__c", --Set to null per Anand via 7/23
        NULL AS "stateformula__c",
        NULL AS "Zipformula__c",
        NULL AS "City_Formula__c",
        sat_hc_details.census_msa_name AS "MSA__c",
        NULL AS "In_Place_Lease_End_Date__c", -- NULL for house canary
        NULL AS "In_Place_Rent__c", -- NULL for HOUSE Canary
        dateadd(day, 30, CURRENT_DATE) AS "Projected_Acquisition_Date__c", --30 days after the lead date
        sat_assumptions.dom_flip AS "Days_on_Market_Flip__c",
        sat_assumptions.dom_rent AS "Days_on_Market_Rent__c",
        sat_assumptions.m_t AS "Marketing_And_Tech__c",
        sat_assumptions.Traditional AS "Acquisition_Fees__c",
        "Square_Footage__c" * (CASE WHEN "Type__c" like 'Auction' then NVL(sat_assumptions.REHAB_AUCTION_PSF, 30) ELSE NVL(sat_assumptions.REHAB_MLS_PSF, 20) END) AS "Rehab_Budget__c",
        CASE WHEN (("Rehab_Budget__c" / 1000) + 7) >= 21 THEN
            DATEADD(DAY, 21, "Projected_Acquisition_Date__c")
        ELSE
            DATEADD(DAY, TO_NUMBER((("Rehab_Budget__c" / 1000) + 7)), "Projected_Acquisition_Date__c")
        END AS "Projected_List_Date__c",     
        sat_zillow.zpid AS "Zillow_ID__c",
        sat_hc_lead.tax_amount AS "House_Canary_Taxes__c",
        sat_zillow.offmarket_zestimate AS "Off_Market_Zestimate__c",
        sat_hc_lead.LIST_BLIND_AVM AS "Blind_House_Canary_AVM__c",
        sat_zillow.lower AS "Zestimate_Low__c",
        sat_zillow.upper AS "Zestimate_High__c",
        sat_hc_details.v_price_lower AS "House_Canary_Value_Low__c",
        sat_hc_details.v_price_upper AS "House_Canary_Value_High__c",
        sat_zillow.rental_lower AS "Zillow_Rent_Low__c",
        sat_zillow.rental_upper AS "Zillow_Rent_High__c",
        sat_hc_details.rv_price_lwr AS "House_Canary_Rent_Low__c", --Rental Value Price Lower
        sat_hc_details.rv_price_upr AS "House_Canary_Rent_High__c",--Rental Value Price Upper
        sat_assumptions.r_m AS "Repairs_and_Maintenance__c",
        sat_assumptions.turn AS "Turn__c",
        sat_assumptions.capex AS "CapEx__c",
        NULL AS "Tax_Input__c",
        NULL AS "HOA_Input_Annual__c",
        sat_hc_lead.public_remarks AS "Public_Remarks__c",
        sat_hc_lead.private_remarks AS "Private_Remarks__c",
        sat_agent.LISTING_OFFICE_NAME AS "Broker_Company__c",
        sat_agent.listing_agent_phone AS "Broker_Phone__c",
        NULL AS "Seller_Phone__c",
        NULL AS "Deal_Name_Portfolio_Tag__c",
        "Rehab_Budget__c" * sat_assumptions.rehab_fee AS "Rehab_Fee__c", 
        NULL AS "Projected_Sale_Date__c",
        NULL AS "Projected_Lease_Date__c",
        (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c") / 365 * (sat_assumptions.ANNUAL_VACANT_UTILITIES + "Insurance__c" + "Estimated_HOA__c" + "Estimated_Taxes__c") AS "Holding_Costs_Flip__c",        
        (("Projected_List_Date__c" + "Days_on_Market_Rent__c") - "Projected_Acquisition_Date__c") / 365 * (sat_assumptions.ANNUAL_VACANT_UTILITIES + "Insurance__c" + "Estimated_HOA__c" + "Estimated_Taxes__c") AS "Holding_Costs_Rent__c",
        "Holding_Costs_Flip__c" + "Rehab_Budget__c" + "Acquisition_Fees__c" + "List_Price__c" AS "Cost_Basis_Flip__c",        
        "List_Price__c" + "Marketing_And_Tech__c" + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c" AS "Cost_Basis_Rent__c",
        NULL AS "Max_Bid_of_List_Price__c",
        NULL AS "Unlevered_IRR__c",
        sat_assumptions.ami_median_income_households AS "Area_Median_Income__c",
        TRY_TO_NUMERIC("Area_Median_Income__c") / 36 AS "Area_Median_Income_Rent__c",
        NULL AS "AMI_Rent_Variance__c",
        sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME AS "Census_Tract_Income__c",
        ("Census_Tract_Income__c"/3) / 12 AS "Census_Tract_Rent__c",
        NULL AS "Zillow_Standard_Deviation__c",
        NULL AS "House_Canary_Standard_Deviation__c",-- 7/24 took out sat_hc_ltv.fsd because it is a calculated field.
        NULL AS "AVM_Standard_Deviation__c",
        NULL AS "Zillow_Rent_Standard_Deviation__c",
        NULL AS "House_Canary_Rent_Std_Dev__c", --7/24 took out sat_hc_details.rv_fsd because it is a calculated field??
        NULL AS "Rent_AVM_Standard_Deviation__c",
        NULL AS "AVM_Variance_Check__c",
        sat_hc_lead.flood_zone AS "Flood_Zone__c",
        sat_hc_lead.beds AS "House_Canary_Beds__c",
        sat_hc_lead.baths AS "House_Canary_Baths__c",
        sat_hc_details.property_sqft AS "House_Canary_Square_Feet__c",
        sat_hc_lead.year_built AS "House_Canary_Year_Built__c",
        sat_melissa.INTROOMINFO_BEDROOMSCOUNT AS "Assessment_Beds__c",
        sat_melissa.INTROOMINFO_BATHCOUNT + (sat_melissa.INTROOMINFO_PARTIALBATHCOUNT * .5) AS "Assessment_Baths__c",
        sat_melissa.propertysize_areabuilding AS "Assessment_Square_Feet__c",
        sat_melissa.PROPERTYUSEINFO_YEARBUILT AS "Assessment_Year_Built__c",
        sat_hc_details.census_tract AS "House_Canary_Census_Tract__c",
        SUBSTR(sat_hc_details.census_tract, 1, 2) AS "State_Code__c",
        SUBSTR(sat_hc_details.census_tract, 3, 3) AS "County_Code__c",
        SUBSTR(sat_hc_details.census_tract, 6) AS "Census_Tract_Code__c",
        sat_hc_ltv.total_lien AS "House_Canary_Debt__c",
        sat_hc_lead.lot_area AS "Lot_Size__c",
        NULL AS "Equity_Contribution__c",
        NULL AS "Loan_Amount_Warehouse__c",
        NULL AS "Loan_Amount_Securitization__c",
        NULL AS "Loan_Refinance__c",
        NULL AS "Interest_Expense_Rent__c",
        NULL AS "Cash_Flow__c",
        NULL AS "Total_Days_2020__c",--DATEDIFF(DAY, dateadd(day, 30, TO_DATE('2020-07-21')), LAST_DAY(TO_DATE('2020-01-01'), 'year')) AS "Total_Days_2020__c",
        NULL AS "Lease_Days_2020__c",
        NULL AS "First_Loan_Payment_Warehouse__c",
        NULL AS "First_Loan_Payment_Securitization__c",
        NULL AS "Exit_Value__c",
        NULL AS "Year_1_Taxes__c",
        NULL AS "Year_2_Taxes__c",
        NULL AS "Year_3_Taxes__c",
        NULL AS "Year_4_Taxes__c",
        NULL AS "Year_5_Taxes__c",
        NULL AS "Year_6_Taxes__c",
        NULL AS "Year_1_Revenue__c",
        NULL AS "Year_2_Revenue__c",
        NULL AS "Year_3_Revenue__c",
        NULL AS "Year_4_Revenue__c",
        NULL AS "Year_5_Revenue__c",
        NULL AS "Year_1_Expenses__c",
        NULL AS "Year_2_Expenses__c",
        NULL AS "Year_3_Expenses__c",
        NULL AS "Year_4_Expenses__c",
        NULL AS "Year_5_Expenses__c",
        NULL AS "Year_1_Unlevered_Cash_Flow__c",
        NULL AS "Year_2_Unlevered_Cash_Flow__c",
        NULL AS "Year_3_Unlevered_Cash_Flow__c",
        NULL AS "Year_4_Unlevered_Cash_Flow__c",
        NULL AS "Year_5_Unlevered_Cash_Flow__c",
        NULL AS "Year_1_Interest_Warehouse__c",
        NULL AS "Year_2_Interest_Warehouse__c",
        NULL AS "Year_3_Interest_Warehouse__c",
        NULL AS "Year_4_Interest_Warehouse__c",
        NULL AS "Year_5_Interest_Warehouse__c",
        NULL AS "Year_1_Interest_Securitization__c",
        NULL AS "Year_2_Interest_Securitization__c",
        NULL AS "Year_3_Interest_Securitization__c",
        NULL AS "Year_4_Interest_Securitization__c",
        NULL AS "Year_5_Interest_Securitization__c",
        NULL AS "Levered_Equity__c",
        NULL AS "Year_1_Levered_Cash_Flow__c",
        NULL AS "Year_2_Levered_Cash_Flow__c",
        NULL AS "Year_3_Levered_Cash_Flow__c",
        NULL AS "Year_4_Levered_Cash_Flow__c",
        NULL AS "Year_5_Levered_Cash_Flow__c",
        NULL AS "Exit_Value_HPA_Adjusted_ARV__c",
        NULL AS "Exit_Value_Cap_Rate__c",
        NULL AS "P_I_Payment_Warehouse__c",
        NULL AS "P_I_Payment_Securitization__c",
        NULL AS "Equity_Multiple__c",
        NULL AS "Start_Date__c",
        NULL AS "End_of_Period_1__c",
        NULL AS "End_of_Period_2__c",
        NULL AS "End_of_Period_3__c",
        NULL AS "End_of_Period_4__c",
        NULL AS "End_of_Period_5__c",
        sat_melissa.TAX_ASSESSEDVALUETOTAL AS "Assessed_Value__c",
        NULL AS "AddressFormula__c",
        NULL AS "External_ID_1__c",
        NULL AS "External_ID_2__c",
        NULL AS "External_ID_3__c",
        REPLACE(sat_hc_lead.original_address, '-', ' ') AS "Raw_Address__c",
        sat_assumptions.rehab_fee AS "Rehab_Fee_Percent__c",
        sat_assumptions.annual_vacant_utilities AS "Annual_Vacant_Utilities__c",
        sat_assumptions.interest_expense_flip AS "Interest_Expense_Flip_Percent__c",
        sat_assumptions.interest_expense_rent AS "Interest_Expense_Rent_Percent__c",
        sat_assumptions.required_flip_profit AS "Required_Flip_Profit__c",
        sat_assumptions.max_offer_to_list AS "Max_Offer_To_List__c",
        sat_assumptions.expense_growth AS "Expense_Growth__c",
        sat_assumptions.rent_growth AS "Rent_Growth__c",
        sat_assumptions.projected_hpa AS "Projected_HPA__c",
        sat_assumptions.interest_rate_spread AS "Interest_Rate_Spread__c",
        sat_assumptions.vacancy AS "Vacancy_Loss_Percent__c",
        sat_assumptions.bad_debt AS "Bad_Debt_Percent__c",
        sat_assumptions.prop_mgmt AS "Property_Management_Fee_Percent__c",
        sat_assumptions.lease_fee AS "Leasing_Fee_Percent__c",
        sat_assumptions.ltv_underwriting AS "LTV_Underwriting__c",
        sat_assumptions.ltv_securitization AS "LTV_Securitization__c",
        sat_assumptions.initial_vac AS "Initial_Vacancy__c",
        sat_assumptions.hold AS "Hold__c",
        sat_assumptions.exit_cap AS "Assumed_Exit_Cap__c",
        sat_assumptions.req_cap_rate AS "Required_Cap_Rate_Newer__c",
        NULL AS "Required_Cap_Rate_Older__c",
        sat_assumptions.req_discount AS "Required_Discount__c",
        sat_assumptions.exit_costs_flip AS "Exit_Costs_Flip__c",
        sat_assumptions.exit_costs_rent AS "Exit_Costs_Rental__c",
        sat_assumptions.loan_fees AS "Loan_Fees__c",
        sat_assumptions.pre_secur_period AS "Pre_Secur_Period__c",
        sat_assumptions.i_o_period_mnths AS "I_O_Period_Months__c",
        sat_assumptions.amortization_mths AS "Amortization_Months__c",
        "Estimated_Gross_Income__c" - ("Property_Management_Fee__c" + "Leasing_Fee__c" + "Insurance__c" + "Estimated_Taxes__c" + "Estimated_HOA__c" + "Repairs_and_Maintenance__c" + "CapEx__c" + "Turn__c") AS "Net_Operating_Income__c", 
        "List_Price__c" + 800 + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c" AS "Basis__c", 
        CASE WHEN ("Net_Operating_Income__c" / "Required_Cap_Rate_Newer__c"   - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") ) < ("Estimated_ARV__c" * (1 - "Required_Discount__c" ) - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") ) THEN          
            ("Net_Operating_Income__c" / "Required_Cap_Rate_Newer__c"   - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") )
        ELSE 
            ("Estimated_ARV__c" * (1 - "Required_Discount__c" ) - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") )
        END AS "Max_Rental_Bid_Model__c",
        1 - (("Max_Rental_Bid_Model__c" + 800 + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c"  ) / (CASE WHEN "Estimated_ARV__c" = 0 THEN NULL ELSE "Estimated_ARV__c" END) ) AS "Discount_at_Max_Bid__c",
        CASE WHEN ("Estimated_ARV__c" * (1 - 0.05)) /(1 + ((0.20 / 365) * (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" )) ) - ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c") > ("Estimated_ARV__c" * (1 - 0.05)) -  ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c" + "Required_Flip_Profit__c" ) THEN
            ("Estimated_ARV__c" * (1 - 0.05)) /(1 + ((0.20 / 365) * (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" ))) - ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c")           
        ELSE
            ("Estimated_ARV__c" * (1 - 0.05)) -  ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c" + "Required_Flip_Profit__c" )
        END AS "Max_Flip_Bid_Model__c",   
        ("Estimated_ARV__c" * (1 - sat_assumptions.exit_costs_flip )) - ("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Rehab_Budget__c" + "Acquisition_Fees__c") AS "Projected_Flip_Profit__c",                                            
        "Projected_Flip_Profit__c" / IFF(("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Acquisition_Fees__c" + "Rehab_Budget__c") = 0, 1,("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Acquisition_Fees__c" + "Rehab_Budget__c") ) AS "Flip_Project_Return__c",
        "Flip_Project_Return__c" / ((("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" ) / 365) AS "Annualized_Flip_Return__c", 
        CASE WHEN "Max_Rental_Bid_Model__c" >= ("List_Price__c" * 0.90) THEN 
          'Green' 
        WHEN "Max_Rental_Bid_Model__c" >= ("List_Price__c" * 0.70) THEN -- 12.10.20 @ Noon, changed to 70% for Yellow
          'Yellow'
        ELSE 
          'Red'
        END AS "Deal_Color__c",  
        CASE WHEN "Max_Flip_Bid_Model__c" > "Max_Rental_Bid_Model__c" THEN
          "Max_Flip_Bid_Model__c"
        ELSE
          "Max_Rental_Bid_Model__c"
        END AS "Max_Offer_Price__c",      
        NULL AS "Libor_Rate__c",
        NULL AS "Reprocess_Date__c",
        NVL(sat_assumptions.REHAB_MLS_PSF, 20) AS "Rehab_MLS_PSF__c",
        NVL(sat_assumptions.REHAB_AUCTION_PSF, 30) AS "Rehab_Auction_PSF__c",
        sat_assumptions.STATE_INSURANCE_RATE AS "State_Insurance_Rate__c",
        NVL(sat_assumptions.FLOOD_INSURANCE_RATE,0.0000) AS "Flood_Insurance_Rate__c",
        GREATEST(NVL(sat_hc_lead.ETL_INSERTED_DATE, '01/01/1900'),NVL(sat_agent.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_hc_details.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_hc_ltv.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_assumptions.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_melissa.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_zillow.ETL_INSERTED_DATE, '01/01/1900')) AS "ETL_INSERTED_DATE"            
      FROM dv.hub_property hub
      JOIN dv.sat_property_hc_lead_feed sat_hc_lead 
           ON hub.property_key = sat_hc_lead.property_key
           AND sat_hc_lead.is_current = true
      LEFT JOIN dv.link_agent_property link 
           ON sat_hc_lead.PROPERTY_KEY = link.PROPERTY_KEY
      LEFT JOIN dv.HUB_AGENT hub_agent 
           ON hub_agent.AGENT_KEY = link.AGENT_KEY      
      LEFT JOIN dv.SAT_AGENT_HC sat_agent 
           ON hub_agent.AGENT_KEY = sat_agent.AGENT_KEY      
           AND sat_agent.is_current = true         
      LEFT JOIN dv.sat_property_hc_details sat_hc_details 
           ON hub.property_key = sat_hc_details.property_key
           AND sat_hc_details.is_current = true   
      LEFT JOIN dv.sat_property_hc_ltv sat_hc_ltv 
           ON hub.property_key = sat_hc_ltv.property_key
           AND sat_hc_ltv.is_current = true
      LEFT JOIN dv.sat_property_assumptions sat_assumptions 
           ON hub.property_key = sat_assumptions.property_key
           AND sat_assumptions.is_current = true
      LEFT JOIN dv.sat_property_melissa_details sat_melissa 
           ON hub.property_key = sat_melissa.property_key
           AND sat_melissa.is_current = true
      LEFT JOIN dv.sat_property_zillow_details sat_zillow 
           ON hub.property_key = sat_zillow.property_key
           AND sat_zillow.is_current = true

      --FILTER LOGIC - JM-9/25: Moved logic to filter at the HC level vs all properties.
      --***************************************
      -- Start Property Filter: These filters are applied to filter out properties that do not meet Kairos Living's criteria
      --***************************************
      WHERE 1 = 1
        AND "List_Price__c" BETWEEN sat_assumptions.FILT_MIN_PURCHASE_PRICE AND sat_assumptions.FILT_MAX_PURCHASE_PRICE
        AND "Zestimate__c" BETWEEN sat_assumptions.FILT_MIN_ZESTIMATE AND sat_assumptions.FILT_MAX_ZESTIMATE
        AND "Estimated_ARV__c" BETWEEN sat_assumptions.FILT_MIN_AVG_AVM AND sat_assumptions.FILT_MAX_AVG_AVM
        AND "Zillow_Rent__c" BETWEEN sat_assumptions.FILT_MIN_Z_RENT AND sat_assumptions.FILT_MAX_Z_RENT
        AND "Estimated_Rent__c" BETWEEN sat_assumptions.FILT_MIN_AVG_AVM_RENT AND sat_assumptions.FILT_MAX_AVG_AVM_RENT
        AND "Area_Median_Income__c" BETWEEN sat_assumptions.FILT_MIN_AMI AND sat_assumptions.FILT_MAX_AMI
        --AND "Max_Bid_of_List_Price__c" BETWEEN sat_assumptions.FILT_MIN_MAX_BID_LIST_PRICE AND sat_assumptions.FILT_MAX_MAX_BID_LIST_PRICE
        AND "House_Canary_Rent__c" BETWEEN sat_assumptions.FILT_MIN_HC_RENT AND sat_assumptions.FILT_MAX_HC_RENT
        AND "House_Canary_Value__c" BETWEEN sat_assumptions.FILT_MIN_HC_VALUE AND sat_assumptions.FILT_MAX_HC_VALUE
        AND "Square_Footage__c" BETWEEN sat_assumptions.FILT_MIN_SQFT AND sat_assumptions.FILT_MAX_SQFT
        AND "Lot_Size__c" BETWEEN sat_assumptions.FILT_MIN_LOT_SIZE AND sat_assumptions.FILT_MAX_LOT_SIZE
        AND "Beds__c" BETWEEN sat_assumptions.FILT_MIN_BEDS AND sat_assumptions.FILT_MAX_BEDS
        AND "Baths__c" BETWEEN sat_assumptions.FILT_MIN_BATHS AND sat_assumptions.FILT_MAX_BATHS
        AND "Year_Built__c" BETWEEN sat_assumptions.FILT_MIN_YEAR_BUILT AND sat_assumptions.FILT_MAX_YEAR_BUILT
        AND "Deal_Color__c" NOT LIKE 'Red'
        --AND "?Garage" BETWEEN sat_assumptions.FILT_MIN_GARAGE_SPOTS AND sat_assumptions.FILT_MAX_GARAGE_SPOTS
        --AND "?Pool" BETWEEN sat_assumptions.FILT_MIN_POOL AND sat_assumptions.FILT_MAX_POOL      
      --***************************************
      -- END Property Filter
      --***************************************      
      
    --   UNION ALL

    --   --****************  
    --   -- SWIFT
    --   --****************    
    --   SELECT DISTINCT
    --     NULL AS "Id", --We will have two processes. This one will only insert so you do not pass the id.
    --     --false AS "IsDeleted", --DO NOT SEND COLUMN TO SF
    --     NULL AS "MasterRecordId", --NULL
    --     --For swift we want to use the Agent unless there is no agent. Then use the Seller 
    --     CASE WHEN NVL(sat_agent.LISTING_AGENT_NAME,'UNKNOWN') <> 'UNKNOWN' THEN
    --         CASE WHEN RTRIM(LTRIM(REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1)))) = '' THEN
    --             sat_agent.LISTING_AGENT_NAME
    --         ELSE
    --             REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1))
    --         END
    --     WHEN NVL(sat_swift.SELLER_NAME_1,'UNKNOWN') <> 'UNKNOWN' THEN
    --         CASE WHEN REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1)))) - 1)) = '' THEN
    --             sat_swift.SELLER_NAME_1
    --         ELSE
    --             REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1)))) - 1))
    --         END        
    --     ELSE
    --         COALESCE(sat_swift.kl_source_name, 'UNKNOWN')
    --     END AS "LastName",
    --     CASE WHEN NVL(sat_agent.LISTING_AGENT_NAME,'UNKNOWN') <> 'UNKNOWN' and RTRIM(LTRIM(REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1)))) <> '' THEN
    --         SUBSTRING(sat_agent.LISTING_AGENT_NAME, 1, CHARINDEX(' ', sat_agent.LISTING_AGENT_NAME) - 1)
    --     WHEN NVL(sat_swift.SELLER_NAME_1,'UNKNOWN') <> 'UNKNOWN' AND REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_swift.SELLER_NAME_1)))) - 1)) <> '' THEN
    --         SUBSTRING(sat_swift.SELLER_NAME_1, 1, CHARINDEX(' ', sat_swift.SELLER_NAME_1) - 1)
    --     ELSE
    --         NULL
    --     END AS "FirstName",   
    --     NULL AS "Salutation", --null
    --     NULL AS "MiddleName", --null
    --     NULL AS "Suffix", --null
    --     --'ETL Process Test' AS "Name",
    --     '0123h000000roXCAAY' AS "RecordTypeId", --Swift 
    --     NULL AS "Title", --NULL
    --     trim(sat_swift.address_1 || ' ' || NVL(sat_swift.address_2, '')) || ' ' || sat_swift.city || ' ' || sat_swift.state_code || ' ' || CAST(sat_swift.zip AS STRING)  AS "Company",--concat with space the full address
    --     trim(sat_swift.address_1 || ' ' || NVL(sat_swift.address_2, '')) AS "Street", --address of lead
    --     sat_swift.city AS "City", --city of lead
    --     sat_swift.state_code AS "State", --state of lead
    --     sat_swift.zip AS "PostalCode", -- zip of lead
    --     'USA' AS "Country", --Set to USA
    --     NULL AS "Latitude", --TODO need to coalesce this with the google lat 
    --     NULL AS "Longitude",--TODO need to coalesce this with the google long 
    --     NULL AS "GeocodeAccuracy", --NULL
    --     CASE WHEN NVL(sat_agent.listing_agent_phone,'UNKNOWN') <> 'UNKNOWN' THEN
    --         sat_agent.listing_agent_phone
    --     WHEN NVL(sat_swift.seller_phone_1,'UNKNOWN') <> 'UNKNOWN' THEN
    --         sat_swift.seller_phone_1
    --     ELSE
    --         NULL
    --     END AS "Phone", 
    --     NULL AS "MobilePhone", --NULL
    --     IFF(RLIKE(CASE WHEN NVL(sat_agent.listing_agent_email,'UNKNOWN') <> 'UNKNOWN' THEN sat_agent.listing_agent_email WHEN NVL(sat_swift.seller_email_1,'UNKNOWN') <> 'UNKNOWN' THEN sat_swift.seller_email_1 ELSE NULL END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN NVL(sat_agent.listing_agent_email,'UNKNOWN') <> 'UNKNOWN' THEN sat_agent.listing_agent_email WHEN NVL(sat_swift.seller_email_1,'UNKNOWN') <> 'UNKNOWN' THEN sat_swift.seller_email_1 ELSE NULL END, NULL) AS "Email", 
    --     NULL AS "Website", --NULL
    --     sat_swift.pictures_link AS "PhotoUrl", --NULL
    --     NULL AS "LeadSource", --NULL
    --     'Underwriting' AS "Status", -- Status should be set to Underwriting
    --     NULL AS "Industry",--NULL
    --     NULL AS "Rating",--NULL
    --     NULL AS "NumberOfEmployees", --NULL
    --     '0053h000001nRi9AAE' AS "OwnerId", --SF SERVICE ACCOUNT OWNER ID
    --     NULL AS "IsConverted", --FALSE
    --     NULL AS "ConvertedDate", --NULL
    --     NULL AS "ConvertedAccountId", --NULL
    --     NULL AS "ConvertedContactId", --NULL
    --     NULL AS "ConvertedOpportunityId", --NULL
    --     true AS "IsUnreadByOwner", --TRUE
    --     --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "CreatedDate",--DO NOT SEND COLUMN TO SF
    --     --'0053h000001nRi9AAE' AS "CreatedById",--DO NOT SEND COLUMN TO SF
    --     --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastModifiedDate",--DO NOT SEND COLUMN TO SF
    --     --'0053h000001nRi9AAE' AS "LastModifiedById",--DO NOT SEND COLUMN TO SF
    --     NULL AS "SystemModstamp", --NULL
    --     NULL AS "LastActivityDate", --NULL
    --     --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastViewedDate",--DO NOT SEND COLUMN TO SF
    --     --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastReferencedDate",--DO NOT SEND COLUMN TO SF
    --     NULL AS "Jigsaw", --NULL
    --     NULL AS "JigsawContactId", --NULL
    --     NULL AS "EmailBouncedReason", --NULL
    --     NULL AS "EmailBouncedDate", --NULL
    --     'Swift' AS "Type__c", --TODO MLS OR SWIFT DEPENDING ON HUB SOURCE
    --     'Single Property' AS "Subtype__c", --???
    --     hub.property_key AS "Unique_ID__c",
    --     sat_swift.bedrooms AS "Beds__c",
    --     sat_swift.bathrooms AS "Baths__c",
    --     SUBSTRING(sat_swift.SELLER_NAME_1, 1, CHARINDEX(' ', sat_swift.SELLER_NAME_1) - 1) AS "Additional_Seller_First_Name__c",
    --     REVERSE(SUBSTRING(REVERSE(sat_swift.SELLER_NAME_1), 1, CHARINDEX(' ', REVERSE(sat_swift.SELLER_NAME_1)) - 1)) AS "Additional_Seller_Last_Name__c",
    --     SUBSTRING(sat_swift.SELLER_NAME_2, 1, CHARINDEX(' ', sat_swift.SELLER_NAME_2) - 1) AS "Additional_Seller_First_Name_2__c",
    --     REVERSE(SUBSTRING(REVERSE(sat_swift.SELLER_NAME_2), 1, CHARINDEX(' ', REVERSE(sat_swift.SELLER_NAME_2)) - 1)) AS "Additional_Seller_Last_Name_2__c",
    --     NVL(SUBSTRING(sat_agent.LISTING_AGENT_NAME, 1, CHARINDEX(' ', sat_agent.LISTING_AGENT_NAME) - 1), 'Unknown') AS "Additional_Broker_First_Name__c", 
    --     NVL(REVERSE(SUBSTRING(REVERSE(sat_agent.LISTING_AGENT_NAME), 1, CHARINDEX(' ', REVERSE(sat_agent.LISTING_AGENT_NAME)) - 1)), 'Unknown') AS "Additional_Broker_Last_Name__c",
    --     sat_swift.kl_source_name AS "Lead_Source__c",
    --     (NVL(sat_hc_details.V_PRICE_MEAN, 0) + NVL(sat_zillow.zestimate, 0) + NVL(sat_melissa.estimatedvalue_estimatedvalue,0)) / CASE WHEN (NVL(sat_hc_details.V_PRICE_MEAN, 0) + NVL(sat_zillow.zestimate, 0) + NVL(sat_melissa.estimatedvalue_estimatedvalue,0)) = 0 THEN 1 ELSE (iff(sat_melissa.estimatedvalue_estimatedvalue > 0, 1, 0) + iff(sat_hc_details.V_PRICE_MEAN > 0, 1, 0) + iff(sat_zillow.zestimate > 0, 1, 0)) END AS "Estimated_ARV__c",
    --     NULL AS "Estimated_As_Is_Value__c",
    --     NVL(sat_swift.hoa_fee, 0)  * NVL(sat_assumptions.HOA_MULTIPLIER, 0) AS "Estimated_HOA__c",
    --     NULL AS "Initial_Bid_Price__c",
    --     NULL AS "Counter_Offer_Price__c",
    --     NULL AS "Best_and_Final_Price__c",
    --     NULL AS "Title_Company__c",
    --     NULL AS "Parcel_PIN__c",
    --     sat_swift.year_built AS "Year_Built__c",
    --     NVL(REPLACE(sat_swift.square_footage, ',', ''), 900) AS "Square_Footage__c",
    --     sat_swift.occupancy_v_o AS "Tenanted_Yes_No__c",
    --     'Vacant' AS "Owner_Occupied_Yes_No__c", --Assume Vacant
    --     0 AS "Earnest_Money__c",
    --     0 AS "Credit_at_Closing__c",
    --     NULL AS "Title_Diligence_Objection_Date__c",
    --     NULL AS "Inspection_Diligence_Objection_Date__c",
    --     NULL AS "Survey_Diligence_Objection_Date__c",
    --     NULL AS "Contract_Expiration_Date__c",
    --     NULL AS "Closing_Date__c",
    --     NULL AS "Pre_Opportunity_Offer_Amount__c",
    --     NULL AS "Landing_URL__c",
    --     NULL AS "Referral_URL__c",
    --     NULL AS "Swift_Fee__c",
    --     NULL AS "Debt__c",
    --     NULL AS "Rent_Comp_1__c",
    --     NULL AS "Rent_Comp_1_Comments__c",
    --     NULL AS "Rent_Comp_2__c",
    --     NULL AS "Rent_Comp_2_Comments__c",
    --     NULL AS "Rent_Comp_3__c",
    --     NULL AS "Rent_Comp_3_Comments__c",
    --     NULL AS "Rent_Input__c",
    --     NULL AS "Value_Comp_1__c",
    --     NULL AS "Value_Comp_1_Comments__c",
    --     NULL AS "Value_Comp_2__c",
    --     NULL AS "Value_Comp_2_Comments__c",
    --     NULL AS "Value_Comp_3__c",
    --     NULL AS "Value_Comp_3_Comments__c",
    --     NULL AS "Value_Input__c",
    --     sat_zillow.zestimate AS "Zestimate__c",
    --     sat_hc_ltv.property_value_mean AS "House_Canary_Value__c", --ltv property_value_mean
    --     sat_melissa.estimatedvalue_estimatedvalue AS "Melissa_Value__c",
    --     sat_zillow.rental_zestimate AS "Zillow_Rent__c",
    --     sat_hc_details.rv_price_mean AS "House_Canary_Rent__c",
    --     NULL AS "Construction_Estimate__c",
    --     REPLACE(REPLACE(sat_swift.asking_price, '$', ''), ',', '') AS "List_Price__c",
    --     CASE WHEN NVL("List_Price__c", 0) * 0.9 > NVL("Melissa_Value__c", 0) then 
    --        NVL("List_Price__c", 0) * 0.9
    --     ELSE 
    --        NVL("Melissa_Value__c", 0) * 0.9
    --     END * NVL(sat_assumptions.county_avg, sat_assumptions.state_tax_rate) AS "Estimated_Taxes__c",             
    --     NULL AS "Approval_Comments__c",
    --     NULL AS "Reject_Reason__c",
    --     sat_zillow.zillowurl AS "Zillow_Link__c",
    --     REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(CONCAT('https://pexp.housecanary.com/search?address_slug=', REPLACE(trim(sat_swift.address_1 || ' ' || NVL(sat_swift.address_2, '')) || ' ' || sat_swift.city || ' ' || sat_swift.state_code || ' ' || CAST(sat_swift.zip AS STRING), ' ', '-'), '&street_address=', REPLACE(trim(sat_swift.address_1 || ' ' || NVL(sat_swift.address_2, '')), ' ', '%20'), '&zipcode=', CAST(sat_swift.zip AS STRING) ), 'Road', 'Rd'), 'Avenue', 'Ave'), 'Street', 'St'), 'Lane', 'LN'), 'Trail', 'Trl'), 'Circle', 'Cir'), 'Place', 'PL'), 'Court', 'Ct'), 'Drive', 'Dr'),'Northeast', 'NE'), 'Northwest', 'NW'), 'Southeast', 'SE'), 'southwest', 'southwest'), 'North', 'N'), 'South', 'S'), 'West', 'W'), 'East', 'E')  AS "House_Canary_Link__c", --235%20Krause%20Ave%20W/55328/Delano/MN/45.027752/-93.801094?listing_id=5620196&listing_source=385)
    --     CONCAT('https://www.google.com/maps/place/', trim(sat_swift.address_1 || ' ' || NVL(sat_swift.address_2, '')) || ' ' || sat_swift.city || ' ' || sat_swift.state_code || ' ' || CAST(sat_swift.zip AS STRING)) AS "Google_Search_Link__c",
    --     NULL AS "Offer_ARV__c",
    --     NULL AS "Dual_Track__c",
    --     NULL AS "Restricted_Source__c",
    --     CASE WHEN (NVL(sat_zillow.rental_zestimate,0) = 0 AND (NVL(sat_hc_details.rv_price_mean,0) > 0)) THEN -- No Zillow, yes HC
	-- 		CASE WHEN (NVL(sat_hc_details.rv_price_mean,0) / (sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME / 3)) <= 1 THEN sat_hc_details.rv_price_mean -- Compare HC Rent to AMI Rent. If less, use it.
	-- 		ELSE sat_hc_details.rv_price_lwr END -- If HC Rent > AMI Rent, use HC Rent Lower.
	-- 	WHEN (NVL(sat_zillow.rental_zestimate,0) > 0 AND (NVL(sat_hc_details.rv_price_mean,0) > 0)) -- Both populated
	-- 		THEN (sat_zillow.rental_zestimate + sat_hc_details.rv_price_mean) / 2 -- The logic here is to try and compare the two numbers and see if they are within the HC Z Rent Basis number (15%). Because if not then it just goes to the 'Use Zillow'
	-- 	WHEN (NVL(sat_zillow.rental_zestimate,0) > 0 AND (NVL(sat_hc_details.rv_price_mean,0) = 0)) THEN-- Yes Zillow, no HC
	-- 		CASE WHEN ((sat_zillow.rental_zestimate * (1 + sat_assumptions.ZILLOW_PREMIUM)) > (sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME / 3)) THEN sat_zillow.rental_zestimate -- compare z rent with premium to census tract
	-- 		ELSE (sat_zillow.rental_zestimate * (1 + sat_assumptions.ZILLOW_PREMIUM)) END
	-- 	ELSE 950 -- default to 950
	-- 	END AS "Estimated_Rent__c",     
    --     "Estimated_Rent__c" * 12 AS "Gross_Rent__c",
    --     "Gross_Rent__c" * (NVL(sat_assumptions.vacancy, .04) + nvl(sat_assumptions.bad_debt, .01)) AS "Bad_Debt_and_Vacancy__c",        
    --     "Gross_Rent__c" - "Bad_Debt_and_Vacancy__c" AS "Estimated_Gross_Income__c",
    --     "Estimated_Gross_Income__c" * sat_assumptions.prop_mgmt AS "Property_Management_Fee__c",
    --     "Estimated_Rent__c" * (sat_assumptions.lease_fee) + 250 * (sat_assumptions.lease_fee) + 250 AS "Leasing_Fee__c",
    --     ((CASE WHEN 900 > NVL("Square_Footage__c", 0) THEN 900 ELSE "Square_Footage__c" end * 75) + "Estimated_Gross_Income__c") * (COALESCE(sat_assumptions.MSA_RATE,sat_assumptions.state_insurance_rate, 0) + NVL(sat_assumptions.FLOOD_INSURANCE_RATE,0)) / 100 + 125 AS "Insurance__c",
    --     NULL AS "Cap_Rate__c",     
    --     NULL AS "Portfolio__c",
    --     IFF(RLIKE(CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, NULL) AS "Additional_Broker_Email__c",
    --     IFF(RLIKE(sat_swift.seller_email_1, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), sat_swift.seller_email_1, NULL) AS "Additional_Seller_Email__c",
    --     IFF(RLIKE(sat_swift.seller_email_2, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), sat_swift.seller_email_2, NULL) AS "Additional_Seller_Email_2__c",
    --     IFF(RLIKE(CASE WHEN NVL(sat_agent.listing_agent_email,'UNKNOWN') <> 'UNKNOWN' THEN sat_agent.listing_agent_email WHEN NVL(sat_swift.seller_email_1,'UNKNOWN') <> 'UNKNOWN' THEN sat_swift.seller_email_1 ELSE NULL END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN NVL(sat_agent.listing_agent_email,'UNKNOWN') <> 'UNKNOWN' THEN sat_agent.listing_agent_email WHEN NVL(sat_swift.seller_email_1,'UNKNOWN') <> 'UNKNOWN' THEN sat_swift.seller_email_1 ELSE NULL END, NULL) AS "Primary_Contact_Email__c",      
    --     NULL AS "Title_Email__c",
    --     sat_agent.listing_agent_phone AS "Additional_Broker_Phone__c",
    --     sat_swift.seller_phone_1 AS "Additional_Seller_Phone__c",
    --     sat_swift.seller_phone_2 AS "Additional_Seller_Phone_2__c",
      
    --     CASE WHEN NVL(sat_agent.listing_agent_phone,'UNKNOWN') <> 'UNKNOWN' THEN
    --         sat_agent.listing_agent_phone
    --     WHEN NVL(sat_swift.seller_phone_1,'UNKNOWN') <> 'UNKNOWN' THEN
    --         sat_swift.seller_phone_1
    --     ELSE
    --         NULL
    --     END AS "Primary_Contact_Phone__c",      
    --     NULL AS "Ready_for_Offer__c",
    --     NULL AS "County__c",
    --     NULL AS "opportunityflag__c",
    --     NULL AS "State__c", --Set to null per Anand via 7/23
    --     NULL AS "Address__c", --Set to null per Anand via 7/23
    --     NULL AS "Zip__c", --Set to null per Anand via 7/23
    --     NULL AS "City__c", --Set to null per Anand via 7/23
    --     NULL AS "stateformula__c",
    --     NULL AS "Zipformula__c",
    --     NULL AS "City_Formula__c",
    --     sat_hc_details.CENSUS_MSA_NAME AS "MSA__c",
    --     TRY_TO_DATE(sat_swift.lease_end_date) AS "In_Place_Lease_End_Date__c",
    --     TRY_TO_NUMBER(sat_swift.rent_monthly_in_place) AS "In_Place_Rent__c",
    --     dateadd(day, 30, CURRENT_DATE) AS "Projected_Acquisition_Date__c", --30 days after the lead date
    --     sat_assumptions.dom_flip AS "Days_on_Market_Flip__c",
    --     sat_assumptions.dom_rent AS "Days_on_Market_Rent__c",
    --     sat_assumptions.m_t AS "Marketing_And_Tech__c",
    --     sat_assumptions.Traditional AS "Acquisition_Fees__c",
    --     "Square_Footage__c" * (CASE WHEN "Type__c" like 'Auction' then NVL(sat_assumptions.REHAB_AUCTION_PSF, 30) ELSE NVL(sat_assumptions.REHAB_MLS_PSF, 20) END) AS "Rehab_Budget__c",
    --     CASE WHEN (("Rehab_Budget__c" / 1000) + 7) >= 21 THEN
    --         DATEADD(DAY, 21, "Projected_Acquisition_Date__c")
    --     ELSE
    --         DATEADD(DAY, TO_NUMBER((("Rehab_Budget__c" / 1000) + 7)), "Projected_Acquisition_Date__c")
    --     END AS "Projected_List_Date__c",      
    --     sat_zillow.zpid AS "Zillow_ID__c",
    --     sat_hc_details.assessment_tax_amount AS "House_Canary_Taxes__c",
    --     sat_zillow.offmarket_zestimate AS "Off_Market_Zestimate__c",
    --     NULL AS "Blind_House_Canary_AVM__c",
    --     sat_zillow.lower AS "Zestimate_Low__c",
    --     sat_zillow.upper AS "Zestimate_High__c",
    --     sat_hc_details.v_price_lower AS "House_Canary_Value_Low__c",
    --     sat_hc_details.v_price_upper AS "House_Canary_Value_High__c",
    --     sat_zillow.rental_lower AS "Zillow_Rent_Low__c",
    --     sat_zillow.rental_upper AS "Zillow_Rent_High__c",
    --     sat_hc_details.rv_price_lwr AS "House_Canary_Rent_Low__c", --Rental Value Price Lower
    --     sat_hc_details.rv_price_upr AS "House_Canary_Rent_High__c",--Rental Value Price Upper
    --     sat_assumptions.r_m AS "Repairs_and_Maintenance__c",
    --     sat_assumptions.turn AS "Turn__c",
    --     sat_assumptions.capex AS "CapEx__c",
    --     NULL AS "Tax_Input__c",
    --     NULL AS "HOA_Input_Annual__c",
    --     NULL AS "Public_Remarks__c",
    --     NULL AS "Private_Remarks__c",
    --     NULL AS "Broker_Company__c",--NULL for Swift
    --     sat_agent.listing_agent_phone AS "Broker_Phone__c",
    --     sat_swift.seller_phone_1 AS "Seller_Phone__c",
    --     NULL AS "Deal_Name_Portfolio_Tag__c",
    --     "Rehab_Budget__c" * sat_assumptions.rehab_fee AS "Rehab_Fee__c", 
    --     NULL AS "Projected_Sale_Date__c",
    --     NULL AS "Projected_Lease_Date__c",
    --     (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c") / 365 * (sat_assumptions.ANNUAL_VACANT_UTILITIES + "Insurance__c" + "Estimated_HOA__c" + "Estimated_Taxes__c") AS "Holding_Costs_Flip__c",        
    --     (("Projected_List_Date__c" + "Days_on_Market_Rent__c") - "Projected_Acquisition_Date__c") / 365 * (sat_assumptions.ANNUAL_VACANT_UTILITIES + "Insurance__c" + "Estimated_HOA__c" + "Estimated_Taxes__c") AS "Holding_Costs_Rent__c",
    --     "Holding_Costs_Flip__c" + "Rehab_Budget__c" + "Acquisition_Fees__c" + "List_Price__c" AS "Cost_Basis_Flip__c",        
    --     "List_Price__c" + "Marketing_And_Tech__c" + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c" AS "Cost_Basis_Rent__c",
    --     NULL AS "Max_Bid_of_List_Price__c",
    --     NULL AS "Unlevered_IRR__c",
    --     sat_assumptions.ami_median_income_households AS "Area_Median_Income__c",
    --     TRY_TO_NUMERIC("Area_Median_Income__c") / 36 AS "Area_Median_Income_Rent__c",
    --     NULL AS "AMI_Rent_Variance__c",
    --     sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME AS "Census_Tract_Income__c",
    --     ("Census_Tract_Income__c"/3) / 12 AS "Census_Tract_Rent__c",
    --     NULL AS "Zillow_Standard_Deviation__c",
    --     NULL AS "House_Canary_Standard_Deviation__c",-- 7/24 took out sat_hc_ltv.fsd because it is a calculated field.
    --     NULL AS "AVM_Standard_Deviation__c",
    --     NULL AS "Zillow_Rent_Standard_Deviation__c",
    --     NULL AS "House_Canary_Rent_Std_Dev__c", --7/24 took out sat_hc_details.rv_fsd because it is a calculated field??
    --     NULL AS "Rent_AVM_Standard_Deviation__c",
    --     NULL AS "AVM_Variance_Check__c",
    --     sat_hc_details.flood_zone AS "Flood_Zone__c",
    --     sat_hc_details.property_number_of_bedrooms AS "House_Canary_Beds__c",
    --     sat_hc_details.property_total_bath_count AS "House_Canary_Baths__c",
    --     sat_hc_details.property_sqft AS "House_Canary_Square_Feet__c",
    --     sat_hc_details.property_year_built AS "House_Canary_Year_Built__c",
    --     sat_melissa.INTROOMINFO_BEDROOMSCOUNT AS "Assessment_Beds__c",
    --     sat_melissa.INTROOMINFO_BATHCOUNT + (sat_melissa.INTROOMINFO_PARTIALBATHCOUNT * .5) AS "Assessment_Baths__c",
    --     sat_melissa.propertysize_areabuilding AS "Assessment_Square_Feet__c",
    --     sat_melissa.PROPERTYUSEINFO_YEARBUILT AS "Assessment_Year_Built__c",
    --     sat_hc_details.census_tract AS "House_Canary_Census_Tract__c",
    --     SUBSTR(sat_hc_details.census_tract, 1, 2) AS "State_Code__c",
    --     SUBSTR(sat_hc_details.census_tract, 3, 3) AS "County_Code__c",
    --     SUBSTR(sat_hc_details.census_tract, 6) AS "Census_Tract_Code__c",
    --     sat_hc_ltv.total_lien AS "House_Canary_Debt__c",
    --     REPLACE(sat_swift.lot_size, ',', '') AS "Lot_Size__c",
    --     NULL AS "Equity_Contribution__c",
    --     NULL AS "Loan_Amount_Warehouse__c",
    --     NULL AS "Loan_Amount_Securitization__c",
    --     NULL AS "Loan_Refinance__c",
    --     NULL AS "Interest_Expense_Rent__c",
    --     NULL AS "Cash_Flow__c",
    --     NULL AS "Total_Days_2020__c",--DATEDIFF(DAY, dateadd(day, 30, TO_DATE('2020-07-21')), LAST_DAY(TO_DATE('2020-01-01'), 'year')) AS "Total_Days_2020__c",
    --     NULL AS "Lease_Days_2020__c",
    --     NULL AS "First_Loan_Payment_Warehouse__c",
    --     NULL AS "First_Loan_Payment_Securitization__c",
    --     NULL AS "Exit_Value__c",
    --     NULL AS "Year_1_Taxes__c",
    --     NULL AS "Year_2_Taxes__c",
    --     NULL AS "Year_3_Taxes__c",
    --     NULL AS "Year_4_Taxes__c",
    --     NULL AS "Year_5_Taxes__c",
    --     NULL AS "Year_6_Taxes__c",
    --     NULL AS "Year_1_Revenue__c",
    --     NULL AS "Year_2_Revenue__c",
    --     NULL AS "Year_3_Revenue__c",
    --     NULL AS "Year_4_Revenue__c",
    --     NULL AS "Year_5_Revenue__c",
    --     NULL AS "Year_1_Expenses__c",
    --     NULL AS "Year_2_Expenses__c",
    --     NULL AS "Year_3_Expenses__c",
    --     NULL AS "Year_4_Expenses__c",
    --     NULL AS "Year_5_Expenses__c",
    --     NULL AS "Year_1_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_2_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_3_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_4_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_5_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_1_Interest_Warehouse__c",
    --     NULL AS "Year_2_Interest_Warehouse__c",
    --     NULL AS "Year_3_Interest_Warehouse__c",
    --     NULL AS "Year_4_Interest_Warehouse__c",
    --     NULL AS "Year_5_Interest_Warehouse__c",
    --     NULL AS "Year_1_Interest_Securitization__c",
    --     NULL AS "Year_2_Interest_Securitization__c",
    --     NULL AS "Year_3_Interest_Securitization__c",
    --     NULL AS "Year_4_Interest_Securitization__c",
    --     NULL AS "Year_5_Interest_Securitization__c",
    --     NULL AS "Levered_Equity__c",
    --     NULL AS "Year_1_Levered_Cash_Flow__c",
    --     NULL AS "Year_2_Levered_Cash_Flow__c",
    --     NULL AS "Year_3_Levered_Cash_Flow__c",
    --     NULL AS "Year_4_Levered_Cash_Flow__c",
    --     NULL AS "Year_5_Levered_Cash_Flow__c",
    --     NULL AS "Exit_Value_HPA_Adjusted_ARV__c",
    --     NULL AS "Exit_Value_Cap_Rate__c",
    --     NULL AS "P_I_Payment_Warehouse__c",
    --     NULL AS "P_I_Payment_Securitization__c",
    --     NULL AS "Equity_Multiple__c",
    --     NULL AS "Start_Date__c",
    --     NULL AS "End_of_Period_1__c",
    --     NULL AS "End_of_Period_2__c",
    --     NULL AS "End_of_Period_3__c",
    --     NULL AS "End_of_Period_4__c",
    --     NULL AS "End_of_Period_5__c",
    --     sat_melissa.TAX_ASSESSEDVALUETOTAL AS "Assessed_Value__c", 
    --     NULL AS "AddressFormula__c",
    --     NULL AS "External_ID_1__c",
    --     NULL AS "External_ID_2__c",
    --     NULL AS "External_ID_3__c",
    --     REPLACE(sat_swift.original_address, '-', ' ') AS "Raw_Address__c",
    --     sat_assumptions.rehab_fee AS "Rehab_Fee_Percent__c",
    --     sat_assumptions.annual_vacant_utilities AS "Annual_Vacant_Utilities__c",
    --     sat_assumptions.interest_expense_flip AS "Interest_Expense_Flip_Percent__c",
    --     sat_assumptions.interest_expense_rent AS "Interest_Expense_Rent_Percent__c",
    --     sat_assumptions.required_flip_profit AS "Required_Flip_Profit__c",
    --     sat_assumptions.max_offer_to_list AS "Max_Offer_To_List__c",
    --     sat_assumptions.expense_growth AS "Expense_Growth__c",
    --     sat_assumptions.rent_growth AS "Rent_Growth__c",
    --     sat_assumptions.projected_hpa AS "Projected_HPA__c",
    --     sat_assumptions.interest_rate_spread AS "Interest_Rate_Spread__c",
    --     sat_assumptions.vacancy AS "Vacancy_Loss_Percent__c",
    --     sat_assumptions.bad_debt AS "Bad_Debt_Percent__c",
    --     sat_assumptions.prop_mgmt AS "Property_Management_Fee_Percent__c",
    --     sat_assumptions.lease_fee AS "Leasing_Fee_Percent__c",
    --     sat_assumptions.ltv_underwriting AS "LTV_Underwriting__c",
    --     sat_assumptions.ltv_securitization AS "LTV_Securitization__c",
    --     sat_assumptions.initial_vac AS "Initial_Vacancy__c",
    --     sat_assumptions.hold AS "Hold__c",
    --     sat_assumptions.exit_cap AS "Assumed_Exit_Cap__c",
    --     sat_assumptions.req_cap_rate AS "Required_Cap_Rate_Newer__c",
    --     NULL AS "Required_Cap_Rate_Older__c",
    --     sat_assumptions.req_discount AS "Required_Discount__c",
    --     sat_assumptions.exit_costs_flip AS "Exit_Costs_Flip__c",
    --     sat_assumptions.exit_costs_rent AS "Exit_Costs_Rental__c",
    --     sat_assumptions.loan_fees AS "Loan_Fees__c",
    --     sat_assumptions.pre_secur_period AS "Pre_Secur_Period__c",
    --     sat_assumptions.i_o_period_mnths AS "I_O_Period_Months__c",
    --     sat_assumptions.amortization_mths AS "Amortization_Months__c",
    --     "Estimated_Gross_Income__c" - ("Property_Management_Fee__c" + "Leasing_Fee__c" + "Insurance__c" + "Estimated_Taxes__c" + "Estimated_HOA__c" + "Repairs_and_Maintenance__c" + "CapEx__c" + "Turn__c") AS "Net_Operating_Income__c", 
    --     "List_Price__c" + 800 + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c" AS "Basis__c",
    --     CASE WHEN ("Net_Operating_Income__c" / "Required_Cap_Rate_Newer__c"   - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") ) < ("Estimated_ARV__c" * (1 - "Required_Discount__c" ) - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") ) THEN          
    --         ("Net_Operating_Income__c" / "Required_Cap_Rate_Newer__c"   - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") )
    --     ELSE 
    --         ("Estimated_ARV__c" * (1 - "Required_Discount__c" ) - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") )
    --     END AS "Max_Rental_Bid_Model__c",
    --     1 - (("Max_Rental_Bid_Model__c" + 800 + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c"  ) / (CASE WHEN "Estimated_ARV__c" = 0 THEN NULL ELSE "Estimated_ARV__c" END) ) AS "Discount_at_Max_Bid__c",
    --     CASE WHEN ("Estimated_ARV__c" * (1 - 0.05)) /(1 + ((0.20 / 365) * (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" )) ) - ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c") > ("Estimated_ARV__c" * (1 - 0.05)) -  ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c" + "Required_Flip_Profit__c" ) THEN
    --         ("Estimated_ARV__c" * (1 - 0.05)) /(1 + ((0.20 / 365) * (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" ))) - ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c")           
    --     ELSE
    --         ("Estimated_ARV__c" * (1 - 0.05)) -  ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c" + "Required_Flip_Profit__c" )
    --     END AS "Max_Flip_Bid_Model__c",  
    --     ("Estimated_ARV__c" * (1 - sat_assumptions.exit_costs_flip )) - ("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Rehab_Budget__c" + "Acquisition_Fees__c") AS "Projected_Flip_Profit__c",                                            
    --     "Projected_Flip_Profit__c" / IFF(("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Acquisition_Fees__c" + "Rehab_Budget__c") = 0, 1,("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Acquisition_Fees__c" + "Rehab_Budget__c") ) AS "Flip_Project_Return__c",
    --     "Flip_Project_Return__c" / ((("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" ) / 365) AS "Annualized_Flip_Return__c",   
      
    --     CASE WHEN "Max_Rental_Bid_Model__c" >= ("List_Price__c" * 0.90) THEN 
    --       'Green' 
    --     WHEN "Max_Rental_Bid_Model__c" >= ("List_Price__c" * 0.80) THEN 
    --       'Yellow'
    --     ELSE 
    --       'Red'
    --     END AS "Deal_Color__c",  
    --     CASE WHEN "Max_Flip_Bid_Model__c" > "Max_Rental_Bid_Model__c" THEN
    --       "Max_Flip_Bid_Model__c"
    --     ELSE
    --       "Max_Rental_Bid_Model__c"
    --     END AS "Max_Offer_Price__c",          
    --     NULL AS "Libor_Rate__c",
    --     NULL AS "Reprocess_Date__c",
    --     NVL(sat_assumptions.REHAB_MLS_PSF, 20) AS "Rehab_MLS_PSF__c",
    --     NVL(sat_assumptions.REHAB_AUCTION_PSF, 30) AS "Rehab_Auction_PSF__c",
    --     sat_assumptions.STATE_INSURANCE_RATE AS "State_Insurance_Rate__c",
    --     NVL(sat_assumptions.FLOOD_INSURANCE_RATE,0.0000) AS "Flood_Insurance_Rate__c",
    --     GREATEST(NVL(sat_swift.ETL_INSERTED_DATE, '01/01/1900'),NVL(sat_agent.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_hc_details.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_hc_ltv.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_assumptions.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_melissa.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_zillow.ETL_INSERTED_DATE, '01/01/1900')) AS "ETL_INSERTED_DATE"            
    --   FROM dv.hub_property hub
    --   JOIN dv.sat_property_swift sat_swift 
    --        ON hub.property_key = sat_swift.property_key
    --        AND sat_swift.is_current = true
    --   LEFT JOIN dv.link_agent_property link 
    --        ON sat_swift.PROPERTY_KEY = link.PROPERTY_KEY
    --   LEFT JOIN dv.HUB_AGENT hub_agent 
    --        ON hub_agent.AGENT_KEY = link.AGENT_KEY      
    --   LEFT JOIN dv.SAT_AGENT_SWIFT sat_agent 
    --        ON hub_agent.AGENT_KEY = sat_agent.AGENT_KEY      
    --        AND sat_agent.is_current = true        
    --   JOIN dv.sat_property_assumptions sat_assumptions 
    --        ON hub.property_key = sat_assumptions.property_key
    --        AND sat_assumptions.source_name = sat_swift.kl_source_name      
    --        AND sat_assumptions.is_current = true
    --   LEFT JOIN dv.sat_property_hc_details sat_hc_details 
    --        ON hub.property_key = sat_hc_details.property_key
    --        AND sat_hc_details.is_current = true
    --   LEFT JOIN dv.sat_property_hc_ltv sat_hc_ltv 
    --        ON hub.property_key = sat_hc_ltv.property_key
    --        AND sat_hc_ltv.is_current = true
    --   LEFT JOIN dv.sat_property_melissa_details sat_melissa 
    --        ON hub.property_key = sat_melissa.property_key
    --        AND sat_melissa.is_current = true
    --   LEFT JOIN dv.sat_property_zillow_details sat_zillow 
    --        ON hub.property_key = sat_zillow.property_key
    --        AND sat_zillow.is_current = true
      
    --   UNION ALL

    --   --****************  
    --   -- ONE OFF
    --   --****************  
    --   SELECT DISTINCT
    --     NULL AS "Id", --We will have two processes. This one will only insert so you do not pass the id.
    --     --false AS "IsDeleted", --DO NOT SEND COLUMN TO SF
    --     NULL AS "MasterRecordId", --NULL
    --     CASE WHEN NVL(sat_agent.LISTING_AGENT_NAME,'UNKNOWN') <> 'UNKNOWN' THEN
    --         CASE WHEN RTRIM(LTRIM(REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1)))) = '' THEN
    --             sat_agent.LISTING_AGENT_NAME
    --         ELSE
    --             REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1))
    --         END
    --     ELSE
    --         COALESCE(one_off.source_name, 'UNKNOWN')
    --     END AS "LastName",
    --     CASE WHEN NVL(sat_agent.LISTING_AGENT_NAME,'UNKNOWN') <> 'UNKNOWN' AND RTRIM(LTRIM(REVERSE(SUBSTRING(REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME))), 1, CHARINDEX(' ', REVERSE(RTRIM(LTRIM(sat_agent.LISTING_AGENT_NAME)))) - 1)))) <> '' THEN
    --         SUBSTRING(sat_agent.LISTING_AGENT_NAME, 1, CHARINDEX(' ', sat_agent.LISTING_AGENT_NAME) - 1)
    --     ELSE
    --         NULL
    --     END AS "FirstName",           
    --     NULL AS "Salutation", --null
    --     NULL AS "MiddleName", --null
    --     NULL AS "Suffix", --null
    --     --'ETL Process Test' AS "Name",
    --     '0123h000000roX2AAI' AS "RecordTypeId", --Record Type Id Standard for One Off and HC
    --     NULL AS "Title", --NULL
    --     one_off.address || ' ' || one_off.city || ' ' || one_off.state_code || ' ' || CAST(one_off.zip AS STRING)  AS "Company",--concat with space the full address
    --     one_off.address AS "Street", --address of lead
    --     one_off.city AS "City", --city of lead
    --     one_off.state_code AS "State", --state of lead
    --     one_off.zip AS "PostalCode", -- zip of lead
    --     'USA' AS "Country", --Set to USA
    --     one_off.lat AS "Latitude", --TODO need to coalesce this with the google lat 
    --     one_off.long AS "Longitude",--TODO need to coalesce this with the google long 
    --     NULL AS "GeocodeAccuracy", --NULL
    --     CASE WHEN UPPER(sat_agent.listing_agent_phone) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_phone END AS "Phone", --NULL
    --     NULL AS "MobilePhone", --NULL
    --     IFF(RLIKE(CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, NULL) AS "Email",
    --     NULL AS "Website", --NULL
    --     NULL AS "PhotoUrl", --NULL
    --     NULL AS "LeadSource", --NULL
    --     'Underwriting' AS "Status", -- Status should be set to Underwriting
    --     NULL AS "Industry",--NULL
    --     NULL AS "Rating",--NULL
    --     NULL AS "NumberOfEmployees", --NULL
    --     '0053h000001nRi9AAE' AS "OwnerId", --SF SERVICE ACCOUNT OWNER ID
    --     NULL AS "IsConverted", --FALSE
    --     NULL AS "ConvertedDate", --NULL
    --     NULL AS "ConvertedAccountId", --NULL
    --     NULL AS "ConvertedContactId", --NULL
    --     NULL AS "ConvertedOpportunityId", --NULL
    --     true AS "IsUnreadByOwner", --TRUE
    --     --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "CreatedDate",--DO NOT SEND COLUMN TO SF
    --     --'0053h000001nRi9AAE' AS "CreatedById",--DO NOT SEND COLUMN TO SF
    --     --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastModifiedDate",--DO NOT SEND COLUMN TO SF
    --     --'0053h000001nRi9AAE' AS "LastModifiedById",--DO NOT SEND COLUMN TO SF
    --     NULL AS "SystemModstamp", --NULL
    --     NULL AS "LastActivityDate", --NULL
    --     --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastViewedDate",--DO NOT SEND COLUMN TO SF
    --     --to_varchar(convert_timezone('UTC', current_timestamp()), 'YYYY-MM-DDThh:mm:ssZ') AS "LastReferencedDate",--DO NOT SEND COLUMN TO SF
    --     NULL AS "Jigsaw", --NULL
    --     NULL AS "JigsawContactId", --NULL
    --     NULL AS "EmailBouncedReason", --NULL
    --     NULL AS "EmailBouncedDate", --NULL
    --     one_off.source_type AS "Type__c", --one_off.source_type AS "Type__c", 
    --     one_off.deal_type AS "Subtype__c", 
    --     hub.property_key AS "Unique_ID__c",
    --     one_off.bedrooms AS "Beds__c",
    --     one_off.bathrooms AS "Baths__c",
    --     NULL AS "Additional_Seller_First_Name__c", --ONE OFF is null
    --     NULL AS "Additional_Seller_Last_Name__c",  
    --     NULL AS "Additional_Seller_First_Name_2__c",
    --     NULL AS "Additional_Seller_Last_Name_2__c",
    --     NVL(SUBSTRING(sat_agent.LISTING_AGENT_NAME, 1, CHARINDEX(' ', sat_agent.LISTING_AGENT_NAME) - 1), 'Unknown') AS "Additional_Broker_First_Name__c", 
    --     NVL(REVERSE(SUBSTRING(REVERSE(sat_agent.LISTING_AGENT_NAME), 1, CHARINDEX(' ', REVERSE(sat_agent.LISTING_AGENT_NAME)) - 1)), 'Unknown') AS "Additional_Broker_Last_Name__c",
    --     one_off.kl_source AS "Lead_Source__c",
    --     (NVL(sat_hc_details.V_PRICE_MEAN, 0) + NVL(sat_zillow.zestimate, 0) + NVL(sat_melissa.estimatedvalue_estimatedvalue,0)) / CASE WHEN (NVL(sat_hc_details.V_PRICE_MEAN, 0) + NVL(sat_zillow.zestimate, 0) + NVL(sat_melissa.estimatedvalue_estimatedvalue,0)) = 0 THEN 1 ELSE (iff(sat_melissa.estimatedvalue_estimatedvalue > 0, 1, 0) + iff(sat_hc_details.V_PRICE_MEAN > 0, 1, 0) + iff(sat_zillow.zestimate > 0, 1, 0)) END AS "Estimated_ARV__c",
    --     NULL AS "Estimated_As_Is_Value__c",   
    --     NVL(REPLACE(REPLACE(one_off.hoa_fee, '$', ''), ',', ''), 0) * NVL(sat_assumptions.HOA_MULTIPLIER, 0) AS "Estimated_HOA__c",
    --     NULL AS "Initial_Bid_Price__c",
    --     NULL AS "Counter_Offer_Price__c",
    --     NULL AS "Best_and_Final_Price__c",
    --     NULL AS "Title_Company__c",
    --     one_off.pin AS "Parcel_PIN__c",
    --     one_off.year_built AS "Year_Built__c",
    --     NVL(REPLACE(one_off.square_footage, ',', ''), 900) AS "Square_Footage__c",   
    --     one_off.occupancy_v_o AS "Tenanted_Yes_No__c",
    --     'Vacant' AS "Owner_Occupied_Yes_No__c", --Assume Vacant
    --     0 AS "Earnest_Money__c",
    --     0 AS "Credit_at_Closing__c",
    --     NULL AS "Title_Diligence_Objection_Date__c",
    --     NULL AS "Inspection_Diligence_Objection_Date__c",
    --     NULL AS "Survey_Diligence_Objection_Date__c",
    --     NULL AS "Contract_Expiration_Date__c",
    --     NULL AS "Closing_Date__c",
    --     NULL AS "Pre_Opportunity_Offer_Amount__c",
    --     NULL AS "Landing_URL__c",
    --     NULL AS "Referral_URL__c",
    --     NULL AS "Swift_Fee__c",
    --     sat_hc_ltv.TOTAL_LIEN AS "Debt__c",
    --     NULL AS "Rent_Comp_1__c",
    --     NULL AS "Rent_Comp_1_Comments__c",
    --     NULL AS "Rent_Comp_2__c",
    --     NULL AS "Rent_Comp_2_Comments__c",
    --     NULL AS "Rent_Comp_3__c",
    --     NULL AS "Rent_Comp_3_Comments__c",
    --     NULL AS "Rent_Input__c",
    --     NULL AS "Value_Comp_1__c",
    --     NULL AS "Value_Comp_1_Comments__c",
    --     NULL AS "Value_Comp_2__c",
    --     NULL AS "Value_Comp_2_Comments__c",
    --     NULL AS "Value_Comp_3__c",
    --     NULL AS "Value_Comp_3_Comments__c",
    --     NULL AS "Value_Input__c",
    --     sat_zillow.zestimate AS "Zestimate__c",
    --     sat_hc_details.V_PRICE_MEAN AS "House_Canary_Value__c", --ltv property_value_mean
    --     sat_melissa.estimatedvalue_estimatedvalue AS "Melissa_Value__c",
    --     sat_zillow.rental_zestimate AS "Zillow_Rent__c",
    --     sat_hc_details.rv_price_mean AS "House_Canary_Rent__c",
    --     NULL AS "Construction_Estimate__c",
    --     REPLACE(REPLACE(one_off.list_price, '$', ''), ',', '') AS "List_Price__c",
    --     CASE WHEN NVL("List_Price__c", 0) * 0.9 > NVL("Melissa_Value__c", 0) then 
    --        NVL("List_Price__c", 0) * 0.9
    --     ELSE 
    --        NVL("Melissa_Value__c", 0) * 0.9
    --     END * NVL(sat_assumptions.county_avg, sat_assumptions.state_tax_rate) AS "Estimated_Taxes__c",    
    --     NULL AS "Approval_Comments__c",
    --     NULL AS "Reject_Reason__c",
    --     sat_zillow.zillowurl AS "Zillow_Link__c",
    --     REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(CONCAT('https://pexp.housecanary.com/search?address_slug=', REPLACE(one_off.street_number || ' ' || one_off.street_name || ' ' || one_off.city || ' ' || one_off.state_code || ' ' || CAST(one_off.zip AS STRING), ' ', '-'), '&street_address=', REPLACE(one_off.street_number || ' ' || one_off.street_name, ' ', '%20'), '&zipcode=', CAST(one_off.zip AS STRING) ), 'Road', 'Rd'), 'Avenue', 'Ave'), 'Street', 'St'),'Lane', 'LN'), 'Trail', 'Trl'), 'Circle', 'Cir'), 'Place', 'PL'), 'Court', 'Ct'), 'Drive', 'Dr'), 'Northeast', 'NE'), 'Northwest', 'NW'), 'Southeast', 'SE'), 'southwest', 'southwest'), 'North', 'N'), 'South', 'S'), 'West', 'W'), 'East', 'E'), ',', '')  AS "House_Canary_Link__c", --235%20Krause%20Ave%20W/55328/Delano/MN/45.027752/-93.801094?listing_id=5620196&listing_source=385)
    --     CONCAT('https://www.google.com/maps/place/', one_off.address || ' ' || one_off.city || ' ' || one_off.state_code || ' ' || CAST(one_off.zip AS STRING)) AS "Google_Search_Link__c",
    --     NULL AS "Offer_ARV__c",
    --     NULL AS "Dual_Track__c",
    --     NULL AS "Restricted_Source__c",
    --     CASE WHEN (NVL(sat_zillow.rental_zestimate,0) = 0 AND (NVL(sat_hc_details.rv_price_mean,0) > 0)) THEN -- No Zillow, yes HC
	-- 		CASE WHEN (NVL(sat_hc_details.rv_price_mean,0) / (sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME / 3)) <= 1 THEN sat_hc_details.rv_price_mean -- Compare HC Rent to AMI Rent. If less, use it.
	-- 		ELSE sat_hc_details.rv_price_lwr END -- If HC Rent > AMI Rent, use HC Rent Lower.
	-- 	WHEN (NVL(sat_zillow.rental_zestimate,0) > 0 AND (NVL(sat_hc_details.rv_price_mean,0) > 0)) -- Both populated
	-- 		THEN (sat_zillow.rental_zestimate + sat_hc_details.rv_price_mean) / 2 -- The logic here is to try and compare the two numbers and see if they are within the HC Z Rent Basis number (15%). Because if not then it just goes to the 'Use Zillow'
	-- 	WHEN (NVL(sat_zillow.rental_zestimate,0) > 0 AND (NVL(sat_hc_details.rv_price_mean,0) = 0)) THEN-- Yes Zillow, no HC
	-- 		CASE WHEN ((sat_zillow.rental_zestimate * (1 + sat_assumptions.ZILLOW_PREMIUM)) > (sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME / 3)) THEN sat_zillow.rental_zestimate -- compare z rent with premium to census tract
	-- 		ELSE (sat_zillow.rental_zestimate * (1 + sat_assumptions.ZILLOW_PREMIUM)) END
	-- 	ELSE 950 -- default to 950
	-- 	END AS "Estimated_Rent__c",      
    --      "Estimated_Rent__c" * 12 AS "Gross_Rent__c",
    --     "Gross_Rent__c" * (NVL(sat_assumptions.vacancy, .04) + nvl(sat_assumptions.bad_debt, .01)) AS "Bad_Debt_and_Vacancy__c",         
    --     "Gross_Rent__c" - "Bad_Debt_and_Vacancy__c" AS "Estimated_Gross_Income__c",
    --     "Estimated_Gross_Income__c" * sat_assumptions.prop_mgmt AS "Property_Management_Fee__c",
    --     "Estimated_Rent__c" * (sat_assumptions.lease_fee) + 250 * (sat_assumptions.lease_fee) + 250 AS "Leasing_Fee__c",
    --     ((CASE WHEN 900 > NVL("Square_Footage__c", 0) THEN 900 ELSE "Square_Footage__c" end * 75) + "Estimated_Gross_Income__c") * (COALESCE(sat_assumptions.MSA_RATE,sat_assumptions.state_insurance_rate, 0) + NVL(sat_assumptions.FLOOD_INSURANCE_RATE,0)) / 100 + 125 AS "Insurance__c",
    --     NULL AS "Cap_Rate__c",    
    --     NULL AS "Portfolio__c",
    --     IFF(RLIKE(CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, NULL) AS "Additional_Broker_Email__c",
    --     NULL AS "Additional_Seller_Email__c",
    --     NULL AS "Additional_Seller_Email_2__c",
    --     IFF(RLIKE(CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, '[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}'), CASE WHEN UPPER(sat_agent.listing_agent_email) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_email END, NULL) AS "Primary_Contact_Email__c",      
    --     NULL AS "Title_Email__c",
    --     sat_agent.listing_agent_phone AS "Additional_Broker_Phone__c",
    --     NULL AS "Additional_Seller_Phone__c",
    --     NULL AS "Additional_Seller_Phone_2__c",
    --     CASE WHEN UPPER(sat_agent.listing_agent_phone) = 'UNKNOWN' THEN NULL ELSE sat_agent.listing_agent_phone END AS "Primary_Contact_Phone__c",
    --     NULL AS "Ready_for_Offer__c",
    --     one_off.county AS "County__c",
    --     NULL AS "opportunityflag__c",
    --     NULL AS "State__c", --Set to null per Anand via 7/23
    --     NULL AS "Address__c", --Set to null per Anand via 7/23
    --     NULL AS "Zip__c", --Set to null per Anand via 7/23
    --     NULL AS "City__c", --Set to null per Anand via 7/23
    --     NULL AS "stateformula__c",
    --     NULL AS "Zipformula__c",
    --     NULL AS "City_Formula__c",
    --     NVL(one_off.msa, sat_hc_details.CENSUS_MSA_NAME) AS "MSA__c", ----one_off.msa is a string for one off. need to see if this is the right mapping
    --     TRY_TO_DATE(one_off.lease_end_date) AS "In_Place_Lease_End_Date__c",
    --     TRY_TO_NUMBER(REPLACE(REPLACE(one_off.rent_monthly_in_place, ',', ''), '$', '')) AS "In_Place_Rent__c",      
    --     dateadd(day, 30, CURRENT_DATE) AS "Projected_Acquisition_Date__c", --30 days after the lead date
    --     sat_assumptions.dom_flip AS "Days_on_Market_Flip__c",
    --     sat_assumptions.dom_rent AS "Days_on_Market_Rent__c",
    --     sat_assumptions.m_t AS "Marketing_And_Tech__c",
    --     CASE WHEN one_off.source_type like '%Auction%' THEN 
    --         sat_assumptions.Auction
    --     ELSE 
    --         sat_assumptions.Traditional      
    --     END AS "Acquisition_Fees__c",
    --     "Square_Footage__c" * (CASE WHEN "Type__c" like 'Auction' then NVL(sat_assumptions.REHAB_AUCTION_PSF, 30) ELSE NVL(sat_assumptions.REHAB_MLS_PSF, 20) END) AS "Rehab_Budget__c",
    --     CASE WHEN (("Rehab_Budget__c" / 1000) + 7) >= 21 THEN
    --         DATEADD(DAY, 21, "Projected_Acquisition_Date__c")
    --     ELSE
    --         DATEADD(DAY, TO_NUMBER((("Rehab_Budget__c" / 1000) + 7)), "Projected_Acquisition_Date__c")
    --     END AS "Projected_List_Date__c",       
    --     sat_zillow.zpid AS "Zillow_ID__c",
    --     sat_hc_details.assessment_tax_amount AS "House_Canary_Taxes__c",
    --     sat_zillow.offmarket_zestimate AS "Off_Market_Zestimate__c", 
    --     NULL AS "Blind_House_Canary_AVM__c",
    --     sat_zillow.lower AS "Zestimate_Low__c",
    --     sat_zillow.upper AS "Zestimate_High__c",
    --     sat_hc_details.v_price_lower AS "House_Canary_Value_Low__c",
    --     sat_hc_details.v_price_upper AS "House_Canary_Value_High__c",
    --     sat_zillow.rental_lower AS "Zillow_Rent_Low__c",
    --     sat_zillow.rental_upper AS "Zillow_Rent_High__c",
    --     sat_hc_details.rv_price_lwr AS "House_Canary_Rent_Low__c", --Rental Value Price Lower
    --     sat_hc_details.rv_price_upr AS "House_Canary_Rent_High__c",--Rental Value Price Upper
    --     sat_assumptions.r_m AS "Repairs_and_Maintenance__c",
    --     sat_assumptions.turn AS "Turn__c",
    --     sat_assumptions.capex AS "CapEx__c",
    --     NULL AS "Tax_Input__c",
    --     NULL AS "HOA_Input_Annual__c",
    --     NULL AS "Public_Remarks__c",
    --     NULL AS "Private_Remarks__c",
    --     sat_agent.listing_office_name AS "Broker_Company__c", --NULL
    --     sat_agent.listing_agent_phone AS "Broker_Phone__c",
    --     NULL AS "Seller_Phone__c", --null for one off
    --     one_off.portfolio_tag AS "Deal_Name_Portfolio_Tag__c",
    --     "Rehab_Budget__c" * sat_assumptions.rehab_fee AS "Rehab_Fee__c", 
    --     NULL AS "Projected_Sale_Date__c",
    --     NULL AS "Projected_Lease_Date__c",
    --     (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c") / 365 * (sat_assumptions.ANNUAL_VACANT_UTILITIES + "Insurance__c" + "Estimated_HOA__c" + "Estimated_Taxes__c") AS "Holding_Costs_Flip__c",        
    --     (("Projected_List_Date__c" + "Days_on_Market_Rent__c") - "Projected_Acquisition_Date__c") / 365 * (sat_assumptions.ANNUAL_VACANT_UTILITIES + "Insurance__c" + "Estimated_HOA__c" + "Estimated_Taxes__c") AS "Holding_Costs_Rent__c",
    --     "Holding_Costs_Flip__c" + "Rehab_Budget__c" + "Acquisition_Fees__c" + "List_Price__c" AS "Cost_Basis_Flip__c",        
    --     "List_Price__c" + "Marketing_And_Tech__c" + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c" AS "Cost_Basis_Rent__c",
    --     NULL AS "Max_Bid_of_List_Price__c",
    --     NULL AS "Unlevered_IRR__c",
    --     sat_assumptions.ami_median_income_households AS "Area_Median_Income__c",
    --     TRY_TO_NUMERIC("Area_Median_Income__c") / 36 AS "Area_Median_Income_Rent__c",
    --     NULL AS "AMI_Rent_Variance__c",
    --     sat_assumptions.EST_TRACT_MEDIAN_FAMILY_INCOME AS "Census_Tract_Income__c",
    --     ("Census_Tract_Income__c"/3) / 12 AS "Census_Tract_Rent__c",
    --     NULL AS "Zillow_Standard_Deviation__c",
    --     NULL AS "House_Canary_Standard_Deviation__c",-- 7/24 took out sat_hc_ltv.fsd because it is a calculated field.
    --     NULL AS "AVM_Standard_Deviation__c",
    --     NULL AS "Zillow_Rent_Standard_Deviation__c",
    --     NULL AS "House_Canary_Rent_Std_Dev__c", --7/24 took out sat_hc_details.rv_fsd because it is a calculated field??
    --     NULL AS "Rent_AVM_Standard_Deviation__c",
    --     NULL AS "AVM_Variance_Check__c",
    --     sat_hc_details.flood_zone AS "Flood_Zone__c",
    --     sat_hc_details.property_number_of_bedrooms AS "House_Canary_Beds__c",
    --     sat_hc_details.property_total_bath_count AS "House_Canary_Baths__c",
    --     sat_hc_details.property_sqft AS "House_Canary_Square_Feet__c",
    --     sat_hc_details.property_year_built AS "House_Canary_Year_Built__c",
    --     sat_melissa.INTROOMINFO_BEDROOMSCOUNT AS "Assessment_Beds__c",
    --     sat_melissa.INTROOMINFO_BATHCOUNT + (sat_melissa.INTROOMINFO_PARTIALBATHCOUNT * .5) AS "Assessment_Baths__c",
    --     sat_melissa.propertysize_areabuilding AS "Assessment_Square_Feet__c",
    --     sat_melissa.PROPERTYUSEINFO_YEARBUILT AS "Assessment_Year_Built__c",
    --     sat_hc_details.census_tract AS "House_Canary_Census_Tract__c",
    --     SUBSTR(sat_hc_details.census_tract, 1, 2) AS "State_Code__c",
    --     SUBSTR(sat_hc_details.census_tract, 3, 3) AS "County_Code__c",
    --     SUBSTR(sat_hc_details.census_tract, 6) AS "Census_Tract_Code__c",
    --     sat_hc_ltv.total_lien AS "House_Canary_Debt__c",
    --     sat_hc_details.property_site_area_acres AS "Lot_Size__c",
    --     NULL AS "Equity_Contribution__c",
    --     NULL AS "Loan_Amount_Warehouse__c",
    --     NULL AS "Loan_Amount_Securitization__c",
    --     NULL AS "Loan_Refinance__c",
    --     NULL AS "Interest_Expense_Rent__c",
    --     NULL AS "Cash_Flow__c",
    --     NULL AS "Total_Days_2020__c",--DATEDIFF(DAY, dateadd(day, 30, TO_DATE('2020-07-21')), LAST_DAY(TO_DATE('2020-01-01'), 'year')) AS "Total_Days_2020__c",
    --     NULL AS "Lease_Days_2020__c",
    --     NULL AS "First_Loan_Payment_Warehouse__c",
    --     NULL AS "First_Loan_Payment_Securitization__c",
    --     NULL AS "Exit_Value__c",
    --     NULL AS "Year_1_Taxes__c",
    --     NULL AS "Year_2_Taxes__c",
    --     NULL AS "Year_3_Taxes__c",
    --     NULL AS "Year_4_Taxes__c",
    --     NULL AS "Year_5_Taxes__c",
    --     NULL AS "Year_6_Taxes__c",
    --     NULL AS "Year_1_Revenue__c",
    --     NULL AS "Year_2_Revenue__c",
    --     NULL AS "Year_3_Revenue__c",
    --     NULL AS "Year_4_Revenue__c",
    --     NULL AS "Year_5_Revenue__c",
    --     NULL AS "Year_1_Expenses__c",
    --     NULL AS "Year_2_Expenses__c",
    --     NULL AS "Year_3_Expenses__c",
    --     NULL AS "Year_4_Expenses__c",
    --     NULL AS "Year_5_Expenses__c",
    --     NULL AS "Year_1_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_2_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_3_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_4_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_5_Unlevered_Cash_Flow__c",
    --     NULL AS "Year_1_Interest_Warehouse__c",
    --     NULL AS "Year_2_Interest_Warehouse__c",
    --     NULL AS "Year_3_Interest_Warehouse__c",
    --     NULL AS "Year_4_Interest_Warehouse__c",
    --     NULL AS "Year_5_Interest_Warehouse__c",
    --     NULL AS "Year_1_Interest_Securitization__c",
    --     NULL AS "Year_2_Interest_Securitization__c",
    --     NULL AS "Year_3_Interest_Securitization__c",
    --     NULL AS "Year_4_Interest_Securitization__c",
    --     NULL AS "Year_5_Interest_Securitization__c",
    --     NULL AS "Levered_Equity__c",
    --     NULL AS "Year_1_Levered_Cash_Flow__c",
    --     NULL AS "Year_2_Levered_Cash_Flow__c",
    --     NULL AS "Year_3_Levered_Cash_Flow__c",
    --     NULL AS "Year_4_Levered_Cash_Flow__c",
    --     NULL AS "Year_5_Levered_Cash_Flow__c",
    --     NULL AS "Exit_Value_HPA_Adjusted_ARV__c",
    --     NULL AS "Exit_Value_Cap_Rate__c",
    --     NULL AS "P_I_Payment_Warehouse__c",
    --     NULL AS "P_I_Payment_Securitization__c",
    --     NULL AS "Equity_Multiple__c",
    --     NULL AS "Start_Date__c",
    --     NULL AS "End_of_Period_1__c",
    --     NULL AS "End_of_Period_2__c",
    --     NULL AS "End_of_Period_3__c",
    --     NULL AS "End_of_Period_4__c",
    --     NULL AS "End_of_Period_5__c",
    --     sat_melissa.TAX_ASSESSEDVALUETOTAL AS "Assessed_Value__c",
    --     NULL AS "AddressFormula__c",
    --     NULL AS "External_ID_1__c",
    --     NULL AS "External_ID_2__c",
    --     NULL AS "External_ID_3__c",
    --     REPLACE(one_off.original_address, '-', ' ') AS "Raw_Address__c",
    --     sat_assumptions.rehab_fee AS "Rehab_Fee_Percent__c",
    --     sat_assumptions.annual_vacant_utilities AS "Annual_Vacant_Utilities__c",
    --     sat_assumptions.interest_expense_flip AS "Interest_Expense_Flip_Percent__c",
    --     sat_assumptions.interest_expense_rent AS "Interest_Expense_Rent_Percent__c",
    --     sat_assumptions.required_flip_profit AS "Required_Flip_Profit__c",
    --     sat_assumptions.max_offer_to_list AS "Max_Offer_To_List__c",
    --     sat_assumptions.expense_growth AS "Expense_Growth__c",
    --     sat_assumptions.rent_growth AS "Rent_Growth__c",
    --     sat_assumptions.projected_hpa AS "Projected_HPA__c",
    --     sat_assumptions.interest_rate_spread AS "Interest_Rate_Spread__c",
    --     sat_assumptions.vacancy AS "Vacancy_Loss_Percent__c",
    --     sat_assumptions.bad_debt AS "Bad_Debt_Percent__c",
    --     sat_assumptions.prop_mgmt AS "Property_Management_Fee_Percent__c",
    --     sat_assumptions.lease_fee AS "Leasing_Fee_Percent__c",
    --     sat_assumptions.ltv_underwriting AS "LTV_Underwriting__c",
    --     sat_assumptions.ltv_securitization AS "LTV_Securitization__c",
    --     sat_assumptions.initial_vac AS "Initial_Vacancy__c",
    --     sat_assumptions.hold AS "Hold__c",
    --     sat_assumptions.exit_cap AS "Assumed_Exit_Cap__c",
    --     sat_assumptions.req_cap_rate AS "Required_Cap_Rate_Newer__c",
    --     NULL AS "Required_Cap_Rate_Older__c",
    --     sat_assumptions.req_discount AS "Required_Discount__c",
    --     sat_assumptions.exit_costs_flip AS "Exit_Costs_Flip__c",
    --     sat_assumptions.exit_costs_rent AS "Exit_Costs_Rental__c",
    --     sat_assumptions.loan_fees AS "Loan_Fees__c",
    --     sat_assumptions.pre_secur_period AS "Pre_Secur_Period__c",
    --     sat_assumptions.i_o_period_mnths AS "I_O_Period_Months__c",
    --     sat_assumptions.amortization_mths AS "Amortization_Months__c",
    --     "Estimated_Gross_Income__c" - ("Property_Management_Fee__c" + "Leasing_Fee__c" + "Insurance__c" + "Estimated_Taxes__c" + "Estimated_HOA__c" + "Repairs_and_Maintenance__c" + "CapEx__c" + "Turn__c") AS "Net_Operating_Income__c", 
    --     "List_Price__c" + 800 + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c" AS "Basis__c", 
    --     CASE WHEN ("Net_Operating_Income__c" / "Required_Cap_Rate_Newer__c"   - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") ) < ("Estimated_ARV__c" * (1 - "Required_Discount__c" ) - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") ) THEN          
    --         ("Net_Operating_Income__c" / "Required_Cap_Rate_Newer__c"   - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") )
    --     ELSE 
    --         ("Estimated_ARV__c" * (1 - "Required_Discount__c" ) - ("Rehab_Fee__c"  + "Rehab_Budget__c" + 800 + "Acquisition_Fees__c") )
    --     END AS "Max_Rental_Bid_Model__c",
    --     1 - (("Max_Rental_Bid_Model__c" + 800 + "Acquisition_Fees__c" + "Rehab_Budget__c" + "Rehab_Fee__c"  ) / (CASE WHEN "Estimated_ARV__c" = 0 THEN NULL ELSE "Estimated_ARV__c" END) ) AS "Discount_at_Max_Bid__c",
    --     CASE WHEN ("Estimated_ARV__c" * (1 - 0.05)) /(1 + ((0.20 / 365) * (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" )) ) - ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c") > ("Estimated_ARV__c" * (1 - 0.05)) -  ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c" + "Required_Flip_Profit__c" ) THEN
    --         ("Estimated_ARV__c" * (1 - 0.05)) /(1 + ((0.20 / 365) * (("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" ))) - ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c")           
    --     ELSE
    --         ("Estimated_ARV__c" * (1 - 0.05)) -  ("Acquisition_Fees__c" + "Rehab_Budget__c" + "Holding_Costs_Flip__c" + "Required_Flip_Profit__c" )
    --     END AS "Max_Flip_Bid_Model__c",  
    --     ("Estimated_ARV__c" * (1 - sat_assumptions.exit_costs_flip )) - ("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Rehab_Budget__c" + "Acquisition_Fees__c") AS "Projected_Flip_Profit__c",                                            
    --     "Projected_Flip_Profit__c" / IFF(("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Acquisition_Fees__c" + "Rehab_Budget__c") = 0, 1,("Max_Flip_Bid_Model__c" + "Holding_Costs_Flip__c" + "Acquisition_Fees__c" + "Rehab_Budget__c") ) AS "Flip_Project_Return__c",
    --     "Flip_Project_Return__c" / ((("Projected_List_Date__c" + "Days_on_Market_Flip__c") - "Projected_Acquisition_Date__c" ) / 365) AS "Annualized_Flip_Return__c", 
    --     CASE WHEN "Max_Rental_Bid_Model__c" >= ("List_Price__c" * 0.90) THEN 
    --       'Green' 
    --     WHEN "Max_Rental_Bid_Model__c" >= ("List_Price__c" * 0.80) THEN 
    --       'Yellow'
    --     ELSE 
    --       'Red'
    --     END AS "Deal_Color__c",  
    --     CASE WHEN "Max_Flip_Bid_Model__c" > "Max_Rental_Bid_Model__c" THEN
    --       "Max_Flip_Bid_Model__c"
    --     ELSE
    --       "Max_Rental_Bid_Model__c"
    --     END AS "Max_Offer_Price__c",          
    --     NULL AS "Libor_Rate__c",
    --     NULL AS "Reprocess_Date__c",
    --     NVL(sat_assumptions.REHAB_MLS_PSF, 20) AS "Rehab_MLS_PSF__c",
    --     NVL(sat_assumptions.REHAB_AUCTION_PSF, 30) AS "Rehab_Auction_PSF__c",
    --     sat_assumptions.STATE_INSURANCE_RATE AS "State_Insurance_Rate__c",
    --     NVL(sat_assumptions.FLOOD_INSURANCE_RATE,0.0000) AS "Flood_Insurance_Rate__c",
    --     GREATEST(NVL(one_off.ETL_INSERTED_DATE, '01/01/1900'),NVL(sat_agent.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_hc_details.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_hc_ltv.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_assumptions.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_melissa.ETL_INSERTED_DATE, '01/01/1900'), NVL(sat_zillow.ETL_INSERTED_DATE, '01/01/1900')) AS "ETL_INSERTED_DATE"            
    --   FROM dv.hub_property hub
    --   JOIN dv.sat_property_one_off one_off 
    --        ON hub.property_key = one_off.property_key
    --        AND one_off.is_current = true
    --   LEFT JOIN dv.link_agent_property link 
    --        ON one_off.PROPERTY_KEY = link.PROPERTY_KEY
    --   LEFT JOIN dv.HUB_AGENT hub_agent 
    --        ON hub_agent.AGENT_KEY = link.AGENT_KEY      
    --   LEFT JOIN dv.SAT_AGENT_ONE_OFF sat_agent 
    --        ON hub_agent.AGENT_KEY = sat_agent.AGENT_KEY      
    --        AND sat_agent.is_current = true         
    --   LEFT JOIN dv.sat_property_hc_details sat_hc_details 
    --        ON hub.property_key = sat_hc_details.property_key
    --        AND sat_hc_details.is_current = true   
    --   LEFT JOIN dv.sat_property_hc_ltv sat_hc_ltv 
    --        ON hub.property_key = sat_hc_ltv.property_key
    --        AND sat_hc_ltv.is_current = true
    --   JOIN dv.sat_property_assumptions sat_assumptions 
    --        ON hub.property_key = sat_assumptions.property_key
    --        AND sat_assumptions.is_current = true
    --   LEFT JOIN dv.sat_property_melissa_details sat_melissa 
    --        ON hub.property_key = sat_melissa.property_key
    --        AND sat_melissa.is_current = true
    --   LEFT JOIN dv.sat_property_zillow_details sat_zillow 
    --        ON hub.property_key = sat_zillow.property_key
    --        AND sat_zillow.is_current = true
      
      --DUMMY ROW to get around upsert issue
      UNION ALL   
      
      SELECT 
        NULL AS "Id", 
        NULL AS "MasterRecordId", --NULL           
        'SVC_DATASERVICES (DO NOT DELETE)' AS "LastName",
        NULL AS "FirstName",             
        NULL AS "Salutation", --null
        NULL AS "MiddleName", --null
        NULL AS "Suffix", --null
        --'ETL Process Test' AS "Name",
        '0123h000000roX2AAI' AS "RecordTypeId", --Record Type Id Standard for One Off and HC
        NULL AS "Title", --NULL
        'SVC_DATASERVICES (DO NOT DELETE)'  AS "Company",--concat with space the full address
        'N/A'  AS "Street", --address of lead
        'N/A' AS "City", --city of lead
        'N/A' AS "State", --state of lead
        '00000' AS "PostalCode", -- zip of lead
        'USA' AS "Country", --Set to USA
        '-1' AS "Latitude", --TODO need to coalesce this with the google lat 
        '-1' AS "Longitude",--TODO need to coalesce this with the google long 
        NULL AS "GeocodeAccuracy", --NULL
        NULL AS "Phone", --NULL
        NULL AS "MobilePhone", --NULL
        NULL AS "Email", --NULL
        NULL AS "Website", --NULL
        NULL AS "PhotoUrl", --NULL
        NULL AS "LeadSource", --NULL
        'Underwriting' AS "Status", -- Status should be set to Underwriting
        NULL AS "Industry",--NULL
        NULL AS "Rating",--NULL
        NULL AS "NumberOfEmployees", --NULL
        '0053h000001nRi9AAE' AS "OwnerId", --SF SERVICE ACCOUNT OWNER ID
        NULL AS "IsConverted", --FALSE
        NULL AS "ConvertedDate", --NULL
        NULL AS "ConvertedAccountId", --NULL
        NULL AS "ConvertedContactId", --NULL
        NULL AS "ConvertedOpportunityId", --NULL
        true AS "IsUnreadByOwner", --TRUE
        NULL AS "SystemModstamp", --NULL
        NULL AS "LastActivityDate", --NULL
        NULL AS "Jigsaw", --NULL
        NULL AS "JigsawContactId", --NULL
        NULL AS "EmailBouncedReason", --NULL
        NULL AS "EmailBouncedDate", --NULL
        'MLS' AS "Type__c", --MLS for House Canary
        'Single Property' AS "Subtype__c", -- sat_hc_details.property_type
        '-1' AS "Unique_ID__c",
        NULL AS "Beds__c",
        NULL AS "Baths__c",
        NULL AS "Additional_Seller_First_Name__c",
        NULL AS "Additional_Seller_Last_Name__c",  
        NULL AS "Additional_Seller_First_Name_2__c",
        NULL AS "Additional_Seller_Last_Name_2__c",
        NULL AS "Additional_Broker_First_Name__c", 
        NULL AS "Additional_Broker_Last_Name__c",
        'N/A' AS "Lead_Source__c",     
        '-1' AS "Estimated_ARV__c",
        NULL AS "Estimated_As_Is_Value__c",
        '-1' AS "Estimated_HOA__c",
        NULL AS "Initial_Bid_Price__c",
        NULL AS "Counter_Offer_Price__c",
        NULL AS "Best_and_Final_Price__c",
        NULL AS "Title_Company__c",
        NULL AS "Parcel_PIN__c",
        NULL AS "Year_Built__c",
        900 AS "Square_Footage__c",
        NULL AS "Tenanted_Yes_No__c",
        'Vacant' AS "Owner_Occupied_Yes_No__c", --Assume Vacant
        '-1' AS "Earnest_Money__c",
        '-1' AS "Credit_at_Closing__c",
        NULL AS "Title_Diligence_Objection_Date__c",
        NULL AS "Inspection_Diligence_Objection_Date__c",
        NULL AS "Survey_Diligence_Objection_Date__c",
        NULL AS "Contract_Expiration_Date__c",
        NULL AS "Closing_Date__c",
        NULL AS "Pre_Opportunity_Offer_Amount__c",
        NULL AS "Landing_URL__c",
        NULL AS "Referral_URL__c",
        NULL AS "Swift_Fee__c",
        NULL AS "Debt__c",
        NULL AS "Rent_Comp_1__c",
        NULL AS "Rent_Comp_1_Comments__c",
        NULL AS "Rent_Comp_2__c",
        NULL AS "Rent_Comp_2_Comments__c",
        NULL AS "Rent_Comp_3__c",
        NULL AS "Rent_Comp_3_Comments__c",
        NULL AS "Rent_Input__c",
        NULL AS "Value_Comp_1__c",
        NULL AS "Value_Comp_1_Comments__c",
        NULL AS "Value_Comp_2__c",
        NULL AS "Value_Comp_2_Comments__c",
        NULL AS "Value_Comp_3__c",
        NULL AS "Value_Comp_3_Comments__c",
        NULL AS "Value_Input__c",       
        '-1' AS "Zestimate__c",
        '-1' AS "House_Canary_Value__c", --ltv property_value_mean
        '-1' AS "Melissa_Value__c",
        '-1' AS "Zillow_Rent__c",
        '-1' AS "House_Canary_Rent__c",
        NULL AS "Construction_Estimate__c",
        '-1' AS "List_Price__c",
        '-1' AS "Estimated_Taxes__c",          
        NULL AS "Approval_Comments__c",
        NULL AS "Reject_Reason__c",
        NULL AS "Zillow_Link__c",
        NULL AS "House_Canary_Link__c",
        NULL AS "Google_Search_Link__c",
        NULL AS "Offer_ARV__c",
        NULL AS "Dual_Track__c",
        NULL AS "Restricted_Source__c",
        '-1' AS "Estimated_Rent__c",      
        '-1' AS "Gross_Rent__c",
        '-1' AS "Bad_Debt_and_Vacancy__c",         
        '-1' AS "Estimated_Gross_Income__c",
        '-1' AS "Property_Management_Fee__c",
        '-1' AS "Leasing_Fee__c",
        '-1' AS "Insurance__c",
        NULL AS "Cap_Rate__c",   
        NULL AS "Portfolio__c",
        NULL AS "Additional_Broker_Email__c",
        NULL AS "Additional_Seller_Email__c",
        NULL AS "Additional_Seller_Email_2__c",
        NULL AS "Primary_Contact_Email__c",      
        NULL AS "Title_Email__c",
        NULL AS "Additional_Broker_Phone__c",
        NULL AS "Additional_Seller_Phone__c",
        NULL AS "Additional_Seller_Phone_2__c",
        NULL AS "Primary_Contact_Phone__c",
        NULL AS "Ready_for_Offer__c",
        NULL AS "County__c",
        NULL AS "opportunityflag__c",
        NULL AS "State__c", --Set to null per Anand via 7/23
        NULL AS "Address__c", --Set to null per Anand via 7/23
        NULL AS "Zip__c", --Set to null per Anand via 7/23
        NULL AS "City__c", --Set to null per Anand via 7/23
        NULL AS "stateformula__c",
        NULL AS "Zipformula__c",
        NULL AS "City_Formula__c",
        NULL AS "MSA__c",
        NULL AS "In_Place_Lease_End_Date__c", -- NULL for house canary
        NULL AS "In_Place_Rent__c", -- NULL for HOUSE Canary            
        dateadd(day, 30, CURRENT_DATE) AS "Projected_Acquisition_Date__c", --30 days after the lead date
        '-1' AS "Days_on_Market_Flip__c",
        '-1' AS "Days_on_Market_Rent__c",
        '-1' AS "Marketing_And_Tech__c",
        '-1' AS "Acquisition_Fees__c",
        '-1' AS "Rehab_Budget__c",
        NULL AS "Projected_List_Date__c",     
        '-1' AS "Zillow_ID__c",
        '-1' AS "House_Canary_Taxes__c",
        '-1' AS "Off_Market_Zestimate__c",
        '-1' AS "Blind_House_Canary_AVM__c",
        '-1' AS "Zestimate_Low__c",
        '-1' AS "Zestimate_High__c",
        '-1' AS "House_Canary_Value_Low__c",
        '-1' AS "House_Canary_Value_High__c",
        '-1' AS "Zillow_Rent_Low__c",
        '-1' AS "Zillow_Rent_High__c",
        '-1' AS "House_Canary_Rent_Low__c", --Rental Value Price Lower
        '-1' AS "House_Canary_Rent_High__c",--Rental Value Price Upper
        '-1' AS "Repairs_and_Maintenance__c",
        '-1' AS "Turn__c",
        '-1' AS "CapEx__c",
        NULL AS "Tax_Input__c",
        NULL AS "HOA_Input_Annual__c",
        'N/A' AS "Public_Remarks__c",
        'N/A' AS "Private_Remarks__c",      
        'N/A' AS "Broker_Company__c",
        NULL AS "Broker_Phone__c",
        NULL AS "Seller_Phone__c",
        NULL AS "Deal_Name_Portfolio_Tag__c",
        '-1' AS "Rehab_Fee__c", 
        NULL AS "Projected_Sale_Date__c",
        NULL AS "Projected_Lease_Date__c",
        '-1' AS "Holding_Costs_Flip__c",        
        '-1' AS "Holding_Costs_Rent__c",
        '-1' AS "Cost_Basis_Flip__c",        
        '-1' AS "Cost_Basis_Rent__c",
        NULL AS "Max_Bid_of_List_Price__c",
        NULL AS "Unlevered_IRR__c",
        '-1' AS "Area_Median_Income__c",
        '-1' AS "Area_Median_Income_Rent__c",
        NULL AS "AMI_Rent_Variance__c",
        '-1' AS "Census_Tract_Income__c",
        '-1' AS "Census_Tract_Rent__c",
        NULL AS "Zillow_Standard_Deviation__c",
        NULL AS "House_Canary_Standard_Deviation__c",-- 7/24 took out sat_hc_ltv.fsd because it is a calculated field.
        NULL AS "AVM_Standard_Deviation__c",
        NULL AS "Zillow_Rent_Standard_Deviation__c",
        NULL AS "House_Canary_Rent_Std_Dev__c", --7/24 took out sat_hc_details.rv_fsd because it is a calculated field??
        NULL AS "Rent_AVM_Standard_Deviation__c",
        NULL AS "AVM_Variance_Check__c",
        '-1' AS "Flood_Zone__c",
        '-1' AS "House_Canary_Beds__c",
        '-1' AS "House_Canary_Baths__c",
        '-1' AS "House_Canary_Square_Feet__c",
        '-1' AS "House_Canary_Year_Built__c",
        '-1' AS "Assessment_Beds__c",
        '-1' AS "Assessment_Baths__c",
        '-1' AS "Assessment_Square_Feet__c",
        '-1' AS "Assessment_Year_Built__c",
        '-1' AS "House_Canary_Census_Tract__c",
        '-1' AS "State_Code__c",
        '-1' AS "County_Code__c",
        '-1' AS "Census_Tract_Code__c",
        '-1' AS "House_Canary_Debt__c",
        '-1' AS "Lot_Size__c",
        NULL AS "Equity_Contribution__c",
        NULL AS "Loan_Amount_Warehouse__c",
        NULL AS "Loan_Amount_Securitization__c",
        NULL AS "Loan_Refinance__c",
        NULL AS "Interest_Expense_Rent__c",
        NULL AS "Cash_Flow__c",
        NULL AS "Total_Days_2020__c",--DATEDIFF(DAY, dateadd(day, 30, TO_DATE('2020-07-21')), LAST_DAY(TO_DATE('2020-01-01'), 'year')) AS "Total_Days_2020__c",
        NULL AS "Lease_Days_2020__c",
        NULL AS "First_Loan_Payment_Warehouse__c",
        NULL AS "First_Loan_Payment_Securitization__c",
        NULL AS "Exit_Value__c",
        NULL AS "Year_1_Taxes__c",
        NULL AS "Year_2_Taxes__c",
        NULL AS "Year_3_Taxes__c",
        NULL AS "Year_4_Taxes__c",
        NULL AS "Year_5_Taxes__c",
        NULL AS "Year_6_Taxes__c",
        NULL AS "Year_1_Revenue__c",
        NULL AS "Year_2_Revenue__c",
        NULL AS "Year_3_Revenue__c",
        NULL AS "Year_4_Revenue__c",
        NULL AS "Year_5_Revenue__c",
        NULL AS "Year_1_Expenses__c",
        NULL AS "Year_2_Expenses__c",
        NULL AS "Year_3_Expenses__c",
        NULL AS "Year_4_Expenses__c",
        NULL AS "Year_5_Expenses__c",
        NULL AS "Year_1_Unlevered_Cash_Flow__c",
        NULL AS "Year_2_Unlevered_Cash_Flow__c",
        NULL AS "Year_3_Unlevered_Cash_Flow__c",
        NULL AS "Year_4_Unlevered_Cash_Flow__c",
        NULL AS "Year_5_Unlevered_Cash_Flow__c",
        NULL AS "Year_1_Interest_Warehouse__c",
        NULL AS "Year_2_Interest_Warehouse__c",
        NULL AS "Year_3_Interest_Warehouse__c",
        NULL AS "Year_4_Interest_Warehouse__c",
        NULL AS "Year_5_Interest_Warehouse__c",
        NULL AS "Year_1_Interest_Securitization__c",
        NULL AS "Year_2_Interest_Securitization__c",
        NULL AS "Year_3_Interest_Securitization__c",
        NULL AS "Year_4_Interest_Securitization__c",
        NULL AS "Year_5_Interest_Securitization__c",
        NULL AS "Levered_Equity__c",
        NULL AS "Year_1_Levered_Cash_Flow__c",
        NULL AS "Year_2_Levered_Cash_Flow__c",
        NULL AS "Year_3_Levered_Cash_Flow__c",
        NULL AS "Year_4_Levered_Cash_Flow__c",
        NULL AS "Year_5_Levered_Cash_Flow__c",
        NULL AS "Exit_Value_HPA_Adjusted_ARV__c",
        NULL AS "Exit_Value_Cap_Rate__c",
        NULL AS "P_I_Payment_Warehouse__c",
        NULL AS "P_I_Payment_Securitization__c",
        NULL AS "Equity_Multiple__c",
        NULL AS "Start_Date__c",
        NULL AS "End_of_Period_1__c",
        NULL AS "End_of_Period_2__c",
        NULL AS "End_of_Period_3__c",
        NULL AS "End_of_Period_4__c",
        NULL AS "End_of_Period_5__c",
        '-1' AS "Assessed_Value__c",
        NULL AS "AddressFormula__c",
        NULL AS "External_ID_1__c",
        NULL AS "External_ID_2__c",
        NULL AS "External_ID_3__c",
        'N/A' AS "Raw_Address__c",
        '-1' AS "Rehab_Fee_Percent__c",
        '-1' AS "Annual_Vacant_Utilities__c",
        '-1' AS "Interest_Expense_Flip_Percent__c",
        '-1' AS "Interest_Expense_Rent_Percent__c",
        '-1' AS "Required_Flip_Profit__c",
        '-1' AS "Max_Offer_To_List__c",
        '-1' AS "Expense_Growth__c",
        '-1' AS "Rent_Growth__c",
        '-1' AS "Projected_HPA__c",
        '-1' AS "Interest_Rate_Spread__c",
        '-1' AS "Vacancy_Loss_Percent__c",
        '-1' AS "Bad_Debt_Percent__c",
        '-1' AS "Property_Management_Fee_Percent__c",
        '-1' AS "Leasing_Fee_Percent__c",
        '-1' AS "LTV_Underwriting__c",
        '-1' AS "LTV_Securitization__c",
        '-1' AS "Initial_Vacancy__c",
        '-1' AS "Hold__c",
        '-1' AS "Assumed_Exit_Cap__c",
        '-1' AS "Required_Cap_Rate_Newer__c",
        NULL AS "Required_Cap_Rate_Older__c",
        '-1' AS "Required_Discount__c",
        '-1' AS "Exit_Costs_Flip__c",
        '-1' AS "Exit_Costs_Rental__c",
        '-1' AS "Loan_Fees__c",
        '-1' AS "Pre_Secur_Period__c",
        '-1' AS "I_O_Period_Months__c",
        '-1' AS "Amortization_Months__c",
        '-1' AS "Net_Operating_Income__c", 
        '-1' AS "Basis__c", 
        '-1' AS "Max_Rental_Bid_Model__c",
        '-1' AS "Discount_at_Max_Bid__c",
        '-1' AS "Max_Flip_Bid_Model__c",   
        '-1' AS "Projected_Flip_Profit__c",                                            
        '-1' AS "Flip_Project_Return__c",
        '-1' AS "Annualized_Flip_Return__c", 
        'Red' AS "Deal_Color__c",  
        '-1' AS "Max_Offer_Price__c",      
        NULL AS "Libor_Rate__c",
        NULL AS "Reprocess_Date__c",
        '-1' AS "Rehab_MLS_PSF__c",
        '-1' AS "Rehab_Auction_PSF__c",
        '-1' AS "State_Insurance_Rate__c",
        0.0000 AS "Flood_Insurance_Rate__c",        
        '12/31/9999' AS "ETL_INSERTED_DATE"         
      
    ) AS PRELEAD --end outer select

   LEFT JOIN dv.SAT_LEAD_SALESFORCE LEAD 
        ON LEAD.UNIQUE_ID_C = PRELEAD."Unique_ID__c"
        AND LEAD.Lead_Source_c = PRELEAD."Lead_Source__c"
        AND LEAD.IS_CURRENT = TRUE
        AND LEAD.IS_DELETED = FALSE    
   where 1 = 1
   
   --******************************************
   -- Start Re-process Logic 
   --
   --1. STATUS = Re-Process
   --2. STATUS = Rejected AND Rejected Reason not in ('HOA Restrictions', 'Proximity to Powerlines', 'Proximity to Heavily Trafficked Road', 'Proximity to Adverse Use', 'Undeveloped Roads or Entry', 'General Curb Appeal', 'Functional Obsolescence') 
   --   AND (Lead date is 3 months old OR list price has changed)
   --******************************************
   AND 1 = (CASE WHEN NVL(LEAD.STATUS, 'New') = 'New' THEN
                1
            WHEN PRELEAD."Unique_ID__c" = '-1' THEN --ALWAYS INSERT THE DUMMY RECORD
                1
            WHEN LEAD.STATUS = 'Re-Process' THEN
                1
            --WHEN LEAD.STATUS = 'Rejected' 
            --AND NVL(LEAD.reject_reason_c, 'N/A') NOT IN ('HOA Restrictions', 'Proximity to Powerlines', 'Proximity to Heavily Trafficked Road', 'Proximity to Adverse Use', 'Undeveloped Roads or Entry', 'General Curb Appeal', 'Functional Obsolescence') 
            --AND (LEAD.LAST_MODIFIED_DATE > DATEADD(MONTH, -3, CURRENT_DATE) OR LEAD.List_Price_c > PRELEAD."List_Price__c") THEN
            --    1            
            ELSE 
                0
            END)
  
   --*****************************************
   -- End Re-process Logic
   --*****************************************

  

    --SPECIFIC PROPERTY FILTER - for debugging purposes   
  /* and (prelead."Company" in (
     --HC
        '25 Milton St N Saint Paul MN 55104'
        ,'46 Ocean Way Dr Ponce Inlet FL 32127'
        ,'5604 Wharfside Pl Denton TX 76208'
        ,'12557 Granite Falls Trl Frisco TX 75035'
        ,'6109 NW 104th Ter Kansas City MO 64154'
        ,'277 Coralwood Ct Kissimmee FL 34743'
        ,'1328 Lake Shore Dr Crowley TX 76036'
        ,'21413 Pinecrest Pl Cornelius NC 28031'
        ,'1872 Westminster Way NE Atlanta GA 30307'
     
     --SWIFT
       -- ,'12113 Camelot Drive Oklahoma City OK 73120' 
       -- ,'305 Wink Circle Northeast Center Point AL 35215'
     
        ,'1031 Blanchard Rd Memphis TN 38116'
        ,'1095 Daytona Dr NE Palm Bay FL 32905'
        ,'1945 Croydon Cir Birmingham AL 35235'
        ,'417 S 11th Ave Wauchula FL 33873'
        ,'4020 Sun Harbour Dr San Antonio TX 78244'
        ,'2233 Weiss Dr Columbia SC 29209'   
     --DEAL UPLOAD                        
      ) 
      */

      
  
);
