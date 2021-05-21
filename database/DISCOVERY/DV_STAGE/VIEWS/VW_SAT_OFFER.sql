/*CHANGE*/
--CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_OFFER AS 
WITH ROOT AS (
  
  ;
    SELECT O.OFFER_KEY  
            ,O.LEAD_KEY 
            ,O.BUYER_KEY 
            ,UPPER(TRIM(BM.TYPE))                                                                           AS BUYER_TYPE 

        --BASE VALUES 
            ,BM.AMORTIZATION_MONTHS 
            ,BM.ANNUAL_VACANT_UTILITIES_AMT
            ,NVL(BM.AUCTION_COSTS_AMT,0)                                                                    AS AUCTION_COSTS_AMT  
            ,BM.EXIT_CAP_PCT                                                                                AS ASSUMED_EXIT_CAP_PCT
            ,BM.BAD_DEBT_PCT
            ,O.BUYER_ID 
            ,BM.CAPEX_AMT
            ,NVL(BM.CLOSING_COSTS_AMT,0)                                                                    AS CLOSING_COSTS_AMT 
            ,BM.DAYS_ON_MARKET
            ,NVL(BM.DILIGENCE_COSTS_AMT,0)                                                                  AS DILIGENCE_COSTS_AMT 
            ,BM.EXIT_COSTS_PCT
            ,BM.EXPENSE_GROWTH_PCT
            ,PD.FLOOD_INSURANCE_RATE 
            ,BM.HOLD_TERM
            ,BM.I_O_PERIOD_MONTHS
            ,BM.INITIAL_VACANCY_TERM
            ,BM.INTEREST_EXPENSE_PCT
            ,BM.INTEREST_RATE_SPREAD_PCT
            ,BM.LEASING_FEE_PCT
            ,NVL(BM.LEGAL_COSTS_AMT,0)                                                                      AS LEGAL_COSTS_AMT 
            ,NVL(BM.LOAN_COSTS_AMT,0)                                                                       AS LOAN_COSTS_AMT 
            ,BM.LOAN_FEE_PCT
            ,BM.SECURITZATION_LTV_PCT                                                                       AS LTV_SECURITIZATION_PCT 
            ,BM.STABILIZED_LTV_BASIS_PCT                                                                    AS LTV_UNDERWRITING_PCT
            ,BM.MAX_OFFER_TO_LIST_PCT
            ,BM.MARKETING_AND_TECH_AMT
            ,PD.MSA_RATE 
            ,NVL(BM.OTHER_COSTS_FLAT_AMT,0)                                                                 AS OTHER_COSTS_FLAT_AMT 
            ,NVL(BM.OTHER_COSTS_PCT,0)                                                                      AS OTHER_COSTS_PCT 
            ,BM.SECURITIZATION_INITIAL_LOAN_DATE                                                            AS PRE_SECUR_PERIOD_DATE
            ,DATEADD(DAY, 30, CURRENT_DATE())                                                               AS PROJECTED_ACQUISITION_DATE
            ,DATEDIFF(TO_DATE(YEAR(PROJECTED_ACQUISITION_DATE) || '-12-31'), PROJECTED_ACQUISITION_DATE)    AS LEASE_DAYS 
            ,BM.PROJECTED_HPA_PCT
            ,BM.PROPERTY_MANAGEMENT_FEE_PCT
            ,PD.REHAB_AUCTION_PSF_AMT                       
            ,BM.REHAB_FEE_PCT
            ,PD.REHAB_MLS_PSF_AMT                           
            ,BM.RENT_GROWTH_PCT
            ,BM.REPAIRS_AND_MAINTENANCE_AMT
            ,BM.REQUIRED_CAP_RATE_PCT                                                                       AS REQUIRED_CAP_RATE_MIN 
            ,BM.REQUIRED_DISCOUNT_PCT
            ,BM.REQUIRED_FLIP_PROFIT                                                                        AS REQUIRED_PROFIT_AMT
            ,NVL(BM.SOURCING_FEE_AMT,0)                                                                     AS SOURCING_FEE_AMT 
            ,PD.STATE_INSURANCE_RATE 
            ,DATEDIFF(TO_DATE(YEAR(CURRENT_DATE()) || '-12-31'),CURRENT_DATE())                             AS TOTAL_DAYS 
            ,BM.TURN_AMT
            ,BM.VACANCY_LOSS_PCT
            ,LD.LEAD_ID 
            ,O.ETL_INSERTED_DATE 

        --FIRST-LEVEL CALCULATIONS 
            ,IFF(UPPER(LD.LEAD_SOURCE) = 'HOUSECANARY', 1500, 0)                                            AS EARNEST_MONEY_AMT
            ,PROJECTED_ACQUISITION_DATE                                                                     AS START_DATE 
            ,LD.ESTIMATED_TAXES__C                                                                          AS ESTIMATED_TAXES      
            ,LD.ESTIMATED_ARV__C                                                                            AS ESTIMATED_ARV_AMT 
            ,ESTIMATED_ARV * POW(1 + PROJECTED_HPA_PCT, 5)                                                  AS EXIT_VALUE_HPA_ADJUSTED_AMT 
            ,ESTIMATED_ARV_AMT * LTV_UNDERWRITING_PCT                                                       AS LOAN_WAREHOUSE_AMT 
            ,ESTIMATED_ARV * POW(1 + PROJECTED_HPA_PCT, 2) * LTV_SECURITIZATION_PCT                         AS LOAN_SECURITIZATION_AMT 
            ,(LOAN_SECURITIZATION_AMT * (1 - LOAN_FEE_PCT)) - LOAN_WAREHOUSE_AMT                            AS LOAN_REFINANCE_AMT 
            ,LD.ESTIMATED_RENT__C * 12                                                                      AS GROSS_RENT_AMT
            ,GROSS_RENT_AMT * NVL(BAD_DEBT_PCT, .01)                                                        AS BAD_DEBT_AMT 
            ,GROSS_RENT_AMT * NVL(VACANCY_LOSS_PCT, .04)                                                    AS VACANCY_AMT 
            ,LD.ESTIMATED_RENT__C - (BAD_DEBT_AMT + VACANCY_AMT)                                            AS ESTIMATED_GROSS_INCOME_AMT 
            ,(LD.ESTIMATED_RENT__C * LEASING_FEE_PCT) + 250                                                 AS LEASING_FEE_AMT
            ,DILIGENCE_COSTS_AMT + LEGAL_COSTS_AMT + CLOSING_COSTS_AMT 
                + LOAN_COSTS_AMT + OTHER_COSTS_FLAT_AMT + SOURCING_FEE_AMT 
                + (LD.LIST_PRICE__C * OTHER_COSTS_PCT) 
                + IFF(UPPER(LD.LEAD_SOURCE) = 'AUCTION', AUCTION_COSTS_AMT, 0)                              AS ACQUISITION_FEES_AMT
            ,LD.REHAB_BUDGET__C                                                                             AS REHAB_BUDGET_AMT 
            ,REHAB_BUDGET_AMT * (1 + REHAB_FEE_PCT)                                                         AS REHAB_FEE_AMT 
            ,REHAB_FEE_AMT + 800 + ACQUISITION_FEES_AMT                                                     AS ACQUISITION_REHAB_TOTAL_AMT 
            ,LD.LIST_PRICE__C + ACQUISITION_REHAB_TOTAL_AMT                                                 AS BASIS_AMT 
            ,LD.LIST_PRICE__C + ACQUISITION_FEES_AMT                                                        AS COST_BASIS_ROOT_AMT 
            ,DATEADD(DAY,LEAST(((REHAB_FEE_AMT / 1000) + 7),21), PROJECTED_ACQUISITION_DATE)                AS PROJECTED_LIST_DATE 
            ,DATEADD(DAY,DAYS_ON_MARKET,PROJECTED_LIST_DATE)                                                AS PROJECTED_DISPOSITION_DATE 
            ,PROJETED_DISPOSITION_DATE - PROJECTED_ACQUISITION_DATE                                         AS EXPECTED_POSSESSION_DAYS
            ,((GREATER(900,NVL(LD.SQUARE_FOOTAGE__C, 0)) * 75) + ESTIMATED_GROSS_INCOME_AMT) 
                * (COALESCE(MSA_RATE,STATE_INSURANCE_RATE,0) + NVL(FLOOD_INSURANCE_RATE,0)) 
                / 100 + 125                                                                                 AS INSURANCE_AMT 
            ,ESTIMATED_GROSS_INCOME_AMT * PROPERTY_MANAGEMENT_FEE_PCT                                       AS PROPERTY_MANAGEMENT_FEE_AMT 
            ,ESTIMATED_GROSS_INCOME_AMT -
                 (PROPERTY_MANAGEMENT_FEE_AMT + LEASING_FEE_AMT + INSURANCE_AMT 
                + LD.ESTIMATED_TAXES__C + LD.ESTIMATED_HOA__C 
                + REPAIRS_AND_MAINTENANCE_AMT + CAPEX_AMT + TURN_AMT)                                       AS NET_OPERATING_INCOME_AMT  
            ,LOAN_WAREHOUSE_AMT * INTEREST_EXPENSE_PCT                                                      AS INTEREST_EXPENSE_AMT 
            ,NET_OPERATING_INCOME_AMT - INTEREST_EXPENSE_AMT                                                AS CASH_FLOW_AMT 
            ,(NET_OPERATING_INCOME_AMT / REQUIRED_CAP_RATE_PCT)  - ACQUISITION_REHAB_TOTAL_AMT              AS BEST_AND_FINAL_PRICE 
            ,BEST_AND_FINAL_PRICE / LD.LIST_PRICE__C                                                        AS MAX_BID_OF_LIST_PRICE 
            ,NET_OPERATING_INCOME_AMT 
                    / 
                (NVL(LD.PRE_OPPPORTUNITY_OFFER_AMOUNT_C,0) +  MARKETING_AND_TECH_AMT +  ACQUISITION_REHAB_TOTAL_AMT)    AS CAP_RATE_PCT 
            ,DIV0(NVL(LD.PRE_OPPPORTUNITY_OFFER_AMOUNT_C,0),ESTIMATED_ARV_AMT)                                          AS OFFER_ARV_PCT 
            ,(EXPECTED_POSSESSION_DAYS / 365) 
                * (ANNUAL_VACANT_UTILITIES_AMT + INSURANCE_AMT + LD.ESTIMATED_HOA__C + ESTIMATED_TAXES)     AS HOLDING_COSTS_AMT 
    FROM DV.LINK_OFFER           AS O   
    JOIN DV.SAT_BUYER_MODEL      AS BM ON BM.BUYER_ID = O.BUYER_ID AND BM.IS_CURRENT = TRUE 
    JOIN DV.SAT_PROPERTY_DETAILS AS PD ON PD.PROPERTY_KEY = O.PROPERTY_KEY AND PD.IS_CURRENT = TRUE 
    JOIN DV.SAT_LEAD             AS LD ON LD.LEAD_KEY = O.LEAD_KEY 
  
  ;
  
  
)
,RENTAL AS (            -- CALCULATIONS SPECIFIC TO RENTAL BUYER TYPES
    SELECT OFFER_KEY 
            ,GREATER((NET_OPERATING_INCOME_AMT / REQURIED_CAP_RATE_PCT)
                    ,(ESTIMATED_ARV_AMT * (1 - REQUIRED_DISCOUNT_PCT))) 
                - ACQUISITION_REHAB_TOTAL_AMT                                               AS MAX_OFFER_PRICE 
            ,COST_BASIS_ROOT_AMT + MARKETING_AND_TECH_AMT + REHAB_FEE_AMT                   AS COST_BASIS_AMT 
    FROM ROOT 
    WHERE BUYER_TYPE = 'RENTAL'
)
,FLIP AS (              -- CALCULATIONS SPECIFIC TO FLIP BUYER TYPES 
    SELECT OFFER_KEY 
            ,GREATER(((ESTIMATED_ARV_AMT * .95) / (1 + ((0.20 / 365) * EXPECTED_POSSESSION_DAYS)))
                     ,(ESTIMATED_ARV_AMT * .95) + REQUIRED_PROFIT_AMT) 
                - (ACQUISITION_REHAB_TOTAL_AMT + HOLDING_COSTS_AMT)                         AS MAX_OFFER_PRICE 
            ,HOLDING_COSTS_AMT + COST_BASIS_ROOT_AMT + REHAB_BUDGET_AMT                     AS COST_BASIS_AMT  
            ,MAX_OFFER_PRICE + HOLDING_COSTS_AMT + ROOT.ACQUISITION_REHAB_TOTAL_AMT         AS PARM_PROFIT_RETURN  
            ,(ROOT.ESTIMATED_ARV_AMT * (1 - ROOT.EXIT_COSTS_PCT)) - PARM_PROFIT_RETURN)     AS PROJECTED_PROFIT_AMT
            ,PROJECTED_PROFIT_AMT / NVL(NULLIF(PARM_PROFIT_RETURN, 0), 1)                   AS PROJECTED_RETURN_AMT 
            ,PROJECTED_RETURN_AMT / (EXPECTED_POSSESSION_DAYS / 365)                        AS ANNUALIZED_RETURN_AMT
    FROM ROOT 
    WHERE BUYER_TYPE = 'FLIP'
)
,COMB AS (              -- FINAL CALCULATIONS 
    SELECT ROOT.* 
            ,NVL(RENTAL.COST_BASIS_AMT,FLIP.COST_BASIS_AMT)                                                 AS COST_BASIS_AMT 
            ,NVL(RENTAL.MAX_OFFER_PRICE,FLIP.MAX_OFFER_PRICE)                                               AS MAX_OFFER_PRICE                        
            ,1 - DIV0((MAX_OFFER_PRICE + ACQUISITION_REHAB_TOTAL_AMT),NVL(ESTIMATED_ARV,0))                 AS DISCOUNT_AT_MAX_BID_PCT
            ,MAX_OFFER_PRICE + MARKETING_AND_TECH_AMT + ACQUISITION_REHAB_TOTAL_AMT - LOAN_WAREHOUSE_AMT    AS EQUITY_CONTRIBUTION_AMT 
            ,EQUITY_CONTRIBUTION_AMT * -1                                                                   AS LEVERED_EQUITY_AMT 
            ,FLIP.ANNUALIZED_RETURN_AMT
            ,FLIP.PROJECTED_PROFIT_AMT
            ,FLIP.PROJECTED_RETURN_AMT
    FROM ROOT
    LEFT JOIN RENTAL ON RENTAL.OFFER_KEY = ROOT.OFFER_KEY AND RENTAL.BUYER_KEY = ROOT.BUYER_KEY AND RENTAL.LEAD_KEY = ROOT.LEAD_KEY 
    LEFT JOIN FLIP   ON FLIP.OFFER_KEY = ROOT.OFFER_KEY   AND FLIP.BUYER_KEY = ROOT.BUYER_KEY   AND FLIP.LEAD_KEY = ROOT.LEAD_KEY 
)       --EXPLICIT EXTRACT OF FIELDS WE WANT, EXCLUDING PARAMETERS OR OTHER CALCULATIONS 
SELECT OFFER_KEY 
        ,BUYER_KEY 
        ,LEAD_KEY
        ,ACQUISITION_FEES_AMT
        ,AMORITIZATION_MONTHS
        ,ANNUAL_VACANT_UTILITIES_AMT
        ,ANNUALIZED_RETURN_AMT
        ,ASSUMED_EXIT_CAP_PCT
        ,BAD_DEBT_AMT 
        ,BAD_DEBT_PCT
        ,BASIS_AMT
        ,BEST_AND_FINAL_PRICE 
        ,BUYER_ID 
        ,CAP_RATE_PCT 
        ,CAPEX_AMT
        ,CASH_FLOW_AMT 
        ,COST_BASIS_AMT
        ,DAYS_ON_MARKET
        ,DISCOUNT_AT_MAX_BID_PCT
        ,EARNEST_MONEY_AMT
        ,EQUITY_CONTRIBUTION_AMT
        ,ESTIMATED_ARV_AMT 
        ,ESTIMATED_GROSS_INCOME_AMT 
        ,EXIT_COSTS_PCT
        ,EXIT_VALUE_CAP_RATE_AMT 
        ,EXIT_VALUE_HPA_ADJUSTED_AMT 
        ,EXPENSE_GROWTH_PCT
        ,GROSS_RENT_AMT
        ,HOLD_TERM
        ,HOLDING_COSTS_AMT 
        ,I_O_PERIOD_MONTHS
        ,INITIAL_VACANCY_TERM
        ,INSURANCE_AMT 
        ,INTEREST_EXPENSE_AMT 
        ,INTEREST_EXPENSE_PCT
        ,INTEREST_RATE_SPREAD_PCT
        ,LEAD_ID 
        ,LEASE_DAYS 
        ,LEASING_FEE_AMT
        ,LEASING_FEE_PCT
        ,LEVERED_EQUITY_AMT
        ,LOAN_FEE_PCT
        ,LOAN_REFINANCE_AMT 
        ,LOAN_SECURITIZATION_AMT 
        ,LOAN_WAREHOUSE_AMT 
        ,LTV_SECURITIZATION_PCT 
        ,LTV_UNDERWRITING_PCT 
        ,MARKETING_AND_TECH_AMT
        ,MAX_BID_OF_LIST_PRICE 
        ,MAX_OFFER_PRICE 
        ,MAX_OFFER_TO_LIST_PCT 
        ,NET_OPERATING_INCOME_AMT 
        ,OFFER_ARV_PCT 
        ,PRE_SECUR_PERIOD_DATE 
        ,PROJECTED_RETURN
        ,PROJECTED_ACQUISITION_DATE
        ,PROJECTED_DISPOSITION_DATE 
        ,PROJECTED_FLIP_PROFIT_AMT
        ,PROJECTED_HPA_PCT
        ,PROJECTED_LIST_DATE 
        ,PROJECTED_PROFIT_AMT 
        ,PROPERTY_MANAGEMENT_FEE_AMT 
        ,PROPERTY_MANAGEMENT_FEE_PCT
        ,REHAB_AUCTION_PSF_AMT
        ,REHAB_BUDGET_AMT 
        ,REHAB_FEE_AMT 
        ,REHAB_FEE_PCT
        ,REHAB_MLS_PSF_AMT
        ,RENT_GROWTH_PCT
        ,REPAIRS_AND_MAINTENANCE_AMT
        ,REQUIRED_CAP_RATE_MIN 
        ,REQUIRED_DISCOUNT_PCT
        ,REQUIRED_PROFIT_AMT
        ,START_DATE 
        ,TOTAL_DAYS
        ,TURN_AMT
        ,VACANCY_AMT 
        ,VACANCY_LOSS_PCT
        ,ETL_INSERTED_DATE
        ,CURRENT_USER()              AS ETL_INSERTED_BY 
FROM COMB 
; 

/*ROLLBACK*/
DROP VIEW IF EXISTS DV_STAGE.VW_SAT_OFFER;