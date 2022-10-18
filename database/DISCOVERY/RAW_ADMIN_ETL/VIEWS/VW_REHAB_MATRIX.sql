/*CHANGE*/
CREATE OR REPLACE VIEW RAW_ADMIN_ETL.VW_REHAB_MATRIX AS
SELECT NULLIF(a.$3:year_built, '')              AS year_built
        ,NULLIF(a.$3:mls_psf, '')               AS mls_psf
        ,NULLIF(a.$3:auction_psf, '')           AS auction_psf
        ,CURRENT_TIMESTAMP::timestamp_ntz(9)    AS etl_inserted_date
        ,CURRENT_USER()                         AS etl_inserted_by
        ,TRUE                                   AS is_current 
FROM RAW_ADMIN_ETL.REHAB_MATRIX_JSON AS a 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_ADMIN_ETL.VW_REHAB_MATRIX;