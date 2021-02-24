/*CHANGE*/
CREATE OR REPLACE VIEW stage.vw_google_clean_address__insert AS
/*** This selects records that have run through the Google API for insertion into the google.clean_address table */
WITH admin AS (
    SELECT NVL(TO_NUMBER(REPLACE(min,',',''),10,2),0)        AS min,
           NVL(TO_NUMBER(REPLACE(max,',',''),10,2),99999999) AS max,
           metric
      FROM admin.filter_criteria
     WHERE is_current = true
)
, base AS (
    SELECT DISTINCT 
           NULLIF(t.VALUE:place_id, '')                                  AS place_id,
           split_part(split_part(metadata$filename, '/', 3), '_', 1)     AS original_address_id,
           NULLIF( replace(t.VALUE:formatted_address, ', USA', ''), '' ) AS formatted_address,
           CURRENT_TIMESTAMP::timestamp_ntz(9)                           AS etl_inserted_date,
           t.value                                                       AS value
      FROM @STAGE.azstage/GOOGLE/CLEAN_ADDRESS (file_format => 'STAGE.JSON_FORMAT') a,
           LATERAL FLATTEN(input => parse_json(a.$1:results)) t 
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
Extract is pulled from one of four possible labels depending on which other labels are present 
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
/*
, zip_plus_four_info AS (
    SELECT DISTINCT NULLIF(b.VALUE:place_id, '') AS place_id,
           CASE
             WHEN NULLIF(c.VALUE:types, '') LIKE '%postal_code_suffix%' 
             THEN NULLIF(c.VALUE:long_name, '')
             ELSE NULL
           END::string AS zip_plus_four
      FROM base b,
           LATERAL FLATTEN (b.VALUE:address_components) c
     WHERE zip_plus_four <> 'null' 
)
*/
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
SELECT DISTINCT 
       l.id                                                                             AS place_id,
       UTILITY.FN_CONVERT_ADDRESS_ID(l.id)                                              AS original_address_id,
       UTILITY.FN_BUILD_ADDRESS_ID(l.address,NULL,l.city,l.state,l.zip)                 AS formatted_address_id,
       UTILITY.FN_BUILD_ADDRESS(l.address,NULL,l.city,l.state,l.zip)                    AS formatted_address,
       Nvl(Substring(l.id, 1, Charindex('-', l.id) - 1), l.id)                          AS street_number,
       Replace(l.address, Nvl(Substring(l.id, 1, Charindex('-', l.id) - 1), l.id), '')  AS street_name,
       l.city,
       l.state,
       l.zip,
       l.county,
       l.lng,
       l.lat,
       l.etl_inserted_date,
       CURRENT_USER()                      AS etl_inserted_by,
       false                               AS is_processed
  FROM housecanary.lead_feed l
  LEFT JOIN admin pp ON pp.metric = 'Purchase Price'
  LEFT JOIN admin hcr ON hcr.metric = 'HC Rent'
  LEFT JOIN admin hcv ON hcv.metric = 'HC Val'
  LEFT JOIN admin sf ON sf.metric = 'SqFt'
  LEFT JOIN admin ls ON ls.metric = 'Lot Size'
  LEFT JOIN admin beds ON beds.metric = 'Beds'
  LEFT JOIN admin baths ON baths.metric = 'Baths'
  LEFT JOIN admin yrblt ON yrblt.metric = 'Yr Blt'
 WHERE l.is_current = true
   AND l.mls_state LIKE 'ACTIVE'
   AND l.list_price BETWEEN pp.min AND pp.max
   AND l.rental_avm BETWEEN hcr.min AND hcr.max
   AND l.avm BETWEEN hcv.min AND hcv.max
   AND l.gla BETWEEN sf.min AND sf.max
   AND l.lot_area BETWEEN ls.min AND ls.max
   AND l.beds BETWEEN beds.min AND beds.max
   AND l.baths BETWEEN baths.min AND baths.max
   AND l.year_built BETWEEN yrblt.min AND yrblt.max
   AND l.zip IN (SELECT zip FROM admin.zip_filter WHERE is_current = true)
   
UNION

SELECT b.place_id,
       b.original_address_id,
       UTILITY.FN_CONVERT_ADDRESS_ID(b.formatted_address) AS formatted_address_id,
       b.formatted_address,
       snbr.street_number,
       sname.street_name,
       c.city,
       st.state_code,
       z.zip,
       cty.county,
       ll.longitude,
       ll.latitude,
       b.etl_inserted_date,
       CURRENT_USER()                      AS etl_inserted_by,
       false                               AS is_processed       
  FROM base b
  LEFT JOIN street_number_info snbr     ON b.place_id = snbr.place_id
  LEFT JOIN street_name_info sname      ON b.place_id = sname.place_id
  LEFT JOIN city_info c                 ON b.place_id = c.place_id
  LEFT JOIN state_info st               ON b.place_id = st.place_id
  LEFT JOIN zip_info z                  ON b.place_id = z.place_id
  LEFT JOIN county_info cty             ON b.place_id = cty.place_id
  LEFT JOIN lat_long_info ll            ON b.place_id = ll.place_id
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW stage.vw_google_clean_address__insert AS
/*** This selects records that have run through the Google API for insertion into the google.clean_address table */
WITH admin AS (
    SELECT NVL(TO_NUMBER(REPLACE(min,',',''),10,2),0)        AS min,
           NVL(TO_NUMBER(REPLACE(max,',',''),10,2),99999999) AS max,
           metric
      FROM admin.filter_criteria
     WHERE is_current = true
), base AS (
    SELECT DISTINCT 
           NULLIF(t.VALUE:place_id, '')                                  AS place_id,
           split_part(split_part(metadata$filename, '/', 3), '_', 1)     AS original_address_id,
           NULLIF( replace(t.VALUE:formatted_address, ', USA', ''), '' ) AS formatted_address,
           CURRENT_TIMESTAMP::timestamp_ntz(9)                           AS etl_inserted_date,
           t.value as value
      FROM @STAGE.azstage/GOOGLE/CLEAN_ADDRESS (file_format => 'STAGE.JSON_FORMAT') a,
           LATERAL FLATTEN(input => parse_json(a.$1:results)) t 
), street_number_info AS (
    SELECT b.place_id,
           CASE
             WHEN NULLIF(c.value:types, '') LIKE '%street_number%' THEN NULLIF(c.VALUE:long_name, '')
             ELSE NULL
           END::string AS street_number
      FROM base b,
           LATERAL FLATTEN (b.value:address_components) c
     WHERE street_number <> 'null'
), street_name_info AS (
    SELECT b.place_id,
           CASE
             WHEN NULLIF(c.value:types, '') LIKE '%route%' THEN NULLIF(c.VALUE:long_name, '')
             ELSE NULL
           END::string AS street_name
      FROM base b,
           LATERAL FLATTEN (b.value:address_components) c
     WHERE street_name <> 'null' 
), city_info AS (
    SELECT DISTINCT NULLIF(b.VALUE:place_id, '') AS place_id,
           COALESCE(CASE
                      WHEN NULLIF(c.VALUE:types, '') LIKE ('%locality%political%]') THEN NULLIF(c.VALUE:long_name, '')
                      ELSE NULL
                    END::string, NULL ) AS city
      FROM base b,
           LATERAL FLATTEN(b.VALUE:address_components) c
     WHERE city <> 'null' 
), state_info AS (
    SELECT DISTINCT NULLIF(b.VALUE:place_id, '') AS place_id,
           CASE
             WHEN NULLIF(st.VALUE:types, '') LIKE '%administrative_area_level_1%political%' THEN NULLIF(st.VALUE:short_name, '')
             ELSE NULL
           END::string AS state_code
      FROM base b,
           LATERAL FLATTEN (b.VALUE:address_components) st
     WHERE state_code <> 'null' 
), zip_info AS (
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
), county_info AS (
    SELECT DISTINCT NULLIF(b.VALUE:place_id, '') AS place_id,
           CASE
             WHEN NULLIF(c.VALUE:types, '') LIKE '%administrative_area_level_2%political%]' THEN NULLIF(c.VALUE:short_name, '')
             ELSE NULL
           END::string AS county
      FROM base b,
           LATERAL FLATTEN (b.VALUE:address_components) c
     WHERE county <> 'null' 
), lat_long_info AS (
    SELECT DISTINCT NULLIF(b.VALUE:place_id, '') AS place_id,
           NULLIF(c.VALUE:lat, '') AS latitude,
           NULLIF(c.VALUE:lng, '') AS longitude
      FROM base b,
           LATERAL FLATTEN (b.VALUE:geometry) c
     WHERE latitude <> 'null' 
)
SELECT DISTINCT 
       l.id                                                                             AS place_id,
       UTILITY.FN_CONVERT_ADDRESS_ID(l.id)                                              AS original_address_id,
       UTILITY.FN_BUILD_ADDRESS_ID(l.address,NULL,l.city,l.state,l.zip)                 AS formatted_address_id,
       UTILITY.FN_BUILD_ADDRESS(l.address,NULL,l.city,l.state,l.zip)                    AS formatted_address,
       Nvl(Substring(l.id, 1, Charindex('-', l.id) - 1), l.id)                          AS street_number,
       Replace(l.address, Nvl(Substring(l.id, 1, Charindex('-', l.id) - 1), l.id), '') AS street_name,
       l.city,
       l.state,
       l.zip,
       l.county,
       l.lng,
       l.lat,
       l.etl_inserted_date,
       CURRENT_USER()                      AS etl_inserted_by,
       false                               AS is_processed
  FROM housecanary.lead_feed l
  LEFT JOIN admin pp ON pp.metric = 'Purchase Price'
  LEFT JOIN admin hcr ON hcr.metric = 'HC Rent'
  LEFT JOIN admin hcv ON hcv.metric = 'HC Val'
  LEFT JOIN admin sf ON sf.metric = 'SqFt'
  LEFT JOIN admin ls ON ls.metric = 'Lot Size'
  LEFT JOIN admin beds ON beds.metric = 'Beds'
  LEFT JOIN admin baths ON baths.metric = 'Baths'
  LEFT JOIN admin yrblt ON yrblt.metric = 'Yr Blt'
 WHERE l.is_current = true
   AND l.mls_state LIKE 'ACTIVE'
   AND l.list_price BETWEEN pp.min AND pp.max
   AND l.rental_avm BETWEEN hcr.min AND hcr.max
   AND l.avm BETWEEN hcv.min AND hcv.max
   AND l.gla BETWEEN sf.min AND sf.max
   AND l.lot_area BETWEEN ls.min AND ls.max
   AND l.beds BETWEEN beds.min AND beds.max
   AND l.baths BETWEEN baths.min AND baths.max
   AND l.year_built BETWEEN yrblt.min AND yrblt.max
   AND l.zip IN (SELECT zip FROM admin.zip_filter WHERE is_current = true)
   
UNION

SELECT b.place_id,
       b.original_address_id,
       UTILITY.FN_CONVERT_ADDRESS_ID(b.formatted_address) AS formatted_address_id,
       b.formatted_address,
       snbr.street_number,
       sname.street_name,
       c.city,
       st.state_code,
       z.zip,
       cty.county,
       ll.longitude,
       ll.latitude,
       b.etl_inserted_date,
       CURRENT_USER()                      AS etl_inserted_by,
       false                               AS is_processed       
  FROM base b
  LEFT JOIN street_number_info snbr     ON b.place_id = snbr.place_id
  LEFT JOIN street_name_info sname      ON b.place_id = sname.place_id
  LEFT JOIN city_info c                 ON b.place_id = c.place_id
  LEFT JOIN state_info st               ON b.place_id = st.place_id
  LEFT JOIN zip_info z                  ON b.place_id = z.place_id
  LEFT JOIN county_info cty             ON b.place_id = cty.place_id
  LEFT JOIN lat_long_info ll            ON b.place_id = ll.place_id
;