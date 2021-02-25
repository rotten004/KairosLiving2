/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ADMIN_HOA__INSERT
AS
SELECT NULLIF(a.$3:frequency, '')               AS frequency
        ,NULLIF(a.$3:multiplier, '')            AS multiplier
        ,-1                                     AS etl_task_key
        ,CURRENT_TIMESTAMP::timestamp_ntz(9)    AS etl_inserted_date
        ,CURRENT_USER()                         AS etl_inserted_by
        ,TRUE                                   AS is_current 
FROM STAGE.ADMIN_HOA_JSON AS a
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_ADMIN_HOA__INSERT
;