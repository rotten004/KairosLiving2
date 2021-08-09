/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_HOUSECANARY_SALES_HISTORY__INSERT AS 
SELECT UTILITY.FN_CONVERT_ADDRESS_ID(NULLIF(SPLIT_PART(SPLIT_PART(metadata$filename, '/', 3), '_', 1), '')) AS address_full
        ,TRY_TO_NUMBER(NULLIF(b.value:amount::STRING,''),38,0)                                              AS sale_amount
        ,LEFT(NULLIF(b.value:apn::STRING,''),50)                                                            AS apn
        ,LEFT(NULLIF(b.value:event_type::STRING,''),255)                                                    AS event_type
        ,LEFT(NULLIF(b.value:fips::STRING,''),12)                                                           AS fips
        ,LEFT(NULLIF(b.value:grantee_1_forenames::STRING,''),255)                                           AS grantee_1_forenames
        ,LEFT(NULLIF(b.value:grantee_1::STRING,''),255)                                                     AS grantee_1
        ,LEFT(NULLIF(b.value:grantee_2_forenames::STRING,''),255)                                           AS grantee_2_forenames
        ,LEFT(NULLIF(b.value:grantee_2::STRING,''),255)                                                     AS grantee_2
        ,LEFT(NULLIF(b.value:grantor_1_forenames::STRING,''),255)                                           AS grantor_1_forenames
        ,LEFT(NULLIF(b.value:grantor_1::STRING,''),255)                                                     AS grantor_1
        ,LEFT(NULLIF(b.value:grantor_2_forenames::STRING,''),255)                                           AS grantor_2_forenames
        ,LEFT(NULLIF(b.value:grantor_2::STRING,''),255)                                                     AS grantor_2
        ,LEFT(NULLIF(b.value:record_book::STRING,''),255)                                                   AS record_book
        ,TRY_TO_DATE(NULLIF(b.value:record_date::STRING,''))                                                AS record_date
        ,LEFT(NULLIF(b.value:record_doc::STRING,''),255)                                                    AS record_doc
        ,LEFT(NULLIF(b.value:record_page::STRING,''),255)                                                   AS record_page
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                                                AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                                                                     AS ETL_INSERTED_BY
        ,TRUE                                                                                               AS IS_CURRENT 
FROM @STAGE.AZSTAGE/HOUSECANARY/SALES_HISTORY(file_format => 'STAGE.JSON_FORMAT') AS a
    ,lateral flatten(a.$1['property/sales_history']['result']) AS b 
WHERE address_full IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY address_full ORDER BY ETL_INSERTED_DATE DESC) = 1
;

/*ROLLBACK*/
SELECT 1;