/*CHANGE*/ 
CREATE OR REPLACE TABLE SALESFORCE.YARDI_PROPERTY (
     TABLE_KEY                                  VARCHAR(50)         NOT NULL 
    ,Id                                         VARCHAR(50)         NOT NULL 
    ,Formatted_Address_ID                       VARCHAR             NOT NULL 
    ,Acquisition_Date__c                        TIMESTAMP_NTZ(9)
    ,Active_Leads__c                            NUMBER(18,0)
    ,Active_Yardi_Guest_Cards__c                NUMBER(18,0)
    ,Address__c                                 VARCHAR
    ,Amenity_Fee__c                             NUMBER(5,0)
    ,Application_Link__c                        VARCHAR
    ,Bathrooms__c                               NUMBER(4,1)
    ,Bedrooms__c                                NUMBER(4,0)
    ,City__c                                    VARCHAR
    ,Concession_Amount__c                       NUMBER(5,0)
    ,Concession_Description__c                  VARCHAR
    ,Concession_End_Date__c                     DATE
    ,Concession_Start_Date__c                   DATE
    ,CreatedById                                VARCHAR
    ,CreatedDate                                TIMESTAMP_NTZ(9)
    ,Cross_Sell_Available__c                    NUMBER(5,0)
    ,Days_On_Market__c                          NUMBER(18,0)
    ,Homes__c                                   VARCHAR(50)
    ,IsDeleted                                  BOOLEAN
    ,LastActivityDate                           TIMESTAMP_NTZ(9)
    ,LastModifiedDate                           TIMESTAMP_NTZ(9)
    ,LastModifiedById                           VARCHAR
    ,LastReferencedDate                         TIMESTAMP_NTZ(9)
    ,LastViewedDate                             TIMESTAMP_NTZ(9)
    ,Listed_Rental_Price__c                     NUMBER(5,0)
    ,Listing_Agent__c                           VARCHAR
    ,Market_MSA__c                              VARCHAR
    ,Marketing_Strategy__c                      VARCHAR
    ,Name                                       VARCHAR
    ,OwnerId                                    VARCHAR
    ,Rently_ID__c                               NUMBER(38,0)
    ,Rently_Marketing_Link__c                   VARCHAR
    ,Rently_Property_Status__c                  VARCHAR
    ,Short_URL_Application_Link__c              VARCHAR
    ,Short_URL_Rently_Marketing_Link__c         VARCHAR
    ,Rent_Ready_Date__c                         TIMESTAMP_NTZ(9)
    ,Square_feet__c                             NUMBER(38,0)
    ,State__c                                   VARCHAR
    ,SystemModstamp                             TIMESTAMP_NTZ(9)
    ,Type__c                                    VARCHAR
    ,Tenant_Status__c                           VARCHAR
    ,YardiGeoloc__Latitude__s                   VARCHAR
    ,YardiGeoloc__Longitude__s                  VARCHAR
    ,Yardi_Master_Status__c                     VARCHAR
    ,Yardi_Property_Code__c                     VARCHAR
    ,Yardi_Property_Status__c                   VARCHAR
    ,Yardi_Property_URL__c                      VARCHAR
    ,Zip__c                                     VARCHAR(15)
    ,Findigs_Application_Link__c                VARCHAR
    ,Short_URL_Findigs_Application_Link__c      VARCHAR
    ,Property_Sale_Date__c                      TIMESTAMP_NTZ(9)
    ,Community_Deal_Name__c                     VARCHAR
    ,Fenced_In_Yard__c                          BOOLEAN
    ,Floorplan_Model__c                         VARCHAR(255)
    ,HOA_Required__c                            BOOLEAN
    ,Acquisition_Status__c                      VARCHAR
    ,Days_Ready__c                              NUMBER(18,0)
    ,Major_Pest_Issues__c                       BOOLEAN
    ,Reserved_Group__c                          VARCHAR(50)
    ,Active_Groups_Count__c                     NUMBER(18,0)
    ,Installed_Device_Smart_Lock__c             VARCHAR
    ,Leasing_Requirements__c                    VARCHAR
    ,On_Hold__c                                 BOOLEAN
    ,Hold_Reasons__c                            VARCHAR
    -- Begin New Fields
    ,Leasing_Cycle_Start_Date__c                TIMESTAMP_NTZ(9)
    ,Marketing_L1_Completed_Date__c             TIMESTAMP_NTZ(9)
    ,Days_In_Marketing__c                       NUMBER(18,0)
    ,Marketing_Certified_Date__c                TIMESTAMP_NTZ(9)
    ,Construction_Certified_Date__c             TIMESTAMP_NTZ(9)
    ,Last_Rent_Change_Date__c               TIMESTAMP_NTZ(9)
    ,Is_Occupied_Waitlist__c                BOOLEAN
    ,Is_Vacant_Waitlist__c                  BOOLEAN
    -- End New Fields 

	,ETL_INSERTED_DATE                          TIMESTAMP_NTZ(9)    NOT NULL
	,ETL_INSERTED_BY                            VARCHAR(100)        NOT NULL 
	,IS_CURRENT                                 BOOLEAN             NOT NULL 
	,ETL_TASK_KEY                               NUMBER(38,0)        NOT NULL 
	,HASH_DIFF_KEY                              VARCHAR(40)         NOT NULL 
    ,CONSTRAINT PK_SALESFORCE_YARDI_PROPERTY PRIMARY KEY(TABLE_KEY) 
    ,CONSTRAINT UK_SALESFORCE_YARDI_PROPERTY UNIQUE(Id, ETL_INSERTED_DATE)
);

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS SALESFORCE.YARDI_PROPERTY;