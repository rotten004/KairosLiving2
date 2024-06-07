/*CHANGE*/

CREATE OR REPLACE TABLE SALESFORCE.EMAIL_SMS_COMMUNICATION_LOG (
    TABLE_KEY                                   VARCHAR(50)
    ,Id                                         VARCHAR(18)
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
    ,HASH_DIFF_KEY                              VARCHAR(40) NOT NULL 
    ,CONSTRAINT PK_SALESFORCE_CASE              PRIMARY KEY(TABLE_KEY)
    ,CONSTRAINT AK1_SALESFORCE_CASE             UNIQUE(ID, ETL_INSERTED_DATE)
)
;

/*ROLLBACK*/
DROP TABLE IF EXISTS SALESFORCE.EMAIL_SMS_COMMUNICATION_LOG