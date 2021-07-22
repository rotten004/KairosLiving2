/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ADMIN_BUYER_GLOBAL_ASSUMPTIONS__INSERT AS
WITH CTE AS (
    SELECT UNIQUE_ID 
            ,PARSE_JSON($3) AS VAL
    FROM STAGE.ADMIN_BUYER_GLOBAL_ASSUMPTIONS_JSON 
)
SELECT NULLIF(VAL:buyer::STRING,'')                                                                             AS BUYER_ID 
        ,NULLIF(VAL:type::STRING,'')                                                                            AS TYPE
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:amortization_months::STRING,''))::NUMBER(38,0)                   AS AMORTIZATION_MONTHS 
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:annual_vacant_utilities::STRING,''))::NUMBER(38,0)               AS ANNUAL_VACANT_UTILITIES_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:auction_costs::STRING,''))::NUMBER(38,0)                         AS AUCTION_COSTS_AMT 
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:bad_debt::STRING,''))::NUMBER(8,3)/100                           AS BAD_DEBT_PCT
        ,TRY_TO_BOOLEAN(NULLIF(VAL:bd_reserve::STRING,''))                                                      AS BD_RESERVE_IND
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:capex::STRING,''))::NUMBER(38,0)                                 AS CAPEX_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:closing_costs::STRING,''))::NUMBER(38,0)                         AS CLOSING_COSTS_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:days_on_market::STRING,''))::NUMBER(38,0)                        AS DAYS_ON_MARKET 
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:diligence_costs::STRING,''))::NUMBER(38,0)                       AS DILIGENCE_COSTS_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:equity_partner_promote_initial::STRING,''))::NUMBER(8,3)/100     AS EQUITY_PARTNER_PROMOTE_INITIAL_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:equity_partner_promote_second::STRING,''))::NUMBER(8,3)/100      AS EQUITY_PARTNER_PROMOTE_SECOND_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:equity_partner_promote_third::STRING,''))::NUMBER(8,3)/100       AS EQUITY_PARTNER_PROMOTE_THIRD_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:exit_cap::STRING,''))::NUMBER(8,3)/100                           AS EXIT_CAP_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:exit_costs::STRING,''))::NUMBER(8,3)/100                         AS EXIT_COSTS_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:expense_growth::STRING,''))::NUMBER(8,3)/100                     AS EXPENSE_GROWTH_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:hc_z_rent_basis::STRING,''))::NUMBER(8,3)/100                    AS HC_Z_RENT_BASIS_PCT
        ,NULLIF(VAL:hold::STRING,'')                                                                            AS HOLD_TERM
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:i_o_period_months::STRING,''))::NUMBER(38,0)                     AS I_O_PERIOD_MONTHS 
        ,NULLIF(VAL:initial_vac::STRING,'')                                                                     AS INITIAL_VACANCY_TERM
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:interest_expense::STRING,''))::NUMBER(8,3)/100                   AS INTEREST_EXPENSE_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:interest_rate_spread::STRING,''))::NUMBER(8,3)/100               AS INTEREST_RATE_SPREAD_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:kairos_promote_initial::STRING,''))::NUMBER(8,3)/100             AS KAIROS_PROMOTE_INITIAL_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:kairos_promote_second::STRING,''))::NUMBER(8,3)/100              AS KAIROS_PROMOTE_SECOND_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:kairos_promote_third::STRING,''))::NUMBER(8,3)/100               AS KAIROS_PROMOTE_THIRD_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:leasing_fee_flat::STRING,''))::NUMBER(38,0)                      AS LEASING_FEE_FLAT_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:lease_fee::STRING,''))::NUMBER(8,3)/100                          AS LEASING_FEE_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:legal_costs::STRING,''))::NUMBER(38,0)                           AS LEGAL_COSTS_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:loan_costs::STRING,''))::NUMBER(38,0)                            AS LOAN_COSTS_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:loan_fee_percentage::STRING,''))::NUMBER(8,3)/100                AS LOAN_FEE_PCT 
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:ltv::STRING,''))::NUMBER(8,3)/100                                AS LTV_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:m_t::STRING,''))::NUMBER(38,0)                                   AS MARKETING_AND_TECH_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:max_offer_to_list::STRING,''))::NUMBER(8,3)/100                  AS MAX_OFFER_TO_LIST_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:other_costs_flat::STRING,''))::NUMBER(38,0)                      AS OTHER_COSTS_FLAT_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:other_costs_percent::STRING,''))::NUMBER(8,3)/100                AS OTHER_COSTS_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:payment_after_preferred_initial::STRING,''))::NUMBER(8,3)/100    AS PAYMENT_AFTER_PREFERRED_INITIAL_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:payment_after_preferred_second::STRING,''))::NUMBER(8,3)/100     AS PAYMENT_AFTER_PREFERRED_SECOND_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:payment_after_preferred_third::STRING,''))::NUMBER(8,3)/100      AS PAYMENT_AFTER_PREFERRED_THIRD_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:preferred_return_handle_initial::STRING,''))::NUMBER(8,3)/100    AS PREFERRED_RETURN_HANDLE_INITIAL_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:preferred_return_handle_second::STRING,''))::NUMBER(8,3)/100     AS PREFERRED_RETURN_HANDLE_SECOND_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:preferred_return_handle_third::STRING,''))::NUMBER(8,3)/100      AS PREFERRED_RETURN_HANDLE_THIRD_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:projected_hpa::STRING,''))::NUMBER(8,3)/100                      AS PROJECTED_HPA_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:prop_mgmt::STRING,''))::NUMBER(8,3)/100                          AS PROPERTY_MANAGEMENT_FEE_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:property_tax_growth::STRING,''))::NUMBER(8,3)/100                AS PROPERTY_TAX_GROWTH_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:rehab_fee::STRING,''))::NUMBER(8,3)/100                          AS REHAB_FEE_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:rent_growth::STRING,''))::NUMBER(8,3)/100                        AS RENT_GROWTH_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:r_m::STRING,''))::NUMBER(38,0)                                   AS REPAIRS_AND_MAINTENANCE_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:r_m_new_construction::STRING,''))::NUMBER(38,0)                  AS REPAIRS_AND_MAINTENANCE_NEW_CONSTRUCTION_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:reqd_ann_flip_return::STRING,''))::NUMBER(8,3)/100               AS REQUIRED_ANNUAL_FLIP_RETURN_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:req_cap_rate::STRING,''))::NUMBER(8,3)/100                       AS REQUIRED_CAP_RATE_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:req_discount::STRING,''))::NUMBER(8,3)/100                       AS REQUIRED_DISCOUNT_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:reqd_flip_profit::STRING,''))::NUMBER(38,0)                      AS REQUIRED_FLIP_PROFIT_AMT
        ,TRY_TO_DATE(NULLIF(VAL:securitization_initial_loan_date::STRING,''))                                   AS SECURITIZATION_INITIAL_LOAN_DATE
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:securitization_interest_rate::STRING,''))::NUMBER(8,3)/100       AS SECURITIZATION_INTEREST_RATE_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:securitization_loan_fees::STRING,''))::NUMBER(8,3)/100           AS SECURITIZATION_LOAN_FEES_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:securitzation_ltv::STRING,''))::NUMBER(8,3)/100                  AS SECURITZATION_LTV_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:sourcing_fee::STRING,''))::NUMBER(38,0)                          AS SOURCING_FEE_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:stabilized_ltv_basis::STRING,''))::NUMBER(8,3)/100               AS STABILIZED_LTV_BASIS_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:turn::STRING,''))::NUMBER(38,0)                                  AS TURN_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:vacancy::STRING,''))::NUMBER(8,3)/100                            AS VACANCY_LOSS_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:zillow_premium::STRING,''))::NUMBER(8,3)/100                     AS ZILLOW_PREMIUM_PCT
        ,CURRENT_TIMESTAMP::timestamp_ntz(9)                                                                    AS ETL_INSERTED_DATE 
        ,CURRENT_USER()                                                                                         AS ETL_INSERTED_BY 
        ,TRUE                                                                                                   AS IS_CURRENT 
FROM CTE 
WHERE BUYER_ID IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY UPPER(TRIM(BUYER_ID)) ORDER BY UNIQUE_ID DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_ADMIN_BUYER_GLOBAL_ASSUMPTIONS__INSERT
;