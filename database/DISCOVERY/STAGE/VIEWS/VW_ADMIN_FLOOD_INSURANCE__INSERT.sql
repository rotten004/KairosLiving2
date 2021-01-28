/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ADMIN_FLOOD_INSURANCE__INSERT
AS
SELECT NULLIF((t.$3):flood_zone, '')                AS flood_zone
        ,NULLIF((t.$3):flood_insurance_rate, '')    AS flood_insurance_rate
        ,-1                                         AS etl_task_key 
        ,CURRENT_TIMESTAMP::timestamp_ntz(9)        AS etl_inserted_date
        ,CURRENT_USER()                             AS etl_inserted_by
        ,TRUE                                       AS is_current 
FROM stage.admin_flood_insurance_json t
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_ADMIN_FLOOD_INSURANCE__INSERT
;