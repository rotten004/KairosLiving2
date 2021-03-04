/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ADMIN_COUNTY_TAX__INSERT
AS
SELECT NULLIF((t.$3):county, '')                AS COUNTY
        ,NULLIF((t.$3):avg_rate, '')            AS AVG_RATE
        ,-1                                     AS etl_task_key
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)    AS ETL_INSERTED_DATE
        ,CURRENT_USER()                         AS etl_inserted_by
        ,TRUE                                   AS is_current 
FROM STAGE.ADMIN_COUNTY_TAX_JSON AS t 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_ADMIN_COUNTY_TAX__INSERT
;