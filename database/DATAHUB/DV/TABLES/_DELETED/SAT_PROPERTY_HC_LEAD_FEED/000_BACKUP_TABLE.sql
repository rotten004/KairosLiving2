/*CHANGE*/
CREATE OR REPLACE TABLE DV.SAT_PROPERTY_HC_LEAD_FEED_BKP AS 
WITH ROOT AS (SELECT * FROM DV.SAT_PROPERTY_HC_LEAD_FEED)
SELECT DISTINCT
        SHA1(CONCAT(UTILITY.FN_CONVERT_ADDRESS_ID(id),'|',ETL_INSERTED_DATE::STRING))   AS TABLE_KEY 
        ,SHA1(UTILITY.FN_CONVERT_ADDRESS_ID(formatted_address))                         AS property_key
        ,effective_to_date
        ,UTILITY.FN_CONVERT_ADDRESS_ID(id)                                              AS ORIGINAL_ADDRESS_ID 
        ,lead_date
        ,market
        ,address                AS FORMATTED_ADDRESS
        ,formatted_address      AS FORMATTED_ADDRESS_ID 
        ,subdivision
        ,street_number
        ,street_name
        ,city
        ,county
        ,state
        ,zip
        ,apn
        ,lat
        ,long
        ,url
        ,baths
        ,beds
        ,gla
        ,construction_type
        ,flood_zone
        ,parking_garage_count
        ,no_of_stories
        ,lot_area
        ,pool
        ,year_built
        ,high_school_score
        ,middle_school_score
        ,elementary_school_score
        ,tax_year
        ,tax_amount
        ,mls
        ,listing_id
        ,list_price
        ,days_on_market
        ,avm
        ,fsd
        ,rental_avm
        ,rental_fsd
        ,gross_yield
        ,hoa_association
        ,hoa_fee
        ,hoa_frequency
        ,hoa_fee_includes
        ,public_remarks
        ,septic
        ,list_blind_avm
        ,private_remarks
        ,lc_score_national
        ,lc_score_local
        ,lc_score_confidence_score
        ,most_recent_tax_year_public
        ,most_recent_tax_amount_public
        ,prior_tax_year_public
        ,prior_tax_amount_public
        ,prior_tax_year_2_public
        ,prior_tax_year_2_amount_public
        ,is_distressed
        ,distressed_keywords
        ,senior_community
        ,total_lien
        ,last_sale_amount
        ,owner
        ,last_sale_date
        ,projected_annual_tax
        ,hoa_association_2
        ,hoa_fee_2
        ,hoa_frequency_2
        ,hoa_fee_includes_2
        ,mls_state
        ,event_type
        ,source_name
        ,source_type
        ,hash_diff_key
        ,etl_task_key
        ,etl_inserted_date
        ,etl_inserted_by
        ,is_current
FROM ROOT 
;

/*ROLLBACK*/
