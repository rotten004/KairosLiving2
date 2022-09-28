/*CHANGE*/
DROP VIEW IF EXISTS raw_rently_etl.vw_rently_email_inqueries;
CREATE OR REPLACE VIEW raw_rently_etl.vw_email_inqueries AS (
    SELECT TRY_TO_NUMBER($1)        AS	id,
        TRY_TO_NUMBER($2)	        AS	property_id,
        $3	                        AS	address,
        TRY_TO_NUMBER($4)	        AS	name,
        TRY_TO_TIMESTAMP_NTZ($5)	    AS	record_date,
        $6	                        AS	visitor_name,
        $7	                        AS	source,
        $8	                        AS	visitor_fullname,
        $9	                        AS	visitor_phone,
	    CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)           AS  etl_inserted_date,
        CURRENT_USER                AS  etl_inserted_by
    FROM @STAGE.AZSTAGE/RENTLY/email_inqueries/ (file_format => 'STAGE.CSV_FORMAT_OLD') t
)
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently_etl.vw_email_inqueries;