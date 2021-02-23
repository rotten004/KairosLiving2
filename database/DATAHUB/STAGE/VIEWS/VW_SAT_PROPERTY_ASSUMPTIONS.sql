/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_SAT_PROPERTY_ASSUMPTIONS 
AS 
WITH A AS (
   SELECT DISTINCT
            SHA1(CONCAT(FORMATTED_ADDRESS_ID,'|',ETL_INSERTED_DATE::STRING))    AS TABLE_KEY
            ,SHA1(FORMATTED_ADDRESS_ID)                                         AS PROPERTY_KEY
            ,ETL_INSERTED_DATE                                                  AS EFFECTIVE_TO_DATE
            ,FORMATTED_ADDRESS_ID      
            ,STATE_TAX_RATE
            ,STATE_INSURANCE_RATE 
            ,STATE_GROSS_YIELD 
            ,COUNTY
            ,COUNTY_AVG    
            ,AMI_MSA
            ,AMI_GEOGRAPHY
            ,AMI_GINI
            ,AMI_MEDIAN_INCOME_HOUSEHOLDS
            ,AMI_ZILLOW_RENT
            ,AMI_INCLUDE_ZIP_IND
            ,REHAB_MLS_PSF
            ,REHAB_AUCTION_PSF
            ,HOA_MULTIPLIER
            ,FLOOD_INSURANCE_RATE
            ,EST_TRACT_MEDIAN_FAMILY_INCOME
            ,EST_TAX_RATE
            ,MSA_RATE
            ,REHAB_FEE
            ,ANNUAL_VACANT_UTILITIES
            ,INTEREST_EXPENSE_FLIP
            ,INTEREST_EXPENSE_RENT
            ,REQUIRED_ANN_FLIP_RETURN
            ,REQUIRED_FLIP_PROFIT
            ,MAX_OFFER_TO_LIST
            ,EXPENSE_GROWTH
            ,RENT_GROWTH
            ,PROJECTED_HPA
            ,INTEREST_RATE_SPREAD
            ,VACANCY
            ,BAD_DEBT
            ,PROP_MGMT
            ,LEASE_FEE
            ,R_M
            ,CAPEX
            ,TURN
            ,LTV_UNDERWRITING
            ,INITIAL_VAC 
            ,HOLD
            ,EXIT_CAP
            ,ZILLOW_PREMIUM
            ,HC_Z_RENT_BASIS
            ,REQ_CAP_RATE
            ,REQ_DISCOUNT
            ,M_T
            ,EXIT_COSTS_FLIP
            ,EXIT_COSTS_RENT
            ,BD_RESERVE
            ,AUCTION
            ,TRADITIONAL
            ,LTV_SECURITIZATION
            ,INTEREST_RATE
            ,LOAN_FEES
            ,INITIAL_LOAN_DATE 
            ,PRE_SECUR_PERIOD
            ,I_O_PERIOD_MNTHS
            ,AMORTIZATION_MTHS
            ,YEAR_BUILT_AFTER_2000
            ,YEAR_BUILT_BEFORE_2000
            ,EXIT_VALUE
            ,DOM_FLIP
            ,DOM_RENT
            ,FILT_MIN_PURCHASE_PRICE
            ,FILT_MAX_PURCHASE_PRICE 
            ,FILT_MIN_ZESTIMATE
            ,FILT_MAX_ZESTIMATE
            ,FILT_MIN_HC_Value
            ,FILT_MAX_HC_Value
            ,FILT_MIN_AVG_AVM
            ,FILT_MAX_AVG_AVM
            ,FILT_MIN_Z_RENT
            ,FILT_MAX_Z_RENT
            ,FILT_MIN_HC_RENT
            ,FILT_MAX_HC_RENT
            ,FILT_MIN_AVG_AVM_RENT
            ,FILT_MAX_AVG_AVM_RENT
            ,FILT_MIN_AMI
            ,FILT_MAX_AMI
            ,FILT_MIN_SQFT
            ,FILT_MAX_SQFT
            ,FILT_MIN_LOT_SIZE
            ,FILT_MAX_LOT_SIZE
            ,FILT_MIN_BEDS
            ,FILT_MAX_BEDS
            ,FILT_MIN_BATHS
            ,FILT_MAX_BATHS
            ,FILT_MIN_YEAR_BUILT
            ,FILT_MAX_YEAR_BUILT
            ,FILT_MIN_MAX_BID_LIST_PRICE
            ,FILT_MAX_MAX_BID_LIST_PRICE
            ,FILT_MIN_GARAGE_SPOTS
            ,FILT_MAX_GARAGE_SPOTS
            ,FILT_MIN_POOL
            ,FILT_MAX_POOL       
            ,SHA1(UPPER(CONCAT(
                TRIM(NVL(STATE_TAX_RATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(STATE_INSURANCE_RATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(STATE_GROSS_YIELD::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AMI_MSA::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AMI_GEOGRAPHY::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AMI_GINI::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AMI_MEDIAN_INCOME_HOUSEHOLDS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AMI_ZILLOW_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AMI_INCLUDE_ZIP_IND::STRING,'UNKNOWN')),'|',
                TRIM(NVL(REHAB_MLS_PSF::STRING,'UNKNOWN')),'|',
                TRIM(NVL(REHAB_AUCTION_PSF::STRING,'UNKNOWN')),'|',
                TRIM(NVL(HOA_MULTIPLIER::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FLOOD_INSURANCE_RATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(EST_TRACT_MEDIAN_FAMILY_INCOME::STRING,'UNKNOWN')),'|',
                TRIM(NVL(EST_TAX_RATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(REHAB_FEE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(MSA_RATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(ANNUAL_VACANT_UTILITIES::STRING,'UNKNOWN')),'|',
                TRIM(NVL(INTEREST_EXPENSE_FLIP::STRING,'UNKNOWN')),'|',
                TRIM(NVL(INTEREST_EXPENSE_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(REQUIRED_ANN_FLIP_RETURN::STRING,'UNKNOWN')),'|',
                TRIM(NVL(REQUIRED_FLIP_PROFIT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(MAX_OFFER_TO_LIST::STRING,'UNKNOWN')),'|',
                TRIM(NVL(EXPENSE_GROWTH::STRING,'UNKNOWN')),'|',
                TRIM(NVL(RENT_GROWTH::STRING,'UNKNOWN')),'|',
                TRIM(NVL(PROJECTED_HPA::STRING,'UNKNOWN')),'|',
                TRIM(NVL(INTEREST_RATE_SPREAD::STRING,'UNKNOWN')),'|',
                TRIM(NVL(VACANCY::STRING,'UNKNOWN')),'|',
                TRIM(NVL(BAD_DEBT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(PROP_MGMT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LEASE_FEE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(R_M::STRING,'UNKNOWN')),'|',
                TRIM(NVL(CAPEX::STRING,'UNKNOWN')),'|',
                TRIM(NVL(TURN::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LTV_UNDERWRITING::STRING,'UNKNOWN')),'|',
                TRIM(NVL(INITIAL_VAC::STRING,'UNKNOWN')),'|',
                TRIM(NVL(HOLD::STRING,'UNKNOWN')),'|',
                TRIM(NVL(EXIT_CAP::STRING,'UNKNOWN')),'|',
                TRIM(NVL(ZILLOW_PREMIUM::STRING,'UNKNOWN')),'|',
                TRIM(NVL(HC_Z_RENT_BASIS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(REQ_CAP_RATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(REQ_DISCOUNT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(M_T::STRING,'UNKNOWN')),'|',
                TRIM(NVL(EXIT_COSTS_FLIP::STRING,'UNKNOWN')),'|',
                TRIM(NVL(EXIT_COSTS_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(BD_RESERVE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AUCTION::STRING,'UNKNOWN')),'|',
                TRIM(NVL(TRADITIONAL::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LTV_SECURITIZATION::STRING,'UNKNOWN')),'|',
                TRIM(NVL(INTEREST_RATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LOAN_FEES::STRING,'UNKNOWN')),'|',
                TRIM(NVL(INITIAL_LOAN_DATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(PRE_SECUR_PERIOD::STRING,'UNKNOWN')),'|',
                TRIM(NVL(I_O_PERIOD_MNTHS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AMORTIZATION_MTHS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(YEAR_BUILT_AFTER_2000::STRING,'UNKNOWN')),'|',
                TRIM(NVL(YEAR_BUILT_BEFORE_2000::STRING,'UNKNOWN')),'|',
                TRIM(NVL(EXIT_VALUE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(DOM_FLIP::STRING,'UNKNOWN')),'|',
                TRIM(NVL(DOM_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_PURCHASE_PRICE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_PURCHASE_PRICE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_ZESTIMATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_ZESTIMATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_HC_Value::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_HC_Value::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_AVG_AVM::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_AVG_AVM::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_Z_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_Z_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_HC_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_HC_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_AVG_AVM_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_AVG_AVM_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_AMI::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_AMI::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_SQFT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_SQFT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_LOT_SIZE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_LOT_SIZE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_BEDS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_BEDS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_BATHS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_BATHS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_YEAR_BUILT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_YEAR_BUILT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_MAX_BID_LIST_PRICE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_MAX_BID_LIST_PRICE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_GARAGE_SPOTS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_GARAGE_SPOTS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_POOL::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_POOL::STRING,'UNKNOWN'))
                                                                    ))) AS HASH_DIFF_KEY
            ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ                           AS ETL_INSERTED_DATE
            ,CURRENT_USER()                                             AS ETL_INSERTED_BY
            ,TRUE                                                       AS IS_CURRENT
            ,ETL_TASK_KEY
    FROM STAGE.SAT_PROPERTY_ASSUMPTIONS
    WHERE IS_CURRENT = TRUE
) 
,T AS (
    SELECT * 
    FROM DV.SAT_PROPERTY_ASSUMPTIONS 
    WHERE IS_CURRENT = TRUE 
)
-- ALL TARGET RECORDS THAT AREN'T CURRENT AND WON'T BE INCLUDED IN UPDATES
SELECT * 
FROM DV.SAT_PROPERTY_ASSUMPTIONS  
WHERE IS_CURRENT = FALSE 

UNION ALL

--CURRENT TARGET RECORDS NOT FOUND IN SOURCE OR NOT UPDATED IN THIS RUN
SELECT T.*
FROM T
LEFT JOIN A ON A.FORMATTED_ADDRESS_ID = T.FORMATTED_ADDRESS_ID 
WHERE A.FORMATTED_ADDRESS_ID IS NULL                            --current records that have no update
  OR A.HASH_DIFF_KEY = T.HASH_DIFF_KEY                          --current records that had no differences in the input

UNION ALL 

--ALL SOURCE RECORDS NOT CURRENTLY FOUND IN TARGET OR WHOSE VALUES HAVE BEEN UPDATED
SELECT A.TABLE_KEY
        ,A.PROPERTY_KEY
        ,'9999-12-31'::TIMESTAMP_NTZ                     AS EFFECTIVE_TO_DATE        --CURRENT RECORD EFFECTIVE UNTIL INFINITY
        ,A.FORMATTED_ADDRESS_ID 
        ,A.STATE_TAX_RATE
        ,A.STATE_INSURANCE_RATE
        ,A.STATE_GROSS_YIELD
        ,A.COUNTY
        ,A.COUNTY_AVG
        ,A.AMI_MSA
        ,A.AMI_GEOGRAPHY
        ,A.AMI_GINI
        ,A.AMI_MEDIAN_INCOME_HOUSEHOLDS
        ,A.AMI_ZILLOW_RENT
        ,A.AMI_INCLUDE_ZIP_IND
        ,A.REHAB_MLS_PSF
        ,A.REHAB_AUCTION_PSF
        ,A.HOA_MULTIPLIER
        ,A.FLOOD_INSURANCE_RATE
        ,A.EST_TRACT_MEDIAN_FAMILY_INCOME
        ,A.EST_TAX_RATE
        ,A.MSA_RATE
        ,A.REHAB_FEE
        ,A.ANNUAL_VACANT_UTILITIES
        ,A.INTEREST_EXPENSE_FLIP
        ,A.INTEREST_EXPENSE_RENT
        ,A.REQUIRED_ANN_FLIP_RETURN
        ,A.REQUIRED_FLIP_PROFIT
        ,A.MAX_OFFER_TO_LIST
        ,A.EXPENSE_GROWTH
        ,A.RENT_GROWTH
        ,A.PROJECTED_HPA
        ,A.INTEREST_RATE_SPREAD
        ,A.VACANCY
        ,A.BAD_DEBT
        ,A.PROP_MGMT
        ,A.LEASE_FEE
        ,A.R_M
        ,A.CAPEX
        ,A.TURN
        ,A.LTV_UNDERWRITING
        ,A.INITIAL_VAC 
        ,A.HOLD
        ,A.EXIT_CAP
        ,A.ZILLOW_PREMIUM
        ,A.HC_Z_RENT_BASIS
        ,A.REQ_CAP_RATE
        ,A.REQ_DISCOUNT
        ,A.M_T
        ,A.EXIT_COSTS_FLIP
        ,A.EXIT_COSTS_RENT
        ,A.BD_RESERVE
        ,A.AUCTION
        ,A.TRADITIONAL
        ,A.LTV_SECURITIZATION
        ,A.INTEREST_RATE
        ,A.LOAN_FEES
        ,A.INITIAL_LOAN_DATE
        ,A.PRE_SECUR_PERIOD
        ,A.I_O_PERIOD_MNTHS
        ,A.AMORTIZATION_MTHS
        ,A.YEAR_BUILT_AFTER_2000
        ,A.YEAR_BUILT_BEFORE_2000
        ,A.EXIT_VALUE
        ,A.DOM_FLIP
        ,A.DOM_RENT
        ,A.FILT_MIN_PURCHASE_PRICE
        ,A.FILT_MAX_PURCHASE_PRICE 
        ,A.FILT_MIN_ZESTIMATE
        ,A.FILT_MAX_ZESTIMATE
        ,A.FILT_MIN_HC_Value
        ,A.FILT_MAX_HC_Value
        ,A.FILT_MIN_AVG_AVM
        ,A.FILT_MAX_AVG_AVM
        ,A.FILT_MIN_Z_RENT
        ,A.FILT_MAX_Z_RENT
        ,A.FILT_MIN_HC_RENT
        ,A.FILT_MAX_HC_RENT
        ,A.FILT_MIN_AVG_AVM_RENT
        ,A.FILT_MAX_AVG_AVM_RENT
        ,A.FILT_MIN_AMI
        ,A.FILT_MAX_AMI
        ,A.FILT_MIN_SQFT
        ,A.FILT_MAX_SQFT
        ,A.FILT_MIN_LOT_SIZE
        ,A.FILT_MAX_LOT_SIZE
        ,A.FILT_MIN_BEDS
        ,A.FILT_MAX_BEDS
        ,A.FILT_MIN_BATHS
        ,A.FILT_MAX_BATHS
        ,A.FILT_MIN_YEAR_BUILT
        ,A.FILT_MAX_YEAR_BUILT
        ,A.FILT_MIN_MAX_BID_LIST_PRICE
        ,A.FILT_MAX_MAX_BID_LIST_PRICE
        ,A.FILT_MIN_GARAGE_SPOTS
        ,A.FILT_MAX_GARAGE_SPOTS
        ,A.FILT_MIN_POOL
        ,A.FILT_MAX_POOL  
        ,A.HASH_DIFF_KEY
        ,A.ETL_INSERTED_DATE
        ,A.ETL_INSERTED_BY
        ,A.IS_CURRENT
        ,A.ETL_TASK_KEY 
FROM A
LEFT JOIN T ON t.formatted_address_id = a.formatted_address_id 
WHERE t.property_key IS NULL                                    --new record
   OR a.hash_diff_key <> t.hash_diff_key                        --insert part of type2 update

UNION ALL

--ALL TARGET RECORDS WITH CHANGES IN THE SOURCE, IS_CURRENT VALUE WILL BE UPDATED TO FALSE AND EFFECTIVE_TO_DATE UPDATED TO REFLECT RECORD REPLACING IT 
SELECT T.TABLE_KEY
        ,T.PROPERTY_KEY
        ,A.EFFECTIVE_TO_DATE                  -- USING NEW SOURCE DATE AS EXPIRATION FOR PREVIOUS      
        ,T.FORMATTED_ADDRESS_ID 
        ,T.STATE_TAX_RATE
        ,T.STATE_INSURANCE_RATE
        ,T.STATE_GROSS_YIELD
        ,T.COUNTY
        ,T.COUNTY_AVG
        ,T.AMI_MSA
        ,T.AMI_GEOGRAPHY
        ,T.AMI_GINI
        ,T.AMI_MEDIAN_INCOME_HOUSEHOLDS
        ,T.AMI_ZILLOW_RENT
        ,T.AMI_INCLUDE_ZIP_IND
        ,T.REHAB_MLS_PSF
        ,T.REHAB_AUCTION_PSF
        ,T.HOA_MULTIPLIER
        ,T.FLOOD_INSURANCE_RATE
        ,T.EST_TRACT_MEDIAN_FAMILY_INCOME
        ,T.EST_TAX_RATE
        ,T.MSA_RATE
        ,T.REHAB_FEE
        ,T.ANNUAL_VACANT_UTILITIES
        ,T.INTEREST_EXPENSE_FLIP
        ,T.INTEREST_EXPENSE_RENT
        ,T.REQUIRED_ANN_FLIP_RETURN
        ,T.REQUIRED_FLIP_PROFIT
        ,T.MAX_OFFER_TO_LIST
        ,T.EXPENSE_GROWTH
        ,T.RENT_GROWTH
        ,T.PROJECTED_HPA
        ,T.INTEREST_RATE_SPREAD
        ,T.VACANCY
        ,T.BAD_DEBT
        ,T.PROP_MGMT
        ,T.LEASE_FEE
        ,T.R_M
        ,T.CAPEX
        ,T.TURN
        ,T.LTV_UNDERWRITING
        ,T.INITIAL_VAC -- Might need to change data type
        ,T.HOLD
        ,T.EXIT_CAP
        ,T.ZILLOW_PREMIUM
        ,T.HC_Z_RENT_BASIS
        ,T.REQ_CAP_RATE
        ,T.REQ_DISCOUNT
        ,T.M_T
        ,T.EXIT_COSTS_FLIP
        ,T.EXIT_COSTS_RENT
        ,T.BD_RESERVE
        ,T.AUCTION
        ,T.TRADITIONAL
        ,T.LTV_SECURITIZATION
        ,T.INTEREST_RATE
        ,T.LOAN_FEES
        ,T.INITIAL_LOAN_DATE
        ,T.PRE_SECUR_PERIOD
        ,T.I_O_PERIOD_MNTHS
        ,T.AMORTIZATION_MTHS
        ,T.YEAR_BUILT_AFTER_2000
        ,T.YEAR_BUILT_BEFORE_2000
        ,T.EXIT_VALUE
        ,T.DOM_FLIP
        ,T.DOM_RENT
        ,T.FILT_MIN_PURCHASE_PRICE
        ,T.FILT_MAX_PURCHASE_PRICE 
        ,T.FILT_MIN_ZESTIMATE
        ,T.FILT_MAX_ZESTIMATE
        ,T.FILT_MIN_HC_Value
        ,T.FILT_MAX_HC_Value
        ,T.FILT_MIN_AVG_AVM
        ,T.FILT_MAX_AVG_AVM
        ,T.FILT_MIN_Z_RENT
        ,T.FILT_MAX_Z_RENT
        ,T.FILT_MIN_HC_RENT
        ,T.FILT_MAX_HC_RENT
        ,T.FILT_MIN_AVG_AVM_RENT
        ,T.FILT_MAX_AVG_AVM_RENT
        ,T.FILT_MIN_AMI
        ,T.FILT_MAX_AMI
        ,T.FILT_MIN_SQFT
        ,T.FILT_MAX_SQFT
        ,T.FILT_MIN_LOT_SIZE
        ,T.FILT_MAX_LOT_SIZE
        ,T.FILT_MIN_BEDS
        ,T.FILT_MAX_BEDS
        ,T.FILT_MIN_BATHS
        ,T.FILT_MAX_BATHS
        ,T.FILT_MIN_YEAR_BUILT
        ,T.FILT_MAX_YEAR_BUILT
        ,T.FILT_MIN_MAX_BID_LIST_PRICE
        ,T.FILT_MAX_MAX_BID_LIST_PRICE
        ,T.FILT_MIN_GARAGE_SPOTS
        ,T.FILT_MAX_GARAGE_SPOTS
        ,T.FILT_MIN_POOL
        ,T.FILT_MAX_POOL  
        ,T.HASH_DIFF_KEY
        ,T.ETL_INSERTED_DATE
        ,T.ETL_INSERTED_BY
        ,FALSE                          AS IS_CURRENT
        ,T.ETL_TASK_KEY 
FROM T
JOIN A ON A.FORMATTED_ADDRESS_ID = T.FORMATTED_ADDRESS_ID 
WHERE A.HASH_DIFF_KEY <> T.HASH_DIFF_KEY                    --expire old record of type2 update
;


/*ROLLBACK*/
CREATE OR REPLACE VIEW STAGE.VW_SAT_PROPERTY_ASSUMPTIONS 
AS 
WITH A AS (
   SELECT DISTINCT
            SHA1(CONCAT(FORMATTED_ADDRESS_ID,'|',ETL_INSERTED_DATE::STRING))    AS TABLE_KEY
            ,SHA1(FORMATTED_ADDRESS_ID)                                         AS PROPERTY_KEY
            ,ETL_INSERTED_DATE                                                  AS EFFECTIVE_TO_DATE
            ,FORMATTED_ADDRESS_ID      
            ,FORMATTED_ADDRESS 
            ,STATE_TAX_RATE
            ,STATE_INSURANCE_RATE 
            ,STATE_GROSS_YIELD 
            ,COUNTY
            ,COUNTY_AVG    
            ,AMI_MSA
            ,AMI_GEOGRAPHY
            ,AMI_GINI
            ,AMI_MEDIAN_INCOME_HOUSEHOLDS
            ,AMI_ZILLOW_RENT
            ,AMI_INCLUDE_ZIP_IND
            ,REHAB_MLS_PSF
            ,REHAB_AUCTION_PSF
            ,HOA_MULTIPLIER
            ,FLOOD_INSURANCE_RATE
            ,EST_TRACT_MEDIAN_FAMILY_INCOME
            ,EST_TAX_RATE
            ,MSA_RATE
            ,REHAB_FEE
            ,ANNUAL_VACANT_UTILITIES
            ,INTEREST_EXPENSE_FLIP
            ,INTEREST_EXPENSE_RENT
            ,REQUIRED_ANN_FLIP_RETURN
            ,REQUIRED_FLIP_PROFIT
            ,MAX_OFFER_TO_LIST
            ,EXPENSE_GROWTH
            ,RENT_GROWTH
            ,PROJECTED_HPA
            ,INTEREST_RATE_SPREAD
            ,VACANCY
            ,BAD_DEBT
            ,PROP_MGMT
            ,LEASE_FEE
            ,R_M
            ,CAPEX
            ,TURN
            ,LTV_UNDERWRITING
            ,INITIAL_VAC 
            ,HOLD
            ,EXIT_CAP
            ,ZILLOW_PREMIUM
            ,HC_Z_RENT_BASIS
            ,REQ_CAP_RATE
            ,REQ_DISCOUNT
            ,M_T
            ,EXIT_COSTS_FLIP
            ,EXIT_COSTS_RENT
            ,BD_RESERVE
            ,AUCTION
            ,TRADITIONAL
            ,LTV_SECURITIZATION
            ,INTEREST_RATE
            ,LOAN_FEES
            ,INITIAL_LOAN_DATE 
            ,PRE_SECUR_PERIOD
            ,I_O_PERIOD_MNTHS
            ,AMORTIZATION_MTHS
            ,YEAR_BUILT_AFTER_2000
            ,YEAR_BUILT_BEFORE_2000
            ,EXIT_VALUE
            ,DOM_FLIP
            ,DOM_RENT
            ,FILT_MIN_PURCHASE_PRICE
            ,FILT_MAX_PURCHASE_PRICE 
            ,FILT_MIN_ZESTIMATE
            ,FILT_MAX_ZESTIMATE
            ,FILT_MIN_HC_Value
            ,FILT_MAX_HC_Value
            ,FILT_MIN_AVG_AVM
            ,FILT_MAX_AVG_AVM
            ,FILT_MIN_Z_RENT
            ,FILT_MAX_Z_RENT
            ,FILT_MIN_HC_RENT
            ,FILT_MAX_HC_RENT
            ,FILT_MIN_AVG_AVM_RENT
            ,FILT_MAX_AVG_AVM_RENT
            ,FILT_MIN_AMI
            ,FILT_MAX_AMI
            ,FILT_MIN_SQFT
            ,FILT_MAX_SQFT
            ,FILT_MIN_LOT_SIZE
            ,FILT_MAX_LOT_SIZE
            ,FILT_MIN_BEDS
            ,FILT_MAX_BEDS
            ,FILT_MIN_BATHS
            ,FILT_MAX_BATHS
            ,FILT_MIN_YEAR_BUILT
            ,FILT_MAX_YEAR_BUILT
            ,FILT_MIN_MAX_BID_LIST_PRICE
            ,FILT_MAX_MAX_BID_LIST_PRICE
            ,FILT_MIN_GARAGE_SPOTS
            ,FILT_MAX_GARAGE_SPOTS
            ,FILT_MIN_POOL
            ,FILT_MAX_POOL       
            ,SHA1(UPPER(CONCAT(
               TRIM(NVL(FORMATTED_ADDRESS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(STATE_TAX_RATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(STATE_INSURANCE_RATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(STATE_GROSS_YIELD::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AMI_MSA::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AMI_GEOGRAPHY::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AMI_GINI::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AMI_MEDIAN_INCOME_HOUSEHOLDS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AMI_ZILLOW_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AMI_INCLUDE_ZIP_IND::STRING,'UNKNOWN')),'|',
                TRIM(NVL(REHAB_MLS_PSF::STRING,'UNKNOWN')),'|',
                TRIM(NVL(REHAB_AUCTION_PSF::STRING,'UNKNOWN')),'|',
                TRIM(NVL(HOA_MULTIPLIER::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FLOOD_INSURANCE_RATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(EST_TRACT_MEDIAN_FAMILY_INCOME::STRING,'UNKNOWN')),'|',
                TRIM(NVL(EST_TAX_RATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(REHAB_FEE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(MSA_RATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(ANNUAL_VACANT_UTILITIES::STRING,'UNKNOWN')),'|',
                TRIM(NVL(INTEREST_EXPENSE_FLIP::STRING,'UNKNOWN')),'|',
                TRIM(NVL(INTEREST_EXPENSE_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(REQUIRED_ANN_FLIP_RETURN::STRING,'UNKNOWN')),'|',
                TRIM(NVL(REQUIRED_FLIP_PROFIT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(MAX_OFFER_TO_LIST::STRING,'UNKNOWN')),'|',
                TRIM(NVL(EXPENSE_GROWTH::STRING,'UNKNOWN')),'|',
                TRIM(NVL(RENT_GROWTH::STRING,'UNKNOWN')),'|',
                TRIM(NVL(PROJECTED_HPA::STRING,'UNKNOWN')),'|',
                TRIM(NVL(INTEREST_RATE_SPREAD::STRING,'UNKNOWN')),'|',
                TRIM(NVL(VACANCY::STRING,'UNKNOWN')),'|',
                TRIM(NVL(BAD_DEBT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(PROP_MGMT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LEASE_FEE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(R_M::STRING,'UNKNOWN')),'|',
                TRIM(NVL(CAPEX::STRING,'UNKNOWN')),'|',
                TRIM(NVL(TURN::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LTV_UNDERWRITING::STRING,'UNKNOWN')),'|',
                TRIM(NVL(INITIAL_VAC::STRING,'UNKNOWN')),'|',
                TRIM(NVL(HOLD::STRING,'UNKNOWN')),'|',
                TRIM(NVL(EXIT_CAP::STRING,'UNKNOWN')),'|',
                TRIM(NVL(ZILLOW_PREMIUM::STRING,'UNKNOWN')),'|',
                TRIM(NVL(HC_Z_RENT_BASIS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(REQ_CAP_RATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(REQ_DISCOUNT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(M_T::STRING,'UNKNOWN')),'|',
                TRIM(NVL(EXIT_COSTS_FLIP::STRING,'UNKNOWN')),'|',
                TRIM(NVL(EXIT_COSTS_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(BD_RESERVE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AUCTION::STRING,'UNKNOWN')),'|',
                TRIM(NVL(TRADITIONAL::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LTV_SECURITIZATION::STRING,'UNKNOWN')),'|',
                TRIM(NVL(INTEREST_RATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(LOAN_FEES::STRING,'UNKNOWN')),'|',
                TRIM(NVL(INITIAL_LOAN_DATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(PRE_SECUR_PERIOD::STRING,'UNKNOWN')),'|',
                TRIM(NVL(I_O_PERIOD_MNTHS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(AMORTIZATION_MTHS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(YEAR_BUILT_AFTER_2000::STRING,'UNKNOWN')),'|',
                TRIM(NVL(YEAR_BUILT_BEFORE_2000::STRING,'UNKNOWN')),'|',
                TRIM(NVL(EXIT_VALUE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(DOM_FLIP::STRING,'UNKNOWN')),'|',
                TRIM(NVL(DOM_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_PURCHASE_PRICE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_PURCHASE_PRICE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_ZESTIMATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_ZESTIMATE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_HC_Value::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_HC_Value::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_AVG_AVM::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_AVG_AVM::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_Z_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_Z_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_HC_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_HC_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_AVG_AVM_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_AVG_AVM_RENT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_AMI::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_AMI::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_SQFT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_SQFT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_LOT_SIZE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_LOT_SIZE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_BEDS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_BEDS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_BATHS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_BATHS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_YEAR_BUILT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_YEAR_BUILT::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_MAX_BID_LIST_PRICE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_MAX_BID_LIST_PRICE::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_GARAGE_SPOTS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_GARAGE_SPOTS::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MIN_POOL::STRING,'UNKNOWN')),'|',
                TRIM(NVL(FILT_MAX_POOL::STRING,'UNKNOWN'))
                                                                    ))) AS HASH_DIFF_KEY
            ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ                           AS ETL_INSERTED_DATE
            ,CURRENT_USER()                                             AS ETL_INSERTED_BY
            ,TRUE                                                       AS IS_CURRENT
            ,ETL_TASK_KEY
    FROM STAGE.SAT_PROPERTY_ASSUMPTIONS
    WHERE IS_CURRENT = TRUE
) 
,T AS (
    SELECT * 
    FROM dv.sat_property_assumptions 
    WHERE is_current = true 
)
-- ALL TARGET RECORDS THAT AREN'T CURRENT AND WON'T BE INCLUDED IN UPDATES
SELECT * 
FROM dv.sat_property_assumptions 
WHERE is_current = false

UNION ALL 

--ALL SOURCE RECORDS NOT CURRENTLY FOUND IN TARGET OR WHOSE VALUES HAVE BEEN UPDATED
SELECT A.TABLE_KEY
        ,A.PROPERTY_KEY
        ,'9999-12-31'::DATETIME                     AS EFFECTIVE_TO_DATE        --CURRENT RECORD EFFECTIVE UNTIL INFINITY
        ,A.FORMATTED_ADDRESS_ID 
        ,A.FORMATTED_ADDRESS
        ,A.STATE_TAX_RATE
        ,A.STATE_INSURANCE_RATE
        ,A.STATE_GROSS_YIELD
        ,A.COUNTY
        ,A.COUNTY_AVG
        ,A.AMI_MSA
        ,A.AMI_GEOGRAPHY
        ,A.AMI_GINI
        ,A.AMI_MEDIAN_INCOME_HOUSEHOLDS
        ,A.AMI_ZILLOW_RENT
        ,A.AMI_INCLUDE_ZIP_IND
        ,A.REHAB_MLS_PSF
        ,A.REHAB_AUCTION_PSF
        ,A.HOA_MULTIPLIER
        ,A.FLOOD_INSURANCE_RATE
        ,A.EST_TRACT_MEDIAN_FAMILY_INCOME
        ,A.EST_TAX_RATE
        ,A.MSA_RATE
        ,A.REHAB_FEE
        ,A.ANNUAL_VACANT_UTILITIES
        ,A.INTEREST_EXPENSE_FLIP
        ,A.INTEREST_EXPENSE_RENT
        ,A.REQUIRED_ANN_FLIP_RETURN
        ,A.REQUIRED_FLIP_PROFIT
        ,A.MAX_OFFER_TO_LIST
        ,A.EXPENSE_GROWTH
        ,A.RENT_GROWTH
        ,A.PROJECTED_HPA
        ,A.INTEREST_RATE_SPREAD
        ,A.VACANCY
        ,A.BAD_DEBT
        ,A.PROP_MGMT
        ,A.LEASE_FEE
        ,A.R_M
        ,A.CAPEX
        ,A.TURN
        ,A.LTV_UNDERWRITING
        ,A.INITIAL_VAC 
        ,A.HOLD
        ,A.EXIT_CAP
        ,A.ZILLOW_PREMIUM
        ,A.HC_Z_RENT_BASIS
        ,A.REQ_CAP_RATE
        ,A.REQ_DISCOUNT
        ,A.M_T
        ,A.EXIT_COSTS_FLIP
        ,A.EXIT_COSTS_RENT
        ,A.BD_RESERVE
        ,A.AUCTION
        ,A.TRADITIONAL
        ,A.LTV_SECURITIZATION
        ,A.INTEREST_RATE
        ,A.LOAN_FEES
        ,A.INITIAL_LOAN_DATE
        ,A.PRE_SECUR_PERIOD
        ,A.I_O_PERIOD_MNTHS
        ,A.AMORTIZATION_MTHS
        ,A.YEAR_BUILT_AFTER_2000
        ,A.YEAR_BUILT_BEFORE_2000
        ,A.EXIT_VALUE
        ,A.DOM_FLIP
        ,A.DOM_RENT
        ,A.FILT_MIN_PURCHASE_PRICE
        ,A.FILT_MAX_PURCHASE_PRICE 
        ,A.FILT_MIN_ZESTIMATE
        ,A.FILT_MAX_ZESTIMATE
        ,A.FILT_MIN_HC_Value
        ,A.FILT_MAX_HC_Value
        ,A.FILT_MIN_AVG_AVM
        ,A.FILT_MAX_AVG_AVM
        ,A.FILT_MIN_Z_RENT
        ,A.FILT_MAX_Z_RENT
        ,A.FILT_MIN_HC_RENT
        ,A.FILT_MAX_HC_RENT
        ,A.FILT_MIN_AVG_AVM_RENT
        ,A.FILT_MAX_AVG_AVM_RENT
        ,A.FILT_MIN_AMI
        ,A.FILT_MAX_AMI
        ,A.FILT_MIN_SQFT
        ,A.FILT_MAX_SQFT
        ,A.FILT_MIN_LOT_SIZE
        ,A.FILT_MAX_LOT_SIZE
        ,A.FILT_MIN_BEDS
        ,A.FILT_MAX_BEDS
        ,A.FILT_MIN_BATHS
        ,A.FILT_MAX_BATHS
        ,A.FILT_MIN_YEAR_BUILT
        ,A.FILT_MAX_YEAR_BUILT
        ,A.FILT_MIN_MAX_BID_LIST_PRICE
        ,A.FILT_MAX_MAX_BID_LIST_PRICE
        ,A.FILT_MIN_GARAGE_SPOTS
        ,A.FILT_MAX_GARAGE_SPOTS
        ,A.FILT_MIN_POOL
        ,A.FILT_MAX_POOL  
        ,A.HASH_DIFF_KEY
        ,A.ETL_INSERTED_DATE
        ,A.ETL_INSERTED_BY
        ,A.IS_CURRENT
        ,A.ETL_TASK_KEY 
FROM A
LEFT JOIN T ON t.formatted_address_id = a.formatted_address_id 
WHERE t.property_key IS NULL                                    --new record
   OR a.hash_diff_key <> t.hash_diff_key                        --insert part of type2 update

UNION ALL

--ALL TARGET RECORDS WITH CHANGES IN THE SOURCE, IS_CURRENT VALUE WILL BE UPDATED TO FALSE AND EFFECTIVE_TO_DATE UPDATED TO REFLECT RECORD REPLACING IT 
SELECT T.TABLE_KEY
        ,T.PROPERTY_KEY
        ,A.EFFECTIVE_TO_DATE                  -- USING NEW SOURCE DATE AS EXPIRATION FOR PREVIOUS      
        ,T.FORMATTED_ADDRESS_ID 
        ,T.FORMATTED_ADDRESS
        ,T.STATE_TAX_RATE
        ,T.STATE_INSURANCE_RATE
        ,T.STATE_GROSS_YIELD
        ,T.COUNTY
        ,T.COUNTY_AVG
        ,T.AMI_MSA
        ,T.AMI_GEOGRAPHY
        ,T.AMI_GINI
        ,T.AMI_MEDIAN_INCOME_HOUSEHOLDS
        ,T.AMI_ZILLOW_RENT
        ,T.AMI_INCLUDE_ZIP_IND
        ,T.REHAB_MLS_PSF
        ,T.REHAB_AUCTION_PSF
        ,T.HOA_MULTIPLIER
        ,T.FLOOD_INSURANCE_RATE
        ,T.EST_TRACT_MEDIAN_FAMILY_INCOME
        ,T.EST_TAX_RATE
        ,T.MSA_RATE
        ,T.REHAB_FEE
        ,T.ANNUAL_VACANT_UTILITIES
        ,T.INTEREST_EXPENSE_FLIP
        ,T.INTEREST_EXPENSE_RENT
        ,T.REQUIRED_ANN_FLIP_RETURN
        ,T.REQUIRED_FLIP_PROFIT
        ,T.MAX_OFFER_TO_LIST
        ,T.EXPENSE_GROWTH
        ,T.RENT_GROWTH
        ,T.PROJECTED_HPA
        ,T.INTEREST_RATE_SPREAD
        ,T.VACANCY
        ,T.BAD_DEBT
        ,T.PROP_MGMT
        ,T.LEASE_FEE
        ,T.R_M
        ,T.CAPEX
        ,T.TURN
        ,T.LTV_UNDERWRITING
        ,T.INITIAL_VAC -- Might need to change data type
        ,T.HOLD
        ,T.EXIT_CAP
        ,T.ZILLOW_PREMIUM
        ,T.HC_Z_RENT_BASIS
        ,T.REQ_CAP_RATE
        ,T.REQ_DISCOUNT
        ,T.M_T
        ,T.EXIT_COSTS_FLIP
        ,T.EXIT_COSTS_RENT
        ,T.BD_RESERVE
        ,T.AUCTION
        ,T.TRADITIONAL
        ,T.LTV_SECURITIZATION
        ,T.INTEREST_RATE
        ,T.LOAN_FEES
        ,T.INITIAL_LOAN_DATE
        ,T.PRE_SECUR_PERIOD
        ,T.I_O_PERIOD_MNTHS
        ,T.AMORTIZATION_MTHS
        ,T.YEAR_BUILT_AFTER_2000
        ,T.YEAR_BUILT_BEFORE_2000
        ,T.EXIT_VALUE
        ,T.DOM_FLIP
        ,T.DOM_RENT
        ,T.FILT_MIN_PURCHASE_PRICE
        ,T.FILT_MAX_PURCHASE_PRICE 
        ,T.FILT_MIN_ZESTIMATE
        ,T.FILT_MAX_ZESTIMATE
        ,T.FILT_MIN_HC_Value
        ,T.FILT_MAX_HC_Value
        ,T.FILT_MIN_AVG_AVM
        ,T.FILT_MAX_AVG_AVM
        ,T.FILT_MIN_Z_RENT
        ,T.FILT_MAX_Z_RENT
        ,T.FILT_MIN_HC_RENT
        ,T.FILT_MAX_HC_RENT
        ,T.FILT_MIN_AVG_AVM_RENT
        ,T.FILT_MAX_AVG_AVM_RENT
        ,T.FILT_MIN_AMI
        ,T.FILT_MAX_AMI
        ,T.FILT_MIN_SQFT
        ,T.FILT_MAX_SQFT
        ,T.FILT_MIN_LOT_SIZE
        ,T.FILT_MAX_LOT_SIZE
        ,T.FILT_MIN_BEDS
        ,T.FILT_MAX_BEDS
        ,T.FILT_MIN_BATHS
        ,T.FILT_MAX_BATHS
        ,T.FILT_MIN_YEAR_BUILT
        ,T.FILT_MAX_YEAR_BUILT
        ,T.FILT_MIN_MAX_BID_LIST_PRICE
        ,T.FILT_MAX_MAX_BID_LIST_PRICE
        ,T.FILT_MIN_GARAGE_SPOTS
        ,T.FILT_MAX_GARAGE_SPOTS
        ,T.FILT_MIN_POOL
        ,T.FILT_MAX_POOL  
        ,T.HASH_DIFF_KEY
        ,T.ETL_INSERTED_DATE
        ,T.ETL_INSERTED_BY
        ,FALSE                          AS IS_CURRENT
        ,T.ETL_TASK_KEY 
FROM T
JOIN A ON A.FORMATTED_ADDRESS_ID = T.FORMATTED_ADDRESS_ID 
WHERE A.HASH_DIFF_KEY <> T.HASH_DIFF_KEY                    --expire old record of type2 update

UNION ALL

--CURRENT TARGET RECORDS NOT FOUND IN SOURCE OR NOT UPDATED IN THIS RUN
SELECT T.*
FROM T
LEFT JOIN A ON A.FORMATTED_ADDRESS_ID = T.FORMATTED_ADDRESS_ID 
WHERE A.FORMATTED_ADDRESS_ID IS NULL                            --current records that have no update
  OR A.HASH_DIFF_KEY = T.HASH_DIFF_KEY                          --current records that had no differences in the input
;