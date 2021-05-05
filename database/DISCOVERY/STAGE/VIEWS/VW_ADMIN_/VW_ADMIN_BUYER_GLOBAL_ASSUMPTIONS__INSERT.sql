/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ADMIN_BUYER_GLOBAL_ASSUMPTIONS__INSERT AS
WITH CTE AS (
    SELECT UNIQUE_ID 
            ,PARSE_JSON($3) AS VAL
    FROM STAGE.ADMIN_BUYER_GLOBAL_ASSUMPTIONS_JSON 
)
SELECT NULLIF(VAL:buyer::STRING,'')                                                                 AS BUYER
        ,NULLIF(VAL:type::STRING,'')                                                                AS TYPE
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:annual_vacant_utilities::STRING,''))::NUMBER(38,0)   AS ANNUAL_VACANT_UTILITIES_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:bad_debt::STRING,''))::NUMBER(8,3)/100               AS BAD_DEBT_PCT
        ,TRY_TO_BOOLEAN(NULLIF(VAL:bd_reserve::STRING,''))                                          AS BD_RESERVE_IND
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:capex::STRING,''))::NUMBER(38,0)                     AS CAPEX_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:exit_cap::STRING,''))::NUMBER(8,3)/100               AS EXIT_CAP_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:exit_costs::STRING,''))::NUMBER(8,3)/100             AS EXIT_COSTS_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:expense_growth::STRING,''))::NUMBER(8,3)/100         AS EXPENSE_GROWTH_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:hc_z_rent_basis::STRING,''))::NUMBER(8,3)/100        AS HC_Z_RENT_BASIS_PCT
        ,NULLIF(VAL:hold::STRING,'')                                                                AS HOLD_TERM
        ,NULLIF(VAL:initial_vac::STRING,'')                                                         AS INITIAL_VAC_TERM
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:interest_expense::STRING,''))::NUMBER(8,3)/100       AS INTEREST_EXPENSE_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:interest_rate_spread::STRING,''))::NUMBER(8,3)/100   AS INTEREST_RATE_SPREAD_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:lease_fee::STRING,''))::NUMBER(8,3)/100              AS LEASE_FEE_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:ltv::STRING,''))::NUMBER(8,3)/100                    AS LTV_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:m_t::STRING,''))::NUMBER(38,0)                       AS M_AND_T_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:max_offer_to_list::STRING,''))::NUMBER(8,3)/100      AS MAX_OFFER_TO_LIST_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:projected_hpa::STRING,''))::NUMBER(8,3)/100          AS PROJECTED_HPA_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:prop_mgmt::STRING,''))::NUMBER(8,3)/100              AS PROP_MGMT_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:r_m::STRING,''))::NUMBER(38,0)                       AS R_AND_M_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:rehab_fee::STRING,''))::NUMBER(8,3)/100              AS REHAB_FEE_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:rent_growth::STRING,''))::NUMBER(8,3)/100            AS RENT_GROWTH_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:req_cap_rate::STRING,''))::NUMBER(8,3)/100           AS REQ_CAP_RATE_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:req_discount::STRING,''))::NUMBER(8,3)/100           AS REQ_DISCOUNT_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:reqd_ann_flip_return::STRING,''))::NUMBER(8,3)/100   AS REQD_ANN_FLIP_RETURN_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:reqd_flip_profit::STRING,''))::NUMBER(38,0)          AS REQD_FLIP_PROFIT_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:turn::STRING,''))::NUMBER(38,0)                      AS TURN_AMT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:vacancy::STRING,''))::NUMBER(8,3)/100                AS VACANCY_PCT
        ,UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:zillow_premium::STRING,''))::NUMBER(8,3)/100         AS ZILLOW_PREMIUM_PCT
        ,CURRENT_TIMESTAMP::timestamp_ntz(9)                                                        AS ETL_INSERTED_DATE 
        ,CURRENT_USER()                                                                             AS ETL_INSERTED_BY 
        ,TRUE                                                                                       AS IS_CURRENT 
FROM CTE 
WHERE BUYER IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY UPPER(TRIM(BUYER)) ORDER BY UNIQUE_ID DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_ADMIN_BUYER_GLOBAL_ASSUMPTIONS__INSERT
;