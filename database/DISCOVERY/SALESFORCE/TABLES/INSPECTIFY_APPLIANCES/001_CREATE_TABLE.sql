/*CHANGE*/ 
 
CREATE OR REPLACE TABLE SALESFORCE.INSPECTIFY_APPLIANCES (
    TABLE_KEY                                           VARCHAR(50) NOT NULL
    ,Id											        VARCHAR(255)
    ,Age__c										        NUMBER(18,2)
    ,Brand__c									        VARCHAR(255)
    ,CreatedDate								        DATE
    ,CreatedById								        VARCHAR(255)
    ,externalID__c                                      VARCHAR(255)
    ,Failure_Risk_Score__c						        VARCHAR(255)
    ,Inspectify_Appliances_Name__c				        VARCHAR(255)
    ,Inspection_ID__c							        VARCHAR(255)
    ,IsDeleted									        BOOLEAN
    ,LastActivityDate							        DATE
    ,LastModifiedById							        VARCHAR(255)
    ,LastModifiedDate							        DATE
    ,LastViewedDate								        DATE
    ,Life_Remaining__c							        NUMBER(18,2)
    ,Model__c									        VARCHAR(255)
    ,Month_Manufactured__c						        VARCHAR(255)
    ,Name										        VARCHAR(255)
    ,OwnerId									        VARCHAR(255)
    ,Product__c									        VARCHAR(255)
    ,Serial__c									        VARCHAR(255)
    ,SystemModstamp								        DATE
    ,Total_Expected_Life__c						        NUMBER(18,2)
    ,Year_Manufactured__c						        NUMBER(18,2)

    ,ETL_INSERTED_DATE                    		        TIMESTAMP_NTZ(9) NOT NULL 
    ,ETL_INSERTED_BY                      		        VARCHAR(100) NOT NULL 
    ,IS_CURRENT                           		        BOOLEAN NOT NULL 
    ,ETL_TASK_KEY                         		        NUMBER(38,0) NOT NULL 
    ,HASH_DIFF_KEY                        		        VARCHAR(40) NOT NULL 
    ,CONSTRAINT PK_SALESFORCE_INSPECTIFY_APPLIANCES  	PRIMARY KEY(TABLE_KEY)
    ,CONSTRAINT AK1_SALESFORCE_INSPECTIFY_APPLIANCES  	UNIQUE(ID, ETL_INSERTED_DATE))
; 

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS SALESFORCE.INSPECTIFY_APPLIANCES;