/*CHANGE*/

CREATE OR REPLACE VIEW DATAHUB_ETL.VW_CALL (
CALL_KEY,
CALL_ID,
SESSION_ID,
PARENT_SESSION_ID,
OMNI_INTERACTION_ID,
CALL_DTM,
CALL_ANALYSIS_START_DTM,
CALL_ANALYSIS_END_DTM,
VCC_RECEIPT_RESULT_DTM,
FVS_RECEIPT_RESULT_DTM,
DIAL_REQUEST_START_DTM,
RESULTING_ACTION_START_DTM,
DNIS,
DNIS_STATE,
ANI,
ANI_COUNTRY_CODE,
CALL_TYPE,
CAMPAIGN,
CAMPAIGN_TYPE,
IVR_PATH,
AGENT_SKILL,
STUDIO_ROUTE_TYPE,
STUDIO_ROUTE_VALUE,
ABANDONED_IND,
DIAL_RESULT,
DISPOSITION,
DISPOSITION_PATH,
SERVICE_LEVEL,
SPEED_OF_ANSWER,
CALL_COUNT ,
THIRD_PARTY_TALK_TIME,
THIRD_PARTY_TALK_TIME_SECONDS,
CONFERENCE_TIME,
CONFERENCE_TIME_SECONDS,
DIAL_TIME,
DIAL_TIME_SECONDS,
IVR_TIME,
IVR_TIME_SECONDS,
TIME_TO_ABANDON,
TIME_TO_ABANDON_SECONDS,
AFTER_CALL_WORK_TIME,
AFTER_CALL_WORK_TIME_SECONDS,
HANDLE_TIME,
HANDLE_TIME_SECONDS,
MANUAL_TIME,
MANUAL_TIME_SECONDS,
TOTAL_QUEUE_TIME,
TOTAL_QUEUE_TIME_SECONDS,
CONSULT_TIME,
CONSULT_TIME_SECONDS,
HOLD_TIME,
HOLD_TIME_SECONDS,
PARK_TIME,
PARK_TIME_SECONDS,
TALK_TIME,
TALK_TIME_SECONDS,
CALL_TIME,
CALL_TIME_SECONDS,
PREVIEW_TIME,
PREVIEW_TIME_SECONDS,
QUEUE_WAIT_TIME,
QUEUE_WAIT_TIME_SECONDS,
CALL_ANALYSIS_DURATION,
CALL_ANALYSIS_DURATION_SECONDS,
VOICEMAILS_HANDLE_TIME,
VOICEMAILS_HANDLE_TIME_SECONDS,
CONFERENCES_COUNT,
QUEUE_CALLBACK_REGISTERED_COUNT,
QUEUE_CALLBACK_PROCESSING_COUNT,
TRANSFERS_COUNT,
VOICEMAILS_COUNT,
VOICEMAILS_HANDLED_COUNT,
VOICEMAILS_DECLINED_COUNT,
VOICEMAILS_DELETED_COUNT,
CALL_ANALYSIS_LEVEL,
CALL_ANALYSIS_RESULT,
AGENT_KEY,
AGENT_ID,
AGENT_NAME,
AGENT_GROUP,
AGENT_EXTENSION,
INTERNAL_TRANSFERD_ID,
PARTICIPATE_IN_SURVEY,
SURVEY_QUESTION1,
SURVEY_QUESTION2,
SURVEY_QUESTION3,
FINAL_CAMPAIGN,
TRANSFER_CAMPAIGN,
DISCONNECTED_IVR_TIME,
TENANT_ID,
DISCONNECTED_IVR_MENU,
CALL_COST_USD,
RESIDENT_KEY,
LEAD_KEY,
CUSTOMER_EMAIL,
CUSTOMER_NAME
) as
WITH call_log AS (
    SELECT *
    FROM RAW_FIVE9_ETL.CALL_LOG_EXPORT
),

-- Unpivot ANI and DNIS into a single phone column per call
-- This is the key optimization: one equi-join replaces multiple OR conditions
call_phones AS (
    SELECT CALL_ID, TIMESTAMP, ANI AS PHONE_NUMBER
    FROM call_log
    WHERE ANI IS NOT NULL
    UNION
    SELECT CALL_ID, TIMESTAMP, DNIS AS PHONE_NUMBER
    FROM call_log
    WHERE DNIS IS NOT NULL
),

lead_contacts AS (
    SELECT DISTINCT
        NAME,
        PRIMARY_CONTACT_EMAIL__C,
        PRIMARY_CONTACT_PHONE__C
    FROM SALESFORCE.LEAD_LEASING
    WHERE IS_CURRENT = 'TRUE'
      -- Semi-join filter: only keep leads whose phone appears in call data
      AND PRIMARY_CONTACT_PHONE__C IN (SELECT PHONE_NUMBER FROM call_phones)
),

-- Match leads back to calls via a single equi-join, then deduplicate per call
lead_matched AS (
    SELECT
        cp.CALL_ID,
        cp.TIMESTAMP,
        ll.NAME,
        ll.PRIMARY_CONTACT_EMAIL__C,
        ll.PRIMARY_CONTACT_PHONE__C
    FROM call_phones cp
    INNER JOIN lead_contacts ll
        ON cp.PHONE_NUMBER = ll.PRIMARY_CONTACT_PHONE__C
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY cp.CALL_ID, cp.TIMESTAMP
        ORDER BY ll.NAME
    ) = 1
),

-- Manual unpivot of resident phones via UNION ALL — handles NULLs safely
-- Each row maps one cleaned phone number back to the resident's name/email
resident_phones AS (
    SELECT DISTINCT
        RESIDENT_KEY,
        FIRST_NAME,
        LAST_NAME,
        EMAIL_ADDRESS,
        MOBILE_PHONE_NUMBER,
        HOME_PHONE_NUMBER,
        OFFICE_PHONE_NUMBER,
        REGEXP_REPLACE(MOBILE_PHONE_NUMBER, '[^0-9]', '') AS PHONE_CLEAN
    FROM datahub_etl.vw_resident
    WHERE MOBILE_PHONE_NUMBER IS NOT NULL

    UNION ALL

    SELECT DISTINCT
        RESIDENT_KEY,
        FIRST_NAME,
        LAST_NAME,
        EMAIL_ADDRESS,
        MOBILE_PHONE_NUMBER,
        HOME_PHONE_NUMBER,
        OFFICE_PHONE_NUMBER,
        REGEXP_REPLACE(HOME_PHONE_NUMBER, '[^0-9]', '') AS PHONE_CLEAN
    FROM datahub_etl.vw_resident
    WHERE HOME_PHONE_NUMBER IS NOT NULL

    UNION ALL

    SELECT DISTINCT
        RESIDENT_KEY,
        FIRST_NAME,
        LAST_NAME,
        EMAIL_ADDRESS,
        MOBILE_PHONE_NUMBER,
        HOME_PHONE_NUMBER,
        OFFICE_PHONE_NUMBER,
        REGEXP_REPLACE(OFFICE_PHONE_NUMBER, '[^0-9]', '') AS PHONE_CLEAN
    FROM datahub_etl.vw_resident
    WHERE OFFICE_PHONE_NUMBER IS NOT NULL
),

-- Deduplicate and filter resident phones to only those appearing in call data
resident_phones_filtered AS (
    SELECT DISTINCT
        RESIDENT_KEY,
        FIRST_NAME,
        LAST_NAME,
        EMAIL_ADDRESS,
        MOBILE_PHONE_NUMBER,
        HOME_PHONE_NUMBER,
        OFFICE_PHONE_NUMBER,
        PHONE_CLEAN
    FROM resident_phones
    WHERE PHONE_CLEAN IS NOT NULL
      AND PHONE_CLEAN != ''
      AND PHONE_CLEAN IN (SELECT PHONE_NUMBER FROM call_phones)
),

-- Match residents back to calls via a single equi-join, then deduplicate per call
resident_matched AS (
    SELECT
        cp.CALL_ID,
        cp.TIMESTAMP,
        rp.RESIDENT_KEY,
        rp.FIRST_NAME,
        rp.LAST_NAME,
        rp.EMAIL_ADDRESS,
        rp.MOBILE_PHONE_NUMBER,
        rp.HOME_PHONE_NUMBER,
        rp.OFFICE_PHONE_NUMBER
    FROM call_phones cp
    INNER JOIN resident_phones_filtered rp
        ON cp.PHONE_NUMBER = rp.PHONE_CLEAN
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY cp.CALL_ID, cp.TIMESTAMP
        ORDER BY rp.LAST_NAME, rp.FIRST_NAME
    ) = 1
)

SELECT
    HASH(CONCAT(cl.CALL_ID, cl.TIMESTAMP))       AS CALL_KEY,

    cl.CALL_ID,
    cl.SESSION_ID,
    cl.PARENT_SESSION_ID,
    cl.OMNI_INTERACTION_ID,

    -- Timestamp columns
    TRY_TO_TIMESTAMP(cl.TIMESTAMP, 'DY, DD MON YYYY HH24:MI:SS') AS CALL_DTM,
    TRY_TO_TIMESTAMP(cl.CALL_ANALYSIS_START_TIME,'DY, DD MON YYYY HH24:MI:SS') AS CALL_ANALYSIS_START_DTM,
   TRY_TO_TIMESTAMP( cl.CALL_ANALYSIS_END_TIME,'DY, DD MON YYYY HH24:MI:SS') AS CALL_ANALYSIS_END_DTM,
    TRY_TO_TIMESTAMP(cl.VCC_RECEIPT_TIME_OF_RESULT,'DY, DD MON YYYY HH24:MI:SS') AS VCC_RECEIPT_RESULT_DTM,
    TRY_TO_TIMESTAMP(cl.FVS_RECEIPT_TIME_OF_RESULT,'DY, DD MON YYYY HH24:MI:SS') AS FVS_RECEIPT_RESULT_DTM,
    TRY_TO_TIMESTAMP(cl.DIAL_REQUEST_START_TIME,'DY, DD MON YYYY HH24:MI:SS') AS DIAL_REQUEST_START_DTM,
    TRY_TO_TIMESTAMP(cl.RESULTING_ACTION_START_TIME,'DY, DD MON YYYY HH24:MI:SS') AS RESULTING_ACTION_START_DTM,

    -- Call routing columns
    cl.DNIS,
    cl.DNIS_STATE,
    cl.ANI,
    cl.ANI_COUNTRY_CODE,
    cl.CALL_TYPE,
    cl.CAMPAIGN,
    cl.CAMPAIGN_TYPE,
    cl.IVR_PATH,
    cl.AGENT                                                      AS AGENT_SKILL,
    cl.STUDIO_ROUTE_TYPE,
    cl.STUDIO_ROUTE_VALUE,

    -- Outcome columns
    cl.ABANDONED                                                  AS ABANDONED_IND,
    cl.DIAL_RESULT,
    cl.DISPOSITION,
    cl.DISPOSITION_PATH,
    cl.SERVICE_LEVEL,
    cl.SPEED_OF_ANSWER,
    cl.CALLS                                                      AS CALL_COUNT,

    -- Duration columns with calculated seconds
    cl.THIRD_PARTY_TALK_TIME,
    DATEDIFF('second', '00:00:00'::TIME, cl.THIRD_PARTY_TALK_TIME::TIME)   AS THIRD_PARTY_TALK_TIME_SECONDS,

    cl.CONFERENCE_TIME,
    DATEDIFF('second', '00:00:00'::TIME, cl.CONFERENCE_TIME::TIME)          AS CONFERENCE_TIME_SECONDS,

    cl.DIAL_TIME,
    DATEDIFF('second', '00:00:00'::TIME, cl.DIAL_TIME::TIME)               AS DIAL_TIME_SECONDS,

    cl.IVR_TIME,
    DATEDIFF('second', '00:00:00'::TIME, cl.IVR_TIME::TIME)                AS IVR_TIME_SECONDS,

    cl.TIME_TO_ABANDON,
    DATEDIFF('second', '00:00:00'::TIME, cl.TIME_TO_ABANDON::TIME)         AS TIME_TO_ABANDON_SECONDS,

    cl.AFTER_CALL_WORK_TIME,
    DATEDIFF('second', '00:00:00'::TIME, cl.AFTER_CALL_WORK_TIME::TIME)    AS AFTER_CALL_WORK_TIME_SECONDS,

    cl.HANDLE_TIME,
    DATEDIFF('second', '00:00:00'::TIME, cl.HANDLE_TIME::TIME)             AS HANDLE_TIME_SECONDS,

    cl.MANUAL_TIME,
    DATEDIFF('second', '00:00:00'::TIME, cl.MANUAL_TIME::TIME)             AS MANUAL_TIME_SECONDS,

    cl.TOTAL_QUEUE_TIME,
    -- TOTAL_QUEUE_TIME can exceed 24h, so manual HH:MM:SS parsing is needed
    COALESCE(NULLIF(SPLIT_PART(cl.TOTAL_QUEUE_TIME, ':', 1), '')::INT, 0) * 3600
        + COALESCE(NULLIF(SPLIT_PART(cl.TOTAL_QUEUE_TIME, ':', 2), '')::INT, 0) * 60
        + COALESCE(FLOOR(NULLIF(SPLIT_PART(cl.TOTAL_QUEUE_TIME, ':', 3), '')::FLOAT), 0)::INT
                                                                            AS TOTAL_QUEUE_TIME_SECONDS,

    cl.CONSULT_TIME,
    DATEDIFF('second', '00:00:00'::TIME, cl.CONSULT_TIME::TIME)            AS CONSULT_TIME_SECONDS,

    cl.HOLD_TIME,
    DATEDIFF('second', '00:00:00'::TIME, cl.HOLD_TIME::TIME)               AS HOLD_TIME_SECONDS,

    cl.PARK_TIME,
    DATEDIFF('second', '00:00:00'::TIME, cl.PARK_TIME::TIME)               AS PARK_TIME_SECONDS,

    cl.TALK_TIME,
    DATEDIFF('second', '00:00:00'::TIME, cl.TALK_TIME::TIME)               AS TALK_TIME_SECONDS,

    cl.CALL_TIME,
    DATEDIFF('second', '00:00:00'::TIME, cl.CALL_TIME::TIME)               AS CALL_TIME_SECONDS,

    cl.PREVIEW_TIME,
    DATEDIFF('second', '00:00:00'::TIME, cl.PREVIEW_TIME::TIME)            AS PREVIEW_TIME_SECONDS,

    cl.QUEUE_WAIT_TIME,
    DATEDIFF('second', '00:00:00'::TIME, cl.QUEUE_WAIT_TIME::TIME)         AS QUEUE_WAIT_TIME_SECONDS,

    cl.CALL_ANALYSIS_DURATION,
    FLOOR(cl.CALL_ANALYSIS_DURATION::FLOAT * 60)::INT                       AS CALL_ANALYSIS_DURATION_SECONDS,

    cl.VOICEMAILS_HANDLE_TIME,
    DATEDIFF('second', '00:00:00'::TIME, cl.VOICEMAILS_HANDLE_TIME::TIME)  AS VOICEMAILS_HANDLE_TIME_SECONDS,

    -- Count columns
    cl.CONFERENCES                                                AS CONFERENCES_COUNT,
    cl.QUEUE_CALLBACK_REGISTERED                                  AS QUEUE_CALLBACK_REGISTERED_COUNT,
    cl.QUEUE_CALLBACK_PROCESSING                                  AS QUEUE_CALLBACK_PROCESSING_COUNT,
    cl.TRANSFERS                                                  AS TRANSFERS_COUNT,
    cl.VOICEMAILS                                                 AS VOICEMAILS_COUNT,
    cl.VOICEMAILS_HANDLED                                         AS VOICEMAILS_HANDLED_COUNT,
    cl.VOICEMAILS_DECLINED                                        AS VOICEMAILS_DECLINED_COUNT,
    cl.VOICEMAILS_DELETED                                         AS VOICEMAILS_DELETED_COUNT,

    -- Call analysis columns
    cl.CALL_ANALYSIS_LEVEL,
    cl.CALL_ANALYSIS_RESULT,

    -- Agent columns
    cl.AGENT                                                      AS AGENT_KEY,
    cl.AGENT_ID,
    cl.AGENT_NAME,
    cl.AGENT_GROUP,
    cl.EXTENSION                                                  AS AGENT_EXTENSION,

    -- Custom columns
  cl.CUSTOM_INTERNALTRANSFERDID	as 	INTERNAL_TRANSFERD_ID,
cl.CUSTOM_PARTICIPATEINSURVEY	as 	PARTICIPATE_IN_SURVEY,
cl.CUSTOM_SURVEYQUESTION1	as 	SURVEY_QUESTION1,
cl.CUSTOM_SURVEYQUESTION2	as 	SURVEY_QUESTION2,
cl.CUSTOM_SURVEYQUESTION3	as 	SURVEY_QUESTION3,
	
-- Additional columns	
cl.REPORTING_FINALCAMPAIGN	as 	FINAL_CAMPAIGN,
cl.REPORTING_TRANSFERCAMPAIGN	as 	TRANSFER_CAMPAIGN,
cl.REPORTING_DISCONNECTEDIVRTIME	as 	DISCONNECTED_IVR_TIME,
cl.REPORTING_TENANTID	as 	TENANT_ID,
cl.REPORTING_DISCONNECTEDIVRMENU	as 	DISCONNECTED_IVR_MENU,
    cl.COST as CALL_COST_USD,

    -- Resident key from matched resident record
    rm.RESIDENT_KEY,

    -- Lead key: hash of the first available phone across lead and resident sources
    HASH(COALESCE(
        lm.PRIMARY_CONTACT_PHONE__C,
        rm.MOBILE_PHONE_NUMBER,
        rm.HOME_PHONE_NUMBER,
        rm.OFFICE_PHONE_NUMBER
    ))                                                            AS LEAD_KEY,

    -- Customer email: prefer lead email, fall back to resident email
    COALESCE(lm.PRIMARY_CONTACT_EMAIL__C, rm.EMAIL_ADDRESS)       AS CUSTOMER_EMAIL,

    -- Resolve customer name: prefer lead name, fall back to resident first + last
    COALESCE(initcap(lm.NAME), initcap(CONCAT(rm.FIRST_NAME, ' ', rm.LAST_NAME))) AS CUSTOMER_NAME

FROM call_log cl

-- Left join to pre-matched lead (already deduplicated to one per call)
LEFT OUTER JOIN lead_matched lm
    ON cl.CALL_ID   = lm.CALL_ID
    AND cl.TIMESTAMP = lm.TIMESTAMP

-- Left join to pre-matched resident (already deduplicated to one per call)
LEFT OUTER JOIN resident_matched rm
    ON cl.CALL_ID   = rm.CALL_ID
    AND cl.TIMESTAMP = rm.TIMESTAMP
    
    
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_CALL;