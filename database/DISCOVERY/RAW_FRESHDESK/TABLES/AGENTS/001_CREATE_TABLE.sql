/*CHANGE*/
CREATE OR REPLACE TABLE raw_freshdesk.agents (
     AGENTS_KEY						    VARCHAR(40)			NOT NULL 
    ,ID                                 NUMBER(38,0)		NOT NULL 
    ,AGENT_LEVEL_ID                     NUMBER(38,0)
    ,AVAILABLE_SINCE                    TIMESTAMP_NTZ(9)
    ,CONTACT_ACTIVE                     BOOLEAN 
    ,CONTACT_CREATED_AT                 TIMESTAMP_NTZ(9)
    ,CONTACT_EMAIL                      VARCHAR
    ,CONTACT_JOB_TITLE                  VARCHAR
    ,CONTACT_LANGUAGE                   VARCHAR
    ,CONTACT_LAST_LOGIN_AT              TIMESTAMP_NTZ(9) 
    ,CONTACT_MOBILE                     VARCHAR
    ,CONTACT_NAME                       VARCHAR
    ,CONTACT_TIME_ZONE                  VARCHAR 
    ,CONTACT_UPDATED_AT                 TIMESTAMP_NTZ(9) 
    ,CREATED_AT                         TIMESTAMP_NTZ(9)
    ,LAST_ACTIVE_AT                     TIMESTAMP_NTZ(9)
    ,OCCASIONAL                         BOOLEAN 
    ,SIGNATURE                          VARCHAR
    ,TICKET_SCOPE                       NUMBER(4,0)
    ,TYPE                               VARCHAR 
    ,UPDATED_AT                         TIMESTAMP_NTZ(9)
	,ETL_INSERTED_DATE 	                TIMESTAMP_NTZ(9)	NOT NULL DEFAULT CURRENT_TIMESTAMP
    ,ETL_INSERTED_BY 	                VARCHAR 			NOT NULL DEFAULT CURRENT_USER 
  	,ETL_TASK_KEY						NUMBER(38,0) 		NOT NULL DEFAULT 1
 	,HASH_DIFF_KEY						VARCHAR(40)			NOT NULL

	,CONSTRAINT pk_agents	PRIMARY KEY (agents_key)
	,CONSTRAINT uk_agents 	UNIQUE (id)
)
;

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_freshdesk.agents;
