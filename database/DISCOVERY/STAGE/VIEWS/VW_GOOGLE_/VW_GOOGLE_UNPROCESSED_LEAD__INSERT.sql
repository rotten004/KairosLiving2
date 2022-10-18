/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_GOOGLE_UNPROCESSED_LEAD__INSERT AS 
SELECT DISTINCT 
        c.original_address_id
        ,c.formatted_address
        ,CONCAT_WS(' ',TRIM(c.street_number),TRIM(c.street_name))   AS street_address 
        ,c.zip
        ,IFF(s.address_full_id IS NOT NULL, TRUE, FALSE)            AS is_swift 
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                        AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                             AS ETL_INSERTED_BY
FROM google.clean_address  AS c 
LEFT JOIN dv_stage.vw_src_swift AS s ON s.address_full_id = c.original_address_id  
WHERE c.is_processed = false AND street_address IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (ORDER BY c.place_id) < 5000
;

/*ROLLBACK*/
SELECT 1;