/* CHANGE */

CREATE OR REPLACE VIEW STAGE.VW_EZINTAKE_EZINTAKE__INSERT 
AS
WITH CTE AS (
    SELECT UNIQUE_ID
            ,PARSE_JSON($3) AS VAL 
    FROM STAGE.EZINTAKE_JSON
    WHERE SOURCE = 'data'
)
,ROOT AS (
    SELECT NULLIF(TRIM(VAL:address1::STRING),'')                                                                            AS ADDRESS_1
            ,NULLIF(TRIM(VAL:address2::STRING),'')                                                                          AS ADDRESS_2
            ,NULLIF(TRY_TO_NUMBER(DISCOVERY_PROD.UTILITY.FN_CLEAN_UP_NUMBER(VAL:baths::STRING),4,1),0)                      AS BATHROOMS
            ,NULLIF(TRY_TO_NUMBER(DISCOVERY_PROD.UTILITY.FN_CLEAN_UP_NUMBER(VAL:beds::STRING),4,0),0)                       AS BEDROOMS
            ,NULLIF(TRY_TO_NUMBER(DISCOVERY_PROD.UTILITY.FN_CLEAN_UP_NUMBER(VAL:id::STRING),38,0),0)                        AS EZINTAKE_ID
            ,NULLIF(TRIM(VAL:lat::STRING),'')                                                                               AS LATITUDE
            ,NULLIF(TRIM(VAL:lon::STRING),'')                                                                               AS LONGITUDE
            ,LEFT(NULLIF(TRIM(VAL:pm::STRING),''),255)                                                                      AS PROPERTY_MANAGER
            ,NULLIF(TRY_TO_NUMBER(DISCOVERY_PROD.UTILITY.FN_CLEAN_UP_NUMBER(VAL:propcustomlist::STRING),38,0),0)            AS PROP_CUSTOM_LIST
            ,LEFT(NULLIF(TRIM(VAL:redfin_buyer_represented_by::STRING),''),5000)                                            AS BROKER_REDFIN
            ,NULLIF(TRY_TO_NUMBER(DISCOVERY_PROD.UTILITY.FN_CLEAN_UP_NUMBER(VAL:rent::STRING),38,0),0)                      AS ASKING_RENT
            ,NULLIF(TRY_TO_NUMBER(DISCOVERY_PROD.UTILITY.FN_CLEAN_UP_NUMBER(VAL:sqft::STRING),38,0),0)                      AS SQUARE_FEET
            ,LEFT(NULLIF(TRIM(VAL:zillow_bought_with::STRING),''),5000)                                                     AS BROKER_ZILLOW
    FROM CTE 
    WHERE ADDRESS_1 IS NOT NULL
    QUALIFY ROW_NUMBER() OVER (PARTITION BY UPPER(TRIM(ADDRESS_1)), UPPER(TRIM(NVL(ADDRESS_2,''))) ORDER BY UNIQUE_ID DESC) = 1
)
SELECT  DISCOVERY_PROD.UTILITY.FN_BUILD_ADDRESS_ID_EZINTAKE(ADDRESS_1, ADDRESS_2) AS ADDRESS_FULL_ID 
        ,*
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                    AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                         AS ETL_INSERTED_BY
        ,TRUE                                                                   AS IS_CURRENT 
FROM ROOT 
;


/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_ADMIN_BUYER_FILTER_CRITERIA__INSERT
;