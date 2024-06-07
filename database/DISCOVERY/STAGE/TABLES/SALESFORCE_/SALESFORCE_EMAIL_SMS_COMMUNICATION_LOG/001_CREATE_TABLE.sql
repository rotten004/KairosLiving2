/*CHANGE*/

CREATE OR REPLACE TABLE STAGE.SALESFORCE_EMAIL_SMS_COMMUNICATION_LOG (
    Id                                          VARCHAR(18)
    ,OwnerId                                    VARCHAR(18)    
    ,IsDeleted                                  BOOLEAN
    ,Name                                       VARCHAR(255)
    ,CreatedDate                                TIMESTAMP_NTZ
    ,CreatedById                                VARCHAR(18)
    ,LastModifiedDate                           TIMESTAMP_NTZ
    ,LastModifiedById                           VARCHAR(18)
    ,SystemModStamp                             TIMESTAMP_NTZ
    ,CommunicationType__c                       VARCHAR(255)
    ,Email_Message_Content__c                   VARCHAR
    ,Email_Subject__c                           VARCHAR(5000)                       
    ,From_Address__c                            VARCHAR(5000)
    ,Related_To_Object__c                       VARCHAR(18)
    ,Related_To__c                              VARCHAR(18)
    ,Sent__c                                    BOOLEAN
    ,SMS_Message_Content__c                     VARCHAR(5000)
    ,Timestamp__c                               TIMESTAMP_NTZ
    ,To_Address__c                              VARCHAR(5000)
    ,Triggering_Event__c                        VARCHAR(5000)
    ,ETL_INSERTED_DATE                          TIMESTAMP_NTZ NOT NULL
    ,ETL_INSERTED_BY                            VARCHAR(100) NOT NULL
    ,IS_CURRENT                                 BOOLEAN NOT NULL
    ,ETL_TASK_KEY                               NUMBER(38,0) NOT NULL
)
;

/*ROLLBACK*/
DROP TABLE IF EXISTS STAGE.SALESFORCE_EMAIL_SMS_COMMUNICATION_LOG