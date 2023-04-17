/*CHANGE*/ 
 
 CREATE OR REPLACE TABLE STAGE.SALESFORCE_INSPECTION (
	Id                    					VARCHAR(18)
	,OwnerId                    			VARCHAR(18)
	,IsDeleted                    			BOOLEAN
	,Name                    				VARCHAR(80)
	,CreatedDate                    		TIMESTAMP_NTZ(9)
	,CreatedById                    		VARCHAR(18)
	,LastModifiedDate                   	TIMESTAMP_NTZ(9)
	,LastModifiedById                   	VARCHAR(18)
	,SystemModstamp                     	TIMESTAMP_NTZ(9)
	,LastActivityDate                   	TIMESTAMP_NTZ(9)
	,LastViewedDate                     	TIMESTAMP_NTZ(9)
	,LastReferencedDate                 	TIMESTAMP_NTZ(9)
	,Homes__c                    			VARCHAR(18)
	,Inspection_ID__c                   	VARCHAR(255)
	,Order_ID__c                    		VARCHAR(255)
	,Inspection_Status__c               	VARCHAR(255)
	,Inspection_Price__c                	NUMBER(18,0)
	,Safety_Deficiencies__c             	VARCHAR(32768)
	,Safety_Deficiency_Count__c				NUMBER(18,0)
	,Inspector_Business_Name__c         	VARCHAR(255)
	,Inspection_Type__c                 	VARCHAR(255)
	,Web_URL__c                    			VARCHAR(32768)
	,File_Url__c                    		VARCHAR(131072)
	,Inspected_At__c                    	TIMESTAMP_NTZ(9)
	,Repair_Deficiencies__c             	VARCHAR(32768)
	,Repair_Deficiency_Count__c				NUMBER(18,0)
	,Monitor_Deficiencies__c            	VARCHAR(32768)
	,Monitor_Deficiency_Count__c			NUMBER(18,0)
	,Inspectify_Beds__c                     NUMBER(18,0)
	,Inspectify_Full_Baths__c               NUMBER(18,0)
	,Inspectify_Half_Baths__c               NUMBER(18,0)
	,Inspectify_Coordinates__c              VARCHAR(255)
	,Inspectify_Water_Source__c             VARCHAR(255)
	,Inspectify_Mailbox_Cluster__c          BOOLEAN
	,Inspectify_Missing_Appliances__c       VARCHAR(255)
	,ETL_INSERTED_DATE                    	TIMESTAMP_NTZ(9) NOT NULL 
	,ETL_INSERTED_BY                      	VARCHAR(100) NOT NULL 
	,IS_CURRENT                           	BOOLEAN NOT NULL 
	,ETL_TASK_KEY                         	NUMBER(38,0) NOT NULL 
); 

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS STAGE.SALESFORCE_INSPECTION;