/*CHANGE*/
INSERT OVERWRITE INTO dv.hub_buyer
WITH dtls AS (
    SELECT 'AH4R' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
    UNION ALL
    SELECT 'BLVD' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
    UNION ALL
    SELECT 'Conrex' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
    UNION ALL
    SELECT 'Doorvest' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
    UNION ALL
    SELECT 'Fortress' AS buyer_name, 'Flip' AS buyer_type,   CONCAT_WS('-', buyer_name, buyer_type) AS buyer_id, CONCAT_WS('|', buyer_name, buyer_type) AS hash_diff
    UNION ALL
    SELECT 'Fortress' AS buyer_name, 'Rental' AS buyer_type, CONCAT_WS('-', buyer_name, buyer_type) AS buyer_id, CONCAT_WS('|', buyer_name, buyer_type) AS hash_diff
    UNION ALL
    SELECT 'Imagine' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
    UNION ALL
    SELECT 'Kairos' AS buyer_name, 'Flip' AS buyer_type,   CONCAT_WS('-', buyer_name, buyer_type) AS buyer_id, CONCAT_WS('|', buyer_name, buyer_type) AS hash_diff
    UNION ALL
    SELECT 'MSR' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
    UNION ALL
    SELECT 'Man' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
    UNION ALL
    SELECT 'Offerpad' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
    UNION ALL
    SELECT 'Pagaya' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
    UNION ALL
    SELECT 'Progress' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
    UNION ALL
    SELECT 'REINation' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
    UNION ALL
    SELECT 'Sylvan' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
    UNION ALL
    SELECT 'Tiber' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
    UNION ALL
    SELECT 'Tricon' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
    UNION ALL
    SELECT 'Vinebrook' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
    UNION ALL
    SELECT 'Wedgewood' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
    UNION ALL
    SELECT 'Zillow' AS buyer_name, NULL AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff
)
SELECT SHA1(UPPER(buyer_id))        AS BUYER_KEY 
        ,buyer_id  
        ,buyer_name
        ,buyer_type
        ,current_timestamp()        AS ETL_INSERTED_DATE
        ,current_user()             AS ETL_INSERTED_BY 
        ,-1
        ,SHA1(UPPER(hash_diff)) AS HASH_DIFF_KEY 
FROM dtls
;

/*ROLLBACK*/
TRUNCATE TABLE dv.hub_buyer;