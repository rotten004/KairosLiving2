/*CHANGE*/
INSERT OVERWRITE INTO dv.hub_buyer
WITH dtls AS (
    SELECT 'AH4R'            AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'BLVD'            AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'Conrex'          AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'Doorvest'        AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'Fortress-Flip'   AS buyer_name, 'Flip'   AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, false as swift, false as other 
    UNION ALL
    SELECT 'Fortress Rental' AS buyer_name, 'Rental' AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, true  as mls, true  as swift, true  as other 
    UNION ALL
    SELECT 'Imagine'         AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'Kairos Flip'     AS buyer_name, 'Flip'   AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, true  as mls, true  as swift, false as other --there is no Kairos Rental
    UNION ALL
    SELECT 'MSR'             AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'Man'             AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'Offerpad'        AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'Pagaya'          AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'Progress'        AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'REINation'       AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'Sylvan'          AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'Tiber'           AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'Tricon'          AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'Vinebrook'       AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'Wedgewood'       AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'Zillow'          AS buyer_name, NULL     AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, false as mls, true  as swift, false as other 
    UNION ALL
    SELECT 'Fortress NC'     AS buyer_name, 'Rental' AS buyer_type, buyer_name AS buyer_id, buyer_name AS hash_diff, true as mls, false  as swift, true as other
)
SELECT SHA1(UPPER(buyer_id))        AS BUYER_KEY 
        ,buyer_id  
        ,buyer_name
        ,buyer_type
        ,mls::BOOLEAN               AS accepts_mls_ind 
        ,swift::BOOLEAN             AS accepts_swift_ind 
        ,other::BOOLEAN             AS accepts_other_ind 
        ,current_timestamp()        AS ETL_INSERTED_DATE
        ,current_user()             AS ETL_INSERTED_BY 
        ,-1
        ,SHA1(UPPER(hash_diff)) AS HASH_DIFF_KEY 
FROM dtls
;

/*ROLLBACK*/
TRUNCATE TABLE dv.hub_buyer;