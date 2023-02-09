/*CHANGE*/
CREATE OR REPLACE VIEW DV.VW_PRE_OFFER AS 
WITH ROOT AS (
    SELECT LO.OFFER_KEY  
            ,LO.BUYER_KEY 
            ,LL.LEAD_KEY 
            ,SO.ID                                              AS OFFER_ID 
            ,UPPER(TRIM(NVL(BM.TYPE,'RENTAL')))                 AS BUYER_TYPE 
            ,UPPER(TRIM(LL.DEAL_SOURCE))                        AS DEAL_SOURCE 

        --BASE VALUES 
            ,NVL(BM.AMORTIZATION_MONTHS,1)                      AS AMORTIZATION_MONTHS
            ,NVL(BM.ANNUAL_VACANT_UTILITIES_AMT,1)              AS ANNUAL_VACANT_UTILITIES_AMT 
            ,NVL(BM.AUCTION_COSTS_AMT,0)                        AS AUCTION_COSTS_AMT  
            ,BM.EXIT_CAP_PCT                                    AS ASSUMED_EXIT_CAP_PCT
            ,NVL(BM.BAD_DEBT_PCT, .01)                          AS BAD_DEBT_PCT 
            ,LO.BUYER_ID 
            ,NVL(BM.CAPEX_AMT,1)                                AS CAPEX_AMT
            ,NVL(BM.CLOSING_COSTS_AMT,0)                        AS CLOSING_COSTS_AMT 
            ,NVL(BM.DAYS_ON_MARKET,1)                           AS DAYS_ON_MARKET
            ,NVL(BM.DILIGENCE_COSTS_AMT,0)                      AS DILIGENCE_COSTS_AMT 
            ,LD.ESTIMATED_ARV__C                                AS ESTIMATED_ARV_AMT 
            ,LD.ESTIMATED_HOA__C                                AS ESTIMATED_HOA_AMT  
            ,LD.ESTIMATED_RENT__C                               AS ESTIMATED_RENT_AMT 
            ,LD.ESTIMATED_TAXES__C                              AS ESTIMATED_TAXES_AMT       
            ,NVL(BM.EXIT_COSTS_PCT,1.0)                         AS EXIT_COSTS_PCT
            ,NVL(BM.EXPENSE_GROWTH_PCT,1.0)                     AS EXPENSE_GROWTH_PCT
            ,PD.FLOOD_INSURANCE_RATE 
            ,BM.HOLD_TERM
            ,NVL(BM.I_O_PERIOD_MONTHS,1)                        AS I_O_PERIOD_MONTHS 
            ,BM.INITIAL_VACANCY_TERM                            AS INITIAL_VACANCY 
            ,NVL(BM.INTEREST_EXPENSE_PCT,1.0)                   AS INTEREST_EXPENSE_PCT
            ,NVL(BM.INTEREST_RATE_SPREAD_PCT,1.0)               AS INTEREST_RATE_SPREAD_PCT
            ,LD.ID                                              AS LEAD_ID 
            ,LD.LEAD_SOURCE__C                                  AS LEAD_SOURCE 
            ,NVL(BM.LEASING_FEE_PCT,1.0)                        AS LEASING_FEE_PCT 
            ,NVL(BM.LEGAL_COSTS_AMT, 0)                         AS LEGAL_COSTS_AMT 
            ,NVL(LD.LIST_PRICE__C, 1.0)                         AS LIST_PRICE
            ,NVL(BM.LOAN_COSTS_AMT, 0)                          AS LOAN_COSTS_AMT 
            ,NVL(BM.LOAN_FEE_PCT,1.0)                           AS LOAN_FEE_PCT
            ,BM.SECURITZATION_LTV_PCT                           AS LTV_SECURITIZATION_PCT 
            ,BM.STABILIZED_LTV_BASIS_PCT                        AS LTV_UNDERWRITING_PCT
            ,NVL(BM.MAX_OFFER_TO_LIST_PCT,1.0)                  AS MAX_OFFER_TO_LIST_PCT
            ,NVL(BM.MARKETING_AND_TECH_AMT,1)                   AS MARKETING_AND_TECH_AMT
            ,PD.MSA_RATE 
            ,NVL(BM.OTHER_COSTS_FLAT_AMT,0)                     AS OTHER_COSTS_FLAT_AMT 
            ,NVL(BM.OTHER_COSTS_PCT,0)                          AS OTHER_COSTS_PCT 
            ,BM.SECURITIZATION_INITIAL_LOAN_DATE                AS PRE_SECUR_PERIOD_DATE
            ,DATEADD(DAY,30,CURRENT_DATE())                     AS PROJECTED_ACQUISITION_DATE
            ,NVL(BM.PROJECTED_HPA_PCT,1.0)                      AS PROJECTED_HPA_PCT
            ,BM.PROPERTY_MANAGEMENT_FEE_PCT                     AS PROPERTY_MANAGEMENT_FEE_PCT
            ,IFF(LO.BUYER_ID = 'Fortress NC',1500,LD.REHAB_BUDGET__C)      AS REHAB_BUDGET_AMT 
            ,NVL(PD.REHAB_AUCTION_PSF_AMT,30)                   AS REHAB_ESTIMATE_PSF_AUCTION_AMT  
            ,BM.REHAB_FEE_PCT                                   AS REHAB_FEE_PCT
            ,NVL(PD.REHAB_MLS_PSF_AMT,20)                       AS REHAB_ESTIMATE_PSF_MLS_AMT                            
            ,NVL(BM.RENT_GROWTH_PCT,1.0)                        AS RENT_GROWTH_PCT
            ,NVL(BM.REPAIRS_AND_MAINTENANCE_AMT,1)              AS REPAIRS_AND_MAINTENANCE_AMT  
            ,NVL(BM.REQUIRED_ANNUAL_FLIP_RETURN_PCT,1.0)        AS REQUIRED_ANNUAL_FLIP_RETURN_PCT 
            ,NVL(BM.REQUIRED_CAP_RATE_PCT,1.0)                  AS REQUIRED_CAP_RATE_MIN_PCT 
            ,NVL(BM.REQUIRED_DISCOUNT_PCT,1.0)                  AS REQUIRED_DISCOUNT_PCT
            ,NVL(BM.REQUIRED_FLIP_PROFIT_AMT,1)                 AS REQUIRED_PROFIT_AMT
            ,NVL(BM.SOURCING_FEE_AMT,0)                         AS SOURCING_FEE_AMT 
            ,LD.SQUARE_FOOTAGE__C                               AS SQUARE_FOOTAGE_TOT 
            ,PD.STATE_INSURANCE_RATE 
            ,NVL(BM.TURN_AMT,1)                                 AS TURN_AMT
            ,NVL(BM.VACANCY_LOSS_PCT, .04)                      AS VACANCY_LOSS_PCT
            ,LO.ETL_INSERTED_DATE                               AS ETL_INSERTED_DATE 
    FROM DV.LINK_OFFER              AS LO   
    JOIN DV.LINK_LEAD               AS LL ON LL.PROPERTY_KEY = LO.PROPERTY_KEY AND LL.CONTACT_KEY = LO.CONTACT_KEY AND LL.LEAD_SOURCE = LO.LEAD_SOURCE AND LL.LEAD_DATE = LO.LEAD_DATE 
    JOIN DV.SAT_PROPERTY_DETAILS    AS PD ON PD.PROPERTY_KEY = LO.PROPERTY_KEY AND PD.IS_CURRENT = TRUE 
    JOIN DV.SAT_LEAD_SALESFORCE     AS LD ON LD.PROPERTY_KEY = LO.PROPERTY_KEY AND LD.CONTACT_KEY = LO.CONTACT_KEY AND LD.LEAD_SOURCE = LO.LEAD_SOURCE AND LD.LEAD_DATE = LO.LEAD_DATE AND LD.IS_CURRENT = TRUE AND RecordTypeId NOT IN ('0122h0000007WUWAA2','0123h000000VIukAAG','0122h0000007emFAAQ','0123h000000VJ2PAAW')
    LEFT JOIN DV.SAT_BUYER_MODEL    AS BM ON BM.BUYER_KEY = LO.BUYER_KEY AND BM.IS_CURRENT = TRUE 
    LEFT JOIN SALESFORCE.OFFER      AS SO ON SO.LEAD_KEY = LD.LEAD_KEY AND SO.BUYER_KEY = LO.BUYER_KEY AND SO.IS_CURRENT = TRUE 
)
, LEVEL1 AS (           --FIRST-LEVEL CALCULATIONS 
    SELECT ROOT.* 
            ,IFF(DEAL_SOURCE = 'HOUSE CANARY', 1500, 0)                                                     AS EARNEST_MONEY_AMT
            ,IFF(BUYER_ID = 'Fortress NC' AND ESTIMATED_RENT_AMT <= 1,SQUARE_FOOTAGE_TOT * 1.1 * 12,ESTIMATED_RENT_AMT * 12)             AS GROSS_RENT_AMT
            ,GROSS_RENT_AMT * BAD_DEBT_PCT                                                                  AS BAD_DEBT_AMT 
            ,GROSS_RENT_AMT * VACANCY_LOSS_PCT                                                              AS VACANCY_AMT 
            ,GROSS_RENT_AMT - (BAD_DEBT_AMT + VACANCY_AMT)                                                  AS ESTIMATED_GROSS_INCOME_AMT 
            ,(ESTIMATED_RENT_AMT * LEASING_FEE_PCT) + 250                                                   AS LEASING_FEE_AMT
            ,DILIGENCE_COSTS_AMT + LEGAL_COSTS_AMT + CLOSING_COSTS_AMT 
                + LOAN_COSTS_AMT + OTHER_COSTS_FLAT_AMT + SOURCING_FEE_AMT 
                + (LIST_PRICE * OTHER_COSTS_PCT) 
                + IFF(UPPER(LEAD_SOURCE) = 'AUCTION', AUCTION_COSTS_AMT, 0)                                 AS ACQUISITION_FEES_AMT
            ,REHAB_BUDGET_AMT * (REHAB_FEE_PCT)                                                             AS REHAB_FEE_AMT 
            ,REHAB_BUDGET_AMT + REHAB_FEE_AMT + MARKETING_AND_TECH_AMT + ACQUISITION_FEES_AMT               AS ACQUISITION_REHAB_TOTAL_AMT 
            ,LIST_PRICE + ACQUISITION_FEES_AMT                                                              AS COST_BASIS_ROOT_AMT 
            ,DATEADD(DAY,LEAST(((REHAB_FEE_AMT / 1000) + 7),21), PROJECTED_ACQUISITION_DATE)                AS PROJECTED_LIST_DATE 
            ,DATEADD(DAY,DAYS_ON_MARKET,PROJECTED_LIST_DATE)                                                AS PROJECTED_DISPOSITION_DATE 
            ,PROJECTED_DISPOSITION_DATE - PROJECTED_ACQUISITION_DATE                                        AS EXPECTED_POSSESSION_DAYS
            ,((GREATEST(900,NVL(SQUARE_FOOTAGE_TOT, 0)) * 75) + ESTIMATED_GROSS_INCOME_AMT) 
                * (COALESCE(MSA_RATE,STATE_INSURANCE_RATE,0) + NVL(FLOOD_INSURANCE_RATE,0)) 
                / 100 + 125                                                                                 AS INSURANCE_AMT 
            ,ESTIMATED_GROSS_INCOME_AMT * PROPERTY_MANAGEMENT_FEE_PCT                                       AS PROPERTY_MANAGEMENT_FEE_AMT 
            ,ESTIMATED_GROSS_INCOME_AMT -
                 (PROPERTY_MANAGEMENT_FEE_AMT + LEASING_FEE_AMT + INSURANCE_AMT 
                + ESTIMATED_TAXES_AMT + ESTIMATED_HOA_AMT 
                + REPAIRS_AND_MAINTENANCE_AMT + CAPEX_AMT + TURN_AMT)                                       AS NET_OPERATING_INCOME_AMT  
            ,(NET_OPERATING_INCOME_AMT / REQUIRED_CAP_RATE_MIN_PCT)  - ACQUISITION_REHAB_TOTAL_AMT          AS BEST_AND_FINAL_PRICE 
            ,(EXPECTED_POSSESSION_DAYS / 365) 
                * 
             (ANNUAL_VACANT_UTILITIES_AMT + INSURANCE_AMT + ESTIMATED_HOA_AMT + ESTIMATED_TAXES_AMT)        AS HOLDING_COSTS_AMT 
            ,IFF(UPPER(LEAD_SOURCE) = 'AUCTION', REHAB_ESTIMATE_PSF_AUCTION_AMT, REHAB_ESTIMATE_PSF_MLS_AMT) AS REHAB_ESTIMATE_PSF_AMT 
    FROM ROOT 
)
,RENTAL AS (            -- CALCULATIONS SPECIFIC TO RENTAL BUYER TYPES
    SELECT OFFER_KEY 
            ,BUYER_KEY
            ,LEAD_KEY 
            ,LEAST(
                (NET_OPERATING_INCOME_AMT / REQUIRED_CAP_RATE_MIN_PCT)
               ,(IFF(BUYER_ID = 'Fortress NC' AND ESTIMATED_ARV_AMT <=25,LIST_PRICE,ESTIMATED_ARV_AMT) * (1 - REQUIRED_DISCOUNT_PCT))
             ) - ACQUISITION_REHAB_TOTAL_AMT                                                                 AS MAX_OFFER_PRICE_RENTAL 
            ,COST_BASIS_ROOT_AMT + MARKETING_AND_TECH_AMT + REHAB_FEE_AMT + REHAB_BUDGET_AMT                 AS COST_BASIS_AMT_RENTAL 
    FROM LEVEL1 
    WHERE BUYER_TYPE = 'RENTAL'
)
,FLIP AS (              -- CALCULATIONS SPECIFIC TO FLIP BUYER TYPES 
    SELECT OFFER_KEY 
            ,BUYER_KEY
            ,LEAD_KEY
            ,GREATEST(
                ((ESTIMATED_ARV_AMT * MAX_OFFER_TO_LIST_PCT) / ((1 + (REQUIRED_ANNUAL_FLIP_RETURN_PCT / 365)) * EXPECTED_POSSESSION_DAYS))
               ,((ESTIMATED_ARV_AMT * MAX_OFFER_TO_LIST_PCT) + REQUIRED_PROFIT_AMT)
             ) - (ACQUISITION_REHAB_TOTAL_AMT + HOLDING_COSTS_AMT)                          AS MAX_OFFER_PRICE_FLIP 
            ,HOLDING_COSTS_AMT + COST_BASIS_ROOT_AMT + REHAB_BUDGET_AMT                     AS COST_BASIS_AMT_FLIP 
            ,MAX_OFFER_PRICE_FLIP + HOLDING_COSTS_AMT + ACQUISITION_REHAB_TOTAL_AMT         AS PARM_PROFIT_RETURN  
            ,(ESTIMATED_ARV_AMT * (1 - EXIT_COSTS_PCT)) - PARM_PROFIT_RETURN                AS PROJECTED_PROFIT_AMT
            ,PROJECTED_PROFIT_AMT / NVL(NULLIF(PARM_PROFIT_RETURN, 0), 1)                   AS PROJECTED_RETURN_AMT 
            ,PROJECTED_RETURN_AMT / (EXPECTED_POSSESSION_DAYS / 365)                        AS ANNUALIZED_RETURN_AMT
    FROM LEVEL1 
    WHERE BUYER_TYPE = 'FLIP'
)
,COMB AS (              -- FINAL CALCULATIONS 
    SELECT LEVEL1.* 
            ,NVL(COST_BASIS_AMT_RENTAL,COST_BASIS_AMT_FLIP)                                                 AS COST_BASIS_AMT 
            ,NVL(MAX_OFFER_PRICE_RENTAL,MAX_OFFER_PRICE_FLIP)                                               AS MAX_OFFER_PRICE                        
            ,1 - (DIV0((MAX_OFFER_PRICE + ACQUISITION_REHAB_TOTAL_AMT),NVL((IFF(BUYER_ID = 'Fortress NC' AND ESTIMATED_ARV_AMT <=25,LIST_PRICE,ESTIMATED_ARV_AMT)),0)))           AS DISCOUNT_AT_MAX_BID_PCT
            ,FLIP.ANNUALIZED_RETURN_AMT
            ,FLIP.PROJECTED_PROFIT_AMT
            ,FLIP.PROJECTED_RETURN_AMT
    FROM LEVEL1
    LEFT JOIN RENTAL ON RENTAL.OFFER_KEY = LEVEL1.OFFER_KEY AND RENTAL.BUYER_KEY = LEVEL1.BUYER_KEY AND RENTAL.LEAD_KEY = LEVEL1.LEAD_KEY 
    LEFT JOIN FLIP   ON FLIP.OFFER_KEY   = LEVEL1.OFFER_KEY AND FLIP.BUYER_KEY   = LEVEL1.BUYER_KEY AND FLIP.LEAD_KEY   = LEVEL1.LEAD_KEY 
)       --EXPLICIT EXTRACT OF FIELDS WE WANT, EXCLUDING PARAMETERS OR OTHER CALCULATIONS 
SELECT OFFER_ID                             AS "Id"
        ,OFFER_KEY                          AS "External_Offer_ID__c"
        ,LEAD_KEY                           AS "Snowflake_Lead_Key__c"
        ,BUYER_KEY                          AS "Snowflake_Buyer_Key__c"
        ,BUYER_ID                           AS "Buyer__c" 
        ,LEAD_ID                            AS "Lead_ID__c" 
        ,ACQUISITION_FEES_AMT               AS "Acquisition_Fees__c" 
        ,AMORTIZATION_MONTHS                AS "Amortization_Months__c" 
        ,ANNUAL_VACANT_UTILITIES_AMT        AS "Annual_Vacant_Utilities__c" 
        ,ANNUALIZED_RETURN_AMT              AS "Annualized_Return__c" 
        ,ASSUMED_EXIT_CAP_PCT               AS "Assumed_Exit_Cap__c" 
        ,BAD_DEBT_AMT                       AS "Bad_Debt__c" 
        ,BAD_DEBT_PCT                       AS "Bad_Debt_Percent__c" 
        ,BEST_AND_FINAL_PRICE               AS "Best_And_Final_Price__c" 
        ,CAPEX_AMT                          AS "Capex__c" 
        ,COST_BASIS_AMT                     AS "Cost_Basis__c" 
        ,DAYS_ON_MARKET                     AS "Days_on_Market__c" 
        ,DISCOUNT_AT_MAX_BID_PCT            AS "Discount_at_Max_Bid__c" 
        ,EARNEST_MONEY_AMT                  AS "Earnest_Money__c" 
        ,ESTIMATED_ARV_AMT                  AS "Estimated_ARV__c" 
        ,ESTIMATED_GROSS_INCOME_AMT         AS "Estimated_Gross_Income__c" 
        ,EXIT_COSTS_PCT                     AS "Exit_Costs__c" 
        ,EXPENSE_GROWTH_PCT                 AS "Expense_Growth__c" 
        ,GROSS_RENT_AMT                     AS "Gross_Rent__c" 
        ,HOLD_TERM                          AS "Hold__c" 
        ,HOLDING_COSTS_AMT                  AS "Holding_Costs__c" 
        ,I_O_PERIOD_MONTHS                  AS "I_O_Period_Months__c" 
        ,INITIAL_VACANCY                    AS "Initial_Vacancy__c" 
        ,INSURANCE_AMT                      AS "Insurance__c" 
        ,INTEREST_EXPENSE_PCT               AS "Interest_Expense_Percent__c" 
        ,INTEREST_RATE_SPREAD_PCT           AS "Interest_Rate_Spread__c" 
        ,LEASING_FEE_AMT                    AS "Leasing_Fee__c" 
        ,LEASING_FEE_PCT                    AS "Leasing_Fee_Percent__c" 
        ,LOAN_FEE_PCT                       AS "Loan_Fees__c" 
        ,LTV_SECURITIZATION_PCT             AS "LTV_Securitization__c" 
        ,LTV_UNDERWRITING_PCT               AS "LTV_Underwriting__c" 
        ,MARKETING_AND_TECH_AMT             AS "Marketing_and_Tech__c" 
        ,MAX_OFFER_PRICE                    AS "Max_Offer_Price__c" 
        ,NET_OPERATING_INCOME_AMT           AS "Net_Operating_Income__c" 
        ,ETL_INSERTED_DATE                  AS "Offer_Date__c"
        ,'Not Sent'                         AS "Offer_Status__c"
        ,PRE_SECUR_PERIOD_DATE              AS "Pre_Secur_Period__c" 
        ,PROJECTED_RETURN_AMT               AS "Project_Return__c" 
        ,PROJECTED_HPA_PCT                  AS "Projected_HPA__c" 
        ,PROJECTED_PROFIT_AMT               AS "Projected_Profit__c" 
        ,PROPERTY_MANAGEMENT_FEE_AMT        AS "Property_Management_Fee__c" 
        ,PROPERTY_MANAGEMENT_FEE_PCT        AS "Property_Management_Fee_Percent__c" 
        ,REHAB_BUDGET_AMT                   AS "Rehab_Budget__c" 
        ,REHAB_ESTIMATE_PSF_AMT             AS "Rehab_Estimate_PSF__c" 
        ,REHAB_FEE_AMT                      AS "Rehab_Fee__c" 
        ,REHAB_FEE_PCT                      AS "Rehab_Fee_Percent__c" 
        ,RENT_GROWTH_PCT                    AS "Rent_Growth__c" 
        ,REPAIRS_AND_MAINTENANCE_AMT        AS "Repairs_and_Maintenance__c" 
        ,REQUIRED_ANNUAL_FLIP_RETURN_PCT    AS "Required_Annual_Return__c"
        ,REQUIRED_CAP_RATE_MIN_PCT          AS "Required_Cap_Rate__c" 
        ,REQUIRED_DISCOUNT_PCT              AS "Required_Discount__c" 
        ,REQUIRED_PROFIT_AMT                AS "Required_Profit__c" 
        ,TURN_AMT                           AS "Turn__c" 
        ,VACANCY_AMT                        AS "Vacancy__c" 
        ,VACANCY_LOSS_PCT                   AS "Vacancy_Loss_Percent__c"
        ,ETL_INSERTED_DATE 
FROM COMB 
; 

/*ROLLBACK*/
DROP VIEW IF EXISTS DV.VW_PRE_OFFER;