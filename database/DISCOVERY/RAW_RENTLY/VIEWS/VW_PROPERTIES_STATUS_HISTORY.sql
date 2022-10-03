/*CHANGE*/
CREATE OR REPLACE VIEW raw_rently.vw_properties_status_history AS 
SELECT id
      ,TO_DATE(etl_inserted_date)           AS status_date 
      ,active 
      ,status_title
      ,price 
      ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)  AS etl_inserted_date
      ,etl_inserted_by
  FROM raw_rently_etl.properties
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently.vw_properties_status_history;