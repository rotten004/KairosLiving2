/*CHANGE*/
DROP VIEW IF EXISTS raw_rently_etl.vw_rently_vendor_access;
CREATE OR REPLACE VIEW raw_rently_etl.vw_vendor_access AS (
    SELECT TRY_TO_NUMBER($1)	    AS	id,
        $2	                        AS	name,
        TRY_TO_TIMESTAMP_NTZ($3)	    AS	call_in_date,
        $4	                        AS	phone,
        $5	                        AS	property,
        TRY_TO_NUMBER($6)	        AS	lockbox,
        TRY_TO_NUMBER($7)	        AS	unit_number,
        $8	                        AS	accesstype,
        $9	                        AS	vendor_phone,
        $10	                        AS	vendor_email,
	    CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)            AS  etl_inserted_date,
        CURRENT_USER                AS  etl_inserted_by 
    FROM @STAGE.AZSTAGE/RENTLY/vendor_access/ (file_format => 'STAGE.CSV_FORMAT_OLD') t
)
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently_etl.vw_vendor_access;