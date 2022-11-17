/*CHANGE*/
CREATE OR REPLACE VIEW stage.vw_google_clean_address__insert AS
/*** This selects records that have run through the Google API for insertion into the google.clean_address table */
WITH buyer_superfilters AS (
    SELECT MIN(NVL(AMI_Min,0.0))::NUMBER(38,1)                      AS AMI_Min
        ,MAX(NVL(AMI_Max,9999999999.9))::NUMBER(38,1)               AS AMI_Max
        ,MIN(NVL(Avg_AVM_Min,0.0))::NUMBER(38,1)                    AS Avg_AVM_Min 
        ,MAX(NVL(Avg_AVM_Max,9999999999.9))::NUMBER(38,1)           AS Avg_AVM_Max 
        ,MIN(NVL(Avg_AVM_Rent_Min,0.0))::NUMBER(38,1)               AS Avg_AVM_Rent_Min 
        ,MAX(NVL(Avg_AVM_Rent_Max,9999999999.9))::NUMBER(38,1)      AS Avg_AVM_Rent_Max 
        ,MIN(NVL(Baths_Min,0.0))::NUMBER(38,1)                      AS Baths_Min 
        ,MAX(NVL(Baths_Max,999.9))::NUMBER(38,1)                    AS Baths_Max 
        ,MIN(NVL(Beds_Min,0.0))::NUMBER(38,1)                       AS Beds_Min 
        ,MAX(NVL(Beds_Max,999.9))::NUMBER(38,1)                     AS Beds_Max 
        ,MAX(NVL(Crime_Score_Max,9999999999.9))::NUMBER(38,1)       AS Crime_Score_Max 
        ,MIN(NVL(Garage_Spots_Min,0.0))::NUMBER(38,1)               AS Garage_Spots_Min 
        ,MAX(NVL(Garage_Spots_Max,9999999.9))::NUMBER(38,1)         AS Garage_Spots_Max 
        ,MIN(NVL(HC_Rent_Min,0.0))::NUMBER(38,1)                    AS HC_Rent_Min 
        ,MAX(NVL(HC_Rent_Max,999999999.9))::NUMBER(38,1)            AS HC_Rent_Max 
        ,MIN(NVL(HC_Val_Min,0.0))::NUMBER(38,1)                     AS HC_Val_Min 
        ,MAX(NVL(HC_Val_Max,999999999.9))::NUMBER(38,1)             AS HC_Val_Max 
        ,MIN(NVL(HPA_Min,0.0))::NUMBER(38,1)                        AS HPA_Min 
        ,MAX(NVL(HPA_Max,999999999.9))::NUMBER(38,1)                AS HPA_Max 
        ,MIN(NVL(Lot_Size_Min,0.0))::NUMBER(38,1)                   AS Lot_Size_Min 
        ,MAX(NVL(Lot_Size_Max,999999999.9))::NUMBER(38,1)           AS Lot_Size_Max 
        ,MIN(NVL(Max_Bid_Min,0.0))::NUMBER(38,1)                    AS Max_Bid_Min 
        ,MAX(NVL(Max_Bid_Max,999999999.9))::NUMBER(38,1)            AS Max_Bid_Max 
        ,MIN(NVL(Purchase_Price_Min,0.0))::NUMBER(38,1)             AS Purchase_Price_Min 
        ,MAX(NVL(Purchase_Price_Max,999999999.9))::NUMBER(38,1)     AS Purchase_Price_Max 
        ,MIN(NVL(School_Score_Min,0.0))::NUMBER(38,1)               AS School_Score_Min 
        ,MIN(NVL(Sq_Ft_Min,0.0))::NUMBER(38,1)                      AS Sq_Ft_Min 
        ,MAX(NVL(Sq_Ft_Max,999999999.9))::NUMBER(38,1)              AS Sq_Ft_Max 
        ,MIN(NVL(Yr_Built_Min,0.0))::NUMBER(38,1)                   AS Yr_Built_Min 
        ,MAX(NVL(Yr_Built_Max,9999.9))::NUMBER(38,1)                AS Yr_Built_Max 
        ,MIN(NVL(Z_Rent_Min,0.0))::NUMBER(38,1)                     AS Z_Rent_Min 
        ,MAX(NVL(Z_Rent_Max,999999999.9))::NUMBER(38,1)             AS Z_Rent_Max 
        ,MIN(NVL(Zestimate_Min,0.0))::NUMBER(38,1)                  AS Zestimate_Min 
        ,MAX(NVL(Zestimate_Max,999999999.9))::NUMBER(38,1)          AS Zestimate_Max 
    FROM raw_admin.buyer_filter_criteria AS b 
    JOIN dv.hub_buyer AS h ON h.buyer_name = b.buyer 
    WHERE b.is_current = TRUE AND b.is_active = TRUE AND h.accepts_mls_ind = TRUE
)
, base AS (
    SELECT NULLIF(t.VALUE:place_id, '')                                     AS place_id
           ,split_part(split_part(metadata$filename, '/', 3), '_', 1)       AS original_address_id
           ,NULLIF( replace(t.VALUE:formatted_address, ', USA', ''), '' )   AS formatted_address
           ,CURRENT_TIMESTAMP::timestamp_ntz(9)                             AS etl_inserted_date
           ,t.value                                                         AS value
           ,CASE WHEN t.value:types::STRING LIKE '%premise%'        THEN 1
                 WHEN t.value:types::STRING LIKE '%street_address%' THEN 2
                 ELSE 3 END                                                 AS RECTYPE 
    FROM @STAGE.azstage/GOOGLE/CLEAN_ADDRESS (file_format => 'STAGE.JSON_FORMAT') AS a
        ,LATERAL FLATTEN(input => parse_json(a.$1:results)) AS t 
    QUALIFY ROW_NUMBER() OVER (PARTITION BY original_address_id ORDER BY RECTYPE) = 1
)
, street_number_info AS (
    SELECT b.place_id,
           CASE
             WHEN NULLIF(c.value:types, '') LIKE '%street_number%' THEN NULLIF(c.VALUE:long_name, '')
             ELSE NULL
           END::string AS street_number
      FROM base b,
           LATERAL FLATTEN (b.value:address_components) c
     WHERE street_number <> 'null'
)
, street_name_info AS (
    SELECT b.place_id,
           CASE
             WHEN NULLIF(c.value:types, '') LIKE '%route%' THEN NULLIF(c.VALUE:long_name, '')
             ELSE NULL
           END::string AS street_name
      FROM base b,
           LATERAL FLATTEN (b.value:address_components) c
     WHERE street_name <> 'null' 
)
/*
Google is not consistent with the labeling of the city in its API return data.
Value is pulled from one of four possible labels depending on which other labels are present 
*/
, city_group_info AS (
    SELECT DISTINCT 
            NULLIF(b.VALUE:place_id, '') AS place_id
            ,IFF(NULLIF(c.VALUE:types, '') LIKE ('%locality%political%'),                        NULLIF(c.VALUE:long_name, '')::string, NULL) AS value_lp
            ,IFF(NULLIF(c.VALUE:types, '') LIKE ('%political%sublocality%sublocality_level_1%'), NULLIF(c.VALUE:long_name, '')::string, NULL) AS value_pss
            ,IFF(NULLIF(c.VALUE:types, '') LIKE ('%neighborhood%political%'),                    NULLIF(c.VALUE:long_name, '')::string, NULL) AS value_np
            ,IFF(NULLIF(c.VALUE:types, '') LIKE ('%administrative_area_level_3%political%'),     NULLIF(c.VALUE:long_name, '')::string, NULL) AS value_a3p
      FROM base b,
           LATERAL FLATTEN(b.VALUE:address_components) c
)
, city_info AS (
    SELECT place_id 
            ,COALESCE(MAX(value_lp), MAX(value_pss), MAX(value_np), MAX(value_a3p)) AS city 
    FROM city_group_info 
    GROUP BY place_id 
    HAVING city <> 'null'
)
, state_info AS (
    SELECT DISTINCT NULLIF(b.VALUE:place_id, '') AS place_id,
           CASE
             WHEN NULLIF(st.VALUE:types, '') LIKE '%administrative_area_level_1%political%' THEN NULLIF(st.VALUE:short_name, '')
             ELSE NULL
           END::string AS state_code
      FROM base b,
           LATERAL FLATTEN (b.VALUE:address_components) st
     WHERE state_code <> 'null' 
)
, zip_info AS (
    SELECT DISTINCT NULLIF(b.VALUE:place_id, '') AS place_id,
           CASE
             WHEN (NULLIF(c.VALUE:types, '') LIKE '%postal_code%'
              AND NULLIF(c.VALUE:types, '') NOT LIKE '%postal_code_suffix%' ) 
             THEN NULLIF(c.VALUE:long_name, '')
             ELSE NULL
           END::string AS zip
      FROM base b,
           LATERAL FLATTEN (b.VALUE:address_components) c
     WHERE zip <> 'null' 
)
, county_info AS (
    SELECT DISTINCT NULLIF(b.VALUE:place_id, '') AS place_id,
           CASE
             WHEN NULLIF(c.VALUE:types, '') LIKE '%administrative_area_level_2%political%]' THEN NULLIF(c.VALUE:short_name, '')
             ELSE NULL
           END::string AS county
      FROM base b,
           LATERAL FLATTEN (b.VALUE:address_components) c
     WHERE county <> 'null' 
)
, lat_long_info AS (
    SELECT DISTINCT NULLIF(b.VALUE:place_id, '') AS place_id,
           NULLIF(c.VALUE:lat, '') AS latitude,
           NULLIF(c.VALUE:lng, '') AS longitude
      FROM base b,
           LATERAL FLATTEN (b.VALUE:geometry) c
     WHERE latitude <> 'null' 
)
, cmb AS (          -- note: first part of union loads from Housecanary, second part from CTE's above 
    SELECT DISTINCT 
             l.id                                                                             AS place_id
            ,UTILITY.FN_CONVERT_ADDRESS_ID(l.id)                                              AS original_address_id
            ,UTILITY.FN_BUILD_ADDRESS_ID(l.address,NULL,l.city,l.state,l.zip)                 AS formatted_address_id
            ,UTILITY.FN_BUILD_ADDRESS(l.address,NULL,l.city,l.state,l.zip)                    AS formatted_address
            ,NVL(Substring(l.id, 1, Charindex('-', l.id) - 1), l.id)                          AS street_number
            ,REPLACE(l.address, Nvl(Substring(l.id, 1, Charindex('-', l.id) - 1), l.id), '')  AS street_name
            ,l.city
            ,l.state                            AS state_code 
            ,l.zip
            ,l.county
            ,l.lng                              AS longitude
            ,l.lat                              AS latitude
            ,l.etl_inserted_date
            ,CURRENT_USER()                     AS etl_inserted_by
            ,false                              AS is_processed
            ,1                                  AS priority 
    FROM housecanary.lead_feed AS l 
    JOIN buyer_superfilters AS sf ON 1=1
    LEFT JOIN (SELECT *
              FROM google.clean_address
              WHERE etl_inserted_date >= current_date() - 180) gca on gca.formatted_address_id = UTILITY.FN_BUILD_ADDRESS_ID(l.address,NULL,l.city,l.state,l.zip)
    WHERE l.is_current = true
      AND UPPER(l.mls_state) IN ('ACTIVE','MATCHED BUY BOX') 
      AND gca.place_id is NULL
      AND (NULLIF(TRY_TO_NUMBER(l.list_price::STRING,38,1),0) IS NULL OR l.list_price BETWEEN sf.Purchase_Price_Min AND sf.Purchase_Price_Max) 
      AND (NULLIF(TRY_TO_NUMBER(l.rental_avm::STRING,38,1),0) IS NULL OR l.rental_avm BETWEEN sf.HC_Rent_Min AND sf.HC_Rent_Max)
      AND (NULLIF(TRY_TO_NUMBER(l.avm::STRING,38,1),0) IS NULL        OR l.avm BETWEEN sf.HC_Val_Min AND sf.HC_Val_Max) 
      AND (NULLIF(TRY_TO_NUMBER(l.gla::STRING,38,1),0) IS NULL        OR l.gla BETWEEN sf.Sq_Ft_Min AND sf.Sq_Ft_Max) 
      AND (NULLIF(TRY_TO_NUMBER(l.lot_area::STRING,38,1),0) IS NULL   OR l.lot_area BETWEEN sf.Lot_Size_Min AND sf.Lot_Size_Max)
      AND (NULLIF(TRY_TO_NUMBER(l.beds::STRING,38,1),0) IS NULL       OR l.beds BETWEEN sf.Beds_Min AND sf.Beds_Max)
      AND (NULLIF(TRY_TO_NUMBER(l.baths::STRING,38,1),0) IS NULL      OR l.baths BETWEEN sf.Baths_Min AND sf.Baths_Max)
      AND (NULLIF(TRY_TO_NUMBER(l.year_built::STRING,38,1),0) IS NULL OR l.year_built BETWEEN sf.Yr_Built_Min AND sf.Yr_Built_Max)
      AND (NULLIF(l.zip,'') IS NULL                                   OR l.zip IN (SELECT zip FROM raw_admin.buyer_zip_filter WHERE is_current = TRUE AND is_active = TRUE)) 
   
    UNION

    SELECT b.place_id
            ,b.original_address_id
            ,UTILITY.FN_CONVERT_ADDRESS_ID(b.formatted_address) AS formatted_address_id
            ,b.formatted_address
            ,snbr.street_number
            ,sname.street_name
            ,c.city
            ,st.state_code
            ,z.zip
            ,cty.county
            ,ll.longitude
            ,ll.latitude
            ,b.etl_inserted_date
            ,CURRENT_USER()                     AS etl_inserted_by
            ,false                              AS is_processed   
            ,2                                  AS priority
    FROM base b
    LEFT JOIN street_number_info AS snbr  ON b.place_id = snbr.place_id
    LEFT JOIN street_name_info   AS sname ON b.place_id = sname.place_id
    LEFT JOIN city_info          AS c     ON b.place_id = c.place_id
    LEFT JOIN state_info         AS st    ON b.place_id = st.place_id
    LEFT JOIN zip_info           AS z     ON b.place_id = z.place_id
    LEFT JOIN county_info        AS cty   ON b.place_id = cty.place_id
    LEFT JOIN lat_long_info      AS ll    ON b.place_id = ll.place_id
)
SELECT place_id
        ,original_address_id
        ,formatted_address_id
        ,formatted_address
        ,street_number
        ,street_name
        ,city
        ,state_code
        ,zip
        ,county
        ,longitude
        ,latitude
        ,etl_inserted_date
        ,etl_inserted_by
        ,is_processed   
FROM cmb 
WHERE place_id IS NOT NULL AND original_address_id IS NOT NULL AND formatted_address_id IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY original_address_id ORDER BY priority) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS stage.vw_google_clean_address__insert;