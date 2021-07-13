/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_OFFER__INSERT AS 
WITH CTE AS (
        SELECT NULLIF(t.$1::STRING,'')                      AS ID
                ,NULLIF(t.$2::STRING,'')                    AS Buyer__c
                ,NULLIF(t.$3::STRING,'')                    AS Lead_ID__c
                ,NULLIF(t.$4::STRING,'')::NUMBER(38,0)      AS Acquisition_Fees__c
                ,NULLIF(t.$5::STRING,'')::NUMBER(38,0)      AS Actual_Buyer_Offer__c
                ,NULLIF(t.$6::STRING,'')::NUMBER(38,0)      AS Amortization_Months__c
                ,NULLIF(t.$7::STRING,'')::NUMBER(38,0)      AS Annual_Vacant_Utilities__c
                ,NULLIF(t.$8::STRING,'')::NUMBER(38,0)      AS Annualized_Return__c
                ,NULLIF(t.$9::STRING,'')::NUMBER(9,5)       AS Assumed_Exit_Cap__c
                ,NULLIF(t.$10::STRING,'')::NUMBER(38,0)     AS Bad_Debt__c
                ,NULLIF(t.$11::STRING,'')::NUMBER(38,0)     AS Bad_Debt_And_Vacancy__c
                ,NULLIF(t.$12::STRING,'')::NUMBER(9,5)      AS Bad_Debt_Percent__c
                ,NULLIF(t.$13::STRING,'')::NUMBER(38,0)     AS Best_And_Final_Price__c
                ,NULLIF(t.$14::STRING,'')::NUMBER(9,5)      AS Cap_Rate__c
                ,NULLIF(t.$15::STRING,'')::NUMBER(38,0)     AS Cap_Rate_Max_Bid__c
                ,NULLIF(t.$16::STRING,'')::NUMBER(38,0)     AS Capex__c
                ,NULLIF(t.$17::STRING,'')::NUMBER(38,0)     AS Cash_Flow__c
                ,NULLIF(t.$18::STRING,'')::NUMBER(38,0)     AS Cost_Basis__c
                ,NULLIF(t.$19::STRING,'')::NUMBER(38,0)     AS Counter_Offer_Price__c
                ,NULLIF(t.$20::STRING,'')                   AS CreatedById
                ,NULLIF(t.$21::STRING,'')                   AS CreatedDate
                ,NULLIF(t.$22::STRING,'')::NUMBER(38,0)     AS Days_on_Market__c
                ,NULLIF(t.$23::STRING,'')::NUMBER(9,5)      AS Discount_at_Max_Bid__c
                ,NULLIF(t.$24::STRING,'')::NUMBER(38,0)     AS Discount_Max_Bid__c
                ,NULLIF(t.$25::STRING,'')::NUMBER(38,0)     AS Earnest_Money__c
                ,NULLIF(t.$26::STRING,'')::NUMBER(38,0)     AS Equity_Contribution__c
                ,NULLIF(t.$27::STRING,'')::NUMBER(38,0)     AS Equity_Multiple__c
                ,NULLIF(t.$28::STRING,'')::NUMBER(38,0)     AS Estimated_ARV__c
                ,NULLIF(t.$29::STRING,'')::NUMBER(38,0)     AS Estimated_Gross_Income__c
                ,NULLIF(t.$30::STRING,'')::NUMBER(9,5)      AS Exit_Costs__c
                ,NULLIF(t.$31::STRING,'')::NUMBER(38,0)     AS Exit_Value_Cap_Rate__c
                ,NULLIF(t.$32::STRING,'')::NUMBER(38,0)     AS EXIT_VALUE_HPA_ADJUSTED_ARV__c
                ,NULLIF(t.$33::STRING,'')::NUMBER(9,5)      AS Expense_Growth__c
                ,NULLIF(t.$34::STRING,'')::NUMBER(38,0)     AS First_Loan_Payment_Securitization__c
                ,NULLIF(t.$35::STRING,'')::NUMBER(38,0)     AS First_Loan_Payment_Warehouse__c
                ,NULLIF(t.$36::STRING,'')::NUMBER(38,0)     AS Gross_Rent__c
                ,NULLIF(t.$37::STRING,'')                   AS Hold__c
                ,NULLIF(t.$38::STRING,'')::NUMBER(38,0)     AS Holding_Costs__c
                ,NULLIF(t.$39::STRING,'')::NUMBER(38,0)     AS Holding_Costs_Flip__c
                ,NULLIF(t.$40::STRING,'')::NUMBER(38,0)     AS Holding_Costs_Rent__c
                ,NULLIF(t.$41::STRING,'')                   AS Homes_ID__c
                ,NULLIF(t.$42::STRING,'')::NUMBER(38,0)     AS I_O_Period_Months__c
                ,NULLIF(t.$43::STRING,'')::NUMBER(38,0)     AS Initial_Bid_Price__c
                ,NULLIF(t.$44::STRING,'')                   AS Initial_Vacancy__c
                ,NULLIF(t.$45::STRING,'')::NUMBER(38,0)     AS Insurance__c
                ,NULLIF(t.$46::STRING,'')::NUMBER(38,0)     AS Interest_Expense__c
                ,NULLIF(t.$47::STRING,'')::NUMBER(9,5)      AS Interest_Expense_Percent__c
                ,NULLIF(t.$48::STRING,'')::NUMBER(9,5)      AS Interest_Rate_Spread__c
                ,NULLIF(t.$49::STRING,'')::BOOLEAN          AS IsDeleted
                ,NULLIF(t.$50::STRING,'')                   AS LastActivityDate
                ,NULLIF(t.$51::STRING,'')                   AS LastModifiedById
                ,NULLIF(t.$52::STRING,'')                   AS LastModifiedDate
                ,NULLIF(t.$53::STRING,'')                   AS LastReferencedDate
                ,NULLIF(t.$54::STRING,'')                   AS LastViewedDate
                ,NULLIF(t.$55::STRING,'')::NUMBER(38,0)     AS Lease_Days__c
                ,NULLIF(t.$56::STRING,'')::NUMBER(38,0)     AS Leasing_Fee__c
                ,NULLIF(t.$57::STRING,'')::NUMBER(9,5)      AS Leasing_Fee_Percent__c
                ,NULLIF(t.$58::STRING,'')::NUMBER(38,0)     AS Levered_Equity__c
                ,NULLIF(t.$59::STRING,'')::NUMBER(38,0)     AS List_Price__c
                ,NULLIF(t.$60::STRING,'')::NUMBER(38,0)     AS Loan_Amount_Securitization__c
                ,NULLIF(t.$61::STRING,'')::NUMBER(38,0)     AS Loan_Amount_Warehouse__c
                ,NULLIF(t.$62::STRING,'')::NUMBER(9,5)      AS Loan_Fees__c
                ,NULLIF(t.$63::STRING,'')::NUMBER(38,0)     AS Loan_Refinance__c
                ,NULLIF(t.$64::STRING,'')::NUMBER(9,5)      AS LTV_Securitization__c
                ,NULLIF(t.$65::STRING,'')::NUMBER(9,5)      AS LTV_Underwriting__c
                ,NULLIF(t.$66::STRING,'')::NUMBER(38,0)     AS Marketing_and_Tech__c
                ,NULLIF(t.$67::STRING,'')::NUMBER(9,5)      AS Max_Bid_of_List_Price__c
                ,NULLIF(t.$68::STRING,'')::NUMBER(38,0)     AS Max_Offer_Price__c
                ,NULLIF(t.$69::STRING,'')::NUMBER(38,0)     AS Max_Offer_to_List__c
                ,NULLIF(t.$70::STRING,'')::BOOLEAN          AS Meets_BuyBox__c
                ,NULLIF(t.$71::STRING,'')                   AS Name
                ,NULLIF(t.$72::STRING,'')::NUMBER(38,0)     AS Net_Operating_Income__c
                ,NULLIF(t.$73::STRING,'')::NUMBER(9,5)      AS Offer_ARV__c
                ,NULLIF(t.$74::STRING,'')                   AS Offer_Status__c
                ,NULLIF(t.$75::STRING,'')                   AS Offercalculation__c
                ,NULLIF(t.$76::STRING,'')                   AS Opportunity__c
                ,NULLIF(t.$77::STRING,'')                   AS OwnerId
                ,NULLIF(t.$78::STRING,'')::NUMBER(38,0)     AS P_I_Payment_Securitization__c
                ,NULLIF(t.$79::STRING,'')::NUMBER(38,0)     AS P_I_Payment_Warehouse__c
                ,NULLIF(t.$80::STRING,'')                   AS Partner__c
                ,NULLIF(t.$81::STRING,'')                   AS portfolio__c
                ,NULLIF(t.$82::STRING,'')::BOOLEAN          AS Pre_Contract_Buyer__c
                ,NULLIF(t.$83::STRING,'')                   AS Pre_Secur_Period__c
                ,NULLIF(t.$84::STRING,'')::NUMBER(38,0)     AS Project_Return__c
                ,NULLIF(t.$85::STRING,'')                   AS Projected_Acquisition_Date__c
                ,NULLIF(t.$86::STRING,'')                   AS Projected_Disposition_Date__c
                ,NULLIF(t.$87::STRING,'')::NUMBER(9,5)      AS Projected_HPA__c
                ,NULLIF(t.$88::STRING,'')                   AS Projected_List_Date__c
                ,NULLIF(t.$89::STRING,'')::NUMBER(38,0)     AS Projected_Profit__c
                ,NULLIF(t.$90::STRING,'')::NUMBER(38,0)     AS Property_Management_Fee__c
                ,NULLIF(t.$91::STRING,'')::NUMBER(9,5)      AS Property_Management_Fee_Percent__c
                ,NULLIF(t.$92::STRING,'')::NUMBER(38,0)     AS Rehab_Auction_PSF__c
                ,NULLIF(t.$93::STRING,'')::NUMBER(38,0)     AS Rehab_Budget__c
                ,NULLIF(t.$94::STRING,'')::NUMBER(38,0)     AS Rehab_Estimate_PSF__c
                ,NULLIF(t.$95::STRING,'')::NUMBER(38,0)     AS Rehab_Fee__c
                ,NULLIF(t.$96::STRING,'')::NUMBER(9,5)      AS Rehab_Fee_Percent__c
                ,NULLIF(t.$97::STRING,'')                   AS Reject_Reason__c
                ,NULLIF(t.$98::STRING,'')::NUMBER(9,5)      AS Rent_Growth__c
                ,NULLIF(t.$99::STRING,'')::NUMBER(38,0)     AS Repairs_and_Maintenance__c
                ,NULLIF(t.$100::STRING,'')::NUMBER(38,0)    AS Required_Annual_Return__c
                ,NULLIF(t.$101::STRING,'')::NUMBER(9,5)     AS Required_Cap_Rate__c
                ,NULLIF(t.$102::STRING,'')::NUMBER(9,5)     AS Required_Cap_Rate_Newer__c
                ,NULLIF(t.$103::STRING,'')::NUMBER(9,5)     AS Required_Discount__c
                ,NULLIF(t.$104::STRING,'')::NUMBER(38,0)    AS Required_Flip_Profit__c
                ,NULLIF(t.$105::STRING,'')::NUMBER(38,0)    AS Required_Profit__c
                ,NULLIF(t.$106::STRING,'')                  AS Start_Date__c
                ,NULLIF(t.$107::STRING,'')::NUMBER(38,0)    AS Swift_Fee__c
                ,NULLIF(t.$108::STRING,'')                  AS SystemModstamp
                ,NULLIF(t.$109::STRING,'')::NUMBER(38,0)    AS Total_Days__c
                ,NULLIF(t.$110::STRING,'')::NUMBER(38,0)    AS Turn__c
                ,NULLIF(t.$111::STRING,'')::NUMBER(9,5)     AS Unlevered_IRR__c
                ,NULLIF(t.$112::STRING,'')::NUMBER(38,0)    AS Vacancy__c
                ,NULLIF(t.$113::STRING,'')::NUMBER(9,5)     AS Vacancy_Loss_Percent__c
                ,NULLIF(t.$114::STRING,'')::NUMBER(38,0)    AS Year_1_Expenses__c
                ,NULLIF(t.$115::STRING,'')::NUMBER(38,0)    AS Year_1_Interest_Securitization__c
                ,NULLIF(t.$116::STRING,'')::NUMBER(38,0)    AS Year_1_Interest_Warehouse__c
                ,NULLIF(t.$117::STRING,'')::NUMBER(38,0)    AS Year_1_Levered_Cash_Flow__c
                ,NULLIF(t.$118::STRING,'')::NUMBER(38,0)    AS Year_1_Revenue__c
                ,NULLIF(t.$119::STRING,'')::NUMBER(38,0)    AS Year_1_Taxes__c
                ,NULLIF(t.$120::STRING,'')::NUMBER(38,0)    AS Year_1_Unlevered_Cash_Flow__c
                ,NULLIF(t.$121::STRING,'')::NUMBER(38,0)    AS Year_2_Expenses__c
                ,NULLIF(t.$122::STRING,'')::NUMBER(38,0)    AS Year_2_Interest_Securitization__c
                ,NULLIF(t.$123::STRING,'')::NUMBER(38,0)    AS Year_2_Interest_Warehouse__c
                ,NULLIF(t.$124::STRING,'')::NUMBER(38,0)    AS Year_2_Levered_Cash_Flow__c
                ,NULLIF(t.$125::STRING,'')::NUMBER(38,0)    AS Year_2_Revenue__c
                ,NULLIF(t.$126::STRING,'')::NUMBER(38,0)    AS Year_2_Taxes__c
                ,NULLIF(t.$127::STRING,'')::NUMBER(38,0)    AS Year_2_Unlevered_Cash_Flow__c
                ,NULLIF(t.$128::STRING,'')::NUMBER(38,0)    AS Year_3_Expenses__c
                ,NULLIF(t.$129::STRING,'')::NUMBER(38,0)    AS Year_3_Interest_Securitization__c
                ,NULLIF(t.$130::STRING,'')::NUMBER(38,0)    AS Year_3_Interest_Warehouse__c
                ,NULLIF(t.$131::STRING,'')::NUMBER(38,0)    AS Year_3_Levered_Cash_Flow__c
                ,NULLIF(t.$132::STRING,'')::NUMBER(38,0)    AS Year_3_Revenue__c
                ,NULLIF(t.$133::STRING,'')::NUMBER(38,0)    AS Year_3_Taxes__c
                ,NULLIF(t.$134::STRING,'')::NUMBER(38,0)    AS Year_3_Unlevered_Cash_Flow__c
                ,NULLIF(t.$135::STRING,'')::NUMBER(38,0)    AS Year_4_Expenses__c
                ,NULLIF(t.$136::STRING,'')::NUMBER(38,0)    AS Year_4_Interest_Securitization__c
                ,NULLIF(t.$137::STRING,'')::NUMBER(38,0)    AS Year_4_Interest_Warehouse__c
                ,NULLIF(t.$138::STRING,'')::NUMBER(38,0)    AS Year_4_Levered_Cash_Flow__c
                ,NULLIF(t.$139::STRING,'')::NUMBER(38,0)    AS Year_4_Revenue__c
                ,NULLIF(t.$140::STRING,'')::NUMBER(38,0)    AS Year_4_Taxes__c
                ,NULLIF(t.$141::STRING,'')::NUMBER(38,0)    AS Year_4_Unlevered_Cash_Flow__c
                ,NULLIF(t.$142::STRING,'')::NUMBER(38,0)    AS Year_5_Expenses__c
                ,NULLIF(t.$143::STRING,'')::NUMBER(38,0)    AS Year_5_Interest_Securitization__c
                ,NULLIF(t.$144::STRING,'')::NUMBER(38,0)    AS Year_5_Interest_Warehouse__c
                ,NULLIF(t.$145::STRING,'')::NUMBER(38,0)    AS Year_5_Levered_Cash_Flow__c
                ,NULLIF(t.$146::STRING,'')::NUMBER(38,0)    AS Year_5_Revenue__c
                ,NULLIF(t.$147::STRING,'')::NUMBER(38,0)    AS Year_5_Taxes__c
                ,NULLIF(t.$148::STRING,'')::NUMBER(38,0)    AS Year_5_Unlevered_Cash_Flow__c
                ,NULLIF(t.$149::STRING,'')::NUMBER(38,0)    AS Year_6_Taxes__c
                ,NULLIF(t.$150::STRING,'')                  AS External_Offer_ID__c
                ,NULLIF(t.$151::STRING,'')                  AS Snowflake_Buyer_Key__c
                ,NULLIF(t.$152::STRING,'')                  AS Snowflake_Lead_Key__c
        FROM @STAGE.AZSTAGE/SALESFORCE/OFFER/OFFER.csv (file_format => 'STAGE.CSV_FORMAT') AS t 
        WHERE ID IS NOT NULL AND External_Offer_ID__c IS NOT NULL AND Snowflake_Buyer_Key__c IS NOT NULL AND Snowflake_Lead_Key__c IS NOT NULL 
)
SELECT ID
        ,External_Offer_ID__c                   AS OFFER_KEY  
        ,Snowflake_Lead_Key__c                  AS LEAD_KEY 
        ,Snowflake_Buyer_Key__c                 AS BUYER_KEY 
        ,Acquisition_Fees__c
        ,Actual_Buyer_Offer__c
        ,Amortization_Months__c
        ,Annual_Vacant_Utilities__c
        ,Annualized_Return__c
        ,Assumed_Exit_Cap__c
        ,Bad_Debt__c
        ,Bad_Debt_And_Vacancy__c
        ,Bad_Debt_Percent__c
        ,Best_And_Final_Price__c
        ,Buyer__c
        ,Cap_Rate__c
        ,Cap_Rate_Max_Bid__c
        ,Capex__c
        ,Cash_Flow__c
        ,Cost_Basis__c
        ,Counter_Offer_Price__c
        ,CreatedById
        ,CreatedDate
        ,Days_on_Market__c
        ,Discount_at_Max_Bid__c
        ,Discount_Max_Bid__c
        ,Earnest_Money__c
        ,Equity_Contribution__c
        ,Equity_Multiple__c
        ,Estimated_ARV__c
        ,Estimated_Gross_Income__c
        ,Exit_Costs__c
        ,Exit_Value_Cap_Rate__c
        ,EXIT_VALUE_HPA_ADJUSTED_ARV__c
        ,Expense_Growth__c
        ,First_Loan_Payment_Securitization__c
        ,First_Loan_Payment_Warehouse__c
        ,Gross_Rent__c
        ,Hold__c
        ,Holding_Costs__c
        ,Holding_Costs_Flip__c
        ,Holding_Costs_Rent__c
        ,Homes_ID__c
        ,I_O_Period_Months__c
        ,Initial_Bid_Price__c
        ,Initial_Vacancy__c
        ,Insurance__c
        ,Interest_Expense__c
        ,Interest_Expense_Percent__c
        ,Interest_Rate_Spread__c
        ,IsDeleted
        ,LastActivityDate
        ,LastModifiedById
        ,LastModifiedDate
        ,LastReferencedDate
        ,LastViewedDate
        ,Lead_ID__c
        ,Lease_Days__c
        ,Leasing_Fee__c
        ,Leasing_Fee_Percent__c
        ,Levered_Equity__c
        ,List_Price__c
        ,Loan_Amount_Securitization__c
        ,Loan_Amount_Warehouse__c
        ,Loan_Fees__c
        ,Loan_Refinance__c
        ,LTV_Securitization__c
        ,LTV_Underwriting__c
        ,Marketing_and_Tech__c
        ,Max_Bid_of_List_Price__c
        ,Max_Offer_Price__c
        ,Max_Offer_to_List__c
        ,Meets_BuyBox__c
        ,Name
        ,Net_Operating_Income__c
        ,Offer_ARV__c
        ,Offer_Status__c
        ,Offercalculation__c
        ,Opportunity__c
        ,OwnerId
        ,P_I_Payment_Securitization__c
        ,P_I_Payment_Warehouse__c
        ,Partner__c
        ,portfolio__c
        ,Pre_Contract_Buyer__c
        ,Pre_Secur_Period__c
        ,Project_Return__c
        ,Projected_Acquisition_Date__c
        ,Projected_Disposition_Date__c
        ,Projected_HPA__c
        ,Projected_List_Date__c
        ,Projected_Profit__c
        ,Property_Management_Fee__c
        ,Property_Management_Fee_Percent__c
        ,Rehab_Auction_PSF__c
        ,Rehab_Budget__c
        ,Rehab_Estimate_PSF__c
        ,Rehab_Fee__c
        ,Rehab_Fee_Percent__c
        ,Reject_Reason__c
        ,Rent_Growth__c
        ,Repairs_and_Maintenance__c
        ,Required_Annual_Return__c
        ,Required_Cap_Rate__c
        ,Required_Cap_Rate_Newer__c
        ,Required_Discount__c
        ,Required_Flip_Profit__c
        ,Required_Profit__c
        ,Start_Date__c
        ,Swift_Fee__c
        ,SystemModstamp
        ,Total_Days__c
        ,Turn__c
        ,Unlevered_IRR__c
        ,Vacancy__c
        ,Vacancy_Loss_Percent__c
        ,Year_1_Expenses__c
        ,Year_1_Interest_Securitization__c
        ,Year_1_Interest_Warehouse__c
        ,Year_1_Levered_Cash_Flow__c
        ,Year_1_Revenue__c
        ,Year_1_Taxes__c
        ,Year_1_Unlevered_Cash_Flow__c
        ,Year_2_Expenses__c
        ,Year_2_Interest_Securitization__c
        ,Year_2_Interest_Warehouse__c
        ,Year_2_Levered_Cash_Flow__c
        ,Year_2_Revenue__c
        ,Year_2_Taxes__c
        ,Year_2_Unlevered_Cash_Flow__c
        ,Year_3_Expenses__c
        ,Year_3_Interest_Securitization__c
        ,Year_3_Interest_Warehouse__c
        ,Year_3_Levered_Cash_Flow__c
        ,Year_3_Revenue__c
        ,Year_3_Taxes__c
        ,Year_3_Unlevered_Cash_Flow__c
        ,Year_4_Expenses__c
        ,Year_4_Interest_Securitization__c
        ,Year_4_Interest_Warehouse__c
        ,Year_4_Levered_Cash_Flow__c
        ,Year_4_Revenue__c
        ,Year_4_Taxes__c
        ,Year_4_Unlevered_Cash_Flow__c
        ,Year_5_Expenses__c
        ,Year_5_Interest_Securitization__c
        ,Year_5_Interest_Warehouse__c
        ,Year_5_Levered_Cash_Flow__c
        ,Year_5_Revenue__c
        ,Year_5_Taxes__c
        ,Year_5_Unlevered_Cash_Flow__c
        ,Year_6_Taxes__c
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)        AS ETL_INSERTED_DATE 
        ,CURRENT_USER()                             AS ETL_INSERTED_BY 
        ,TRUE                                       AS IS_CURRENT 
FROM CTE 
QUALIFY ROW_NUMBER() OVER (PARTITION BY LEAD_KEY, BUYER_KEY ORDER BY ID DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_SALESFORCE_OFFER__INSERT;