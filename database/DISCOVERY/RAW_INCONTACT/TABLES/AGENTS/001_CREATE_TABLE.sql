/*CHANGE*/
CREATE OR REPLACE TABLE RAW_INCONTACT.AGENTS (
      AGENTS_KEY                            VARCHAR(40)         NOT NULL
      ,agentId                              NUMBER(38,0)        NOT NULL 
      ,lastName                             VARCHAR
      ,firstName                            VARCHAR
      ,middleName                           VARCHAR
      ,address1                             VARCHAR
      ,address2                             VARCHAR 
      ,city                                 VARCHAR
      ,state                                VARCHAR
      ,zipCode                              VARCHAR
      ,country                              VARCHAR 
      ,countryName                          VARCHAR
      ,telephone1                           VARCHAR
      ,telephone2                           VARCHAR     
      ,agentChatThreshold                   NUMBER(18,0)
      ,agentContactAutoFocus                BOOLEAN
      ,agentDeliveryMode                    VARCHAR
      ,agentEmailThreshold                  NUMBER(18,0)
      ,agentMaxVersion                      NUMBER(18,0)
      ,agentPhoneTimeout                    VARCHAR
      ,agentPhoneTimeoutSeconds             NUMBER(18,0)
      ,agentRequestContact                  BOOLEAN
      ,agentTotalContactCount               NUMBER(18,0)
      ,agentVoiceThreshold                  NUMBER(18,0)
      ,agentWorkItemThreshold               NUMBER(18,0)
      ,apiKey                               VARCHAR
      ,atHome                               BOOLEAN
      ,chatRefusalTimeout                   NUMBER(18,0)
      ,chatThreshold                        NUMBER(18,0)
      ,combinedUserNameDomain               VARCHAR
      ,contactAutoFocus                     BOOLEAN
      ,createDate                           TIMESTAMP_NTZ(9)
      ,crmUserName                          VARCHAR
      ,customerCard                         BOOLEAN
      ,defaultDialingPattern                VARCHAR
      ,defaultDialingPatternName            VARCHAR
      ,deliveryMode                         VARCHAR
      ,digitalRefusalTimeout                NUMBER(18,0)
      ,digitalThreshold                     NUMBER(18,0)
      ,emailAddress                         VARCHAR
      ,emailRefusalTimeout                  NUMBER(18,0)
      ,emailThreshold                       NUMBER(18,0)
      ,employmentType                       VARCHAR
      ,employmentTypeName                   VARCHAR
      ,federatedID                          NUMBER(38,0)
      ,hireDate                             TIMESTAMP_NTZ(9)
      ,hiringSource                         VARCHAR
      ,hourlyCost                           VARCHAR
      ,inactiveDate                         TIMESTAMP_NTZ(9)
      ,internalID                           NUMBER(38,0)
      ,isActive                             BOOLEAN
      ,isBillable                           BOOLEAN
      ,isOpenIdProfileComplete              BOOLEAN
      ,isSupervisor                         BOOLEAN
      ,isWhatIfAgent                        BOOLEAN
      ,issuer                               VARCHAR
      ,lastLogin                            TIMESTAMP_NTZ(9)
      ,lastUpdated                          TIMESTAMP_NTZ(9)
      ,location                             VARCHAR
      ,locked                               BOOLEAN
      ,loginAuthenticatorId                 VARCHAR
      ,maxConcurrentChats                   NUMBER(18,0)
      ,maxEmailAutoParkingLimit             NUMBER(18,0)
      ,maxPreview                           BOOLEAN
      ,noFixedAddress                       VARCHAR
      ,notes                                VARCHAR
      ,ntLoginName                          VARCHAR
      ,phoneRefusalTimeout                  NUMBER(18,0)
      ,profileID                            NUMBER(38,0)
      ,profileName                          VARCHAR
      ,recordingNumbers                     VARIANT 
      ,referral                             VARCHAR
      ,rehireStatus                         BOOLEAN
      ,reportToID                           NUMBER(38,0)
      ,reportToName                         VARCHAR
      ,requestContact                       BOOLEAN
      ,rowNumber                            NUMBER(38,0)
      ,sendEmailNotifications               BOOLEAN 
      ,sipUser                              VARCHAR
      ,smsRefusalTimeout                    NUMBER(18,0)
      ,smsThreshold                         NUMBER(18,0)
      ,subject                              VARCHAR
      ,systemDomain                         VARCHAR
      ,systemUser                           VARCHAR
      ,teamID                               NUMBER(38,0)
      ,teamName                             VARCHAR
      ,teamUuid                             VARCHAR
      ,terminationDate                      TIMESTAMP_NTZ(9)
      ,timeDisplayFormat                    VARCHAR
      ,timeZone                             VARCHAR
      ,timeZoneOffset                       VARCHAR
      ,totalContactCount                    NUMBER(18,0)
      ,userID                               VARCHAR
      ,userName                             VARCHAR
      ,userNameDomain                       VARCHAR
      ,userType                             VARCHAR
      ,useAgentTimeZone                     BOOLEAN
      ,useTeamChatThreshold                 BOOLEAN
      ,useTeamContactAutoFocus              BOOLEAN
      ,useTeamDigitalThreshold              BOOLEAN
      ,useTeamDeliveryModeSettings          BOOLEAN
      ,useTeamEmailAutoParkingLimit         BOOLEAN
      ,useTeamEmailThreshold                BOOLEAN
      ,useTeamMaxConcurrentChats            BOOLEAN
      ,useTeamRequestContact                BOOLEAN
      ,useTeamSmsThreshold                  BOOLEAN
      ,useTeamVoiceThreshold                BOOLEAN
      ,useTeamWorkItemThreshold             BOOLEAN
      ,voicemailRefusalTimeout              NUMBER(18,0)
      ,voiceThreshold                       NUMBER(18,0)
      ,workItemRefusalTimeout               NUMBER(18,0)
      ,workItemThreshold                    NUMBER(18,0)
      ,custom1                              VARCHAR
      ,custom2                              VARCHAR
      ,custom3                              VARCHAR
      ,custom4                              VARCHAR
      ,custom5                              VARCHAR
      ,etl_inserted_by                      VARCHAR             NOT NULL 
      ,etl_inserted_date                    TIMESTAMP_NTZ(9)    NOT NULL 
      ,ETL_TASK_KEY           	            NUMBER(38,0)        NOT NULL
      ,HASH_DIFF_KEY          	            VARCHAR(40)         NOT NULL

   ,CONSTRAINT pk_agents	PRIMARY KEY (agents_key)
   ,CONSTRAINT uk_agents 	UNIQUE (agentid)
)
;

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_incontact.agents;