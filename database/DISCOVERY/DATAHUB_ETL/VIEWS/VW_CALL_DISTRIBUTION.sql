/*CHANGE*/

CREATE OR REPLACE VIEW DATAHUB_ETL.VW_CALL_DISTRIBUTION (
    CALL_DISTRIBUTION_KEY,
    CALL_DTM,
    CALL_ID,
    CAMPAIGN,
    CALL_TYPE,
    MEDIA_TYPE,
    AGENT_ID,
    AGENT_GROUP,
    AGENT_NAME,
    ABANDONED_IND,
    QUEUE_CALLBACK_REGISTERED_IND,
    SERVICE_LEVEL_IND,
    DISPOSITION,
    CALL_SKILL,
    CONSULTS_COUNT,
    CONSULTS_ANSWERED_COUNT,
    HOLDS_COUNT,
    CONFERENCES_COUNT,
    PARKS_COUNT,
    TRANSFERS_COUNT,
    TIME_TO_ABANDON_TIME,
    TIME_TO_ABANDON_TIME_SECONDS,
    TIME_TO_ABANDON_DURATION,
    QUEUE_CALLBACK_WAIT_TIME,
    QUEUE_CALLBACK_WAIT_TIME_SECONDS,
    QUEUE_CALLBACK_WAIT_DURATION,
    TOTAL_QUEUE_TIME,
    TOTAL_QUEUE_TIME_SECONDS,
    TOTAL_QUEUE_DURATION,
    QUEUE_WAIT_TIME,
    QUEUE_WAIT_TIME_SECONDS,
    QUEUE_WAIT_DURATION,
    SPEED_OF_ANSWER_TIME,
    SPEED_OF_ANSWER_TIME_SECONDS,
    AFTER_CALL_WORK_TIME,
    AFTER_CALL_WORK_TIME_SECONDS,
    RING_TIME,
    RING_TIME_SECONDS,
    CONFERENCE_TIME,
    CONFERENCE_TIME_SECONDS,
    IVR_TIME,
    IVR_TIME_SECONDS,
    TALK_TIME,
    TALK_TIME_SECONDS,
    HANDLE_TIME,
    HANDLE_TIME_SECONDS,
    PARK_TIME,
    PARK_TIME_SECONDS,
    TALK_TIME_LESS_HOLD_AND_PARK_TIME,
    TALK_TIME_LESS_HOLD_AND_PARK_TIME_SECONDS,
    CONSULT_TIME,
    CONSULT_TIME_SECONDS,
    HOLD_TIME,
    HOLD_TIME_SECONDS
)
AS
SELECT
    HASH(TIMESTAMP || CALL_ID || DISPOSITION)    AS CALL_DISTRIBUTION_KEY,
    TIMESTAMP                                    AS CALL_DTM,
    CALL_ID                                      AS CALL_ID,
    CAMPAIGN                                     AS CAMPAIGN,
    CALL_TYPE                                    AS CALL_TYPE,
    MEDIA_TYPE                                   AS MEDIA_TYPE,
    AGENT                                        AS AGENT_ID,
    AGENT_GROUP                                  AS AGENT_GROUP,
    AGENT_NAME                                   AS AGENT_NAME,
    ABANDONED                                    AS ABANDONED_IND,
    QUEUE_CALLBACK_REGISTERED                    AS QUEUE_CALLBACK_REGISTERED_IND,
    SERVICE_LEVEL                                AS SERVICE_LEVEL_IND,
    DISPOSITION                                  AS DISPOSITION,
    SKILL                                        AS CALL_SKILL,
    CONSULTS                                     AS CONSULTS_COUNT,
    CONSULTS_ANSWERED                            AS CONSULTS_ANSWERED_COUNT,
    HOLDS                                        AS HOLDS_COUNT,
    CONFERENCES                                  AS CONFERENCES_COUNT,
    PARKS                                        AS PARKS_COUNT,
    TRANSFERS                                    AS TRANSFERS_COUNT,

    TIME_TO_ABANDON                              AS TIME_TO_ABANDON_TIME,
    SPLIT_PART(TIME_TO_ABANDON, ':', 1) * 3600
        + SPLIT_PART(TIME_TO_ABANDON, ':', 2) * 60
        + SPLIT_PART(TIME_TO_ABANDON, ':', 3)   AS TIME_TO_ABANDON_TIME_SECONDS,
    FLOOR(SPLIT_PART(TIME_TO_ABANDON, ':', 1) / 24) || 'd:'
        || MOD(SPLIT_PART(TIME_TO_ABANDON, ':', 1)::INT, 24) || 'h:'
        || SPLIT_PART(TIME_TO_ABANDON, ':', 2) || 'm:'
        || FLOOR(SPLIT_PART(TIME_TO_ABANDON, ':', 3)) || 's' AS TIME_TO_ABANDON_DURATION,

    QUEUE_CALLBACK_WAIT_TIME                     AS QUEUE_CALLBACK_WAIT_TIME,
    SPLIT_PART(QUEUE_CALLBACK_WAIT_TIME, ':', 1) * 3600
        + SPLIT_PART(QUEUE_CALLBACK_WAIT_TIME, ':', 2) * 60
        + SPLIT_PART(QUEUE_CALLBACK_WAIT_TIME, ':', 3) AS QUEUE_CALLBACK_WAIT_TIME_SECONDS,
    FLOOR(SPLIT_PART(QUEUE_CALLBACK_WAIT_TIME, ':', 1) / 24) || 'd:'
        || MOD(SPLIT_PART(QUEUE_CALLBACK_WAIT_TIME, ':', 1)::INT, 24) || 'h:'
        || SPLIT_PART(QUEUE_CALLBACK_WAIT_TIME, ':', 2) || 'm:'
        || FLOOR(SPLIT_PART(QUEUE_CALLBACK_WAIT_TIME, ':', 3)) || 's' AS QUEUE_CALLBACK_WAIT_DURATION,

    TOTAL_QUEUE_TIME                             AS TOTAL_QUEUE_TIME,
    SPLIT_PART(TOTAL_QUEUE_TIME, ':', 1) * 3600
        + SPLIT_PART(TOTAL_QUEUE_TIME, ':', 2) * 60
        + SPLIT_PART(TOTAL_QUEUE_TIME, ':', 3)  AS TOTAL_QUEUE_TIME_SECONDS,
    FLOOR(SPLIT_PART(TOTAL_QUEUE_TIME, ':', 1) / 24) || 'd:'
        || MOD(SPLIT_PART(TOTAL_QUEUE_TIME, ':', 1)::INT, 24) || 'h:'
        || SPLIT_PART(TOTAL_QUEUE_TIME, ':', 2) || 'm:'
        || FLOOR(SPLIT_PART(TOTAL_QUEUE_TIME, ':', 3)) || 's' AS TOTAL_QUEUE_DURATION,

    QUEUE_WAIT_TIME                              AS QUEUE_WAIT_TIME,
    SPLIT_PART(QUEUE_WAIT_TIME, ':', 1) * 3600
        + SPLIT_PART(QUEUE_WAIT_TIME, ':', 2) * 60
        + SPLIT_PART(QUEUE_WAIT_TIME, ':', 3)   AS QUEUE_WAIT_TIME_SECONDS,
    FLOOR(SPLIT_PART(QUEUE_WAIT_TIME, ':', 1) / 24) || 'd:'
        || MOD(SPLIT_PART(QUEUE_WAIT_TIME, ':', 1)::INT, 24) || 'h:'
        || SPLIT_PART(QUEUE_WAIT_TIME, ':', 2) || 'm:'
        || FLOOR(SPLIT_PART(QUEUE_WAIT_TIME, ':', 3)) || 's' AS QUEUE_WAIT_DURATION,

    SPEED_OF_ANSWER                              AS SPEED_OF_ANSWER_TIME,
    SPLIT_PART(SPEED_OF_ANSWER, ':', 1) * 3600
        + SPLIT_PART(SPEED_OF_ANSWER, ':', 2) * 60
        + SPLIT_PART(SPEED_OF_ANSWER, ':', 3)   AS SPEED_OF_ANSWER_TIME_SECONDS,

    AFTER_CALL_WORK_TIME                         AS AFTER_CALL_WORK_TIME,
    SPLIT_PART(AFTER_CALL_WORK_TIME, ':', 1) * 3600
        + SPLIT_PART(AFTER_CALL_WORK_TIME, ':', 2) * 60
        + SPLIT_PART(AFTER_CALL_WORK_TIME, ':', 3) AS AFTER_CALL_WORK_TIME_SECONDS,

    RING_TIME                                    AS RING_TIME,
    SPLIT_PART(RING_TIME, ':', 1) * 3600
        + SPLIT_PART(RING_TIME, ':', 2) * 60
        + SPLIT_PART(RING_TIME, ':', 3)         AS RING_TIME_SECONDS,

    CONFERENCE_TIME                              AS CONFERENCE_TIME,
    SPLIT_PART(CONFERENCE_TIME, ':', 1) * 3600
        + SPLIT_PART(CONFERENCE_TIME, ':', 2) * 60
        + SPLIT_PART(CONFERENCE_TIME, ':', 3)   AS CONFERENCE_TIME_SECONDS,

    IVR_TIME                                     AS IVR_TIME,
    SPLIT_PART(IVR_TIME, ':', 1) * 3600
        + SPLIT_PART(IVR_TIME, ':', 2) * 60
        + SPLIT_PART(IVR_TIME, ':', 3)          AS IVR_TIME_SECONDS,

    TALK_TIME                                    AS TALK_TIME,
    SPLIT_PART(TALK_TIME, ':', 1) * 3600
        + SPLIT_PART(TALK_TIME, ':', 2) * 60
        + SPLIT_PART(TALK_TIME, ':', 3)         AS TALK_TIME_SECONDS,

    HANDLE_TIME                                  AS HANDLE_TIME,
    SPLIT_PART(HANDLE_TIME, ':', 1) * 3600
        + SPLIT_PART(HANDLE_TIME, ':', 2) * 60
        + SPLIT_PART(HANDLE_TIME, ':', 3)       AS HANDLE_TIME_SECONDS,

    PARK_TIME                                    AS PARK_TIME,
    SPLIT_PART(PARK_TIME, ':', 1) * 3600
        + SPLIT_PART(PARK_TIME, ':', 2) * 60
        + SPLIT_PART(PARK_TIME, ':', 3)         AS PARK_TIME_SECONDS,

    TALK_TIME_LESS_HOLD_AND_PARK                 AS TALK_TIME_LESS_HOLD_AND_PARK_TIME,
    SPLIT_PART(TALK_TIME_LESS_HOLD_AND_PARK, ':', 1) * 3600
        + SPLIT_PART(TALK_TIME_LESS_HOLD_AND_PARK, ':', 2) * 60
        + SPLIT_PART(TALK_TIME_LESS_HOLD_AND_PARK, ':', 3) AS TALK_TIME_LESS_HOLD_AND_PARK_TIME_SECONDS,

    CONSULT_TIME                                 AS CONSULT_TIME,
    SPLIT_PART(CONSULT_TIME, ':', 1) * 3600
        + SPLIT_PART(CONSULT_TIME, ':', 2) * 60
        + SPLIT_PART(CONSULT_TIME, ':', 3)      AS CONSULT_TIME_SECONDS,

    HOLD_TIME                                    AS HOLD_TIME,
    SPLIT_PART(HOLD_TIME, ':', 1) * 3600
        + SPLIT_PART(HOLD_TIME, ':', 2) * 60
        + SPLIT_PART(HOLD_TIME, ':', 3)         AS HOLD_TIME_SECONDS

FROM RAW_FIVE9_ETL.ACD_QUEUE;





/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_CALL_DISTRIBUTION;