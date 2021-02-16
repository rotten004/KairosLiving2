/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_property_assumptions AS
WITH assumes AS (
    SELECT DISTINCT 
        assumption                                          AS catg
        ,use_type                                           AS utyp
        ,assumption_value                                   AS rval
        ,trim(assumption_value, '%')                        AS pval
        ,replace(ltrim(assumption_value, '$'), ',', '')     AS dval
    FROM admin.global_assumptions 
    WHERE is_current = true
) 
,leads AS (
    SELECT --HOUSECANARY
        c.formatted_address_id
        ,c.formatted_address
        ,l.hoa_frequency
        ,c.zip 
        ,l.year_built
        ,c.state_code
        ,TRIM(UPPER(CONCAT(l.county, ' ', l.state)))        AS county_code
        ,l.flood_zone
        ,l.etl_inserted_date
    FROM google.clean_address       AS c 
    JOIN housecanary.lead_feed      AS l    ON l.id = c.original_address_id AND l.is_current = true

    UNION ALL

    SELECT --DEAL UPLOAD
        C.FORMATTED_ADDRESS_ID 
        ,C.FORMATTED_ADDRESS
        ,L.HOA_FREQUENCY
        ,C.ZIP
        ,L.YEAR_BUILT
        ,C.STATE_CODE
        ,TRIM(UPPER(CONCAT(REPLACE(C.county, 'County', c.state_code)))) AS COUNTY_CODE
        ,FLOOD.ZONE                                                     AS FLOOD_ZONE
        ,L.ETL_INSERTED_DATE
    FROM GOOGLE.CLEAN_ADDRESS   AS C
    JOIN ONE_OFF.DEAL_UPLOAD    AS L     ON L.ADDRESS_FULL_ID = C.ORIGINAL_ADDRESS_ID AND L.IS_CURRENT = TRUE 
    LEFT JOIN HOUSECANARY.FLOOD AS FLOOD ON FLOOD.ADDRESS_FULL = FORMATTED_ADDRESS_ID AND FLOOD.IS_CURRENT = TRUE 

    -- UNION ALL

    -- SELECT --SWIFT
    --     c.formatted_address_id
    --     ,c.formatted_address
    --     ,l.hoa_frequency
    --     ,c.zip 
    --     ,l.year_built
    --     ,c.state
        -- ,,TRIM(UPPER(CONCAT(REPLACE(C.COUNTY, 'County', C.STATE_CODE))))		     AS county_code
        --    ,flood.zone as flood_zone
    -- FROM google.clean_address       AS c 
    -- JOIN dv_stage.vw_swift          AS l    ON l.id = c.original_address_id AND l.is_current = true
        -- LEFT JOIN HOUSECANARY.FLOOD 	    AS FLOOD ON FLOOD.ADDRESS_FULL = FORMATTED_ADDRESS_ID AND FLOOD.IS_CURRENT = TRUE 

)
,rd AS (
    SELECT  
        l.formatted_address_id
        ,l.formatted_address
        ,l.hoa_frequency
        ,l.zip 
        ,l.year_built
        ,l.state_code
        ,l.county_code
        ,af.flood_insurance_rate
        ,ca._2019_est_tract_median_family_income    AS est_tract_median_family_income
        ,l.etl_inserted_date
    FROM leads l
    LEFT JOIN admin.flood_insurance     AS af    ON af.flood_zone = l.flood_zone 
    LEFT JOIN housecanary.census  	    AS cen   ON cen.address_full = l.formatted_address_id AND cen.is_current = true 
    LEFT JOIN admin.census              AS ca    ON ca.full_tract = cen.tract 
    QUALIFY ROW_NUMBER() OVER(PARTITION BY formatted_address_id ORDER BY est_tract_median_family_income) = 1
)
SELECT DISTINCT
        RD.FORMATTED_ADDRESS_ID  
        ,RD.FORMATTED_ADDRESS 
        ,ST.TAX_RATE / 100                                                                                             AS STATE_TAX_RATE
        ,ST.INSURANCE_RATE                                                                                             AS STATE_INSURANCE_RATE 
        ,ST.GROSS_YIELD                                                                                                AS STATE_GROSS_YIELD
        ,CT.COUNTY                                                           
        ,TO_NUMBER(TRIM(CT.AVG_RATE, '%') / 100, 18, 4)                                                                AS COUNTY_AVG 
        ,AMI.MSA                                                                                                       AS AMI_MSA
        ,AMI.GEOGRAPHY                                                                                                 AS AMI_GEOGRAPHY
        ,AMI.GINI                                                                                                      AS AMI_GINI 
        ,AMI.MEDIAN_INCOME_HOUSEHOLDS                                                                                  AS AMI_MEDIAN_INCOME_HOUSEHOLDS
        ,AMI.ZILLOW_RENT                                                                                               AS AMI_ZILLOW_RENT 
        ,AMI.INCLUDE_ZIP                                                                                               AS AMI_INCLUDE_ZIP_IND
        ,REHAB.MLS_PSF                                                                                                 AS REHAB_MLS_PSF
        ,REHAB.AUCTION_PSF                                                                                             AS REHAB_AUCTION_PSF
        ,HOA.MULTIPLIER                                                                                                AS HOA_MULTIPLIER
        ,RD.FLOOD_INSURANCE_RATE
        ,RD.EST_TRACT_MEDIAN_FAMILY_INCOME
        ,TO_NUMBER(TRIM(NVL(COUNTY_AVG, STATE_TAX_RATE), '%') / 100, 18, 4)                                            AS EST_TAX_RATE
        ,TO_NUMBER(LTRIM(M.RATE, '$'), 8, 4)                                                                           AS MSA_RATE

        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Rehab Fee:') / 100, 8, 4)                                   AS REHAB_FEE
        ,TO_NUMBER((SELECT DVAL FROM ASSUMES WHERE CATG = 'Annual Vacanct Utilities'), 8, 2) 	                     AS ANNUAL_VACANT_UTILITIES 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Interest Expense - Flip') / 100, 8, 4)                      AS INTEREST_EXPENSE_FLIP 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Interest Expense - Rent') / 100, 8, 4)                      AS INTEREST_EXPENSE_RENT 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Required Ann Flip Return') / 100, 8, 4)                     AS REQUIRED_ANN_FLIP_RETURN
        ,TO_NUMBER((SELECT DVAL FROM ASSUMES WHERE CATG = 'Required Flip Profit'), 8, 2)    	                     AS REQUIRED_FLIP_PROFIT 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Max Offer to List') / 100, 8, 4)                            AS MAX_OFFER_TO_LIST
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Expense Growth') / 100, 8, 4)                               AS EXPENSE_GROWTH 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Rent Growth') / 100, 8, 4)                                  AS RENT_GROWTH 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Projected HPA') / 100, 8, 4)                                AS PROJECTED_HPA 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Interest Rate Spread') / 100, 8, 4)                         AS INTEREST_RATE_SPREAD
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Vacancy') / 100, 8, 4)                                      AS VACANCY 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Bad Debt') / 100, 8, 4)                                     AS BAD_DEBT
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Prop Mgmt') / 100, 8, 4)                                    AS PROP_MGMT 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Lease Fee') / 100, 8, 4)                                    AS LEASE_FEE 
        ,TO_NUMBER((SELECT DVAL FROM ASSUMES WHERE CATG = 'R&M'), 8, 2)                                                AS R_M
        ,TO_NUMBER((SELECT DVAL FROM ASSUMES WHERE CATG = 'Capex'), 8, 2)                                              AS CAPEX 
        ,TO_NUMBER((SELECT DVAL FROM ASSUMES WHERE CATG = 'Turn'), 8, 2)                                               AS TURN
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'LTV' AND UTYP = 'Underwriting Assumptions') / 100, 8, 4)    AS LTV_UNDERWRITING 
        ,(SELECT RVAL FROM ASSUMES WHERE CATG = 'Initial Vac')                                                         AS INITIAL_VAC 
        ,(SELECT RVAL FROM ASSUMES WHERE CATG = 'Hold')                                                                AS HOLD 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Exit Cap') / 100, 8, 4)          	                     AS EXIT_CAP
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Zillow Premium') / 100, 8, 4)   	                     AS ZILLOW_PREMIUM
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'HC:Z Rent Basis') / 100, 8, 4)  	                     AS HC_Z_RENT_BASIS 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Req Cap Rate') / 100, 8, 4)     	                     AS REQ_CAP_RATE
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Req Discount') / 100, 8, 4)     	                     AS REQ_DISCOUNT
        ,TO_NUMBER((SELECT DVAL FROM ASSUMES WHERE CATG = 'M & T'), 8, 2)                                              AS M_T
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Exit Costs - Flip') / 100, 8, 4)                            AS EXIT_COSTS_FLIP 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Exit Costs - Rent') / 100, 8, 4)                            AS EXIT_COSTS_RENT
        ,TRY_TO_BOOLEAN(SELECT RVAL FROM ASSUMES WHERE CATG = 'BD Reserve')                                            AS BD_RESERVE 
        ,TO_NUMBER((SELECT DVAL FROM ASSUMES WHERE CATG = 'Auction'), 8, 2)                                            AS AUCTION 
        ,TO_NUMBER((SELECT DVAL FROM ASSUMES WHERE CATG = 'Traditional'), 8, 2)                                        AS TRADITIONAL 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'LTV' AND UTYP = 'Securitization Assumptions') / 100, 8, 4)  AS LTV_SECURITIZATION 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Interest Rate') / 100, 8, 4)                                AS INTEREST_RATE 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Loan Fees'), 8, 4)                                          AS LOAN_FEES 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Initial Loan Date') / 100, 8, 4)                            AS INITIAL_LOAN_DATE 
        ,(SELECT RVAL FROM ASSUMES WHERE CATG = 'Pre-Secur Period')                                                    AS PRE_SECUR_PERIOD 
        ,TO_NUMBER(SELECT RVAL FROM ASSUMES WHERE CATG = 'I/O Period (mths)')                                          AS I_O_PERIOD_MNTHS 
        ,TO_NUMBER(SELECT RVAL FROM ASSUMES WHERE CATG = 'Amortization (mths)')                                        AS AMORTIZATION_MTHS 
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Year Built >= 2000') / 100, 8, 4)                           AS YEAR_BUILT_AFTER_2000
        ,TO_NUMBER((SELECT PVAL FROM ASSUMES WHERE CATG = 'Year Built <2000') / 100, 8, 4)                             AS YEAR_BUILT_BEFORE_2000 
        ,TO_NUMBER(SELECT RVAL FROM ASSUMES WHERE CATG = 'Exit Value')                                                 AS EXIT_VALUE 
        ,TO_NUMBER(SELECT RVAL FROM ASSUMES WHERE CATG = 'DOM Flip')                                                   AS DOM_FLIP 
        ,TO_NUMBER(SELECT RVAL FROM ASSUMES WHERE CATG = 'DOM Rent')                                                   AS DOM_RENT 

        ,NVL(TO_NUMBER(REPLACE((SELECT MIN FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Purchase Price'), ',', ''), 10 , 2), 0)               AS FILT_MIN_PURCHASE_PRICE 
        ,NVL(TO_NUMBER(REPLACE((SELECT MAX FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Purchase Price'), ',', ''), 10 , 2), 99999999)        AS FILT_MAX_PURCHASE_PRICE 
        ,NVL(TO_NUMBER(REPLACE((SELECT MIN FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Zestimate'), ',', ''), 10 , 2), 0)                    AS FILT_MIN_ZESTIMATE 
        ,NVL(TO_NUMBER(REPLACE((SELECT MAX FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Zestimate'), ',', ''), 10 , 2), 99999999)             AS FILT_MAX_ZESTIMATE 
        ,NVL(TO_NUMBER(REPLACE((SELECT MIN FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'HC Val'), ',', ''), 10 , 2), 0)                       AS FILT_MIN_HC_VALUE
        ,NVL(TO_NUMBER(REPLACE((SELECT MAX FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'HC Val'), ',', ''), 10 , 2), 99999999)                AS FILT_MAX_HC_VALUE
        ,NVL(TO_NUMBER(REPLACE((SELECT MIN FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Avg AVM'), ',', ''), 10 , 2), 0)                      AS FILT_MIN_AVG_AVM 
        ,NVL(TO_NUMBER(REPLACE((SELECT MAX FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Avg AVM'), ',', ''), 10 , 2), 99999999)               AS FILT_MAX_AVG_AVM
        ,NVL(TO_NUMBER(REPLACE((SELECT MIN FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Z Rent'), ',', ''), 10 , 2), 0)                       AS FILT_MIN_Z_RENT 
        ,NVL(TO_NUMBER(REPLACE((SELECT MAX FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Z Rent'), ',', ''), 10 , 2), 99999999)                AS FILT_MAX_Z_RENT 
        ,NVL(TO_NUMBER(REPLACE((SELECT MIN FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'HC Rent'), ',', ''), 10 , 2), 0)                      AS FILT_MIN_HC_RENT
        ,NVL(TO_NUMBER(REPLACE((SELECT MAX FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'HC Rent'), ',', ''), 10 , 2), 99999999)               AS FILT_MAX_HC_RENT
        ,NVL(TO_NUMBER(REPLACE((SELECT MIN FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Avg AVM Rent'), ',', ''), 10 , 2), 0)                 AS FILT_MIN_AVG_AVM_RENT
        ,NVL(TO_NUMBER(REPLACE((SELECT MAX FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Avg AVM Rent'), ',', ''), 10 , 2), 99999999)          AS FILT_MAX_AVG_AVM_RENT
        ,NVL(TO_NUMBER(REPLACE((SELECT MIN FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'AMI'), ',', ''), 10 , 2), 0)                          AS FILT_MIN_AMI
        ,NVL(TO_NUMBER(REPLACE((SELECT MAX FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'AMI'), ',', ''), 10 , 2), 99999999)                   AS FILT_MAX_AMI
        ,NVL(TO_NUMBER(REPLACE((SELECT MIN FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Sqft'), ',', ''), 10 , 2), 0)                         AS FILT_MIN_SQFT 
        ,NVL(TO_NUMBER(REPLACE((SELECT MAX FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Sqft'), ',', ''), 10 , 2), 99999999)                  AS FILT_MAX_SQFT 
        ,NVL(TO_NUMBER(REPLACE((SELECT MIN FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Lot Size'), ',', ''), 10 , 2), 0)                     AS FILT_MIN_LOT_SIZE 
        ,NVL(TO_NUMBER(REPLACE((SELECT MAX FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Lot Size'), ',', ''), 10 , 2), 99999999)              AS FILT_MAX_LOT_SIZE 
        ,NVL(TO_NUMBER(REPLACE((SELECT MIN FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Beds'), ',', ''), 10 , 2), 0)                         AS FILT_MIN_BEDS 
        ,NVL(TO_NUMBER(REPLACE((SELECT MAX FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Beds'), ',', ''), 10 , 2), 99999999)                  AS FILT_MAX_BEDS
        ,NVL(TO_NUMBER(REPLACE((SELECT MIN FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Baths'), ',', ''), 10 , 2), 0)                        AS FILT_MIN_BATHS 
        ,NVL(TO_NUMBER(REPLACE((SELECT MAX FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Baths'), ',', ''), 10 , 2), 99999999) 		       AS FILT_MAX_BATHS 
        ,NVL(TO_NUMBER(REPLACE((SELECT MIN FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Yr Blt'), ',', ''), 4 , 0), 0) 				AS FILT_MIN_YEAR_BUILT 
        ,NVL(TO_NUMBER(REPLACE((SELECT MAX FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Yr Blt'), ',', ''), 4 , 0), 9999) 			AS FILT_MAX_YEAR_BUILT 
        ,NVL(TO_NUMBER(REPLACE((SELECT MIN FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Max Bid/List Price'), ',', ''), 10 , 2), 0) 		AS FILT_MIN_MAX_BID_LIST_PRICE 
        ,NVL(TO_NUMBER(REPLACE((SELECT MAX FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Max Bid/List Price'), ',', ''), 10 , 2), 99999999)    AS FILT_MIN_MIN_BID_LIST_PRICE 
        ,NVL(TO_NUMBER(REPLACE((SELECT MIN FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Garage Spots'), ',', ''), 10 , 2), 0) 			AS FILT_MIN_GARAGE_SPOTS 
        ,NVL(TO_NUMBER(REPLACE((SELECT MAX FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Garage Spots'), ',', ''), 10 , 2), 99999999) 		AS FILT_MAX_GARAGE_SPOTS
        ,NVL(TO_NUMBER(REPLACE((SELECT MIN FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Pool'), ',', ''), 10 , 2), 0) 				AS FILT_MIN_POOL 
        ,NVL(TO_NUMBER(REPLACE((SELECT MAX FROM ADMIN.FILTER_CRITERIA WHERE METRIC = 'Pool'), ',', '') , 10 , 2), 99999999 )			AS FILT_MAX_POOL 
              
        ,GREATEST(rd.etl_inserted_date, NVL(hoa.etl_inserted_date,'1900-01-01'::timestamp_ntz), NVL(st.etl_inserted_date,'1900-01-01'::timestamp_ntz), 
                 NVL(rehab.etl_inserted_date,'1900-01-01'::timestamp_ntz), NVL(ct.etl_inserted_date,'1900-01-01'::timestamp_ntz), 
                 NVL(ami.etl_inserted_date,'1900-01-01'::timestamp_ntz), NVL(m.etl_inserted_date,'1900-01-01'::timestamp_ntz))              AS ETL_INSERTED_DATE 
        ,CURRENT_USER() 											                     AS ETL_INSERTED_BY 
        ,TRUE 														       AS IS_CURRENT 
FROM RD
LEFT JOIN ADMIN.HOA             AS HOA   ON HOA.FREQUENCY = RD.HOA_FREQUENCY 
LEFT JOIN ADMIN.STATE           AS ST    ON ST.STATE_CODE = RD.STATE_CODE
LEFT JOIN ADMIN.REHAB_MATRIX    AS REHAB ON REHAB.YEAR_BUILT = RD.YEAR_BUILT 
LEFT JOIN ADMIN.COUNTY_TAX      AS CT    ON TRIM(UPPER(CT.COUNTY)) = RD.COUNTY_CODE 
LEFT JOIN ADMIN.ZIP_CODE_AMI    AS AMI   ON AMI.ZIP_CODE = RD.ZIP 
LEFT JOIN ADMIN.MSA             AS M     ON UPPER(M.MSA) = UPPER(AMI.MSA) 
;




/*ROLLBACK*/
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