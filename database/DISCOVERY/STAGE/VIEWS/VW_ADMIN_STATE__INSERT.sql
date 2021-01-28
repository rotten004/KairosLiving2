/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ADMIN_STATE__INSERT
AS
SELECT a.$3:state_code                                                      AS state_code
        ,a.$3:tax_rate                                                      AS tax_rate
        ,a.$3:insurance_rate                                                AS insurance_rate
        ,CASE WHEN a.$3:gross_yield = '' THEN 0 ELSE a.$3:gross_yield END   AS gross_yield
        ,-1                                                                 AS etl_task_key
        ,CURRENT_TIMESTAMP::timestamp_ntz(9)                                AS etl_inserted_date
        ,CURRENT_USER()                                                     AS etl_inserted_by
        ,TRUE                                                               AS is_current 
FROM STAGE.ADMIN_STATE_JSON AS a 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_ADMIN_STATE__INSERT
;