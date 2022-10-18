/*CHANGE*/
CREATE OR REPLACE VIEW RAW_ADMIN_ETL.VW_FLOOD_INSURANCE AS
SELECT NULLIF((t.$3):flood_zone, '')                AS flood_zone
        ,NULLIF((t.$3):flood_insurance_rate, '')    AS flood_insurance_rate
        ,CURRENT_TIMESTAMP::timestamp_ntz(9)        AS etl_inserted_date
        ,CURRENT_USER()                             AS etl_inserted_by
        ,TRUE                                       AS is_current 
FROM RAW_ADMIN_ETL.flood_insurance_json t
;

/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_ADMIN_ETL.VW_FLOOD_INSURANCE;