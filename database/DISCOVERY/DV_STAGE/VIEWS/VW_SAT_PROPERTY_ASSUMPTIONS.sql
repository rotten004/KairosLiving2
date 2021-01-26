/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_property_assumptions 
AS
SELECT DISTINCT COALESCE(c.original_address, l.id)                                         AS original_address ,
                UPPER(REPLACE(TRIM(REPLACE(COALESCE(c.original_address, c.formatted_address, CONCAT(l.address, ', ', l.city, ', ', l.state, ' ', l.zip), 'UNKNOWN'), ',', '')), ' ', '-')) AS formatted_address , 
                COALESCE(c.formatted_address, CONCAT(l.address, ' ' ), 'UNKNOWN')          AS address ,
                st.tax_rate / 100                                                          AS state_tax_rate ,
                st.insurance_rate                                                          AS state_insurance_rate ,
                st.gross_yield                                                             AS state_gross_yield ,
                ct.county                                                                  AS county ,
                TO_NUMBER(TRIM(ct.avg_rate, '%') / 100, 18, 4)                             AS county_avg ,
                ami.msa                                                                    AS ami_msa ,
                ami.geography                                                              AS ami_geography ,
                ami.gini                                                                   AS ami_gini ,
                ami.median_income_households                                               AS ami_median_income_households ,
                ami.zillow_rent                                                            AS ami_zillow_rent ,
                ami.include_zip                                                            AS ami_include_zip_ind ,
                rehab.mls_psf                                                              AS rehab_mls_psf ,
                rehab.auction_psf                                                          AS rehab_auction_psf ,
                hoa.multiplier                                                             AS hoa_multiplier ,
                flood.flood_insurance_rate                                                 AS flood_insurance_rate ,
                ca._2019_est_tract_median_family_income                                    AS est_tract_median_family_income ,
                TO_NUMBER(TRIM(Nvl(county_avg, state_tax_rate), '%') / 100, 18, 4)         AS est_tax_rate ,
                TO_NUMBER(TRIM(m.rate, '$'), 8, 4)                                        AS msa_rate ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Rehab Fee:' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS rehab_fee ,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Annual Vacanct Utilities' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS annual_vacant_utilities ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Expense - Flip' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS interest_expense_flip ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Expense - Rent' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS interest_expense_rent ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Required Ann Flip Return' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS required_ann_flip_return ,
                TO_NUMBER( REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Required Flip Profit' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS required_flip_profit ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Max Offer to List' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS max_offer_to_list ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Expense Growth' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS expense_growth ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Rent Growth' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS rent_growth ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Projected HPA' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS projected_hpa ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Rate Spread' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS interest_rate_spread ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Vacancy' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS vacancy ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Bad Debt' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS bad_debt ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Prop Mgmt' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS prop_mgmt ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Lease Fee' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS lease_fee ,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'R&M' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS r_m ,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Capex' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS capex ,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Turn' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS turn,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'LTV' 
                                AND             use_type = 'Underwriting Assumptions' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS ltv_underwriting ,
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Initial Vac' 
                                AND             is_current = TRUE) AS initial_vac , 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Hold' 
                                AND             is_current = TRUE) AS hold , 
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Cap' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS exit_cap ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Zillow Premium' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS zillow_premium ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'HC:Z Rent Basis' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS hc_z_rent_basis ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Req Cap Rate' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS req_cap_rate ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Req Discount' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS req_discount ,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'M & T' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS m_t, 
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Costs - Flip' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS exit_costs_flip ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Costs - Rent' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS exit_costs_rent ,
                to_boolean 
                ( 
                                select distinct assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'BD Reserve' 
                                AND             is_current = TRUE) AS bd_reserve , 
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Auction' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS auction ,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Traditional' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS traditional ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'LTV' 
                                AND             use_type = 'Securitization Assumptions' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS ltv_securitization ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Rate' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS interest_rate ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Loan Fees' 
                                AND             is_current = TRUE), '%'), 8, 4) AS loan_fees , 
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Initial Loan Date' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS initial_loan_date ,
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Pre-Secur Period' 
                                AND             is_current = TRUE) AS pre_secur_period , 
                TO_NUMBER 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'I/O Period (mths)' 
                                AND             is_current = TRUE) AS i_o_period_mnths , 
                TO_NUMBER 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Amortization (mths)' 
                                AND             is_current = TRUE) AS amortization_mths , 
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Year Built >= 2000' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS year_built_after_2000 ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Year Built <2000' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS year_built_before_2000 ,
                TO_NUMBER 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Value' 
                                AND             is_current = TRUE) AS exit_value , 
                TO_NUMBER 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'DOM Flip' 
                                AND             is_current = TRUE) AS dom_flip , 
                TO_NUMBER 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'DOM Rent' 
                                AND             is_current = TRUE) AS dom_rent , 
                nvl(TO_NUMBER(REPLACE ( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Purchase Price' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_purchase_price ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Purchase Price' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_purchase_price ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Zestimate' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_zestimate , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Zestimate' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_zestimate ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Val' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_hc_value , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Val' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_hc_value ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_avg_avm , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_avg_avm ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Z Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_z_rent , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Z Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_z_rent ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_hc_rent , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_hc_rent ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_avg_avm_rent ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_avg_avm_rent,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'AMI' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_ami , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'AMI' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_ami , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Sqft' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_sqft , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Sqft' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_sqft , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Lot Size' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_lot_size , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Lot Size' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_lot_size ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Beds' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_beds , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Beds' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_beds , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Baths' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_baths , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Baths' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_baths ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Yr Blt' 
                       AND    is_current = TRUE), ',', ''), 4 , 0), 0) AS filt_min_year_built , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Yr Blt' 
                       AND    is_current = TRUE), ',', ''), 4 , 0), 9999) AS filt_max_year_built ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Max Bid/List Price' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_max_bid_list_price ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Max Bid/List Price' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_min_min_bid_list_price ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Garage Spots' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_garage_spots ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Garage Spots' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_garage_spots,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Pool' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_pool , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Pool' 
                       AND    is_current = TRUE), ',', '') , 10 , 2), 99999999 )AS filt_max_pool ,
                'ASSUMPTIONS - LEAD FEED'                                       AS source_name , 
                CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::timestamp_ntz       AS etl_inserted_date ,
                CURRENT_USER                                                    AS etl_inserted_by ,
                TRUE                                                            AS is_current 
FROM  housecanary.lead_feed        AS l 
LEFT JOIN admin.hoa                AS hoa   ON hoa.frequency = l.hoa_frequency 
LEFT JOIN admin.state              AS st    ON st.state_code = l.state 
LEFT JOIN admin.zip_code_ami       AS ami   ON ami.zip_code = l.zip 
LEFT JOIN admin.rehab_matrix       AS rehab ON rehab.year_built = l.year_built 
LEFT JOIN admin.flood_insurance    AS flood ON flood.flood_zone = l.flood_zone 
LEFT JOIN admin.county_tax         AS ct    ON UPPER(ct.county) = UPPER(CONCAT(l.county, ' ', l.state)) 
LEFT JOIN google.clean_address     AS c     ON UPPER(c.original_address) = UPPER(l.id) AND c.is_processed = TRUE 
LEFT JOIN housecanary.census       AS cen   ON UPPER(REPLACE(l.id, '-', ' ')) = UPPER(REPLACE(cen.address_full, '/', ' ')) 
LEFT JOIN admin.census             AS ca    ON ca.full_tract = cen.tract 
LEFT JOIN admin.msa                AS m     ON UPPER(m.msa) = UPPER(ami.msa) 
WHERE l.is_current = TRUE 
QUALIFY ROW_NUMBER() OVER(PARTITION BY original_address ORDER BY est_tract_median_family_income) = 1

UNION 

SELECT DISTINCT c.original_address,
                UPPER(REPLACE(TRIM(REPLACE(COALESCE(c.formatted_address, CONCAT(l.address, '-', l.city, '-', l.state_code, '-', l.zip), 'UNKNOWN'), ',', '')), ' ', '-')) AS formatted_address, 
                COALESCE(c.formatted_address, CONCAT(l.address, ', ', l.city, ', ', l.state_code, ', ', l.zip), 'UNKNOWN')    AS address ,
                st.tax_rate / 100                AS state_tax_rate ,
                st.insurance_rate                AS state_insurance_rate ,
                st.gross_yield                   AS state_gross_yield ,
                ct.county                        AS county ,
                TO_NUMBER(TRIM(ct.avg_rate, '%') / 100, 18, 4) AS county_avg ,
                ami.msa                          AS ami_msa ,
                ami.geography                    AS ami_geography ,
                ami.gini                         AS ami_gini ,
                ami.median_income_households     AS ami_median_income_households ,
                ami.zillow_rent                  AS ami_zillow_rent ,
                ami.include_zip                  AS ami_include_zip_ind ,
                rehab.mls_psf                    AS rehab_mls_psf ,
                rehab.auction_psf                AS rehab_auction_psf ,
                hoa.multiplier                   AS hoa_multiplier ,
                af.flood_insurance_rate          AS flood_insurance_rate ,
                ca._2019_est_tract_median_family_income                                           AS est_tract_median_family_income ,
                TO_NUMBER(TRIM(nvl(county_avg, state_tax_rate), '%') / 100, 18, 4)                AS est_tax_rate ,
                TO_NUMBER(TRIM(m.rate, '$'), 8, 4)                                               AS msa_rate ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Rehab Fee:' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS rehab_fee,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Annual Vacanct Utilities' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS annual_vacant_utilities ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Expense - Flip' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS interest_expense_flip ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Expense - Rent' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS interest_expense_rent ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Required Ann Flip Return' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS required_ann_flip_return ,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Required Flip Profit' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS required_flip_profit ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Max Offer to List' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS max_offer_to_list ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Expense Growth' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS expense_growth ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Rent Growth' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS rent_growth ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Projected HPA' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS projected_hpa ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Rate Spread' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS interest_rate_spread ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Vacancy' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS vacancy ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Bad Debt' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS bad_debt ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Prop Mgmt' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS prop_mgmt ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Lease Fee' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS lease_fee ,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'R&M' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS r_m ,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Capex' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS capex ,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Turn' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS turn ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'LTV' 
                                AND             use_type = 'Underwriting Assumptions' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS ltv_underwriting ,
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Initial Vac' 
                                AND             is_current = TRUE) AS initial_vac , 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Hold' 
                                AND             is_current = TRUE) AS hold , 
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Cap' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS exit_cap ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Zillow Premium' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS zillow_premium ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'HC:Z Rent Basis' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS hc_z_rent_basis ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Req Cap Rate' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS req_cap_rate ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Req Discount' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS req_discount ,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'M & T' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS m_t ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Costs - Flip' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS exit_costs_flip ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Costs - Rent' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS exit_costs_rent ,
                to_boolean 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'BD Reserve' 
                                AND             is_current = TRUE) AS bd_reserve , 
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Auction' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS auction ,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Traditional' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS traditional ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'LTV' 
                                AND             use_type = 'Securitization Assumptions' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS ltv_securitization,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Rate' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS interest_rate ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Loan Fees' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS loan_fees ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Initial Loan Date' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS initial_loan_date ,
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Pre-Secur Period' 
                                AND             is_current = TRUE) AS pre_secur_period , 
                TO_NUMBER 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'I/O Period (mths)' 
                                AND             is_current = TRUE) AS i_o_period_mnths , 
                TO_NUMBER 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Amortization (mths)' 
                                AND             is_current = TRUE) AS amortization_mths , 
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Year Built >= 2000' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS year_built_after_2000 ,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Year Built <2000' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS year_built_before_2000 ,
                TO_NUMBER 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Value' 
                                AND             is_current = TRUE) AS exit_value , 
                TO_NUMBER 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'DOM Flip' 
                                AND             is_current = TRUE) AS dom_flip , 
                TO_NUMBER 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'DOM Rent' 
                                AND             is_current = TRUE) AS dom_rent , 
                nvl(TO_NUMBER(REPLACE ( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Purchase Price' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_purchase_price,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Purchase Price' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_purchase_price ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Zestimate' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_zestimate , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Zestimate' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_zestimate ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Val' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_hc_value , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Val' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_hc_value ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_avg_avm , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_avg_avm ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Z Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_z_rent , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Z Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_z_rent ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_hc_rent , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_hc_rent ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_avg_avm_rent ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_avg_avm_rent ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'AMI' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_ami , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'AMI' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_ami , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Sqft' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_sqft , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Sqft' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_sqft , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Lot Size' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_lot_size , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Lot Size' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_lot_size ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Beds' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_beds , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Beds' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_beds , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Baths' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_baths , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Baths' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_baths ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Yr Blt' 
                       AND    is_current = TRUE), ',', ''), 4 , 0), 0) AS filt_min_year_built , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Yr Blt' 
                       AND    is_current = TRUE), ',', ''), 4 , 0), 9999) AS filt_max_year_built ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Max Bid/List Price' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_max_bid_list_price ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Max Bid/List Price' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_min_min_bid_list_price ,
                nvl( TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Garage Spots' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_garage_spots ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Garage Spots' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_garage_spots ,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Pool' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_pool , 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Pool' 
                       AND    is_current = TRUE), ',', '') , 10 , 2), 99999999 )AS filt_max_pool ,
                'ASSUMPTIONS - ONE OFF'                                         AS source_name , 
                -- @TaskKey                                                        AS etl_task_key , 
                CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::timestamp_ntz       AS etl_inserted_date ,
                CURRENT_USER                                                    AS etl_inserted_by ,
                TRUE                                                            AS is_current 
FROM one_off.deal_upload                  AS l 
LEFT JOIN google.clean_address            AS c     ON UPPER(c.original_address) = UPPER(CONCAT(REPLACE(l.address, ' ', '-'), '-', l.city, '-', l.state_code, '-', l.zip)) AND c.is_processed = TRUE 
LEFT JOIN admin.hoa                       AS hoa   ON hoa.frequency = l.hoa_frequency 
LEFT JOIN admin.state                     AS st    ON UPPER(st.state_code) = UPPER(l.state_code) 
LEFT JOIN admin.zip_code_ami              AS ami   ON ami.zip_code = l.zip 
LEFT JOIN admin.rehab_matrix              AS rehab ON rehab.year_built = l.year_built 
LEFT JOIN admin.county_tax                AS ct    ON TRIM(UPPER(ct.county)) = TRIM(UPPER(CONCAT(REPLACE(c.county, 'County', c.state_code))))
LEFT JOIN housecanary.census              AS cen   ON UPPER(CONCAT(l.address, ' ', l.city, ' ', l.state_code, ' ', l.zip)) = UPPER(cen.address_full)
LEFT JOIN admin.census                    AS ca    ON ca.full_tract = cen.tract 
LEFT JOIN admin.msa                       AS m     ON UPPER(m.msa) = UPPER(ami.msa) 
LEFT JOIN housecanary.flood               AS flood ON UPPER(flood.address_full) = UPPER(CONCAT(l.address, ' ', l.city, ' ', l.state_code, ' ', l.zip))
LEFT JOIN admin.flood_insurance           AS af    ON flood.zone = af.flood_zone 
WHERE l.is_current = TRUE 

UNION 

SELECT DISTINCT c.original_address,
                UPPER(CONCAT(REPLACE(l.address_1, ' ', '-'), '-', IFNULL(l.address_2, ''), REPLACE(l.city, ' ', '-'), '-', l.state_code, '-', l.zip))     AS formatted_address, 
                COALESCE(c.formatted_address, CONCAT(l.address_1, nvl(l.address_2, ''), ',', ' ', l.city, ', ', l.state_code, ', ', l.zip), 'UNKNOWN')    AS address,
                st.tax_rate / 100                                                   AS state_tax_rate,
                st.insurance_rate                                                   AS state_insurance_rate,
                st.gross_yield   AS state_gross_yield,
                ct.county        AS county,
                TO_NUMBER(TRIM(ct.avg_rate, '%') / 100, 18, 4)                      AS county_avg,
                ami.msa          AS ami_msa,
                ami.geography    AS ami_geography,
                ami.gini         AS ami_gini,
                ami.median_income_households                                        AS ami_median_income_households,
                ami.zillow_rent  AS ami_zillow_rent,
                ami.include_zip  AS ami_include_zip_ind,
                rehab.mls_psf    AS rehab_mls_psf,
                rehab.auction_psf                                                   AS rehab_auction_psf,
                hoa.multiplier   AS hoa_multiplier,
                af.flood_insurance_rate                                             AS flood_insurance_rate,
                ca._2019_est_tract_median_family_income                             AS est_tract_median_family_income,
                TO_NUMBER(TRIM(nvl(county_avg, state_tax_rate), '%') / 100, 18, 4)  AS est_tax_rate,
                TO_NUMBER(TRIM(m.rate, '$'), 8, 4)                                  AS msa_rate,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Rehab Fee:' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS rehab_fee,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Annual Vacanct Utilities' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS annual_vacant_utilities,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Expense - Flip' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS interest_expense_flip,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Expense - Rent' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS interest_expense_rent,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Required Ann Flip Return' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS required_ann_flip_return,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Required Flip Profit' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS required_flip_profit,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Max Offer to List' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS max_offer_to_list,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Expense Growth' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS expense_growth,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Rent Growth' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS rent_growth,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Projected HPA' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS projected_hpa,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Rate Spread' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS interest_rate_spread,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Vacancy' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS vacancy, 
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Bad Debt' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS bad_debt,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Prop Mgmt' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS prop_mgmt,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Lease Fee' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS lease_fee,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'R&M' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS r_m, 
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Capex' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS capex,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Turn' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS turn,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'LTV' 
                                AND             use_type = 'Underwriting Assumptions' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS ltv_underwriting,
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Initial Vac' 
                                AND             is_current = TRUE) AS initial_vac, 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Hold' 
                                AND             is_current = TRUE) AS hold, 
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Cap' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS exit_cap,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Zillow Premium' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS zillow_premium,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'HC:Z Rent Basis' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS hc_z_rent_basis,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Req Cap Rate' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS req_cap_rate,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Req Discount' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS req_discount,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'M & T' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS m_t, 
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Costs - Flip' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS exit_costs_flip,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Costs - Rent' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS exit_costs_rent,
                to_boolean 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'BD Reserve' 
                                AND             is_current = TRUE) AS bd_reserve, 
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Auction' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS auction,
                TO_NUMBER(REPLACE(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Traditional' 
                                AND             is_current = TRUE), '$'), ',', ''), 8, 2) AS traditional,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'LTV' 
                                AND             use_type = 'Securitization Assumptions' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS ltv_securitization,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Interest Rate' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS interest_rate,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Loan Fees' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS loan_fees,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Initial Loan Date' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS initial_loan_date,
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Pre-Secur Period' 
                                AND             is_current = TRUE) AS pre_secur_period, 
                TO_NUMBER 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'I/O Period (mths)' 
                                AND             is_current = TRUE) AS i_o_period_mnths, 
                TO_NUMBER 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Amortization (mths)' 
                                AND             is_current = TRUE) AS amortization_mths, 
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Year Built >= 2000' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS year_built_after_2000,
                TO_NUMBER(TRIM( 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Year Built <2000' 
                                AND             is_current = TRUE), '%') / 100, 8, 4) AS year_built_before_2000,
                TO_NUMBER 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'Exit Value' 
                                AND             is_current = TRUE) AS exit_value, 
                TO_NUMBER 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'DOM Flip' 
                                AND             is_current = TRUE) AS dom_flip, 
                TO_NUMBER 
                ( 
                                SELECT DISTINCT assumption_value 
                                FROM            admin.global_assumptions 
                                WHERE           assumption = 'DOM Rent' 
                                AND             is_current = TRUE) AS dom_rent, 
                nvl(TO_NUMBER(REPLACE ( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Purchase Price' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_purchase_price,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Purchase Price' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_purchase_price,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Zestimate' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_zestimate, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Zestimate' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_zestimate,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Val' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_hc_value, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Val' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_hc_value,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_avg_avm, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_avg_avm,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Z Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_z_rent, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Z Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_z_rent,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_hc_rent, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'HC Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_hc_rent,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_avg_avm_rent, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Avg AVM Rent' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_avg_avm_rent,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'AMI' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_ami, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'AMI' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_ami, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Sqft' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_sqft, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Sqft' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_sqft, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Lot Size' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_lot_size, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Lot Size' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_lot_size,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Beds' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_beds, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Beds' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_beds, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Baths' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_baths, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Baths' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_baths, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Yr Blt' 
                       AND    is_current = TRUE), ',', ''), 4 , 0), 0) AS filt_min_year_built, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Yr Blt' 
                       AND    is_current = TRUE), ',', ''), 4 , 0), 9999) AS filt_max_year_built, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Max Bid/List Price' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_max_bid_list_price,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Max Bid/List Price' 
                       AND    is_current = TRUE), ',', ''), 10 , 2),99999999) AS filt_min_min_bid_list_price,
                nvl( TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Garage Spots' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_garage_spots, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Garage Spots' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 99999999) AS filt_max_garage_spots,
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT min 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Pool' 
                       AND    is_current = TRUE), ',', ''), 10 , 2), 0) AS filt_min_pool, 
                nvl(TO_NUMBER(REPLACE( 
                ( 
                       SELECT max 
                       FROM   admin.filter_criteria 
                       WHERE  metric = 'Pool' 
                       AND    is_current = TRUE), ',', '') , 10 , 2), 99999999 )AS filt_max_pool, 
                l.source_name                                                   AS source_name, 
                -- @TaskKey                                                        AS etl_task_key, 
                CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::timestamp_ntz       AS etl_inserted_date,
                CURRENT_USER                                                    AS etl_inserted_by,
                TRUE                                                            AS is_current 
FROM vw_swift                      AS l 
LEFT JOIN google.clean_address     AS c     ON TRIM(UPPER(c.original_address)) = TRIM(UPPER(CONCAT(REPLACE(l.address_1, ' ', '-'), '-', nvl(l.address_2, ''), l.city, '-', l.state_code, '-', l.zip))) AND c.is_processed = TRUE
LEFT JOIN admin.hoa                AS hoa   ON hoa.frequency = l.hoa_frequency 
LEFT JOIN admin.state              AS st    ON UPPER(st.state_code) = UPPER(l.state_code) 
LEFT JOIN admin.zip_code_ami       AS ami   ON ami.zip_code = l.zip 
LEFT JOIN admin.rehab_matrix       AS rehab ON rehab.year_built = l.year_built 
LEFT JOIN admin.county_tax         AS ct    ON TRIM(UPPER(ct.county)) = TRIM(UPPER(CONCAT(REPLACE(c.county, 'County', c.state_code))))
LEFT JOIN housecanary.census       AS cen   ON UPPER(CONCAT(l.address_1, ' ', l.city, ' ', l.state_code, ' ', l.zip)) = UPPER(cen.address_full)
LEFT JOIN admin.census             AS ca    ON ca.full_tract = cen.tract 
LEFT JOIN admin.msa                AS m     ON UPPER(m.msa) = UPPER(ami.msa) 
LEFT JOIN housecanary.flood        AS flood ON UPPER(flood.address_full) = UPPER(CONCAT(l.address_1, ' ', nvl(l.address_2, ''), l.city, ' ', l.state_code, ' ', l.zip))
LEFT JOIN admin.flood_insurance    AS af    ON flood.zone = af.flood_zone 
WHERE l.is_current = TRUE           
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_sat_property_assumptions 