/*CHANGE*/
CREATE OR REPLACE TABLE raw_freshdesk.tickets (
     TICKETS_KEY                        VARCHAR(40)			NOT NULL 
    ,ID                                 NUMBER(38,0)		NOT NULL 
    ,AGENT_RESPONDED_AT                 TIMESTAMP_NTZ(9) 
    ,ASSOCIATED_TICKETS_COUNT           NUMBER(18,0)
    ,ASSOCIATION_TYPE                   VARCHAR
    ,CC_EMAILS                          VARIANT
    ,CF_FSM_APPOINTMENT_END_TIME        VARCHAR
    ,CF_FSM_APPOINTMENT_START_TIME      VARCHAR
    ,CF_POSTSHOWING_FOLLOW_UP_STATUS    VARCHAR
    ,CLOSED_AT                          TIMESTAMP_NTZ(9)
    ,COMPANY_ID                         VARCHAR
    ,CREATED_AT                         TIMESTAMP_NTZ(9)
    ,DUE_BY                             TIMESTAMP_NTZ(9)
    ,EMAIL_CONFIG_ID                    NUMBER(38,0)
    ,FIRST_RESPONDED_AT                 TIMESTAMP_NTZ(9)
    ,FR_DUE_BY                          TIMESTAMP_NTZ(9)
    ,FR_ESCALATED                       BOOLEAN
    ,FWD_EMAILS                         VARIANT 
    ,GROUP_ID                           NUMBER(38,0)
    ,IS_ESCALATED                       BOOLEAN
    ,PENDING_SINCE                      TIMESTAMP_NTZ(9)
    ,PRIORITY                           NUMBER(4,0)
    ,PRODUCT_ID                         NUMBER(38,0)
    ,REOPENED_AT                        TIMESTAMP_NTZ(9)
    ,REPLY_CC_EMAILS                    VARIANT 
    ,REQUESTER_EMAIL                    VARCHAR 
    ,REQUESTER_ID                       NUMBER(38,0)
    ,REQUESTER_MOBILE                   NUMBER(10,0)
    ,REQUESTER_NAME                     VARCHAR
    ,REQUESTER_PHONE                    NUMBER(10,0)
    ,REQUESTER_RESPONDED_AT             TIMESTAMP_NTZ(9)
    ,RESOLVED_AT                        TIMESTAMP_NTZ(9)
    ,RESPONDER_ID                       NUMBER(38,0)
    ,SOURCE                             NUMBER(4,0) 
    ,SPAM                               BOOLEAN
    ,STATUS                             NUMBER(4,0)
    ,STATUS_UPDATED_AT                  TIMESTAMP_NTZ(9)
    ,SUBJECT                            VARCHAR
    ,SUPPORT_EMAIL                      VARCHAR
    ,TAGS                               VARIANT
    ,TICKET_CC_EMAILS                   VARIANT
    ,TO_EMAILS                          VARIANT 
    ,TYPE                               VARCHAR 
    ,UPDATED_AT                         TIMESTAMP_NTZ(9)
    ,ETL_INSERTED_DATE                  TIMESTAMP_NTZ(9)	NOT NULL DEFAULT CURRENT_TIMESTAMP
    ,ETL_INSERTED_BY                    VARCHAR 			NOT NULL DEFAULT CURRENT_USER 
    ,ETL_TASK_KEY                       NUMBER(38,0) 		NOT NULL DEFAULT 1
    ,HASH_DIFF_KEY                      VARCHAR(40)			NOT NULL

	,CONSTRAINT pk_tickets	PRIMARY KEY (tickets_key)
	,CONSTRAINT uk_tickets 	UNIQUE (id)
)
;

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_freshdesk.tickets;
