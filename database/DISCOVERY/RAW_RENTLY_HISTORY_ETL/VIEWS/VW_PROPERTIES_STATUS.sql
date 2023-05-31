create or replace view DISCOVERY_DEV.RAW_RENTLY_HISTORY_ETL.VW_PROPERTIES_STATUS(
	ID,
	STATUS_TITLE,
	STATUS_DATE,
	ETL_INSERTED_DATE,
	ETL_INSERTED_BY
) as 
WITH cte AS (
    SELECT metadata$filename            AS filename
          ,TRY_TO_NUMBER($1)            AS id
          ,$11                          AS status_title
          ,TRY_TO_TIMESTAMP_NTZ($12)    AS created_at
      FROM @STAGE.AZSTAGE/archive/RENTLY/properties/ (file_format => 'STAGE.CSV_FORMAT_OLD') t
     WHERE TRY_TO_BOOLEAN($13) = 'TRUE'
) 
SELECT id 
      ,status_title
      ,TRY_TO_TIMESTAMP_NTZ(
            CASE LEN(filename) 
                 WHEN 49 THEN SUBSTRING(filename,38,8) 
                 WHEN 69 THEN SUBSTRING(filename,38,28) 
                 ELSE created_at::string END)   AS status_date 
      ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)      AS etl_inserted_date
      ,CURRENT_USER                             AS etl_inserted_by 
FROM cte 
;