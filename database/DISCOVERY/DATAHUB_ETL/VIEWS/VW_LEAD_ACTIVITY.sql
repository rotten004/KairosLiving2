/*CHANGE*/

create or replace view DATAHUB_ETL.VW_LEAD_ACTIVITY(
	LEAD_ACTIVITY_KEY,
	LEAD_ACTIVITY_ID,
	LEAD_KEY,
	SALESFORCE_LEAD_ID,
	ACTIVITY_TYPE,
	ACTIVITY_GROUP,
	SUBJECT,
	STATUS,
	PRIORITY,
	DESCRIPTION,
	RENTLY_SUBJECT,
    CREATED_DTM_UTC, 
    CREATED_DTM_CST,  
    COMPLETED_DTM_UTC, 
    COMPLETED_DTM_CST,  
    ACTIVITY_DUE_DATE,
	PROPERTY_KEY,
	PROPERTY_ID,
	PROPERTY_ADDRESS
) as 

SELECT 
    HASH(ID) AS LEAD_ACTIVITY_KEY,
    ID AS LEAD_ACTIVITY_ID,
    HASH(TASK.WHOID) AS LEAD_KEY,
    TASK.WHOID AS SALESFORCE_LEAD_ID,
    TASK.TYPE__C AS ACTIVITY_TYPE,
    CASE 
        WHEN TASK.TYPE__C IN ('Self Show Unlocked','Open House Viewing', 'OTV Auto Showing', 'Visitor Unlock', 'Visitor Unshackle') 
            OR CONTAINS(TASK.SUBJECT, 'Self Show Unlocked') OR CONTAINS(TASK.SUBJECT, 'OTV Auto Showing')
            OR CONTAINS(TASK.SUBJECT, 'Open House Viewing')
            THEN 'Completed Tour'
        WHEN TASK.TYPE__C IN ('Direct Code Showing','Open House Scheduling','Self Scheduling','Self Registered Viewing') 
            OR CONTAINS(TASK.SUBJECT, 'Self Registered Viewing') OR CONTAINS(TASK.SUBJECT, 'Self Scheduling')
            OR CONTAINS(TASK.SUBJECT, 'Open House Scheduling') OR CONTAINS(TASK.SUBJECT, 'Direct Code Showing')
            THEN 'Scheduled Tour'
        WHEN TASK.TYPE__C IN ('inquiry', 'Prospect Comment', 'Prelease Lead Signup', 'Safe Mode', 'Call Center Lead', 'Now Available', 'iqual') 
            OR CONTAINS(LOWER(TASK.SUBJECT), 'inquiry') OR CONTAINS(LOWER(TASK.SUBJECT), 'question')
            OR CONTAINS(TASK.SUBJECT, 'Prelease Lead Signup') OR CONTAINS(TASK.SUBJECT, 'Prospect Comment') 
            OR CONTAINS(TASK.SUBJECT, 'Safe Mode') OR CONTAINS(TASK.SUBJECT, 'Now Available')
            OR CONTAINS(TASK.SUBJECT, 'Zillow applicationRequest') OR CONTAINS(TASK.SUBJECT, 'Zillow tourRequest')
            OR CONTAINS(TASK.SUBJECT, 'Showing Process Explained')
            THEN 'Misc Inquiry or Request'
        WHEN CONTAINS(TASK.SUBJECT, 'Outbound Call') OR CONTAINS(TASK.SUBJECT, 'New Showing by') 
            OR CONTAINS(TASK.SUBJECT, 'Voicemail') OR CONTAINS(TASK.SUBJECT, 'Call')
            THEN 'Outbound Call'
        WHEN TASK.CALLTYPE IS NOT NULL 
            THEN CONCAT(TASK.CALLTYPE, ' Call')
    ELSE TYPE__C 
    END AS ACTIVITY_GROUP,
    TASK.SUBJECT AS SUBJECT,
    TASK.STATUS AS STATUS,
    TASK.PRIORITY AS PRIORITY,
    TASK.DESCRIPTION AS DESCRIPTION,
    TASK.RENTLY_SUBJECT__C AS RENTLY_SUBJECT,
    TASK.CREATEDDATE AS CREATED_DTM_UTC, 
    CONVERT_TIMEZONE('UTC', 'America/Chicago', TASK.CREATEDDATE) AS CREATED_DTM_CST,  
    TASK.COMPLETEDDATETIME AS COMPLETED_DTM_UTC, 
    CONVERT_TIMEZONE('UTC', 'America/Chicago', TASK.COMPLETEDDATETIME) AS COMPLETED_DTM_CST,  
    TASK.ACTIVITYDATE AS ACTIVITY_DUE_DATE,
    HASH(TASK.PROPERTY_ID__C) AS PROPERTY_KEY,
    TASK.PROPERTY_ID__C AS PROPERTY_ID,
    TASK.ADDRESS__C AS PROPERTY_ADDRESS
FROM SALESFORCE.TASK TASK
WHERE TASK.WHOID IS NOT NULL
    AND TASK.IS_CURRENT = TRUE
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_LEAD_ACTIVITY;