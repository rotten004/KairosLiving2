/*CHANGE*/
CREATE OR REPLACE VIEW RAW_ADMIN_ETL.VW_COUNTY_TAX AS
SELECT NULLIF((t.$3):county, '')                AS COUNTY
        ,NULLIF((t.$3):avg_rate, '')            AS AVG_RATE
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)    AS ETL_INSERTED_DATE
        ,CURRENT_USER()                         AS etl_inserted_by
        ,TRUE                                   AS is_current 
FROM RAW_ADMIN_ETL.COUNTY_TAX_JSON AS t 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_ADMIN_ETL.VW_COUNTY_TAX;