/*CHANGE*/
DROP VIEW IF EXISTS raw_rently_etl.vw_rently_leads;
CREATE OR REPLACE VIEW raw_rently_etl.vw_leads AS (
    SELECT TRY_TO_NUMBER($1)        AS id,	
        $2                          AS fullname,
        $3                          AS status,	
        TRY_TO_NUMBER($4)           AS phone,	
        $5                          AS email,	
        $6                          AS assigned_agent,	
        $7                          AS creditcard,	
        TRY_TO_TIMESTAMP_NTZ($8)     AS lead_created_at,	
        $9                          AS comments,
        $10                         AS account,
        TRY_TO_TIMESTAMP_NTZ($11)    AS updated_at,
	    CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)            AS etl_inserted_date,
        CURRENT_USER                AS etl_inserted_by
    FROM @STAGE.AZSTAGE/RENTLY/leads/ (file_format => 'STAGE.CSV_FORMAT_OLD') t
)
;
/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently_etl.vw_leads;