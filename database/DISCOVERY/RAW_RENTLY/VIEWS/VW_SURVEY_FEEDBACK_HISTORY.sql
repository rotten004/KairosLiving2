/*CHANGE*/
drop view if exists raw_rently_history_etl.vw_survey_feedback;

CREATE OR REPLACE VIEW raw_rently.vw_survey_feedback_history AS 
SELECT NULLIF(address,'null')	                        AS address
      ,TRY_TO_NUMBER(NULLIF(fullname,'null'))	        AS name
      ,NULLIF(rating,'null')	                        AS rating
      ,NULLIF(apply,'null')	                            AS apply
      ,NULLIF(improvement,'null')	                    AS improvement
      ,NULLIF(notes,'null')	                            AS notes
      ,NULLIF(survey_feedback,'null')	                AS survey_feedback
      ,TRY_TO_TIMESTAMP(NULLIF(created_at,'null'))	    AS created_at
      ,TRY_TO_TIMESTAMP(NULLIF(updated_at,'null'))      AS updated_at
      ,TRY_TO_NUMBER(NULLIF(lead_activity_id,'null'))   AS lead_activity_id
      ,NULLIF(good_arrive,'null')	                    AS good_arrive
      ,NULLIF(good_leave,'null')	                    AS good_leave
      ,NULLIF(interest2,'null')	                        AS interest2
      ,NULLIF(access_problem,'null')	                AS access_problem
      ,NULLIF(property_problem,'null')	                AS property_problem
	  ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                AS etl_inserted_date
      ,CURRENT_USER                                     AS etl_inserted_by 
  FROM raw_rently_history_etl.custom_surveyfeedback    
 WHERE NULLIF(address,'null') IS NOT NULL AND TRY_TO_TIMESTAMP(NULLIF(created_at,'null')) IS NOT NULL 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently.vw_survey_feedback_history;