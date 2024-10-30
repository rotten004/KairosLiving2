/*CHANGE*/ 
 
CREATE OR REPLACE TABLE STAGE.SALESFORCE_CONTACT (
    Id                                      VARCHAR(18)
    ,IsDeleted                              BOOLEAN
    ,MasterRecordId                         VARCHAR(18)
    ,AccountId                              VARCHAR(18)
    ,LastName                               VARCHAR(80)
    ,FirstName                              VARCHAR(40)
    ,Salutation                             VARCHAR(40)
    ,MiddleName                             VARCHAR(40)
    ,Suffix                                 VARCHAR(40)
    ,Name                                   VARCHAR(121)
    ,MailingStreet                          VARCHAR(255)
    ,MailingCity                            VARCHAR(40)
    ,MailingState                           VARCHAR(80)
    ,MailingPostalCode                      VARCHAR(20)
    ,MailingCountry                         VARCHAR(80)
    ,MailingLatitude                        NUMBER(18,15)
    ,MailingLongitude                       NUMBER(18,15)
    ,MailingGeocodeAccuracy                 VARCHAR(40)
    ,Phone                                  VARCHAR(40)
    ,Fax                                    VARCHAR(40)
    ,MobilePhone                            VARCHAR(40)
    ,ReportsToId                            VARCHAR(18)
    ,Email                                  VARCHAR(80)
    ,Title                                  VARCHAR(128)
    ,Department                             VARCHAR(80)
    ,OwnerId                                VARCHAR(18)
    ,CreatedDate                            DATE
    ,CreatedById                            VARCHAR(18)
    ,LastModifiedDate                       DATE
    ,LastModifiedById                       VARCHAR(18)
    ,SystemModstamp                         DATE
    ,LastActivityDate                       DATE
    ,LastCURequestDate                      DATE
    ,LastCUUpdateDate                       DATE
    ,LastViewedDate                         DATE
    ,LastReferencedDate                     DATE
    ,EmailBouncedReason                     VARCHAR(255)
    ,EmailBouncedDate                       DATE
    ,IsEmailBounced                         BOOLEAN
    ,PhotoUrl                               VARCHAR(255)
    ,Jigsaw                                 VARCHAR(20)
    ,JigsawContactId                        VARCHAR(20)
    ,IndividualId                           VARCHAR(18)
    ,Deal__c                                VARCHAR(18)
    ,Additional_Seller__c                   BOOLEAN
    ,Additional_Seller_2__c                 BOOLEAN
    ,Additional_Broker__c                   BOOLEAN
    ,Region__c                              VARCHAR(255)
    ,Contact_Type__c                        VARCHAR(255)
    ,Contact_Subtype__c                     VARCHAR(255)
    ,Primary_Contact_Phone__c               VARCHAR(40)
    ,smagicinteract__SMSOptOut__c           BOOLEAN
    ,Tags__c                                VARCHAR(255)
    
    ,ETL_INSERTED_DATE                      TIMESTAMP_NTZ(9) NOT NULL 
    ,ETL_INSERTED_BY                        VARCHAR(100) NOT NULL 
    ,IS_CURRENT                             BOOLEAN NOT NULL 
    ,ETL_TASK_KEY                           NUMBER(38,0) NOT NULL 
); 

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS STAGE.SALESFORCE_CONTACT;