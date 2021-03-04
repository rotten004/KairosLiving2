/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ADMIN_REHAB_MATRIX__INSERT
AS
SELECT NULLIF(a.$3:year_built, '')              AS year_built
        ,NULLIF(a.$3:mls_psf, '')               AS mls_psf
        ,NULLIF(a.$3:auction_psf, '')           AS auction_psf
        ,-1                                     AS etl_task_key
        ,CURRENT_TIMESTAMP::timestamp_ntz(9)    AS etl_inserted_date
        ,CURRENT_USER()                         AS etl_inserted_by
        ,TRUE                                   AS is_current 
FROM STAGE.ADMIN_REHAB_MATRIX_JSON AS a 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_ADMIN_REHAB_MATRIX__INSERT
;