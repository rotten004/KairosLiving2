/*CHANGE*/
CREATE OR REPLACE TABLE SALESFORCE.LEAD_LEASING (
        TABLE_KEY                                   VARCHAR(50) NOT NULL
        ,ID                                         VARCHAR(50) NOT NULL
        ,Name                                       VARCHAR(255)
        ,Company                                    VARCHAR(255)
        ,OwnerId                                    VARCHAR(255)
        ,RecordTypeId                               VARCHAR(255)
        ,CreatedDate                                TIMESTAMP_NTZ(9)
        ,CreatedById                                VARCHAR(255)
        ,Status                                     VARCHAR(255)
        ,City                                       VARCHAR(255)
        ,Email                                      VARCHAR(255)
        ,LastActivityDate                           TIMESTAMP_NTZ(9)
        ,LastModifiedDate                           TIMESTAMP_NTZ(9)
        ,LastModifiedById                           VARCHAR(255)
        ,Address__c                                 VARCHAR(255)
        ,Baths__c                                   NUMBER(4,1)
        ,Beds__c                                    NUMBER(4,0)
        ,Days_on_Market__c                          NUMBER(4,0)
        ,Latitude__c                                VARCHAR(255)
        ,Longitude__c                               VARCHAR(255)
        ,Lead_Date__c                               DATE
        ,Lead_Source__c                             VARCHAR(255)
        ,LeadManual__c                              BOOLEAN
        ,Market_MSA__c                              VARCHAR(255)
        ,Matching_Rule__c                           BOOLEAN
        ,Move_in_Date__c                            DATE
        ,Primary_Contact_Phone__c                   VARCHAR(50) NOT NULL
        ,Primary_Contact_Email__c                   VARCHAR(255)
        ,Priority__c                                VARCHAR(255)
        ,PostalCode                                 VARCHAR(255)
        ,Property_of_Interest__c                    VARCHAR(255)
        ,Recent_Activity__c                         VARCHAR(255)
        ,Snowflake_Contact_Key__c                   VARCHAR(255)
        ,Street                                     VARCHAR(255)
        ,State                                      VARCHAR(255)
        ,Type__c                                    VARCHAR(255)
        ,Unique_Id__c                               VARCHAR(255)
        ,Yardi_Master_Status__c                     VARCHAR(255)
        ,Yardi_Property__c                          VARCHAR(255)
        ,Yardi_Property_Code__c                     VARCHAR(255)
        ,Yardi_Property_Status__c                   VARCHAR(255)
        ,Scheduled_Showing_Date__c                  DATE
        ,Rent_Ready_Date__c                         DATE
        ,Listed_Rental_Price__c                     NUMBER(5,0)
        ,Active_Yardi_Guest_Cards__c                NUMBER(4,0)
        ,Amenity_Fee__c                             NUMBER(4,0)
        ,Concession_Amount__c                       NUMBER(4,0)
        ,Rently_Property_Status__c                  VARCHAR(255)
        ,Date_Entered_Status__c                     TIMESTAMP_NTZ(9)
        ,Rently_Showing_Status__c                   VARCHAR(255)
        ,Yardi_Prospects__c                         VARCHAR(255)
        ,Days_in_Status__c                          NUMBER(4,0)
        ,Hot_Lead__c                                VARCHAR(255)
        ,Self_Reported_Credit_Score_Max__c          NUMBER(4,0)
        ,Self_Reported_Credit_Score_Min__c          NUMBER(4,0)
        ,Employment_Details__c                      VARCHAR(255)
        ,Pet_Detail__c                              VARCHAR(255)
        ,Deal_Source__c                             VARCHAR(255)

	,ETL_INSERTED_DATE                          TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY                            VARCHAR(100) NOT NULL
	,IS_CURRENT                                 BOOLEAN NOT NULL
	,ETL_TASK_KEY                               NUMBER(38,0) NOT NULL
        ,HASH_DIFF_KEY                              VARCHAR(40) NOT NULL

        ,CONSTRAINT PK_SALESFORCE_LEAD_LEASING      PRIMARY KEY (TABLE_KEY)
        ,CONSTRAINT UK_SALESFORCE_LEAD_LEASING      UNIQUE (Primary_Contact_Phone__c, ETL_INSERTED_DATE)
);

/*ROLLBACK*/
SELECT 1;