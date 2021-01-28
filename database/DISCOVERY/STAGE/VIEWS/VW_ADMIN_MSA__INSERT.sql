/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_ADMIN_MSA__INSERT
AS
SELECT NULLIF(parse_json(t.$3):msa, '')         AS MSA
        ,NULLIF(parse_json(t.$3):rate, '')      AS RATE
        ,-1                                     AS ETL_TASK_KEY
        ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)    AS ETL_INSERTED_DATE
        ,CURRENT_USER()                         AS ETL_INSERTED_BY
        ,TRUE                                   AS IS_CURRENT 
FROM STAGE.ADMIN_MSA_JSON AS t
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_ADMIN_MSA__INSERT
;