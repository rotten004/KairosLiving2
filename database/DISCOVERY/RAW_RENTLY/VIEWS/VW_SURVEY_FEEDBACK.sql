/*CHANGE*/
CREATE OR REPLACE VIEW raw_rently.vw_survey_feedback AS 
SELECT address,
       name,
       rating,
       apply,
       improvement,
       notes,
       survey_feedback,
       created_at,
       updated_at,
       lead_activity_id,
       good_arrive,
       good_leave,
       interest2,
       access_problem,
       property_problem,
       etl_inserted_date,
       etl_inserted_by 
  FROM raw_rently_etl.survey_feedback
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently.vw_survey_feedback;