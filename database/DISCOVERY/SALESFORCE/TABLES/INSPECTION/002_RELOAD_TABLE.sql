/*CHANGE*/
INSERT OVERWRITE INTO SALESFORCE.INSPECTION
SELECT
    TABLE_KEY
	,Id                    				  		
	,NULL AS Cabinet_Material__c				  			
    ,NULL AS Countertop_ Material_Type__c		  		
	,OwnerId                    		  		
	,IsDeleted                    		  		
	,Name                                 		
	,CreatedDate                          		
	,CreatedById                          		
	,LastModifiedDate                     		
	,LastModifiedById                     		
	,SystemModstamp                       		
	,LastActivityDate                     		
	,LastViewedDate                       		
	,LastReferencedDate                   		
	,Homes__c                    		  		
	,Inspection_ID__c                     		
	,Order_ID__c                          		
	,Inspection_Status__c                 		
	,Inspection_Price__c                  		
	,Safety_Deficiencies__c               		
	,Inspector_Business_Name__c           		
	,Inspection_Type__c                   		
	,Web_URL__c                    		  		
	,File_Url__c                    	  		
	,NULL AS Garbage_Disposal_Condition__c		  		
    ,NULL AS Home_Name__c						  		
    ,NULL AS Home_Owner_Email__c				  		
	,Inspected_At__c                      		
	,Repair_Deficiencies__c               		
	,Monitor_Deficiencies__c              		
	,Inspectify_Beds__c                   		
	,Inspectify_Full_Baths__c             		
	,Inspectify_Half_Baths__c             		
	,Inspectify_Coordinates__c            		
	,NULL AS Inspectify_Flag_Deficiencies__c	  		
    ,NULL AS Inspectify_Flag_Deficiencies_Count__c 		 
	,Inspectify_Water_Source__c           		
	,NULL AS Inspection_Electric_Meter_Photo1__c		
    ,NULL AS Inspection_Electric_Meter_Photo2__c		
    ,NULL AS Inspection_Gas_Meter_Photo1__c				
    ,NULL AS Inspection_Gas_Meter_Photo2__c				
	,Inspectify_Mailbox_Cluster__c        		
	,Inspectify_Missing_Appliances__c     		
	,Monitor_Deficiency_Count__c		  		
    ,Repair_Deficiency_Count__c			  		
    ,Safety_Deficiency_Count__c			  		
	,NULL AS Inspection_Water_Meter_Photo1__c			
    ,NULL AS Inspection_Water_Meter_Photo2__c			
	,NULL AS Irrigation_System__c						
	,NULL AS Primary_Bathroom_Floor_Material__c			
    ,NULL AS Primary_Bedroom_Floor_Material__c			
	,NULL AS Water_Shut_Off_Valve_Location__c

	,ETL_INSERTED_DATE                    		 
    ,ETL_INSERTED_BY                      		 
    ,IS_CURRENT                           		 
    ,ETL_TASK_KEY                         		 
    ,HASH_DIFF_KEY                        		 			

FROM SALESFORCE.INSPECTION_BKP;


/*ROLLBACK*/
SELECT 1;