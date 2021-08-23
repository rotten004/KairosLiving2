/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ADMIN_BUYER_FILTER_CRITERIA__INSERT AS
WITH CTE AS (
    SELECT UNIQUE_ID 
            ,PARSE_JSON($3) AS VAL
    FROM STAGE.ADMIN_BUYER_FILTER_CRITERIA_JSON 
)
SELECT NULLIF(VAL:buyer::STRING,'')                                                             AS Buyer	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:ami_min::STRING,'')),0)                      AS AMI_Min	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:ami_max::STRING,'')),999999999)              AS AMI_Max	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:avg_avm_min::STRING,'')),0)                  AS Avg_AVM_Min	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:avg_avm_max::STRING,'')),999999999)          AS Avg_AVM_Max	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:avg_avm_rent_min::STRING,'')),0)             AS Avg_AVM_Rent_Min	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:avg_avm_rent_max::STRING,'')),999999999)     AS Avg_AVM_Rent_Max	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:baths_min::STRING,'')),0)                    AS Baths_Min	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:baths_max::STRING,'')),99)                   AS Baths_Max	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:beds_min::STRING,'')),0)                     AS Beds_Min	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:beds_max::STRING,'')),99)                    AS Beds_Max	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:Crime_Score_Max::STRING,'')),999999999)      AS Crime_Score_Max	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_cabin::STRING,''),FALSE))                        AS Exclude_Cabin	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_code_violations::STRING,''),FALSE))              AS Exclude_Code_Violations	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_condo::STRING,''),FALSE))                        AS Exclude_Condo	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_duplex::STRING,''),FALSE))                       AS Exclude_Duplex	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_fire_damage::STRING,''),FALSE))                  AS Exclude_Fire_Damage	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_flood_zone::STRING,''),FALSE))                   AS Exclude_Flood_Zone	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_freeway::STRING,''),FALSE))                      AS Exclude_Freeway	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_gated::STRING,''),FALSE))                        AS Exclude_Gated	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_hoa_rent_restrict::STRING,''),FALSE))            AS Exclude_HOA_Rent_Restrict	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_industrial::STRING,''),FALSE))                   AS Exclude_Industrial	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_manufactured::STRING,''),FALSE))                 AS Exclude_Manufactured
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_pool::STRING,''),FALSE))                         AS Exclude_Pool	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_senior_housing::STRING,''),FALSE))               AS Exclude_Senior_Housing	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_septic::STRING,''),FALSE))                       AS Exclude_Septic	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_solar::STRING,''),FALSE))                        AS Exclude_Solar	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_townhome::STRING,''),FALSE))                     AS Exclude_Townhome	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_train::STRING,''),FALSE))                        AS Exclude_Train	
        ,TRY_TO_BOOLEAN(NVL(NULLIF(VAL:exclude_well::STRING,''),FALSE))                         AS Exclude_Well
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:garage_spots_min::STRING,'')),0)             AS Garage_Spots_Min	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:garage_spots_max::STRING,'')),99)            AS Garage_Spots_Max	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:hc_rent_min::STRING,'')),0)                  AS HC_Rent_Min	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:hc_rent_max::STRING,'')),999999999)          AS HC_Rent_Max	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:hc_val_min::STRING,'')),0)                   AS HC_Val_Min	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:hc_val_max::STRING,'')),999999999)           AS HC_Val_Max		
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:hpa_min::STRING,'')),0)                      AS HPA_Min	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:hpa_max::STRING,'')),999999999)              AS HPA_Max
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:lot_size_min::STRING,'')),0)                 AS Lot_Size_Min	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:lot_size_max::STRING,'')),999999999)         AS Lot_Size_Max	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:max_bid_min::STRING,'')),0)                  AS Max_Bid_Min	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:max_bid_max::STRING,'')),999999999)          AS Max_Bid_Max		
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:purchase_price_min::STRING,'')),0)           AS Purchase_Price_Min	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:purchase_price_max::STRING,'')),999999999)   AS Purchase_Price_Max		
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:school_score_min::STRING,'')),0)             AS School_Score_Min
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:sq_ft_min::STRING,'')),0)                    AS Sq_Ft_Min	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:sq_ft_max::STRING,'')),999999999)            AS Sq_Ft_Max	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:yr_built_min::STRING,'')),0)                 AS Yr_Built_Min	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:yr_built_max::STRING,'')),9999)              AS Yr_Built_Max	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:z_rent_min::STRING,'')),0)                   AS Z_Rent_Min	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:z_rent_max::STRING,'')),999999999)           AS Z_Rent_Max	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:zestimate_min::STRING,'')),0)                AS Zestimate_Min	
        ,NVL(UTILITY.FN_CLEAN_UP_NUMBER(NULLIF(VAL:zestimate_max::STRING,'')),999999999)        AS Zestimate_Max	
        ,CURRENT_TIMESTAMP::timestamp_ntz(9)                                                    AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                         AS ETL_INSERTED_BY
        ,TRUE                                                                                   AS IS_CURRENT
FROM CTE 
WHERE BUYER IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY UPPER(TRIM(BUYER)) ORDER BY UNIQUE_ID DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_ADMIN_BUYER_FILTER_CRITERIA__INSERT
;