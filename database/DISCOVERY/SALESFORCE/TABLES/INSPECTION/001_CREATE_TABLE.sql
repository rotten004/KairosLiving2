/*CHANGE*/ 
 
CREATE OR REPLACE TABLE SALESFORCE.INSPECTION (
    TABLE_KEY									VARCHAR(50) NOT NULL
	,Id                    				  		VARCHAR(18)
	,Cabinet_Material__c				  		VARCHAR(255)	
    ,Countertop_Material_Type__c		  		VARCHAR(255)
	,OwnerId                    		  		VARCHAR(18)
	,IsDeleted                    		  		BOOLEAN
	,Name                                 		VARCHAR(80)
	,CreatedDate                          		DATE
	,CreatedById                          		VARCHAR(18)
	,LastModifiedDate                     		DATE
	,LastModifiedById                     		VARCHAR(18)
	,SystemModstamp                       		DATE
	,LastActivityDate                     		DATE
	,LastViewedDate                       		DATE
	,LastReferencedDate                   		DATE
	,Homes__c                    		  		VARCHAR(18)
	,Inspection_ID__c                     		VARCHAR(255)
	,Order_ID__c                          		VARCHAR(255)
	,Inspection_Status__c                 		VARCHAR(255)
	,Inspection_Price__c                  		NUMBER(18,0)
	,Safety_Deficiencies__c               		VARCHAR(32768)
	,Inspector_Business_Name__c           		VARCHAR(255)
	,Inspection_Type__c                   		VARCHAR(255)
	,Web_URL__c                    		  		VARCHAR(131072)
	,File_Url__c                    	  		VARCHAR(131072)
	,Garbage_Disposal_Condition__c		  		VARCHAR(255)
    ,Home_Name__c						  		VARCHAR(255)
    ,Home_Owner_Email__c				  		VARCHAR(255)
	,Inspected_At__c                      		DATE
	,Repair_Deficiencies__c               		VARCHAR(32768)
	,Monitor_Deficiencies__c              		VARCHAR(32768)
	,Inspectify_Beds__c                   		NUMBER(18,0)
	,Inspectify_Full_Baths__c             		NUMBER(18,0)
	,Inspectify_Half_Baths__c             		NUMBER(18,0)
	,Inspectify_Coordinates__c            		VARCHAR(32768)
	,Inspectify_Flag_Deficiencies__c	  		VARCHAR(32768)
    ,Inspectify_Flag_Deficiencies_Count__c 		VARCHAR(32768) 
	,Inspectify_Water_Source__c           		VARCHAR(32768)
	,Inspection_Electric_Meter_Photo1__c		VARCHAR(32768)
    ,Inspection_Electric_Meter_Photo2__c		VARCHAR(32768)
    ,Inspection_Gas_Meter_Photo1__c				VARCHAR(32768)
    ,Inspection_Gas_Meter_Photo2__c				VARCHAR(32768)
	,Inspectify_Mailbox_Cluster__c        		BOOLEAN
	,Inspectify_Missing_Appliances__c     		VARCHAR(32768)
	,Monitor_Deficiency_Count__c		  		NUMBER(18,0)
    ,Repair_Deficiency_Count__c			  		NUMBER(18,0)
    ,Safety_Deficiency_Count__c			  		NUMBER(18,0)
	,Inspection_Water_Meter_Photo1__c			VARCHAR(32768)
    ,Inspection_Water_Meter_Photo2__c			VARCHAR(32768)
	,Irrigation_System__c						VARCHAR(32768)
	,Primary_Bathroom_Floor_Material__c			VARCHAR(32768)
    ,Primary_Bedroom_Floor_Material__c			VARCHAR(32768)
	,Water_Shut_Off_Valve_Location__c			VARCHAR(32768)

    ,ETL_INSERTED_DATE                    		TIMESTAMP_NTZ(9) NOT NULL 
    ,ETL_INSERTED_BY                      		VARCHAR(100) NOT NULL 
    ,IS_CURRENT                           		BOOLEAN NOT NULL 
    ,ETL_TASK_KEY                         		NUMBER(38,0) NOT NULL 
    ,HASH_DIFF_KEY                        		VARCHAR(40) NOT NULL 
    ,CONSTRAINT PK_SALESFORCE_INSPECTION  		PRIMARY KEY(TABLE_KEY)
    ,CONSTRAINT AK1_SALESFORCE_INSPECTION  		UNIQUE(ID, ETL_INSERTED_DATE))
; 

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS SALESFORCE.INSPECTION;