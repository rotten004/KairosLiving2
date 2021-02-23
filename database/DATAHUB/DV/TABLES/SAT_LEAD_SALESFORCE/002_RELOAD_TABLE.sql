/*CHANGE*/
INSERT INTO dv.sat_lead_salesforce 
WITH ROOT AS (
SELECT SHA1(CONCAT(ID::STRING, '|', ETL_INSERTED_DATE::STRING))     AS TABLE_KEY
      ,  SHA1(ID)                                                   AS LEAD_KEY 
      ,  IFF(ROW_NUMBER() OVER (PARTITION BY ID ORDER BY ETL_INSERTED_DATE DESC) = 1, '9999-12-31'::TIMESTAMP_NTZ(9), effective_to_date) AS EFFECTIVE_TO_DATE 
      ,  id 
      ,  is_deleted
      ,  master_record_id
      ,  name AS name
      ,  record_type_id
      ,  title
      ,  company 
      ,  street 
      ,  city 
      ,  state 
      ,  postal_code
      ,  country 
      ,  latitude 
      ,  longitude 
      ,  phone 
      ,  mobile_phone
      ,  email 
      ,  website 
      ,  photo_url
      ,  lead_source
      ,  status 
      ,  industry 
      ,  rating 
      ,  number_of_employees
      ,  owner_id
      ,  is_converted
      ,  converted_date
      ,  converted_account_id
      ,  converted_contact_id
      ,  converted_opportunity_id
      ,  is_unread_by_owner
      ,  created_date
      ,  created_by_id
      ,  last_modified_date
      ,  last_modified_by_id
      ,  system_mod_stamp
      ,  last_activity_date
      ,  last_viewed_date
      ,  last_referenced_date
      ,  jigsaw  
      ,  jigsaw_contact_id
      ,  email_bounced_reason
      ,  email_bounced_date
      ,  individual_id
      ,  type_c 
      ,  subtype_c 
      ,  SHA1(utility.fn_convert_address_id(company)) AS unique_id_c 
      ,  beds_c 
      ,  baths_c 
      ,  additional_seller_first_name_c 
      ,  additional_seller_last_name_c 
      ,  deal_color_c 
      ,  additional_seller_first_name_2_c 
      ,  additional_seller_last_name_2_c 
      ,  additional_broker_first_name_c 
      ,  additional_broker_last_name_c 
      ,  lead_source_c 
      ,  estimated_arv_c 
      ,  estimated_as_is_value_c 
      ,  estimated_taxes_c 
      ,  estimated_hoa_c 
      ,  initial_bid_price_c 
      ,  counter_offer_price_c 
      ,  best_and_final_price_c 
      ,  title_company_c 
      ,  parcel_pin_c 
      ,  square_footage_c 
      ,  tenanted_yes_no_c 
      ,  owner_occupied_yes_no_c 
      ,  earnest_money_c 
      ,  credit_at_closing_c 
      ,  title_diligence_objection_date_c 
      ,  inspection_diligence_objection_date_c 
      ,  survey_diligence_objection_date_c 
      ,  contract_expiration_date_c 
      ,  closing_date_c 
      ,  pre_opportunity_offer_amount_c 
      ,  landing_url_c 
      ,  referral_url_c 
      ,  swift_fee_c 
      ,  debt_c 
      ,  rent_comp_1_c 
      ,  rent_comp_1_comments_c 
      ,  rent_comp_2_c 
      ,  rent_comp_2_comments_c 
      ,  rent_comp_3_c 
      ,  rent_comp_3_comments_c 
      ,  rent_input_c 
      ,  value_comp_1_c 
      ,  value_comp_1_comments_c 
      ,  value_comp_2_c 
      ,  value_comp_2_comments_c 
      ,  value_comp_3_c 
      ,  value_comp_3_comments_c 
      ,  value_input_c 
      ,  zestimate_c 
      ,  house_canary_value_c 
      ,  melissa_value_c 
      ,  zillow_rent_c 
      ,  house_canary_rent_c 
      ,  construction_estimate_c 
      ,  list_price_c 
      ,  approval_comments_c 
      ,  reject_reason_c 
      ,  zillow_link_c 
      ,  house_canary_link_c 
      ,  google_search_link_c 
      ,  offer_arv_c 
      ,  dual_track_c 
      ,  restricted_source_c 
      ,  max_offer_price_c 
      ,  area_median_income_c 
      ,  area_median_income_rent_c 
      ,  cap_rate_c 
      ,  portfolio_c 
      ,  additional_broker_email_c 
      ,  additional_seller_email_c 
      ,  additional_seller_email_2_c 
      ,  primary_contact_email_c 
      ,  title_email_c 
      ,  additional_broker_phone_c
      ,  additional_seller_phone_c
      ,  additional_seller_phone_2_c
      ,  primary_contact_phone_c
      ,  ready_for_offer_c 
      ,  county_c 
      ,  opportunityflag_c 
      ,  state_c 
      ,  address_c 
      ,  zip_c 
      ,  city_c 
      ,  stateformula_c 
      ,  zipformula_c 
      ,  city_formula_c 
      ,  msa_c 
      ,  in_place_lease_end_date_c 
      ,  in_place_rent_c 
      ,  projected_acquisition_date_c 
      ,  projected_list_date_c 
      ,  days_on_market_flip_c 
      ,  days_on_market_rent_c 
      ,  marketing_and_tech_c 
      ,  acquisition_fees_c 
      ,  rehab_budget_c 
      ,  zillow_id_c 
      ,  house_canary_taxes_c 
      ,  off_market_zestimate_c 
      ,  blind_house_canary_avm_c 
      ,  zestimate_low_c 
      ,  zestimate_high_c 
      ,  house_canary_value_low_c 
      ,  house_canary_value_high_c 
      ,  zillow_rent_low_c 
      ,  zillow_rent_high_c 
      ,  house_canary_rent_low_c 
      ,  house_canary_rent_high_c 
      ,  repairs_and_maintenance_c 
      ,  turn_c 
      ,  capex_c 
      ,  tax_input_c 
      ,  hoa_input_annual_c 
      ,  max_rental_bid_model_c 
      ,  max_flip_bid_model_c 
      ,  public_remarks_c 
      ,  private_remarks_c 
      ,  broker_company_c 
      ,  broker_phone_c
      ,  seller_phone_c
      ,  deal_name_portfolio_tag_c 
      ,  projected_sale_date_c 
      ,  projected_lease_date_c 
      ,  max_bid_of_list_price_c 
      ,  unlevered_irr_c 
      ,  ami_rent_variance_c 
      ,  census_tract_income_c 
      ,  census_tract_rent_c 
      ,  zillow_standard_deviation_c 
      ,  house_canary_standard_deviation_c 
      ,  avm_standard_deviation_c 
      ,  zillow_rent_standard_deviation_c 
      ,  house_canary_rent_std_dev_c 
      ,  rent_avm_standard_deviation_c 
      ,  avm_variance_check_c 
      ,  flood_zone_c 
      ,  house_canary_beds_c 
      ,  house_canary_baths_c 
      ,  house_canary_square_feet_c 
      ,  house_canary_year_built_c 
      ,  house_canary_census_tract_c 
      ,  state_code_c 
      ,  county_code_c 
      ,  census_tract_code_c 
      ,  house_canary_debt_c 
      ,  lot_size_c 
      ,  equity_contribution_c 
      ,  loan_amount_warehouse_c 
      ,  loan_amount_securitization_c 
      ,  loan_refinance_c 
      ,  interest_expense_rent_c 
      ,  cash_flow_c 
      ,  total_days_2020_c 
      ,  lease_days_2020_c 
      ,  first_loan_payment_warehouse_c 
      ,  first_loan_payment_securitization_c 
      ,  exit_value_c 
      ,  year_1_taxes_c 
      ,  year_2_taxes_c 
      ,  year_3_taxes_c 
      ,  year_4_taxes_c 
      ,  year_5_taxes_c 
      ,  year_6_taxes_c 
      ,  year_1_revenue_c 
      ,  year_2_revenue_c 
      ,  year_3_revenue_c 
      ,  year_4_revenue_c 
      ,  year_5_revenue_c 
      ,  year_1_expenses_c 
      ,  year_2_expenses_c 
      ,  year_3_expenses_c 
      ,  year_4_expenses_c 
      ,  year_5_expenses_c 
      ,  year_1_unlevered_cash_flow_c 
      ,  year_2_unlevered_cash_flow_c 
      ,  year_3_unlevered_cash_flow_c 
      ,  year_4_unlevered_cash_flow_c 
      ,  year_5_unlevered_cash_flow_c 
      ,  year_1_interest_warehouse_c 
      ,  year_2_interest_warehouse_c 
      ,  year_3_interest_warehouse_c 
      ,  year_4_interest_warehouse_c 
      ,  year_5_interest_warehouse_c 
      ,  year_1_interest_securitization_c 
      ,  year_2_interest_securitization_c 
      ,  year_3_interest_securitization_c 
      ,  year_4_interest_securitization_c 
      ,  year_5_interest_securitization_c 
      ,  levered_equity_c 
      ,  year_1_levered_cash_flow_c 
      ,  year_2_levered_cash_flow_c 
      ,  year_3_levered_cash_flow_c 
      ,  year_4_levered_cash_flow_c 
      ,  year_5_levered_cash_flow_c 
      ,  exit_value_cap_rate_c 
      ,  p_i_payment_warehouse_c 
      ,  p_i_payment_securitization_c 
      ,  equity_multiple_c 
      ,  start_date_c 
      ,  end_of_period_1_c 
      ,  end_of_period_2_c 
      ,  end_of_period_3_c 
      ,  end_of_period_4_c 
      ,  end_of_period_5_c 
      ,  assessed_value_c 
      ,  addressformula_c 
      ,  external_id_1_c 
      ,  external_id_2_c 
      ,  external_id_3_c 
      ,  google_maps_url_c 
      ,  house_canary_rent_cma_link_c 
      ,  house_canary_hoa_fee_c 
      ,  house_canary_hoa_frequency_c 
      ,  estimated_rent_c 
      ,  bad_debt_and_vacancy_c 
      ,  net_operating_income_c 
      ,  discount_at_max_bid_c 
      ,  basis_c 
      ,  annualized_flip_return_c 
      ,  flip_project_return_c 
      ,  projected_flip_profit_c 
      ,  cost_basis_flip_c 
      ,  cost_basis_rent_c 
      ,  holding_costs_rent_c 
      ,  holding_costs_flip_c 
      ,  rehab_fee_c 
      ,  insurance_c 
      ,  gross_rent_c 
      ,  estimated_gross_income_c 
      ,  property_management_fee_c 
      ,  leasing_fee_c 
      ,  assessment_baths_c 
      ,  assessment_beds_c 
      ,  assessment_square_feet_c 
      ,  assessment_year_built_c 
      ,  raw_address_c 
      ,  year_built_c 
      ,  rehab_fee_percent_c 
      ,  annual_vacant_utilities_c 
      ,  interest_expense_flip_percent_c 
      ,  interest_expense_rent_percent_c 
      ,  required_flip_profit_c 
      ,  vacancy_loss_percent_c 
      ,  bad_debt_percent_c 
      ,  property_management_fee_percent_c 
      ,  leasing_fee_percent_c 
      ,  max_offer_to_list_c 
      ,  expense_growth_c 
      ,  rent_growth_c 
      ,  projected_hpa_c 
      ,  interest_rate_spread_c 
      ,  ltv_underwriting_c 
      ,  required_cap_rate_newer_c 
      ,  required_cap_rate_older_c 
      ,  assumed_exit_cap_c 
      ,  required_discount_c 
      ,  exit_costs_flip_c 
      ,  exit_costs_rental_c 
      ,  ltv_securitization_c 
      ,  loan_fees_c 
      ,  i_o_period_months_c 
      ,  amortization_months_c 
      ,  initial_vacancy_c 
      ,  hold_c 
      ,  pre_secur_period_c 
      ,  libor_rate_c 
      ,  reprocess_date_c   
      ,  source_name 
      , sha1(upper(concat(
            TRIM(NVL(is_deleted::STRING,'UNKNOWN')),'|',
            TRIM(NVL(master_record_id::STRING,'UNKNOWN')),'|',
            TRIM(NVL(name::STRING,'UNKNOWN')),'|',
            TRIM(NVL(record_type_id::STRING,'UNKNOWN')),'|',
            TRIM(NVL(title::STRING,'UNKNOWN')),'|',
            TRIM(NVL(company::STRING,'UNKNOWN')),'|',
            TRIM(NVL(street::STRING,'UNKNOWN')),'|',
            TRIM(NVL(city::STRING,'UNKNOWN')),'|',
            TRIM(NVL(state::STRING,'UNKNOWN')),'|',
            TRIM(NVL(postal_code::STRING,'UNKNOWN')),'|',
            TRIM(NVL(country::STRING,'UNKNOWN')),'|',
            TRIM(NVL(latitude::STRING,'UNKNOWN')),'|',
            TRIM(NVL(longitude::STRING,'UNKNOWN')),'|',
            TRIM(NVL(phone::STRING,'UNKNOWN')),'|',
            TRIM(NVL(mobile_phone::STRING,'UNKNOWN')),'|',
            TRIM(NVL(email::STRING,'UNKNOWN')),'|',
            TRIM(NVL(website::STRING,'UNKNOWN')),'|',
            TRIM(NVL(photo_url::STRING,'UNKNOWN')),'|',
            TRIM(NVL(lead_source::STRING,'UNKNOWN')),'|',
            TRIM(NVL(status::STRING,'UNKNOWN')),'|',
            TRIM(NVL(industry::STRING,'UNKNOWN')),'|',
            TRIM(NVL(rating::STRING,'UNKNOWN')),'|',
            TRIM(NVL(number_of_employees::STRING,'UNKNOWN')),'|',
            TRIM(NVL(owner_id::STRING,'UNKNOWN')),'|',
            TRIM(NVL(is_converted::STRING,'UNKNOWN')),'|',
            TRIM(NVL(converted_date::STRING,'UNKNOWN')),'|',
            TRIM(NVL(converted_account_id::STRING,'UNKNOWN')),'|',
            TRIM(NVL(converted_contact_id::STRING,'UNKNOWN')),'|',
            TRIM(NVL(converted_opportunity_id::STRING,'UNKNOWN')),'|',
            TRIM(NVL(is_unread_by_owner::STRING,'UNKNOWN')),'|',
            TRIM(NVL(created_date::STRING,'UNKNOWN')),'|',
            TRIM(NVL(created_by_id::STRING,'UNKNOWN')),'|',
            TRIM(NVL(last_modified_date::STRING,'UNKNOWN')),'|',
            TRIM(NVL(last_modified_by_id::STRING,'UNKNOWN')),'|',
            TRIM(NVL(system_mod_stamp::STRING,'UNKNOWN')),'|',
            TRIM(NVL(last_activity_date::STRING,'UNKNOWN')),'|',
            TRIM(NVL(last_viewed_date::STRING,'UNKNOWN')),'|',
            TRIM(NVL(last_referenced_date::STRING,'UNKNOWN')),'|',
            TRIM(NVL(jigsaw::STRING,'UNKNOWN')),'|',
            TRIM(NVL(jigsaw_contact_id::STRING,'UNKNOWN')),'|',
            TRIM(NVL(email_bounced_reason::STRING,'UNKNOWN')),'|',
            TRIM(NVL(email_bounced_date::STRING,'UNKNOWN')),'|',
            TRIM(NVL(individual_id::STRING,'UNKNOWN')),'|',
            TRIM(NVL(type_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(subtype_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(SHA1(utility.fn_convert_address_id(company))::STRING,'UNKNOWN')),'|',
            TRIM(NVL(beds_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(baths_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(additional_seller_first_name_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(additional_seller_last_name_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(deal_color_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(additional_seller_first_name_2_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(additional_seller_last_name_2_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(additional_broker_first_name_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(additional_broker_last_name_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(lead_source_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(estimated_arv_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(estimated_as_is_value_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(estimated_taxes_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(estimated_hoa_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(initial_bid_price_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(counter_offer_price_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(best_and_final_price_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(title_company_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(parcel_pin_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(square_footage_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(tenanted_yes_no_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(owner_occupied_yes_no_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(earnest_money_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(credit_at_closing_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(title_diligence_objection_date_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(inspection_diligence_objection_date_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(survey_diligence_objection_date_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(contract_expiration_date_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(closing_date_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(pre_opportunity_offer_amount_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(landing_url_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(referral_url_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(swift_fee_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(debt_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(rent_comp_1_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(rent_comp_1_comments_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(rent_comp_2_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(rent_comp_2_comments_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(rent_comp_3_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(rent_comp_3_comments_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(rent_input_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(value_comp_1_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(value_comp_1_comments_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(value_comp_2_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(value_comp_2_comments_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(value_comp_3_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(value_comp_3_comments_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(value_input_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(zestimate_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_value_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(melissa_value_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(zillow_rent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_rent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(construction_estimate_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(list_price_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(approval_comments_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(reject_reason_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(zillow_link_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_link_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(google_search_link_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(offer_arv_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(dual_track_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(restricted_source_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(max_offer_price_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(area_median_income_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(area_median_income_rent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(cap_rate_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(portfolio_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(additional_broker_email_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(additional_seller_email_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(additional_seller_email_2_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(primary_contact_email_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(title_email_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(additional_broker_phone_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(additional_seller_phone_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(additional_seller_phone_2_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(primary_contact_phone_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(ready_for_offer_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(county_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(opportunityflag_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(state_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(address_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(zip_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(city_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(stateformula_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(zipformula_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(city_formula_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(msa_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(in_place_lease_end_date_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(in_place_rent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(projected_acquisition_date_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(projected_list_date_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(days_on_market_flip_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(days_on_market_rent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(marketing_and_tech_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(acquisition_fees_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(rehab_budget_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(zillow_id_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_taxes_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(off_market_zestimate_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(blind_house_canary_avm_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(zestimate_low_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(zestimate_high_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_value_low_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_value_high_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(zillow_rent_low_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(zillow_rent_high_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_rent_low_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_rent_high_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(repairs_and_maintenance_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(turn_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(capex_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(tax_input_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(hoa_input_annual_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(max_rental_bid_model_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(max_flip_bid_model_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(public_remarks_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(private_remarks_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(broker_company_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(broker_phone_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(seller_phone_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(deal_name_portfolio_tag_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(projected_sale_date_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(projected_lease_date_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(max_bid_of_list_price_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(unlevered_irr_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(ami_rent_variance_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(census_tract_income_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(census_tract_rent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(zillow_standard_deviation_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_standard_deviation_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(avm_standard_deviation_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(zillow_rent_standard_deviation_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_rent_std_dev_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(rent_avm_standard_deviation_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(avm_variance_check_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(flood_zone_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_beds_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_baths_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_square_feet_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_year_built_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_census_tract_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(state_code_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(county_code_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(census_tract_code_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_debt_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(lot_size_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(equity_contribution_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(loan_amount_warehouse_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(loan_amount_securitization_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(loan_refinance_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(interest_expense_rent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(cash_flow_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(total_days_2020_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(lease_days_2020_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(first_loan_payment_warehouse_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(first_loan_payment_securitization_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(exit_value_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_1_taxes_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_2_taxes_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_3_taxes_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_4_taxes_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_5_taxes_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_6_taxes_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_1_revenue_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_2_revenue_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_3_revenue_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_4_revenue_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_5_revenue_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_1_expenses_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_2_expenses_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_3_expenses_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_4_expenses_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_5_expenses_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_1_unlevered_cash_flow_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_2_unlevered_cash_flow_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_3_unlevered_cash_flow_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_4_unlevered_cash_flow_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_5_unlevered_cash_flow_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_1_interest_warehouse_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_2_interest_warehouse_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_3_interest_warehouse_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_4_interest_warehouse_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_5_interest_warehouse_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_1_interest_securitization_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_2_interest_securitization_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_3_interest_securitization_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_4_interest_securitization_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_5_interest_securitization_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(levered_equity_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_1_levered_cash_flow_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_2_levered_cash_flow_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_3_levered_cash_flow_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_4_levered_cash_flow_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_5_levered_cash_flow_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(exit_value_cap_rate_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(p_i_payment_warehouse_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(p_i_payment_securitization_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(equity_multiple_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(start_date_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(end_of_period_1_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(end_of_period_2_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(end_of_period_3_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(end_of_period_4_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(end_of_period_5_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(assessed_value_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(addressformula_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(external_id_1_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(external_id_2_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(external_id_3_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(google_maps_url_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_rent_cma_link_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_hoa_fee_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(house_canary_hoa_frequency_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(estimated_rent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(bad_debt_and_vacancy_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(net_operating_income_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(discount_at_max_bid_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(basis_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(annualized_flip_return_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(flip_project_return_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(projected_flip_profit_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(cost_basis_flip_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(cost_basis_rent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(holding_costs_rent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(holding_costs_flip_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(rehab_fee_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(insurance_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(gross_rent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(estimated_gross_income_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(property_management_fee_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(leasing_fee_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(assessment_baths_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(assessment_beds_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(assessment_square_feet_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(assessment_year_built_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(raw_address_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(year_built_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(rehab_fee_percent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(annual_vacant_utilities_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(interest_expense_flip_percent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(interest_expense_rent_percent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(required_flip_profit_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(vacancy_loss_percent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(bad_debt_percent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(property_management_fee_percent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(leasing_fee_percent_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(max_offer_to_list_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(expense_growth_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(rent_growth_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(projected_hpa_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(interest_rate_spread_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(ltv_underwriting_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(required_cap_rate_newer_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(required_cap_rate_older_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(assumed_exit_cap_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(required_discount_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(exit_costs_flip_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(exit_costs_rental_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(ltv_securitization_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(loan_fees_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(i_o_period_months_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(amortization_months_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(initial_vacancy_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(hold_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(pre_secur_period_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(libor_rate_c::STRING,'UNKNOWN')),'|',
            TRIM(NVL(reprocess_date_c::STRING,'UNKNOWN')),'|'
          ))) AS hash_diff_key
        , etl_task_key AS etl_task_key
        , etl_inserted_date
        , etl_inserted_by
        , IFF(ROW_NUMBER() OVER (PARTITION BY ID ORDER BY ETL_INSERTED_DATE DESC) = 1, TRUE, FALSE) AS is_current
    FROM dv.sat_lead_salesforce_bkp 
) 
--SELECT TABLE_KEY, count(*) FROM ROOT GROUP BY TABLE_KEY HAVING COUNT(*) > 1;
--SELECT lead_key, etl_inserted_date, count(*) FROM ROOT GROUP BY lead_key, etl_inserted_date HAVING COUNT(*) > 1;
--SELECT id, etl_inserted_date, count(*) FROM ROOT GROUP BY id, etl_inserted_date HAVING COUNT(*) > 1;
--SELECT id, max(effective_to_date) as effective_to_date, count(*) FROM ROOT GROUP BY id HAVING MAX(is_current) = FALSE;
--SELECT id, count(*) FROM ROOT WHERE is_current = TRUE GROUP BY id HAVING COUNT(*) > 1;
SELECT * FROM ROOT 
;

/*ROLLBACK*/
SELECT 1;