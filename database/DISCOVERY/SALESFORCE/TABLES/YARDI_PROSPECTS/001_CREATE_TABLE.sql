/*CHANGE*/ 
CREATE OR REPLACE TABLE SALESFORCE.YARDI_PROSPECTS (
     TABLE_KEY                      VARCHAR(50)     NOT NULL 
    ,Id                             VARCHAR(50)     NOT NULL 
    ,Email__c                                       VARCHAR          NOT NULL 
    ,Application_Date__c                            TIMESTAMP_NTZ(9)
    ,Approved_Renewal_Additional_Charges__c         NUMBER(6,0)
    ,Approved_Renewal_Concession__c                 NUMBER(6,0)
    ,Approved_Renewal_Effective_Rent__c             NUMBER(6,0)
    ,Approved_Renewal_Monthly_Rent__c               NUMBER(6,0)
    ,Approved_Renewal_Monthly_Amenities__c          NUMBER(6,0)
    ,Approved_Renewal_Term__c                       NUMBER(6,0)
    ,Approval_Date__c                               TIMESTAMP_NTZ(9)
    ,Balance__c                                     NUMBER(6,0)
    ,Canceled_Date__c                               TIMESTAMP_NTZ(9)
    ,Cell_Phone__c                                  NUMBER(15,0)
    ,Collections_Memo__c                            VARCHAR
    ,Collections_Memo__Date_c                       TIMESTAMP_NTZ(9)
    ,CreatedById                                    VARCHAR
    ,CreatedDate                                    TIMESTAMP_NTZ(9)
    ,Current_Base_Rent__c                           NUMBER(6,0)
    ,Current_Amenity_Fees__c                        NUMBER(6,0)
    ,Current_Lease_Start_Date__c                    TIMESTAMP_NTZ(9)
    ,Current_Lease_End_Date__c                      TIMESTAMP_NTZ(9)
    ,Current_Pet_Rent__c                            NUMBER(6,0)
    ,Current_MTM_Rent__c                            NUMBER(6,0)
    ,Current_Short_Term_Lease_Fee__c                NUMBER(6,0)
    ,Current_Other_Charges__c                       NUMBER(6,0)
    ,Denied_Date__c                                 TIMESTAMP_NTZ(9)
    ,First_Name__c                                  VARCHAR
    ,Guest_Card_Status__c                           VARCHAR
    ,Home_Phone__c                                  NUMBER(15,0)
    ,Inherited_Organic__c                           VARCHAR
    ,IsDeleted                                      BOOLEAN
    ,Is_Primary_Applicant__c                        BOOLEAN
    ,LastActivityDate                               TIMESTAMP_NTZ(9)
    ,LastModifiedDate                               TIMESTAMP_NTZ(9)
    ,LastModifiedById                               VARCHAR
    ,LastReferencedDate                             TIMESTAMP_NTZ(9)
    ,LastViewedDate                                 TIMESTAMP_NTZ(9)
    ,Last_Yardi_Contact_Note__c                     VARCHAR
    ,Lead__c                                        VARCHAR
    ,Last_Name                                      VARCHAR
    ,Late_Pay_Count__c                              NUMBER(6,0)
    ,Market_Rent__c                                 NUMBER(6,0)
    ,Market_Subsidy__c                              VARCHAR
    ,Negotiation_Approval_Date__c                   TIMESTAMP_NTZ(9)
    ,Negotiation_Approved_By__c                     VARCHAR
    ,Name                                           VARCHAR
    ,NSF_Count__c                                   NUMBER(6,0)
    ,Other_Phone__c                                 NUMBER(15,0)
    ,OwnerId                                        VARCHAR
    ,Proposal_Created_Date__c                       TIMESTAMP_NTZ(9)
    ,Proposal_Status__c                             VARCHAR
    ,Ready_For_Counter_Signature__c                 BOOLEAN
    ,Renewals_Memo__c                               VARCHAR
    ,Renewals_Memo_Date__c                          TIMESTAMP_NTZ(9)
    ,Requested_Renewal_Concession__c                NUMBER(6,0)
    ,Requested_Renewal_Effective_Rent__c            NUMBER(6,0)
    ,Requested_Renewal_Monthly_Rate__c              NUMBER(6,0)
    ,Requested_Renewal_Monthly_Amenities__c         NUMBER(6,0)
    ,Requested_Renewal_Term__c                      NUMBER(6,0)
    ,Resident_Status__c                             VARCHAR
    ,Selected_Property_Address__c                   VARCHAR 
    ,Selected_Property_Code__c                      VARCHAR
    ,Signatures_Needed__c                           NUMBER(6,0)
    ,SystemModstamp                                 TIMESTAMP_NTZ(9)
    ,Target_Rent__c                                 NUMBER(6,0)
    ,Total_Current_Charges__c                       NUMBER(6,0)
    ,Type__c                                        VARCHAR
    ,Yardi_Property__c                              VARCHAR
    ,Yardi_Prospect_Code__c                         VARCHAR
    ,Yardi_Prospect_URL__c                          VARCHAR
    ,Yardi_Resident_Code__c                         VARCHAR
    ,Yardi_Resident_Link__c                         VARCHAR
	,ETL_INSERTED_DATE                              TIMESTAMP_NTZ(9)    NOT NULL 
	,ETL_INSERTED_BY                                VARCHAR(100)        NOT NULL 
	,IS_CURRENT                                     BOOLEAN             NOT NULL 
	,ETL_TASK_KEY                                   NUMBER(38,0)        NOT NULL 
	,HASH_DIFF_KEY                                  VARCHAR(40)         NOT NULL 
    ,CONSTRAINT PK_SALESFORCE_YARDI_PROSPECT PRIMARY KEY(TABLE_KEY) 
    ,CONSTRAINT UK_SALESFORCE_YARDI_PROSPECT UNIQUE(Email__c, ETL_INSERTED_DATE)
); 

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS SALESFORCE.YARDI_PROSPECTS;