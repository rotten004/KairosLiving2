/*CHANGE*/
INSERT OVERWRITE INTO SALESFORCE.HOMES_APPENDIX
SELECT
TABLE_KEY                                       
    ,Id                                         
    ,Address__c                                 
    ,Amendments__c                              
    ,Amdmts_Document_Upload_Time_Stamp__c       
    ,Document_Upload_Time_Stamp__c    as Document_Upload_Timestamp__c          
    ,Final_Title_Document_Upload_Time_Stamp__c  
    ,Final_Title_Policy__c                      
    ,Home_Closing_Date__c                       
    ,Home_Closing_Status__c                     
    ,LastModifiedDate                           
    ,Name                                       
    ,HUD__c                                     
    ,HUD_Document_Upload_Time_Stamp__c          
    ,Opportunity_Closing_Date__c                
    ,Opportunity_Name__c                        
    ,Opportunity_Stage__c                       
    ,OwnerID                                    
    ,PSA__c                                     
    ,PSA_Document_Upload_Time_Stamp__c          
    ,Recorded_Dee_Document_Upload_Time_Stamp__c 
    ,Recorded_Deed__c                           
    ,State__c                                   
    ,Surveys__c                                 
    ,Surveys_Document_Upload_Time_Stamp__c      
    ,null as Opp_Owner__c                               
    ,null as Transaction_Coordinator__c
    ,null as Mark_Up__c
    ,null as Mark_Up_Upload_Timestamp__c

    ,ETL_INSERTED_DATE                                   
	,ETL_INSERTED_BY                                     
	,IS_CURRENT                                          
	,ETL_TASK_KEY                                       
    ,HASH_DIFF_KEY                        				 
	                 

FROM SALESFORCE.HOMES_APPENDIX_BKP;

/*ROLLBACK*/
SELECT 1;