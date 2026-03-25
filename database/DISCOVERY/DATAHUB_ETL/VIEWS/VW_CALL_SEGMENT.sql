/*CHANGE*/

CREATE OR REPLACE VIEW DATAHUB_ETL.VW_CALL_SEGMENT (
CALL_SEGMENT_KEY,
    CALL_KEY,
    CALL_SEGMENT_ID,
    SESSION_ID,
    CALL_ID,
    CONTACT_ID,
    CALL_SEGMENT_DTM,
    SEGMENT_TYPE,
    CALL_TYPE,
    RESULT,
    CONTACTED_IND,
    ABANDONED_IND,
    CALLS_COMPLETED_IN_IVR_IND,
    CALLING_PARTY,
    CALLED_PARTY,
    ANI,
    DNIS,
    CAMPAIGN,
    CAMPAIGN_TYPE,
    SKILL,
    DISPOSITION,
    SPEED_OF_ANSWER,
    SERVICE_LEVEL,
    CALL_RATE_USD,
    SEGMENT_TIME,
    THIRD_PARTY_TALK_TIME,
    THIRD_PARTY_TALK_TIME_SECONDS,
    HOLD_TIME,
    HOLD_TIME_SECONDS,
    AFTER_CALL_WORK_TIME,
    AFTER_CALL_WORK_TIME_SECONDS,
    CONSULT_TIME,
    CONSULT_TIME_SECONDS,
    PREVIEW_TIME,
    PREVIEW_TIME_SECONDS,
    RING_TIME,
    RING_TIME_SECONDS,
    CALL_TIME,
    CALL_TIME_SECONDS,
    IVR_TIME,
    IVR_TIME_SECONDS,
    QUEUE_CALLBACK_WAIT_TIME,
    QUEUE_CALLBACK_WAIT_TIME_SECONDS,
    TALK_TIME,
    TALK_TIME_SECONDS,
    CONFERENCE_TIME,
    CONFERENCE_TIME_SECONDS,
    HANDLE_TIME,
    HANDLE_TIME_SECONDS,
    PARK_TIME,
    PARK_TIME_SECONDS,
    QUEUE_WAIT_TIME,
    QUEUE_WAIT_TIME_SECONDS,
    TOTAL_QUEUE_TIME,
    TOTAL_QUEUE_TIME_SECONDS,
    CONFERENCED_COUNT,
    PARKED_COUNT,
    TRANSFERRED_COUNT,
    HOLD_COUNT,
    CALL_COST_USD,
    RESIDENT_KEY,
    LEAD_KEY,
    CUSTOMER_EMAIL,
    CUSTOMER_NAME
  ) 
  as

-- Updated: 2026-03-24 12:00
-- Description: Five9 call segment fact table with lead leasing and resident
--              contact lookups using unpivoted phone equi-joins for performance.

WITH call_segment AS (
    SELECT *
    FROM RAW_FIVE9_ETL.CALL_SEGMENT
),

-- Unpivot ANI and DNIS into a single phone column per segment
-- Enables hash joins instead of OR-based nested loops
segment_phones AS (
    SELECT CALL_SEGMENT_ID, TIMESTAMP, ANI AS PHONE_NUMBER
    FROM call_segment
    WHERE ANI IS NOT NULL
    UNION
    SELECT CALL_SEGMENT_ID, TIMESTAMP, DNIS AS PHONE_NUMBER
    FROM call_segment
    WHERE DNIS IS NOT NULL
),

lead_contacts AS (
    SELECT DISTINCT
        NAME,
        PRIMARY_CONTACT_EMAIL__C,
        PRIMARY_CONTACT_PHONE__C
    FROM SALESFORCE.LEAD_LEASING
    WHERE IS_CURRENT = 'TRUE'
      -- Semi-join filter: only keep leads whose phone appears in segment data
      AND PRIMARY_CONTACT_PHONE__C IN (SELECT PHONE_NUMBER FROM segment_phones)
),

-- Match leads back to segments via a single equi-join, then deduplicate
lead_matched AS (
    SELECT
        sp.CALL_SEGMENT_ID,
        sp.TIMESTAMP,
        ll.NAME,
        ll.PRIMARY_CONTACT_EMAIL__C,
        ll.PRIMARY_CONTACT_PHONE__C
    FROM segment_phones sp
    INNER JOIN lead_contacts ll
        ON sp.PHONE_NUMBER = ll.PRIMARY_CONTACT_PHONE__C
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY sp.CALL_SEGMENT_ID, sp.TIMESTAMP
        ORDER BY ll.NAME
    ) = 1
),

-- Manual unpivot of resident phones via UNION ALL — handles NULLs safely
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
    FROM DATAHUB_ETL.VW_RESIDENT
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
    FROM DATAHUB_ETL.VW_RESIDENT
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
    FROM DATAHUB_ETL.VW_RESIDENT
    WHERE OFFICE_PHONE_NUMBER IS NOT NULL
),

-- Deduplicate and filter resident phones to only those appearing in segment data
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
      AND PHONE_CLEAN IN (SELECT PHONE_NUMBER FROM segment_phones)
),

-- Match residents back to segments via a single equi-join, then deduplicate
resident_matched AS (
    SELECT
        sp.CALL_SEGMENT_ID,
        sp.TIMESTAMP,
        rp.RESIDENT_KEY,
        rp.FIRST_NAME,
        rp.LAST_NAME,
        rp.EMAIL_ADDRESS,
        rp.MOBILE_PHONE_NUMBER,
        rp.HOME_PHONE_NUMBER,
        rp.OFFICE_PHONE_NUMBER
    FROM segment_phones sp
    INNER JOIN resident_phones_filtered rp
        ON sp.PHONE_NUMBER = rp.PHONE_CLEAN
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY sp.CALL_SEGMENT_ID, sp.TIMESTAMP
        ORDER BY rp.LAST_NAME, rp.FIRST_NAME
    ) = 1
)

SELECT
    HASH(CONCAT(cs.CALL_SEGMENT_ID, cs.TIMESTAMP))              AS CALL_SEGMENT_KEY,
    HASH(CONCAT(cs.CALL_ID, cs.TIMESTAMP))                      AS CALL_KEY,

    cs.CALL_SEGMENT_ID,
    cs.SESSION_ID,
    cs.CALL_ID,
    cs.CONTACT_ID,
    cs.TIMESTAMP                                                  AS CALL_SEGMENT_DTM,
    cs.SEGMENT_TYPE,
    cs.CALL_TYPE,
    cs.RESULT,
    cs.CONTACTED                                                  AS CONTACTED_IND,
    cs.ABANDONED                                                  AS ABANDONED_IND,
    cs.CALLS_COMPLETED_IN_IVR                                     AS CALLS_COMPLETED_IN_IVR_IND,
    cs.CALLING_PARTY,
    cs.CALLED_PARTY,
    cs.ANI,
    cs.DNIS,
    cs.CAMPAIGN,
    cs.CAMPAIGN_TYPE,
    cs.SKILL,
    cs.DISPOSITION,
    cs.SPEED_OF_ANSWER,
    cs.SERVICE_LEVEL,
    cs.RATE                                                       AS CALL_RATE_USD,


cs.SEGMENT_TIME,
cs.THIRD_PARTY_TALK_TIME,
DATEDIFF('second', '00:00:00'::TIME, cs.THIRD_PARTY_TALK_TIME::TIME)      AS THIRD_PARTY_TALK_TIME_SECONDS,
cs.HOLD_TIME,
DATEDIFF('second', '00:00:00'::TIME, cs.HOLD_TIME::TIME)                  AS HOLD_TIME_SECONDS,
cs.AFTER_CALL_WORK_TIME,
DATEDIFF('second', '00:00:00'::TIME, cs.AFTER_CALL_WORK_TIME::TIME)      AS AFTER_CALL_WORK_TIME_SECONDS,
cs.CONSULT_TIME,
DATEDIFF('second', '00:00:00'::TIME, cs.CONSULT_TIME::TIME)               AS CONSULT_TIME_SECONDS,
cs.PREVIEW_TIME,
DATEDIFF('second', '00:00:00'::TIME, cs.PREVIEW_TIME::TIME)               AS PREVIEW_TIME_SECONDS,
cs.RING_TIME,
DATEDIFF('second', '00:00:00'::TIME, cs.RING_TIME::TIME)                  AS RING_TIME_SECONDS,
cs.CALL_TIME,
DATEDIFF('second', '00:00:00'::TIME, cs.CALL_TIME::TIME)                  AS CALL_TIME_SECONDS,
cs.IVR_TIME,
DATEDIFF('second', '00:00:00'::TIME, cs.IVR_TIME::TIME)                   AS IVR_TIME_SECONDS,
cs.QUEUE_CALLBACK_WAIT_TIME,
COALESCE(NULLIF(SPLIT_PART(cs.QUEUE_CALLBACK_WAIT_TIME, ':', 1), '')::INT, 0) * 3600
        + COALESCE(NULLIF(SPLIT_PART(cs.QUEUE_CALLBACK_WAIT_TIME, ':', 2), '')::INT, 0) * 60
        + COALESCE(FLOOR(NULLIF(SPLIT_PART(cs.QUEUE_CALLBACK_WAIT_TIME, ':', 3), '')::FLOAT), 0)::INT  
AS QUEUE_CALLBACK_WAIT_TIME_SECONDS,
cs.TALK_TIME,
DATEDIFF('second', '00:00:00'::TIME, cs.TALK_TIME::TIME)                  AS TALK_TIME_SECONDS,
cs.CONFERENCE_TIME,
DATEDIFF('second', '00:00:00'::TIME, cs.CONFERENCE_TIME::TIME)           AS CONFERENCE_TIME_SECONDS,
cs.HANDLE_TIME,
DATEDIFF('second', '00:00:00'::TIME, cs.HANDLE_TIME::TIME)               AS HANDLE_TIME_SECONDS,
cs.PARK_TIME,
DATEDIFF('second', '00:00:00'::TIME, cs.PARK_TIME::TIME)                  AS PARK_TIME_SECONDS,
cs.QUEUE_WAIT_TIME,
DATEDIFF('second', '00:00:00'::TIME, cs.QUEUE_WAIT_TIME::TIME)           AS QUEUE_WAIT_TIME_SECONDS,
cs.TOTAL_QUEUE_TIME,
    COALESCE(NULLIF(SPLIT_PART(cs.TOTAL_QUEUE_TIME, ':', 1), '')::INT, 0) * 3600
        + COALESCE(NULLIF(SPLIT_PART(cs.TOTAL_QUEUE_TIME, ':', 2), '')::INT, 0) * 60
        + COALESCE(FLOOR(NULLIF(SPLIT_PART(cs.TOTAL_QUEUE_TIME, ':', 3), '')::FLOAT), 0)::INT       AS TOTAL_QUEUE_TIME_SECONDS,




    -- Count columns
    cs.CONFERENCES                                                  AS CONFERENCED_COUNT,
    cs.PARKS                                                        as PARKED_COUNT,
    cs.TRANSFERS                                                    as TRANSFERRED_COUNT,
    cs.HOLDS                                                        as HOLD_COUNT,
    cs.COST                                                       AS CALL_COST_USD,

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

    -- Customer name: prefer source column, then lead name, then resident first + last
    COALESCE(cs.CUSTOMER_NAME, lm.NAME, CONCAT(rm.FIRST_NAME, ' ', rm.LAST_NAME)) AS CUSTOMER_NAME

FROM call_segment cs

-- Left join to pre-matched lead (already deduplicated to one per segment)
LEFT OUTER JOIN lead_matched lm
    ON cs.CALL_SEGMENT_ID = lm.CALL_SEGMENT_ID
    AND cs.TIMESTAMP       = lm.TIMESTAMP

-- Left join to pre-matched resident (already deduplicated to one per segment)
LEFT OUTER JOIN resident_matched rm
    ON cs.CALL_SEGMENT_ID = rm.CALL_SEGMENT_ID
    AND cs.TIMESTAMP       = rm.TIMESTAMP


    ;



/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_CALL_SEGMENT;