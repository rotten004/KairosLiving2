/*CHANGE*/
DROP VIEW IF EXISTS raw_rently_etl.vw_rently_lead_activities;
CREATE OR REPLACE VIEW raw_rently_etl.vw_lead_activities AS (
    SELECT TRY_TO_NUMBER($1)	    AS	id,
        TRY_TO_TIMESTAMP_NTZ($2)	    AS	activity_created_at,
        $3	                        AS	access,
        TRY_TO_NUMBER($4)	        AS	property_id,
        $5	                        AS	fullname,
        TRY_TO_NUMBER($6)	        AS	phone,
        $7	                        AS	email,
        $8	                        AS	agent_name,
        $9	                        AS	credit_card,
        TRY_TO_NUMBER($10)	        AS	lead_id,
        TRY_TO_TIMESTAMP_NTZ($11)	AS	lead_created_date,
        $12	                        AS	lead_status,
        $13	                        AS	account,
        $14	                        AS	source,
        $15	                        AS	total_viewings,
        $16	                        AS	address,
        TRY_TO_NUMBER($17)	        AS	tag,
        $18	                        AS	rating,
        $19	                        AS	feedback,
        $20	                        AS	pcode,
        $21	                        AS	is_viewing,
        TRY_TO_NUMBER($22)	        AS	account_id,
        $23	                        AS	time_zone,
        $24                         AS  ip_address,
        $25                         AS  showing_status,
	    CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)            AS  etl_inserted_date,
        CURRENT_USER                AS  etl_inserted_by
    FROM @STAGE.AZSTAGE/RENTLY/lead_activities/ (file_format => 'STAGE.CSV_FORMAT_OLD') t
)
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently_etl.vw_lead_activities;