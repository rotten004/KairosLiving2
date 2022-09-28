/*CHANGE*/
DROP VIEW IF EXISTS raw_rently_etl.vw_rently_lockboxes;
CREATE OR REPLACE VIEW raw_rently_etl.vw_lockboxes AS (
    SELECT TRY_TO_NUMBER($1)	    AS	lockbox,
        $2	                        AS	address,
        TRY_TO_NUMBER($3)	        AS	unit_number,
        $4	                        AS	account,
        $5	                        AS	memo,
        TRY_TO_TIMESTAMP_NTZ($6)	    AS	last_activity,
        TRY_TO_TIMESTAMP_NTZ($7)	    AS	created_at,
        TRY_TO_TIMESTAMP_NTZ($8)	    AS	updated_at,
        TRY_TO_TIMESTAMP_NTZ($9)	    AS	assigned_at,
        TRY_TO_NUMBER($10)	        AS	manager_id,
        $11	                        AS	last_unshackle_agent,
        $12	                        AS	extended_codes,
        $13	                        AS	is_lockbox,
	    CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)            AS  etl_inserted_date,
        CURRENT_USER                AS  etl_inserted_by 
    FROM @STAGE.AZSTAGE/RENTLY/lockboxes/ (file_format => 'STAGE.CSV_FORMAT_OLD') t
)
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently_etl.vw_lockboxes;