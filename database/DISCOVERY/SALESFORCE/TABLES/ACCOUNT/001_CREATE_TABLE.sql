/*CHANGE*/ 
 
CREATE OR REPLACE TABLE SALESFORCE.ACCOUNT (
	TABLE_KEY              					VARCHAR(50) NOT NULL
	,Id                    					VARCHAR(18)
	,IsDeleted                    			BOOLEAN
	,MasterRecordId                    		VARCHAR(18)
	,Name                    				VARCHAR(255)
	,Type                    				VARCHAR(255)
	,RecordTypeId                    		VARCHAR(18)
	,ParentId                    			VARCHAR(18)
	,BillingStreet                    		VARCHAR(255)
	,BillingCity                    		VARCHAR(40)
	,BillingState                    		VARCHAR(80)
	,BillingPostalCode                    	VARCHAR(20)
	,BillingCountry                    		VARCHAR(80)
	,BillingLatitude                    	NUMBER(18,15)
	,BillingLongitude                    	NUMBER(18,15)
	,BillingGeocodeAccuracy                 VARCHAR(40)
	,ShippingStreet                    		VARCHAR(255)
	,ShippingCity                    		VARCHAR(40)
	,ShippingState                    		VARCHAR(80)
	,ShippingPostalCode                    	VARCHAR(20)
	,ShippingCountry                    	VARCHAR(80)
	,ShippingLatitude                    	NUMBER(18,15)
	,ShippingLongitude                    	NUMBER(18,15)
	,ShippingGeocodeAccuracy                VARCHAR(40)
	,Phone                    				VARCHAR(40)
	,Website                    			VARCHAR(255)
	,PhotoUrl                    			VARCHAR(255)
	,Industry                    			VARCHAR(255)
	,NumberOfEmployees                    	VARCHAR(255)
	,Description                    		VARCHAR(32000)
	,OwnerId                    			VARCHAR(18)
	,CreatedDate                    		DATE
	,CreatedById                    		VARCHAR(18)
	,LastModifiedDate                    	DATE
	,LastModifiedById                    	VARCHAR(18)
	,SystemModstamp                    		DATE
	,LastActivityDate                    	DATE
	,LastViewedDate                    		DATE
	,LastReferencedDate                    	DATE
	,Jigsaw                    				VARCHAR(20)
	,JigsawCompanyId                    	VARCHAR(20)
	,AccountSource                    		VARCHAR(255)
	,SicDesc                    			VARCHAR(80)
	,Subtype__c                    			VARCHAR(255)
	,Unique_ID__c                    		VARCHAR(255)
	,Address__c                    			VARCHAR(255)
	,City__c                    			VARCHAR(255)
	,State__c                    			VARCHAR(255)
	,Zip__c                    				VARCHAR(255)
	,Primary_Email__c                    	VARCHAR(80)
	,Primary_Phone__c                    	VARCHAR(40)
	,Closing_Date__c                    	DATE
	,Last_Inbound_Email__c                  DATE
	,Opportunity__c                    		VARCHAR(18)
	,RecordTypeName__c                    	VARCHAR(255)

	,ETL_INSERTED_DATE                    	TIMESTAMP_NTZ(9) NOT NULL 
	,ETL_INSERTED_BY                      	VARCHAR(100) NOT NULL 
	,IS_CURRENT                           	BOOLEAN NOT NULL 
	,ETL_TASK_KEY                         	NUMBER(38,0) NOT NULL 
	,HASH_DIFF_KEY                        	VARCHAR(40) NOT NULL 
	,CONSTRAINT PK_SALESFORCE_ACCOUNT  		PRIMARY KEY(TABLE_KEY)
	,CONSTRAINT AK1_SALESFORCE_ACCOUNT  	UNIQUE(ID, ETL_INSERTED_DATE))
; 

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS SALESFORCE.ACCOUNT;