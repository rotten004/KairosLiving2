/*CHANGE*/
DROP VIEW IF EXISTS raw_rently_etl.vw_rently_survey_feedback;
CREATE OR REPLACE VIEW raw_rently_etl.vw_survey_feedback AS (
    SELECT $1	                AS	address,
        TRY_TO_NUMBER($2)	    AS	name,
        $3	                    AS	rating,
        $4	                    AS	apply,
        $5	                    AS	improvement,
        $6	                    AS	notes,
        $7	                    AS	survey_feedback,
        TRY_TO_TIMESTAMP($8)	AS	created_at,
        TRY_TO_TIMESTAMP($9)    AS	updated_at,
        TRY_TO_NUMBER($10)	    AS	lead_activity_id,
        $11	                    AS	good_arrive,
        $12	                    AS	good_leave,
        $13	                    AS	interest2,
        $14	                    AS	access_problem,
        $15	                    AS	property_problem,
	    CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)        AS  etl_inserted_date,
        CURRENT_USER            AS  etl_inserted_by 
    FROM @STAGE.AZSTAGE/RENTLY/survey_feedback/ (file_format => 'STAGE.CSV_FORMAT_OLD') t
)
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently_etl.vw_survey_feedback;