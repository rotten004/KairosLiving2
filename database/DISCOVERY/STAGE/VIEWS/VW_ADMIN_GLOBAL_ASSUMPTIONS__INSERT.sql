/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ADMIN_GLOBAL_ASSUMPTIONS__INSERT
AS
SELECT NULLIF(parse_json(t.$3):assumption, '')          AS ASSUMPTION
        ,NULLIF(parse_json(t.$3):assumption_value, '')  AS ASSUMPTION_VALUE
        ,NULLIF(parse_json(t.$3):use_type, '')          AS USE_TYPE
        ,-1                                             AS ETL_TASK_KEY
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)            AS ETL_INSERTED_DATE
        ,CURRENT_USER()                                 AS etl_inserted_by
        ,TRUE                                           AS is_current 
FROM STAGE.ADMIN_GLOBAL_ASSUMPTIONS_JSON AS t
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_ADMIN_GLOBAL_ASSUMPTIONS__INSERT
;