/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ADMIN_ZIP_CODE_AMI__INSERT
AS
SELECT NULLIF(a.$3:zip_code, '')                    AS zip_code
        ,NULLIF(a.$3:msa, '')                       AS msa
        ,NULLIF(a.$3:geography, '')                 AS geography
        ,NULLIF(a.$3:gini, '')                      AS gini
        ,NULLIF(a.$3:median_income_households, '')  AS median_income_households
        ,NULLIF(a.$3:zillow_rent, '')               AS zillow_rent
        ,NULLIF(a.$3:include_zip, '')               AS include_zip
        ,-1                                         AS etl_task_key
        ,CURRENT_TIMESTAMP::timestamp_ntz(9)        AS etl_inserted_date
        ,CURRENT_USER() AS etl_inserted_by
        ,TRUE                                       AS is_current 
FROM STAGE.ADMIN_ZIP_CODE_AMI_JSON AS a
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_ADMIN_ZIP_CODE_AMI__INSERT
;