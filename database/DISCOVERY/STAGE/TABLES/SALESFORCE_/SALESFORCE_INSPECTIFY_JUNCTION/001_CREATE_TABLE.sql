/*CHANGE*/ 
 
 CREATE OR REPLACE TABLE STAGE.SALESFORCE_INSPECTIFY_JUNCTION (
	Id											VARCHAR(255)
    ,CreatedDate								DATE
    ,CreatedById								VARCHAR(255)
    ,externalID__c                              VARCHAR(255)
    ,Inspectify_Appliances__c   				VARCHAR(255)
    ,Inspection__c  							VARCHAR(255)
    ,IsDeleted									BOOLEAN
    ,LastModifiedById							VARCHAR(255)
    ,LastModifiedDate							DATE
    ,LastReferencedDate                         DATE
    ,LastViewedDate								DATE
    ,Name										VARCHAR(255)
    ,OwnerId									VARCHAR(255)
    ,SystemModstamp								DATE
    
	,ETL_INSERTED_DATE                    		TIMESTAMP_NTZ(9) NOT NULL 
	,ETL_INSERTED_BY                      		VARCHAR(100) NOT NULL 
	,IS_CURRENT                           		BOOLEAN NOT NULL 
	,ETL_TASK_KEY                         		NUMBER(38,0) NOT NULL 
); 

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS STAGE.SALESFORCE_INSPECTIFY_JUNCTION;