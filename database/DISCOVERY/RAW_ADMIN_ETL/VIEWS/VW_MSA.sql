/*CHANGE*/
CREATE OR REPLACE VIEW RAW_ADMIN_ETL.VW_MSA AS
SELECT NULLIF(parse_json(t.$3):msa, '')         AS MSA
        ,NULLIF(parse_json(t.$3):rate, '')      AS RATE
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)    AS ETL_INSERTED_DATE
        ,CURRENT_USER()                         AS ETL_INSERTED_BY
        ,TRUE                                   AS IS_CURRENT 
FROM RAW_ADMIN_ETL.MSA_JSON AS t
;

/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_ADMIN_ETL.VW_MSA;