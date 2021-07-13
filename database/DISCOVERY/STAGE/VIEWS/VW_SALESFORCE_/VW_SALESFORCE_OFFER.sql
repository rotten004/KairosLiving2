/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_OFFER 
AS 
WITH SRC AS (
    SELECT 
        SHA1(CONCAT(SRC.ID::STRING, '|', ETL_INSERTED_DATE::STRING)) AS TABLE_KEY --no upper since this is already a hash key and case sensitive
        ,*
        ,SHA1(UPPER(CONCAT_WS('|'
                    ,TRIM(NVL(SRC.Acquisition_Fees__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Actual_Buyer_Offer__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Amortization_Months__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Annual_Vacant_Utilities__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Annualized_Return__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Assumed_Exit_Cap__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Bad_Debt__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Bad_Debt_And_Vacancy__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Bad_Debt_Percent__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Best_And_Final_Price__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Cap_Rate__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Cap_Rate_Max_Bid__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Capex__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Cash_Flow__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Cost_Basis__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Counter_Offer_Price__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.CreatedById::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.CreatedDate::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Days_on_Market__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Discount_at_Max_Bid__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Discount_Max_Bid__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Earnest_Money__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Equity_Contribution__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Equity_Multiple__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Estimated_ARV__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Estimated_Gross_Income__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Exit_Costs__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Exit_Value_Cap_Rate__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.EXIT_VALUE_HPA_ADJUSTED_ARV__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Expense_Growth__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.First_Loan_Payment_Securitization__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.First_Loan_Payment_Warehouse__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Gross_Rent__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Hold__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Holding_Costs__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Holding_Costs_Flip__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Holding_Costs_Rent__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Homes_ID__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.I_O_Period_Months__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Initial_Bid_Price__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Initial_Vacancy__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Insurance__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Interest_Expense__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Interest_Expense_Percent__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Interest_Rate_Spread__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.IsDeleted::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.LastActivityDate::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.LastModifiedById::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.LastModifiedDate::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.LastReferencedDate::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.LastViewedDate::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Lease_Days__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Leasing_Fee__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Leasing_Fee_Percent__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Levered_Equity__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.List_Price__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Loan_Amount_Securitization__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Loan_Amount_Warehouse__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Loan_Fees__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Loan_Refinance__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.LTV_Securitization__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.LTV_Underwriting__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Marketing_and_Tech__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Max_Bid_of_List_Price__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Max_Offer_Price__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Max_Offer_to_List__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Meets_BuyBox__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Name::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Net_Operating_Income__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Offer_ARV__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Offer_Status__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Offercalculation__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Opportunity__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.OwnerId::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.P_I_Payment_Securitization__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.P_I_Payment_Warehouse__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Partner__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.portfolio__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Pre_Contract_Buyer__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Pre_Secur_Period__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Project_Return__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Projected_Acquisition_Date__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Projected_Disposition_Date__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Projected_HPA__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Projected_List_Date__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Projected_Profit__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Property_Management_Fee__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Property_Management_Fee_Percent__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Rehab_Auction_PSF__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Rehab_Budget__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Rehab_Estimate_PSF__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Rehab_Fee__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Rehab_Fee_Percent__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Reject_Reason__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Rent_Growth__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Repairs_and_Maintenance__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Required_Annual_Return__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Required_Cap_Rate__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Required_Cap_Rate_Newer__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Required_Discount__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Required_Flip_Profit__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Required_Profit__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Start_Date__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Swift_Fee__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.SystemModstamp::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Total_Days__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Turn__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Unlevered_IRR__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Vacancy__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Vacancy_Loss_Percent__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_1_Expenses__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_1_Interest_Securitization__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_1_Interest_Warehouse__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_1_Levered_Cash_Flow__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_1_Revenue__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_1_Taxes__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_1_Unlevered_Cash_Flow__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_2_Expenses__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_2_Interest_Securitization__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_2_Interest_Warehouse__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_2_Levered_Cash_Flow__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_2_Revenue__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_2_Taxes__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_2_Unlevered_Cash_Flow__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_3_Expenses__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_3_Interest_Securitization__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_3_Interest_Warehouse__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_3_Levered_Cash_Flow__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_3_Revenue__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_3_Taxes__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_3_Unlevered_Cash_Flow__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_4_Expenses__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_4_Interest_Securitization__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_4_Interest_Warehouse__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_4_Levered_Cash_Flow__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_4_Revenue__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_4_Taxes__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_4_Unlevered_Cash_Flow__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_5_Expenses__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_5_Interest_Securitization__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_5_Interest_Warehouse__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_5_Levered_Cash_Flow__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_5_Revenue__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_5_Taxes__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_5_Unlevered_Cash_Flow__c::STRING,'UNKNOWN'))
                    ,TRIM(NVL(SRC.Year_6_Taxes__c ::STRING,'UNKNOWN'))
                                                                 ))) AS HASH_DIFF_KEY
    FROM STAGE.SALESFORCE_OFFER AS SRC
)
                    , TGT AS (
    SELECT *
    FROM SALESFORCE.OFFER 
    WHERE IS_CURRENT = TRUE
)
--CURRENT TARGET RECORDS NOT FOUND IN SOURCE 
SELECT * 
FROM SALESFORCE.OFFER 
WHERE IS_CURRENT = FALSE 

UNION ALL 

--CURRENT RECORDS THAT DID NOT CHANGE 
SELECT TGT.* 
FROM TGT 
LEFT JOIN SRC ON SRC.ID = TGT.ID 
WHERE SRC.TABLE_KEY IS NULL OR TGT.HASH_DIFF_KEY = SRC.HASH_DIFF_KEY

UNION ALL

--ALL SOURCE RECORDS NOT CURRENTLY FOUND IN TARGET OR WHOSE VALUES HAVE BEEN UPDATED
SELECT SRC.*
FROM SRC
LEFT JOIN TGT ON TGT.ID = SRC.ID 
WHERE TGT.TABLE_KEY IS NULL OR SRC.HASH_DIFF_KEY <> TGT.HASH_DIFF_KEY 

UNION ALL

--ALL TARGET RECORDS WITH CHANGES IN THE SOURCE, IS_CURRENT VALUE WILL BE UPDATED TO FALSE 
SELECT TGT.TABLE_KEY
        ,TGT.ID
        ,TGT.OFFER_KEY 
        ,TGT.LEAD_KEY 
        ,TGT.BUYER_KEY 
        ,TGT.Acquisition_Fees__c
        ,TGT.Actual_Buyer_Offer__c
        ,TGT.Amortization_Months__c
        ,TGT.Annual_Vacant_Utilities__c
        ,TGT.Annualized_Return__c
        ,TGT.Assumed_Exit_Cap__c
        ,TGT.Bad_Debt__c
        ,TGT.Bad_Debt_And_Vacancy__c
        ,TGT.Bad_Debt_Percent__c
        ,TGT.Best_And_Final_Price__c
        ,TGT.Buyer__c
        ,TGT.Cap_Rate__c
        ,TGT.Cap_Rate_Max_Bid__c
        ,TGT.Capex__c
        ,TGT.Cash_Flow__c
        ,TGT.Cost_Basis__c
        ,TGT.Counter_Offer_Price__c
        ,TGT.CreatedById
        ,TGT.CreatedDate
        ,TGT.Days_on_Market__c
        ,TGT.Discount_at_Max_Bid__c
        ,TGT.Discount_Max_Bid__c
        ,TGT.Earnest_Money__c
        ,TGT.Equity_Contribution__c
        ,TGT.Equity_Multiple__c
        ,TGT.Estimated_ARV__c
        ,TGT.Estimated_Gross_Income__c
        ,TGT.Exit_Costs__c
        ,TGT.Exit_Value_Cap_Rate__c
        ,TGT.EXIT_VALUE_HPA_ADJUSTED_ARV__c
        ,TGT.Expense_Growth__c
        ,TGT.First_Loan_Payment_Securitization__c
        ,TGT.First_Loan_Payment_Warehouse__c
        ,TGT.Gross_Rent__c
        ,TGT.Hold__c
        ,TGT.Holding_Costs__c
        ,TGT.Holding_Costs_Flip__c
        ,TGT.Holding_Costs_Rent__c
        ,TGT.Homes_ID__c
        ,TGT.I_O_Period_Months__c
        ,TGT.Initial_Bid_Price__c
        ,TGT.Initial_Vacancy__c
        ,TGT.Insurance__c
        ,TGT.Interest_Expense__c
        ,TGT.Interest_Expense_Percent__c
        ,TGT.Interest_Rate_Spread__c
        ,TGT.IsDeleted
        ,TGT.LastActivityDate
        ,TGT.LastModifiedById
        ,TGT.LastModifiedDate
        ,TGT.LastReferencedDate
        ,TGT.LastViewedDate
        ,TGT.Lead_ID__c
        ,TGT.Lease_Days__c
        ,TGT.Leasing_Fee__c
        ,TGT.Leasing_Fee_Percent__c
        ,TGT.Levered_Equity__c
        ,TGT.List_Price__c
        ,TGT.Loan_Amount_Securitization__c
        ,TGT.Loan_Amount_Warehouse__c
        ,TGT.Loan_Fees__c
        ,TGT.Loan_Refinance__c
        ,TGT.LTV_Securitization__c
        ,TGT.LTV_Underwriting__c
        ,TGT.Marketing_and_Tech__c
        ,TGT.Max_Bid_of_List_Price__c
        ,TGT.Max_Offer_Price__c
        ,TGT.Max_Offer_to_List__c
        ,TGT.Meets_BuyBox__c
        ,TGT.Name
        ,TGT.Net_Operating_Income__c
        ,TGT.Offer_ARV__c
        ,TGT.Offer_Status__c
        ,TGT.Offercalculation__c
        ,TGT.Opportunity__c
        ,TGT.OwnerId
        ,TGT.P_I_Payment_Securitization__c
        ,TGT.P_I_Payment_Warehouse__c
        ,TGT.Partner__c
        ,TGT.portfolio__c
        ,TGT.Pre_Contract_Buyer__c
        ,TGT.Pre_Secur_Period__c
        ,TGT.Project_Return__c
        ,TGT.Projected_Acquisition_Date__c
        ,TGT.Projected_Disposition_Date__c
        ,TGT.Projected_HPA__c
        ,TGT.Projected_List_Date__c
        ,TGT.Projected_Profit__c
        ,TGT.Property_Management_Fee__c
        ,TGT.Property_Management_Fee_Percent__c
        ,TGT.Rehab_Auction_PSF__c
        ,TGT.Rehab_Budget__c
        ,TGT.Rehab_Estimate_PSF__c
        ,TGT.Rehab_Fee__c
        ,TGT.Rehab_Fee_Percent__c
        ,TGT.Reject_Reason__c
        ,TGT.Rent_Growth__c
        ,TGT.Repairs_and_Maintenance__c
        ,TGT.Required_Annual_Return__c
        ,TGT.Required_Cap_Rate__c
        ,TGT.Required_Cap_Rate_Newer__c
        ,TGT.Required_Discount__c
        ,TGT.Required_Flip_Profit__c
        ,TGT.Required_Profit__c
        ,TGT.Start_Date__c
        ,TGT.Swift_Fee__c
        ,TGT.SystemModstamp
        ,TGT.Total_Days__c
        ,TGT.Turn__c
        ,TGT.Unlevered_IRR__c
        ,TGT.Vacancy__c
        ,TGT.Vacancy_Loss_Percent__c
        ,TGT.Year_1_Expenses__c
        ,TGT.Year_1_Interest_Securitization__c
        ,TGT.Year_1_Interest_Warehouse__c
        ,TGT.Year_1_Levered_Cash_Flow__c
        ,TGT.Year_1_Revenue__c
        ,TGT.Year_1_Taxes__c
        ,TGT.Year_1_Unlevered_Cash_Flow__c
        ,TGT.Year_2_Expenses__c
        ,TGT.Year_2_Interest_Securitization__c
        ,TGT.Year_2_Interest_Warehouse__c
        ,TGT.Year_2_Levered_Cash_Flow__c
        ,TGT.Year_2_Revenue__c
        ,TGT.Year_2_Taxes__c
        ,TGT.Year_2_Unlevered_Cash_Flow__c
        ,TGT.Year_3_Expenses__c
        ,TGT.Year_3_Interest_Securitization__c
        ,TGT.Year_3_Interest_Warehouse__c
        ,TGT.Year_3_Levered_Cash_Flow__c
        ,TGT.Year_3_Revenue__c
        ,TGT.Year_3_Taxes__c
        ,TGT.Year_3_Unlevered_Cash_Flow__c
        ,TGT.Year_4_Expenses__c
        ,TGT.Year_4_Interest_Securitization__c
        ,TGT.Year_4_Interest_Warehouse__c
        ,TGT.Year_4_Levered_Cash_Flow__c
        ,TGT.Year_4_Revenue__c
        ,TGT.Year_4_Taxes__c
        ,TGT.Year_4_Unlevered_Cash_Flow__c
        ,TGT.Year_5_Expenses__c
        ,TGT.Year_5_Interest_Securitization__c
        ,TGT.Year_5_Interest_Warehouse__c
        ,TGT.Year_5_Levered_Cash_Flow__c
        ,TGT.Year_5_Revenue__c
        ,TGT.Year_5_Taxes__c
        ,TGT.Year_5_Unlevered_Cash_Flow__c
        ,TGT.Year_6_Taxes__c
        ,TGT.ETL_INSERTED_DATE
        ,TGT.ETL_INSERTED_BY
        ,FALSE                          AS IS_CURRENT
        ,TGT.ETL_TASK_KEY
        ,TGT.HASH_DIFF_KEY
FROM TGT
JOIN SRC ON SRC.ID = TGT.ID
WHERE TGT.HASH_DIFF_KEY <> SRC.HASH_DIFF_KEY 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_SALESFORCE_OFFER;
