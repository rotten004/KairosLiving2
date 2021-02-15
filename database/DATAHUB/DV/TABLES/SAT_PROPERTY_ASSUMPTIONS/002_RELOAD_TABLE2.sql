/*CHANGE*/ 
INSERT OVERWRITE INTO DV.SAT_PROPERTY_ASSUMPTIONS 
SELECT DISTINCT
   SHA1(CONCAT(UTILITY.FN_CONVERT_ADDRESS_ID(formatted_address),'|',effective_to_date::STRING)) AS table_key            
   ,property_key
   ,effective_to_date
   ,utility.fn_convert_address_id(formatted_address) AS formatted_address_id      
   ,address as formatted_address 
   ,state_tax_rate
   ,state_insurance_rate 
   ,state_gross_yield 
   ,county
   ,county_avg    
   ,ami_msa
   ,ami_geography
   ,ami_gini
   ,ami_median_income_households
   ,ami_zillow_rent
   ,ami_include_zip_ind
   ,rehab_mls_psf
   ,rehab_auction_psf
   ,hoa_multiplier
   ,flood_insurance_rate
   ,est_tract_median_family_income
   ,est_tax_rate
   ,msa_rate
   ,rehab_fee
   ,annual_vacant_utilities
   ,interest_expense_flip
   ,interest_expense_rent
   ,required_ann_flip_return
   ,required_flip_profit
   ,max_offer_to_list
   ,expense_growth
   ,rent_growth
   ,projected_hpa
   ,interest_rate_spread
   ,vacancy
   ,bad_debt
   ,prop_mgmt
   ,lease_fee
   ,r_m
   ,capex
   ,turn
   ,ltv_underwriting
   ,initial_vac 
   ,hold
   ,exit_cap
   ,zillow_premium
   ,hc_z_rent_basis
   ,req_cap_rate
   ,req_discount
   ,m_t
   ,exit_costs_flip
   ,exit_costs_rent
   ,bd_reserve
   ,auction
   ,traditional
   ,ltv_securitization
   ,interest_rate
   ,loan_fees
   ,initial_loan_date 
   ,pre_secur_period
   ,i_o_period_mnths
   ,amortization_mths
   ,year_built_after_2000
   ,year_built_before_2000
   ,exit_value
   ,dom_flip
   ,dom_rent
   ,filt_min_purchase_price
   ,filt_max_purchase_price 
   ,filt_min_zestimate
   ,filt_max_zestimate
   ,filt_min_hc_value
   ,filt_max_hc_value
   ,filt_min_avg_avm
   ,filt_max_avg_avm
   ,filt_min_z_rent
   ,filt_max_z_rent
   ,filt_min_hc_rent
   ,filt_max_hc_rent
   ,filt_min_avg_avm_rent
   ,filt_max_avg_avm_rent
   ,filt_min_ami
   ,filt_max_ami
   ,filt_min_sqft
   ,filt_max_sqft
   ,filt_min_lot_size
   ,filt_max_lot_size
   ,filt_min_beds
   ,filt_max_beds
   ,filt_min_baths
   ,filt_max_baths
   ,filt_min_year_built
   ,filt_max_year_built
   ,filt_min_max_bid_list_price
   ,filt_max_max_bid_list_price
   ,filt_min_garage_spots
   ,filt_max_garage_spots
   ,filt_min_pool
   ,filt_max_pool       
   ,SHA1(UPPER(CONCAT(
      TRIM(NVL(ADDRESS::STRING,'UNKNOWN')),'|',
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
   ))) AS hash_diff_key
   ,etl_inserted_date
   ,etl_inserted_by
   ,IFF(effective_to_date = '9999-12-31'::TIMESTAMP_NTZ,TRUE,FALSE)    AS is_current
   ,ETL_TASK_KEY
    FROM dv.sat_property_assumptions_bkp
    QUALIFY ROW_NUMBER() OVER (PARTITION BY formatted_address_id, effective_to_date ORDER BY etl_inserted_date DESC) = 1;

UPDATE dv.sat_property_assumptions t
   SET is_current = true,
       effective_to_date = '9999-12-31'
  FROM (
          SELECT table_key 
            FROM dv.sat_property_assumptions
           WHERE property_key in (SELECT property_key FROM dv.sat_property_assumptions GROUP BY property_key HAVING MAX(is_current) = false)
         QUALIFY ROW_NUMBER() OVER (PARTITION BY property_key ORDER BY etl_inserted_date DESC) = 1
 ) s
 WHERE s.table_key = t.table_key
; 

update dv.sat_property_assumptions SET property_key = SHA1(FORMATTED_ADDRESS_ID) WHERE property_key <> SHA1(FORMATTED_ADDRESS_ID);

/*ROLLBACK*/
