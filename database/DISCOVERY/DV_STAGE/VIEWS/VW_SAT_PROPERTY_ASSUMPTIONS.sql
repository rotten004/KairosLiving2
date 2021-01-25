-- INSERT INTO datahub_prod.stage.sat_property_assumptions 
CREATE OR REPLACE VIEW dv_stage.vw_sat_property_assumptions AS
SELECT DISTINCT COALESCE(c.original_address, l.id)                                                                                                                                                                        AS original_address ,
                Upper(Replace(Trim(Replace(Nvl(COALESCE(c.original_address, Nvl(COALESCE(c.formatted_address, Concat(l.address, ', ', l.city, ', ', l.state, ' ', l.zip)), 'UNKNOWN')), 'UNKNOWN'), ',', '')), ' ', '-')) AS formatted_address , 
                Nvl(COALESCE(c.formatted_address, Concat(l.address, ' ' )), 'UNKNOWN')                                                                                                                                    AS address ,
                st.tax_rate / 100                                                                                                                                                                                         AS state_tax_rate ,
                st.insurance_rate                                                                                                                                                                                         AS state_insurance_rate ,
                st.gross_yield                                                                                                                                                                                            AS state_gross_yield ,
                ct.county                                                                                                                                                                                                 AS county ,
                To_number(Trim(ct.avg_rate, '%') / 100, 18, 4)                                                                                                                                                            AS county_avg ,
                ami.msa                                                                                                                                                                                                   AS ami_msa ,
                ami.geography                                                                                                                                                                                             AS ami_geography ,
                ami.gini                                                                                                                                                                                                  AS ami_gini ,
                ami.median_income_households                                                                                                                                                                              AS ami_median_income_households ,
                ami.zillow_rent                                                                                                                                                                                           AS ami_zillow_rent ,
                ami.include_zip                                                                                                                                                                                           AS ami_include_zip_ind ,
                rehab.mls_psf                                                                                                                                                                                             AS rehab_mls_psf ,
                rehab.auction_psf                                                                                                                                                                                         AS rehab_auction_psf ,
                hoa.multiplier                                                                                                                                                                                            AS hoa_multiplier ,
                flood.flood_insurance_rate                                                                                                                                                                                AS flood_insurance_rate ,
                ca._2019_est_tract_median_family_income                                                                                                                                                                   AS est_tract_median_family_income ,
                To_number(Trim(Nvl(county_avg, state_tax_rate), '%') / 100, 18, 4)                                                                                                                                        AS est_tax_rate ,
                To_number(Ltrim(m.rate, '$'), 8, 4)                                                                                                                                                                       AS msa_rate ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Rehab Fee:' 
                                AND             is_current = true), '%') / 100, 8, 4) AS rehab_fee ,
                To_number(Replace(Ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Annual Vacanct Utilities' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS annual_vacant_utilities ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Expense - Flip' 
                                AND             is_current = true), '%') / 100, 8, 4) AS interest_expense_flip ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Expense - Rent' 
                                AND             is_current = true), '%') / 100, 8, 4) AS interest_expense_rent ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Required Ann Flip Return' 
                                AND             is_current = true), '%') / 100, 8, 4) AS required_ann_flip_return ,
                To_number( Replace(Ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Required Flip Profit' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS required_flip_profit ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Max Offer to List' 
                                AND             is_current = true), '%') / 100, 8, 4) AS max_offer_to_list ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Expense Growth' 
                                AND             is_current = true), '%') / 100, 8, 4) AS expense_growth ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Rent Growth' 
                                AND             is_current = true), '%') / 100, 8, 4) AS rent_growth ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Projected HPA' 
                                AND             is_current = true), '%') / 100, 8, 4) AS projected_hpa ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Rate Spread' 
                                AND             is_current = true), '%') / 100, 8, 4) AS interest_rate_spread ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Vacancy' 
                                AND             is_current = true), '%') / 100, 8, 4) AS vacancy ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Bad Debt' 
                                AND             is_current = true), '%') / 100, 8, 4) AS bad_debt ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Prop Mgmt' 
                                AND             is_current = true), '%') / 100, 8, 4) AS prop_mgmt ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Lease Fee' 
                                AND             is_current = true), '%') / 100, 8, 4) AS lease_fee ,
                To_number(Replace(Ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'R&M' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS r_m ,
                To_number(Replace(Ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Capex' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS capex ,
                To_number(Replace(Ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Turn' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS turn,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'LTV' 
                                AND             use_type = 'Underwriting Assumptions' 
                                AND             is_current = true), '%') / 100, 8, 4) AS ltv_underwriting ,
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Initial Vac' 
                                AND             is_current = true) AS initial_vac , 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Hold' 
                                AND             is_current = true) AS hold , 
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Cap' 
                                AND             is_current = true), '%') / 100, 8, 4) AS exit_cap ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Zillow Premium' 
                                AND             is_current = true), '%') / 100, 8, 4) AS zillow_premium ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'HC:Z Rent Basis' 
                                AND             is_current = true), '%') / 100, 8, 4) AS hc_z_rent_basis ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Req Cap Rate' 
                                AND             is_current = true), '%') / 100, 8, 4) AS req_cap_rate ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Req Discount' 
                                AND             is_current = true), '%') / 100, 8, 4) AS req_discount ,
                To_number(Replace(Ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'M & T' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS m_t, 
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Costs - Flip' 
                                AND             is_current = true), '%') / 100, 8, 4) AS exit_costs_flip ,
                To_number(Trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Costs - Rent' 
                                AND             is_current = true), '%') / 100, 8, 4) AS exit_costs_rent ,
                to_boolean 
                ( 
                                select distinct assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'BD Reserve' 
                                AND             is_current = true) AS bd_reserve , 
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Auction' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS auction ,
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Traditional' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS traditional ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'LTV' 
                                AND             use_type = 'Securitization Assumptions' 
                                AND             is_current = true), '%') / 100, 8, 4) AS ltv_securitization ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Rate' 
                                AND             is_current = true), '%') / 100, 8, 4) AS interest_rate ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Loan Fees' 
                                AND             is_current = true), '%'), 8, 4) AS loan_fees , 
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Initial Loan Date' 
                                AND             is_current = true), '%') / 100, 8, 4) AS initial_loan_date ,
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Pre-Secur Period' 
                                AND             is_current = true) AS pre_secur_period , 
                to_number 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'I/O Period (mths)' 
                                AND             is_current = true) AS i_o_period_mnths , 
                to_number 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Amortization (mths)' 
                                AND             is_current = true) AS amortization_mths , 
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Year Built >= 2000' 
                                AND             is_current = true), '%') / 100, 8, 4) AS year_built_after_2000 ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Year Built <2000' 
                                AND             is_current = true), '%') / 100, 8, 4) AS year_built_before_2000 ,
                to_number 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Value' 
                                AND             is_current = true) AS exit_value , 
                to_number 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'DOM Flip' 
                                AND             is_current = true) AS dom_flip , 
                to_number 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'DOM Rent' 
                                AND             is_current = true) AS dom_rent , 
                nvl(to_number(replace ( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Purchase Price' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_purchase_price ,
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Purchase Price' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_purchase_price ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Zestimate' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_zestimate , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Zestimate' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_zestimate ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Val' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_hc_value , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Val' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_hc_value ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_avg_avm , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_avg_avm ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Z Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_z_rent , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Z Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_z_rent ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_hc_rent , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_hc_rent ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_avg_avm_rent ,
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_avg_avm_rent,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'AMI' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_ami , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'AMI' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_ami , 
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Sqft' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_sqft , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Sqft' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_sqft , 
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Lot Size' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_lot_size , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Lot Size' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_lot_size ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Beds' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_beds , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Beds' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_beds , 
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Baths' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_baths , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Baths' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_baths ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Yr Blt' 
                       AND    is_current = true), ',', ''), 4 , 0), 0) AS filt_min_year_built , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Yr Blt' 
                       AND    is_current = true), ',', ''), 4 , 0), 9999) AS filt_max_year_built ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Max Bid/List Price' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_max_bid_list_price ,
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Max Bid/List Price' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_min_min_bid_list_price ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Garage Spots' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_garage_spots ,
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Garage Spots' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_garage_spots,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Pool' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_pool , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Pool' 
                       AND    is_current = true), ',', '') , 10 , 2), 99999999 )AS filt_max_pool ,
                'ASSUMPTIONS - LEAD FEED'                                       AS source_name , 
                -- @TaskKey                                                        AS etl_task_key , 
                convert_timezone('UTC', CURRENT_TIMESTAMP)::timestamp_ntz       AS etl_inserted_date ,
                CURRENT_USER                                                    AS etl_inserted_by ,
                true                                                            AS is_current 
FROM            housecanary.lead_feed l 
LEFT JOIN       admin.hoa hoa 
ON              hoa.frequency = l.hoa_frequency 
LEFT JOIN       admin.state st 
ON              st.state_code = l.state 
LEFT JOIN       admin.zip_code_ami ami 
ON              ami.zip_code = l.zip 
LEFT JOIN       admin.rehab_matrix rehab 
ON              rehab.year_built = l.year_built 
LEFT JOIN       admin.flood_insurance flood 
ON              flood.flood_zone = l.flood_zone 
LEFT JOIN       admin.county_tax ct 
ON              upper(ct.county) = upper(concat(l.county, ' ', l.state)) 
LEFT JOIN       google.clean_address c 
ON              upper(c.original_address) = upper(l.id) 
LEFT JOIN       housecanary.census cen 
ON              upper(replace(l.id, '-', ' ')) = upper(replace(cen.address_full, '/', ' ')) 
LEFT JOIN       admin.census ca 
ON              ca.full_tract = cen.tract 
LEFT JOIN       admin.msa m 
ON              upper(m.msa) = upper(ami.msa) 
WHERE           1=1
-- AND             l.etl_inserted_date >= '@CDCMinDate' 
AND             l.is_current = true 
AND             c.is_processed = true qualify row_number() OVER( partition BY original_address ORDER BY est_tract_median_family_income) = 1

UNION 

SELECT DISTINCT c.original_address                                                                                                                                             AS original_address ,
                upper(replace(trim(replace(nvl(COALESCE(c.formatted_address, concat(l.address, '-', l.city, '-', l.state_code, '-', l.zip)), 'UNKNOWN'), ',', '')), ' ', '-')) AS formatted_address, 
                nvl(COALESCE(c.formatted_address, concat(l.address, ', ', l.city, ', ', l.state_code, ', ', l.zip)), 'UNKNOWN')                                                AS address ,
                st.tax_rate / 100                                                                                                                                              AS state_tax_rate ,
                st.insurance_rate                                                                                                                                              AS state_insurance_rate ,
                st.gross_yield                                                                                                                                                 AS state_gross_yield ,
                ct.county                                                                                                                                                      AS county ,
                to_number(trim(ct.avg_rate, '%') / 100, 18, 4)                                                                                                                 AS county_avg ,
                ami.msa                                                                                                                                                        AS ami_msa ,
                ami.geography                                                                                                                                                  AS ami_geography ,
                ami.gini                                                                                                                                                       AS ami_gini ,
                ami.median_income_households                                                                                                                                   AS ami_median_income_households ,
                ami.zillow_rent                                                                                                                                                AS ami_zillow_rent ,
                ami.include_zip                                                                                                                                                AS ami_include_zip_ind ,
                rehab.mls_psf                                                                                                                                                  AS rehab_mls_psf ,
                rehab.auction_psf                                                                                                                                              AS rehab_auction_psf ,
                hoa.multiplier                                                                                                                                                 AS hoa_multiplier ,
                af.flood_insurance_rate                                                                                                                                        AS flood_insurance_rate ,
                ca._2019_est_tract_median_family_income                                                                                                                        AS est_tract_median_family_income ,
                to_number(trim(nvl(county_avg, state_tax_rate), '%') / 100, 18, 4)                                                                                             AS est_tax_rate ,
                to_number(ltrim(m.rate, '$'), 8, 4)                                                                                                                            AS msa_rate ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Rehab Fee:' 
                                AND             is_current = true), '%') / 100, 8, 4) AS rehab_fee,
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Annual Vacanct Utilities' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS annual_vacant_utilities ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Expense - Flip' 
                                AND             is_current = true), '%') / 100, 8, 4) AS interest_expense_flip ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Expense - Rent' 
                                AND             is_current = true), '%') / 100, 8, 4) AS interest_expense_rent ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Required Ann Flip Return' 
                                AND             is_current = true), '%') / 100, 8, 4) AS required_ann_flip_return ,
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Required Flip Profit' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS required_flip_profit ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Max Offer to List' 
                                AND             is_current = true), '%') / 100, 8, 4) AS max_offer_to_list ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Expense Growth' 
                                AND             is_current = true), '%') / 100, 8, 4) AS expense_growth ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Rent Growth' 
                                AND             is_current = true), '%') / 100, 8, 4) AS rent_growth ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Projected HPA' 
                                AND             is_current = true), '%') / 100, 8, 4) AS projected_hpa ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Rate Spread' 
                                AND             is_current = true), '%') / 100, 8, 4) AS interest_rate_spread ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Vacancy' 
                                AND             is_current = true), '%') / 100, 8, 4) AS vacancy ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Bad Debt' 
                                AND             is_current = true), '%') / 100, 8, 4) AS bad_debt ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Prop Mgmt' 
                                AND             is_current = true), '%') / 100, 8, 4) AS prop_mgmt ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Lease Fee' 
                                AND             is_current = true), '%') / 100, 8, 4) AS lease_fee ,
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'R&M' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS r_m ,
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Capex' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS capex ,
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Turn' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS turn ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'LTV' 
                                AND             use_type = 'Underwriting Assumptions' 
                                AND             is_current = true), '%') / 100, 8, 4) AS ltv_underwriting ,
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Initial Vac' 
                                AND             is_current = true) AS initial_vac , 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Hold' 
                                AND             is_current = true) AS hold , 
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Cap' 
                                AND             is_current = true), '%') / 100, 8, 4) AS exit_cap ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Zillow Premium' 
                                AND             is_current = true), '%') / 100, 8, 4) AS zillow_premium ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'HC:Z Rent Basis' 
                                AND             is_current = true), '%') / 100, 8, 4) AS hc_z_rent_basis ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Req Cap Rate' 
                                AND             is_current = true), '%') / 100, 8, 4) AS req_cap_rate ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Req Discount' 
                                AND             is_current = true), '%') / 100, 8, 4) AS req_discount ,
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'M & T' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS m_t ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Costs - Flip' 
                                AND             is_current = true), '%') / 100, 8, 4) AS exit_costs_flip ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Costs - Rent' 
                                AND             is_current = true), '%') / 100, 8, 4) AS exit_costs_rent ,
                to_boolean 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'BD Reserve' 
                                AND             is_current = true) AS bd_reserve , 
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Auction' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS auction ,
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Traditional' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS traditional ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'LTV' 
                                AND             use_type = 'Securitization Assumptions' 
                                AND             is_current = true), '%') / 100, 8, 4) AS ltv_securitization,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Rate' 
                                AND             is_current = true), '%') / 100, 8, 4) AS interest_rate ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Loan Fees' 
                                AND             is_current = true), '%') / 100, 8, 4) AS loan_fees ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Initial Loan Date' 
                                AND             is_current = true), '%') / 100, 8, 4) AS initial_loan_date ,
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Pre-Secur Period' 
                                AND             is_current = true) AS pre_secur_period , 
                to_number 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'I/O Period (mths)' 
                                AND             is_current = true) AS i_o_period_mnths , 
                to_number 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Amortization (mths)' 
                                AND             is_current = true) AS amortization_mths , 
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Year Built >= 2000' 
                                AND             is_current = true), '%') / 100, 8, 4) AS year_built_after_2000 ,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Year Built <2000' 
                                AND             is_current = true), '%') / 100, 8, 4) AS year_built_before_2000 ,
                to_number 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Value' 
                                AND             is_current = true) AS exit_value , 
                to_number 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'DOM Flip' 
                                AND             is_current = true) AS dom_flip , 
                to_number 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'DOM Rent' 
                                AND             is_current = true) AS dom_rent , 
                nvl(to_number(replace ( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Purchase Price' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_purchase_price,
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Purchase Price' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_purchase_price ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Zestimate' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_zestimate , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Zestimate' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_zestimate ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Val' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_hc_value , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Val' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_hc_value ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_avg_avm , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_avg_avm ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Z Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_z_rent , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Z Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_z_rent ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_hc_rent , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_hc_rent ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_avg_avm_rent ,
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_avg_avm_rent ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'AMI' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_ami , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'AMI' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_ami , 
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Sqft' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_sqft , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Sqft' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_sqft , 
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Lot Size' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_lot_size , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Lot Size' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_lot_size ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Beds' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_beds , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Beds' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_beds , 
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Baths' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_baths , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Baths' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_baths ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Yr Blt' 
                       AND    is_current = true), ',', ''), 4 , 0), 0) AS filt_min_year_built , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Yr Blt' 
                       AND    is_current = true), ',', ''), 4 , 0), 9999) AS filt_max_year_built ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Max Bid/List Price' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_max_bid_list_price ,
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Max Bid/List Price' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_min_min_bid_list_price ,
                nvl( to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Garage Spots' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_garage_spots ,
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Garage Spots' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_garage_spots ,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Pool' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_pool , 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Pool' 
                       AND    is_current = true), ',', '') , 10 , 2), 99999999 )AS filt_max_pool ,
                'ASSUMPTIONS - ONE OFF'                                         AS source_name , 
                -- @TaskKey                                                        AS etl_task_key , 
                convert_timezone('UTC', CURRENT_TIMESTAMP)::timestamp_ntz       AS etl_inserted_date ,
                CURRENT_USER                                                    AS etl_inserted_by ,
                true                                                            AS is_current 
FROM            one_off.deal_upload l 
LEFT JOIN       google.clean_address c 
ON              upper(c.original_address) = upper(concat(replace(l.address, ' ', '-'), '-', l.city, '-', l.state_code, '-', l.zip)) 
LEFT JOIN       admin.hoa hoa 
ON              hoa.frequency = l.hoa_frequency 
LEFT JOIN       admin.state st 
ON              upper(st.state_code) = upper(l.state_code) 
LEFT JOIN       admin.zip_code_ami ami 
ON              ami.zip_code = l.zip 
LEFT JOIN       admin.rehab_matrix rehab 
ON              rehab.year_built = l.year_built 
LEFT JOIN       admin.county_tax ct 
ON              trim(upper(ct.county)) = trim(upper(concat(replace(c.county, 'County', c.state_code))))
LEFT JOIN       housecanary.census cen 
ON              upper(concat(l.address, ' ', l.city, ' ', l.state_code, ' ', l.zip)) = upper(cen.address_full)
LEFT JOIN       admin.census ca 
ON              ca.full_tract = cen.tract 
LEFT JOIN       admin.msa m 
ON              upper(m.msa) = upper(ami.msa) 
LEFT JOIN       housecanary.flood flood 
ON              upper(flood.address_full) = upper(concat(l.address, ' ', l.city, ' ', l.state_code, ' ', l.zip))
LEFT JOIN       admin.flood_insurance af 
ON              flood.zone = af.flood_zone 
WHERE           1=1
-- AND             l.etl_inserted_date >= '@CDCMinDate' 
AND             l.is_current = true 
AND             c.is_processed = true 

UNION 

SELECT DISTINCT c.original_address                                                                                                                             AS original_address ,
                upper(concat(replace(l.address_1, ' ', '-'), '-', ifnull(nvl(l.address_2, ''), ''), replace(l.city, ' ', '-'), '-', l.state_code, '-', l.zip)) AS formatted_address, 
                nvl(COALESCE(c.formatted_address, concat(l.address_1, nvl(l.address_2, ''), ',', ' ', l.city, ', ', l.state_code, ', ', l.zip)), 'UNKNOWN')    AS address,
                st.tax_rate / 100                                                                                                                              AS state_tax_rate,
                st.insurance_rate                                                                                                                              AS state_insurance_rate,
                st.gross_yield                                                                                                                                 AS state_gross_yield,
                ct.county                                                                                                                                      AS county,
                to_number(trim(ct.avg_rate, '%') / 100, 18, 4)                                                                                                 AS county_avg,
                ami.msa                                                                                                                                        AS ami_msa,
                ami.geography                                                                                                                                  AS ami_geography,
                ami.gini                                                                                                                                       AS ami_gini,
                ami.median_income_households                                                                                                                   AS ami_median_income_households,
                ami.zillow_rent                                                                                                                                AS ami_zillow_rent,
                ami.include_zip                                                                                                                                AS ami_include_zip_ind,
                rehab.mls_psf                                                                                                                                  AS rehab_mls_psf,
                rehab.auction_psf                                                                                                                              AS rehab_auction_psf,
                hoa.multiplier                                                                                                                                 AS hoa_multiplier,
                af.flood_insurance_rate                                                                                                                        AS flood_insurance_rate,
                ca._2019_est_tract_median_family_income                                                                                                        AS est_tract_median_family_income,
                to_number(trim(nvl(county_avg, state_tax_rate), '%') / 100, 18, 4)                                                                             AS est_tax_rate,
                to_number(ltrim(m.rate, '$'), 8, 4)                                                                                                            AS msa_rate,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Rehab Fee:' 
                                AND             is_current = true), '%') / 100, 8, 4) AS rehab_fee,
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Annual Vacanct Utilities' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS annual_vacant_utilities,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Expense - Flip' 
                                AND             is_current = true), '%') / 100, 8, 4) AS interest_expense_flip,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Expense - Rent' 
                                AND             is_current = true), '%') / 100, 8, 4) AS interest_expense_rent,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Required Ann Flip Return' 
                                AND             is_current = true), '%') / 100, 8, 4) AS required_ann_flip_return,
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Required Flip Profit' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS required_flip_profit,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Max Offer to List' 
                                AND             is_current = true), '%') / 100, 8, 4) AS max_offer_to_list,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Expense Growth' 
                                AND             is_current = true), '%') / 100, 8, 4) AS expense_growth,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Rent Growth' 
                                AND             is_current = true), '%') / 100, 8, 4) AS rent_growth,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Projected HPA' 
                                AND             is_current = true), '%') / 100, 8, 4) AS projected_hpa,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Rate Spread' 
                                AND             is_current = true), '%') / 100, 8, 4) AS interest_rate_spread,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Vacancy' 
                                AND             is_current = true), '%') / 100, 8, 4) AS vacancy, 
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Bad Debt' 
                                AND             is_current = true), '%') / 100, 8, 4) AS bad_debt,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Prop Mgmt' 
                                AND             is_current = true), '%') / 100, 8, 4) AS prop_mgmt,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Lease Fee' 
                                AND             is_current = true), '%') / 100, 8, 4) AS lease_fee,
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'R&M' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS r_m, 
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Capex' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS capex,
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Turn' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS turn,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'LTV' 
                                AND             use_type = 'Underwriting Assumptions' 
                                AND             is_current = true), '%') / 100, 8, 4) AS ltv_underwriting,
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Initial Vac' 
                                AND             is_current = true) AS initial_vac, 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Hold' 
                                AND             is_current = true) AS hold, 
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Cap' 
                                AND             is_current = true), '%') / 100, 8, 4) AS exit_cap,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Zillow Premium' 
                                AND             is_current = true), '%') / 100, 8, 4) AS zillow_premium,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'HC:Z Rent Basis' 
                                AND             is_current = true), '%') / 100, 8, 4) AS hc_z_rent_basis,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Req Cap Rate' 
                                AND             is_current = true), '%') / 100, 8, 4) AS req_cap_rate,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Req Discount' 
                                AND             is_current = true), '%') / 100, 8, 4) AS req_discount,
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'M & T' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS m_t, 
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Costs - Flip' 
                                AND             is_current = true), '%') / 100, 8, 4) AS exit_costs_flip,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Costs - Rent' 
                                AND             is_current = true), '%') / 100, 8, 4) AS exit_costs_rent,
                to_boolean 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'BD Reserve' 
                                AND             is_current = true) AS bd_reserve, 
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Auction' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS auction,
                to_number(replace(ltrim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Traditional' 
                                AND             is_current = true), '$'), ',', ''), 8, 2) AS traditional,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'LTV' 
                                AND             use_type = 'Securitization Assumptions' 
                                AND             is_current = true), '%') / 100, 8, 4) AS ltv_securitization,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Rate' 
                                AND             is_current = true), '%') / 100, 8, 4) AS interest_rate,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Loan Fees' 
                                AND             is_current = true), '%') / 100, 8, 4) AS loan_fees,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Initial Loan Date' 
                                AND             is_current = true), '%') / 100, 8, 4) AS initial_loan_date,
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Pre-Secur Period' 
                                AND             is_current = true) AS pre_secur_period, 
                to_number 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'I/O Period (mths)' 
                                AND             is_current = true) AS i_o_period_mnths, 
                to_number 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Amortization (mths)' 
                                AND             is_current = true) AS amortization_mths, 
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Year Built >= 2000' 
                                AND             is_current = true), '%') / 100, 8, 4) AS year_built_after_2000,
                to_number(trim( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Year Built <2000' 
                                AND             is_current = true), '%') / 100, 8, 4) AS year_built_before_2000,
                to_number 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Value' 
                                AND             is_current = true) AS exit_value, 
                to_number 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'DOM Flip' 
                                AND             is_current = true) AS dom_flip, 
                to_number 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'DOM Rent' 
                                AND             is_current = true) AS dom_rent, 
                nvl(to_number(replace ( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Purchase Price' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_purchase_price,
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Purchase Price' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_purchase_price,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Zestimate' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_zestimate, 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Zestimate' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_zestimate,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Val' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_hc_value, 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Val' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_hc_value,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_avg_avm, 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_avg_avm,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Z Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_z_rent, 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Z Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_z_rent,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_hc_rent, 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_hc_rent,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_avg_avm_rent, 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM Rent' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_avg_avm_rent,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'AMI' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_ami, 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'AMI' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_ami, 
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Sqft' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_sqft, 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Sqft' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_sqft, 
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Lot Size' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_lot_size, 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Lot Size' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_lot_size,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Beds' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_beds, 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Beds' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_beds, 
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Baths' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_baths, 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Baths' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_baths, 
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Yr Blt' 
                       AND    is_current = true), ',', ''), 4 , 0), 0) AS filt_min_year_built, 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Yr Blt' 
                       AND    is_current = true), ',', ''), 4 , 0), 9999) AS filt_max_year_built, 
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Max Bid/List Price' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_max_bid_list_price,
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Max Bid/List Price' 
                       AND    is_current = true), ',', ''), 10 , 2),99999999) AS filt_min_min_bid_list_price,
                nvl( to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Garage Spots' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_garage_spots, 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Garage Spots' 
                       AND    is_current = true), ',', ''), 10 , 2), 99999999) AS filt_max_garage_spots,
                nvl(to_number(replace( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Pool' 
                       AND    is_current = true), ',', ''), 10 , 2), 0) AS filt_min_pool, 
                nvl(to_number(replace( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Pool' 
                       AND    is_current = true), ',', '') , 10 , 2), 99999999 )AS filt_max_pool, 
                l.source_name                                                   AS source_name, 
                -- @TaskKey                                                        AS etl_task_key, 
                convert_timezone('UTC', CURRENT_TIMESTAMP)::timestamp_ntz       AS etl_inserted_date,
                CURRENT_USER                                                    AS etl_inserted_by,
                true                                                            AS is_current 
FROM            dv_stage.vw_swift l 
LEFT JOIN       google.clean_address c 
ON              trim(upper(c.original_address)) = trim(upper(concat(replace(l.address_1, ' ', '-'), '-', nvl(l.address_2, ''), l.city, '-', l.state_code, '-', l.zip))) 
LEFT JOIN       admin.hoa hoa 
ON              hoa.frequency = l.hoa_frequency 
LEFT JOIN       admin.state st 
ON              upper(st.state_code) = upper(l.state_code) 
LEFT JOIN       admin.zip_code_ami ami 
ON              ami.zip_code = l.zip 
LEFT JOIN       admin.rehab_matrix rehab 
ON              rehab.year_built = l.year_built 
LEFT JOIN       admin.county_tax ct 
ON              trim(upper(ct.county)) = trim(upper(concat(replace(c.county, 'County', c.state_code))))
LEFT JOIN       housecanary.census cen 
ON              upper(concat(l.address_1, ' ', l.city, ' ', l.state_code, ' ', l.zip)) = upper(cen.address_full)
LEFT JOIN       admin.census ca 
ON              ca.full_tract = cen.tract 
LEFT JOIN       admin.msa m 
ON              upper(m.msa) = upper(ami.msa) 
LEFT JOIN       housecanary.flood flood 
ON              upper(flood.address_full) = upper(concat(l.address_1, ' ', nvl(l.address_2, ''), l.city, ' ', l.state_code, ' ', l.zip))
LEFT JOIN       admin.flood_insurance af 
ON              flood.zone = af.flood_zone 
WHERE           1=1
-- AND             l.etl_inserted_date >= '@CDCMinDate' 
AND             l.is_current = true 
AND             c.is_processed = true
;