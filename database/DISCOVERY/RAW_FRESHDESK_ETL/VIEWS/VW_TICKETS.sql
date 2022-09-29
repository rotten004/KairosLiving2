/*CHANGE*/
CREATE OR REPLACE VIEW raw_freshdesk_etl.vw_tickets AS 
WITH CTE AS (
    SELECT metadata$filename    AS FILEDATA 
          ,PARSE_JSON($1)       AS ROWDATA 
      FROM @STAGE.AZSTAGE/freshdesk/tickets/ (FILE_FORMAT => 'STAGE.JSON_FORMAT') AS a 
)
SELECT TRY_TO_NUMBER(ROWDATA:id::STRING,38,0)                           AS ID 
      ,TRY_TO_TIMESTAMP(ROWDATA:stats:agent_responded_at::STRING)       AS AGENT_RESPONDED_AT 
      ,TRY_TO_NUMBER(ROWDATA:associated_tickets_count::STRING,18,0)     AS ASSOCIATED_TICKETS_COUNT 
      ,ROWDATA:association_type::STRING                                 AS ASSOCIATION_TYPE 
      ,PARSE_JSON(ROWDATA:cc_emails)                                    AS CC_EMAILS 
      ,ROWDATA:custom_fields:cf_fsm_appointment_end_time                AS CF_FSM_APPOINTMENT_END_TIME 
      ,ROWDATA:custom_fields:cf_fsm_appointment_start_time              AS CF_FSM_APPOINTMENT_START_TIME 
      ,ROWDATA:custom_fields:cf_postshowing_follow_up_status            AS CF_POSTSHOWING_FOLLOW_UP_STATUS 
      ,TRY_TO_TIMESTAMP(ROWDATA:stats:closed_at::STRING)                AS CLOSED_AT 
      ,ROWDATA:company_id::STRING                                       AS COMPANY_ID 
      ,TRY_TO_TIMESTAMP(ROWDATA:created_at::STRING)                     AS CREATED_AT 
      ,TRY_TO_TIMESTAMP(ROWDATA:due_by::STRING)                         AS DUE_BY 
      ,TRY_TO_NUMBER(ROWDATA:email_config_id::STRING,38,0)              AS EMAIL_CONFIG_ID 
      ,TRY_TO_TIMESTAMP(ROWDATA:stats:first_responded_at::STRING)       AS FIRST_RESPONDED_AT 
      ,TRY_TO_TIMESTAMP(ROWDATA:fr_due_by::STRING)                      AS FR_DUE_BY 
      ,TRY_TO_BOOLEAN(ROWDATA:fr_escalated::STRING)                     AS FR_ESCALATED 
      ,PARSE_JSON(ROWDATA:fwd_emails)                                   AS FWD_EMAILS 
      ,TRY_TO_NUMBER(ROWDATA:group_id::STRING,38,0)                     AS GROUP_ID 
      ,TRY_TO_BOOLEAN(ROWDATA:is_escalated::STRING)                     AS IS_ESCALATED 
      ,TRY_TO_TIMESTAMP(ROWDATA:stats:pending_since::STRING)            AS PENDING_SINCE 
      ,TRY_TO_NUMBER(ROWDATA:priority::STRING,4,0)                      AS PRIORITY 
      ,TRY_TO_NUMBER(ROWDATA:product_id::STRING,38,0)                   AS PRODUCT_ID 
      ,TRY_TO_TIMESTAMP(ROWDATA:stats:reopened_at::STRING)              AS REOPENED_AT 
      ,PARSE_JSON(ROWDATA:reply_cc_emails)                              AS REPLY_CC_EMAILS 
      ,ROWDATA:requester:email::STRING                                          AS REQUESTER_EMAIL
      ,TRY_TO_NUMBER(ROWDATA:requester:id::STRING,38,0)                         AS REQUESTER_ID 
      ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(ROWDATA:requester:mobile::STRING)     AS REQUESTER_MOBILE
      ,ROWDATA:requester:name::STRING                                           AS REQUESTER_NAME
      ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(ROWDATA:requester:phone::STRING)      AS REQUESTER_PHONE
      ,TRY_TO_TIMESTAMP(ROWDATA:stats:requester_responded_at::STRING)           AS REQUESTER_RESPONDED_AT 
      ,TRY_TO_TIMESTAMP(ROWDATA:stats:resolved_at::STRING)              AS RESOLVED_AT 
      ,TRY_TO_NUMBER(ROWDATA:responder_id::STRING,38,0)                 AS RESPONDER_ID 
      ,TRY_TO_NUMBER(ROWDATA:source::STRING,4,0)                        AS SOURCE 
      ,TRY_TO_BOOLEAN(ROWDATA:spam::STRING)                             AS SPAM
      ,TRY_TO_NUMBER(ROWDATA:status::STRING,4,0)                        AS STATUS 
      ,TRY_TO_TIMESTAMP(ROWDATA:stats:status_updated_at::STRING)        AS STATUS_UPDATED_AT 
      ,ROWDATA:subject::STRING                                          AS SUBJECT 
      ,ROWDATA:support_email::STRING                                    AS SUPPORT_EMAIL 
      ,PARSE_JSON(ROWDATA:tags)                                         AS TAGS 
      ,PARSE_JSON(ROWDATA:ticket_cc_emails)                             AS TICKET_CC_EMAILS 
      ,PARSE_JSON(ROWDATA:to_emails)                                    AS TO_EMAILS 
      ,ROWDATA:type::STRING                                             AS TYPE 
      ,TRY_TO_TIMESTAMP(ROWDATA:updated_at::STRING)                     AS UPDATED_AT 
      ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                              AS ETL_INSERTED_DATE 
      ,CURRENT_USER()                                                   AS ETL_INSERTED_BY 
FROM CTE 
WHERE ID IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY ID ORDER BY NVL(UPDATED_AT,'1900-01-01'::TIMESTAMP_NTZ(9)) DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_freshdesk_etl.vw_tickets;