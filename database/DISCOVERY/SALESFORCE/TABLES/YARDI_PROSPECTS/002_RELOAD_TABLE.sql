/*CHANGE*/
INSERT OVERWRITE INTO SALESFORCE.YARDI_PROSPECTS
SELECT
    TABLE_KEY
    ,Id
    ,Email__c
    ,Application_Date__c
    ,Approval_Date__c
    ,Canceled_Date__c
    ,Cell_Phone__c
    ,CreatedById
    ,CreatedDate
    ,Denied_Date__c
    ,Guest_Card_Status__c
    ,Home_Phone__c
    ,IsDeleted
    ,Is_Primary_Applicant__c
    ,LastActivityDate
    ,LastModifiedDate
    ,LastModifiedById
    ,LastReferencedDate
    ,LastViewedDate
    ,Last_Yardi_Contact_Note__c
    ,Lead__c
    ,Name
    ,Other_Phone__c
    ,OwnerId
    ,Selected_Property_Address__c
    ,Selected_Property_Code__c
    ,SystemModstamp
    ,Yardi_Property__c
    ,Yardi_Prospect_Code__c
    ,Yardi_Prospect_URL__c
    ,Prospect_Name__c
    -- Begin New Fields
    ,NULL AS Findigs_Applicant_Email__c
    ,NULL AS Findigs_Applicant_Phone_Number__c
    ,NULL AS Findigs_Applicant_Status__c
    ,NULL AS Findigs_Application_Link__c
    ,NULL AS Findigs_Group_Status__c
    ,NULL AS Findigs_Group_Submitted_At__c
    ,NULL AS Findigs_Group_Workflow_Status__c
    ,NULL AS Findigs_Group_Workflow_Status_At__c
    ,NULL AS Findigs_Group_Review_URL__c
    -- End New Fields
	,ETL_INSERTED_DATE 
	,ETL_INSERTED_BY 
	,IS_CURRENT 
	,ETL_TASK_KEY 
	,HASH_DIFF_KEY 

FROM SALESFORCE.YARDI_PROSPECTS_BKP;

/*ROLLBACK*/
SELECT 1;