/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ADMIN_FILTER_CRITERIA__INSERT
AS
SELECT NULLIF(a.$3:metric, '')                  AS metric
        ,NULLIF(a.$3:min, '')                   AS min
        ,NULLIF(a.$3:max, '')                   AS max
        ,-1                                     AS etl_task_key 
        ,CURRENT_TIMESTAMP::timestamp_ntz(9)    AS etl_inserted_date
        ,CURRENT_USER()                         AS etl_inserted_by
        ,TRUE                                   AS is_current 
FROM STAGE.ADMIN_FILTER_CRITERIA_JSON AS a
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_ADMIN_FILTER_CRITERIA__INSERT
;