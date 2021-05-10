/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_buyer_model AS
SELECT 
       SHA1(buyer)                  AS buyer_key,
       buyer                        AS buyer_id,
       type,
       annual_vacant_utilities_amt,
       bad_debt_pct,
       bd_reserve_ind,
       capex_amt,
       exit_cap_pct,
       exit_costs_pct,
       expense_growth_pct,
       hc_z_rent_basis_pct,
       hold_term,
       initial_vac_term,
       interest_expense_pct,
       interest_rate_spread_pct,
       lease_fee_pct,
       ltv_pct,
       m_and_t_amt,
       max_offer_to_list_pct,
       projected_hpa_pct,
       prop_mgmt_pct,
       r_and_m_amt,
       rehab_fee_pct,
       rent_growth_pct,
       req_cap_rate_pct,
       req_discount_pct,
       reqd_ann_flip_return_pct,
       reqd_flip_profit_amt,
       turn_amt,
       vacancy_pct,
       zillow_premium_pct,
       etl_inserted_date,
       etl_inserted_by,
       is_current,
       hash_diff_key
  FROM admin.buyer_global_assumptions;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_sat_buyer_model;