/*CHANGE*/
CREATE OR REPLACE VIEW DV.VW_PRE_OPPORTUNITY_APPLICANT AS 
SELECT soa.id                                             AS "Id" 
      -- Primary identifiers from Findigs Groups
      ,oa.Findigs_Group_ID                                AS "Findigs_Group_ID__c"
      ,oa.Findigs_Listing_ID                              AS "Findigs_Listing_ID__c"
      ,oa.Findigs_Unit_ID                                 AS "Findigs_Unit_ID__c"
      ,oa.Findigs_Portfolio_ID                            AS "Findigs_Portfolio_ID__c"
      ,oa.Findigs_Company_ID                              AS "Findigs_Company_ID__c"
      
      -- Salesforce identifiers (standard fields)
      -- PROD VALUES --
      ,CASE WHEN soa.AccountID IS NULL THEN '001Qi00001J1Y7RIAV'
        ELSE soa.ACCOUNTID END                            AS "AccountId"
      ,'012Qi000002upZlIAI'                               AS "RecordTypeId"
      ,soa.OwnerId                                        AS "OwnerId"
      -- PROD VALUES --

      -- DEV VALUES --
      --,CASE WHEN soa.AccountID IS NULL THEN '001Em000019dahDIAQ'
      --  ELSE soa.ACCOUNTID END                            AS "AccountId"
      --,'012Em000008EQSfIAO'                               AS "RecordTypeId"
      --,soa.OwnerId                                        AS "OwnerId"
      -- DEV VALUES --

      -- Property/Unit information from Findigs
      ,oa.Portfolio_Name                                  AS "Portfolio_Name__c"
      ,oa.Company_Name                                    AS "Company_Name__c"
      ,oa.Property_Name                                   AS "Property_Name__c"
      ,oa.Unit_Investor_Code                              AS "Unit_Investor_Code__c"
      ,oa.Unit_Investor_Name                              AS "Unit_Investor_Name__c"
      ,oa.Unit_Investor_Tag                               AS "Unit_Investor_Tag__c"
      ,oa.PMS_Unit_ID                                     AS "PMS_Unit_ID__c"
      ,oa.PMS_Unit_Name                                   AS "PMS_Unit_Name__c"
      ,oa.PMS_Property_Name                               AS "PMS_Property_Name__c"
      ,oa.Unit_Description                                AS "Unit_Description__c"
      
      -- Applicant information from Findigs
      ,oa.Applicant_Count                                 AS "Applicant_Count__c"
      ,oa.Applicant_Names                                 AS "Applicant_Names__c"
      ,oa.Applicant_Emails                                AS "Applicant_Emails__c"
      ,oa.Applicant_Phones                                AS "Applicant_Phones__c"
      ,oa.Group_Has_Guarantors                            AS "Group_Has_Guarantors__c"
      ,oa.Household_Income_Canonical                      AS "Household_Income_Canonical__c"
      
      -- Application dates and workflow from Findigs
      ,oa.Group_Desired_Move_In_Date                      AS "Group_Desired_Move_In_Date__c"
      ,oa.Group_Intent                                    AS "Group_Intent__c"
      ,oa.Group_Status                                    AS "Group_Status__c"
      ,oa.Group_Workflow_Status                           AS "Group_Workflow_Status__c"
      ,TO_VARCHAR(
        CONVERT_TIMEZONE('America/Chicago','UTC',oa.Group_Workflow_Status_At::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"')                 AS "Group_Workflow_Status_At__c"
      ,oa.Group_Review_URL                                AS "Group_Review_URL__c"
      ,TO_VARCHAR(
        CONVERT_TIMEZONE('America/Chicago','UTC',oa.Last_Group_Chat_Message_At::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"')                 AS "Last_Group_Chat_Message_At__c"
      ,oa.Group_Decline_Reasons                           AS "Group_Decline_Reasons__c"
      ,oa.Group_Recommendation                            AS "Group_Recommendation__c"
      ,oa.Group_Comments                                  AS "Group_Comments__c"
      
      -- Application status flags from Findigs
      ,oa.Group_Is_Submitted                              AS "Group_Is_Submitted__c"
      ,oa.Group_Is_Pending_Review                         AS "Group_Is_Pending_Review__c"
      ,oa.Group_Is_Approved                               AS "Group_Is_Approved__c"
      ,oa.Group_Is_Declined                               AS "Group_Is_Declined__c"
      ,oa.Group_Is_Cancelled                              AS "Group_Is_Cancelled__c"
      ,oa.Group_Is_Passed                                 AS "Group_Is_Passed__c"
      ,oa.Group_Is_Decisioned                             AS "Group_Is_Decisioned__c"
      
      -- Assignee information from Findigs
      ,oa.Group_Assignee_Initial_Name                     AS "Group_Assignee_Initial_Name__c"
      ,oa.Group_Assignee_Initial_Email                    AS "Group_Assignee_Initial_Email__c"
      ,TO_VARCHAR(
        CONVERT_TIMEZONE('America/Chicago','UTC',oa.Group_Assigned_Initial_At::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"')                 AS "Group_Assigned_Initial_At__c"
      ,oa.Group_Assignee_Latest_Name                      AS "Group_Assignee_Latest_Name__c"
      ,oa.Group_Assignee_Latest_Email                     AS "Group_Assignee_Latest_Email__c"
      ,TO_VARCHAR(
        CONVERT_TIMEZONE('America/Chicago','UTC',oa.Group_Assigned_Latest_At::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"')                 AS "Group_Assigned_Latest_At__c"
      
      -- Time metrics from Findigs
      ,TO_VARCHAR(
        CONVERT_TIMEZONE('America/Chicago','UTC',oa.Group_Submitted_At::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"')                 AS "Group_Submitted_At__c"
      ,TO_VARCHAR(
        CONVERT_TIMEZONE('America/Chicago','UTC',oa.Group_Pending_Review_At::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"')                 AS "Group_Pending_Review_At__c"
      ,TO_VARCHAR(
        CONVERT_TIMEZONE('America/Chicago','UTC',oa.Group_Last_Converted_To_Tenant_At::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"')                 AS "Group_Last_Converted_To_Tenant_At__c"
      ,TO_VARCHAR(
        CONVERT_TIMEZONE('America/Chicago','UTC',oa.Group_Decisioned_At::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"')                 AS "Group_Decisioned_At__c"
      ,TO_VARCHAR(
        CONVERT_TIMEZONE('America/Chicago','UTC',oa.Group_Created_At::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"')                 AS "Group_Created_At__c"
      ,oa.Time_Tagging_Hours                              AS "Time_Tagging_Hours__c"
      ,oa.Time_To_Decision_Hours                          AS "Time_To_Decision_Hours__c"
      ,oa.Time_Total_Process_Hours                        AS "Time_Total_Process_Hours__c"
      ,oa.Time_To_Submission_Hours                        AS "Time_To_Submission_Hours__c"
      ,oa.Working_Time_Tagging_Hours                      AS "Working_Time_Tagging_Hours__c"
      ,oa.Working_Time_To_Decision_Hours                  AS "Working_Time_To_Decision_Hours__c"
      ,oa.Working_Time_Total_Process_Hours                AS "Working_Time_Total_Process_Hours__c"
      
      -- Salesforce Opportunity fields (standard fields from Opportunity object)
      ,soa.Amount                                         AS "Amount"
      ,soa.ContractId                                     AS "ContractId"
      ,CASE WHEN soa.CloseDate IS NOT NULL THEN soa.CloseDate
            ELSE '2000-01-01' END                         AS "CloseDate"
      ,soa.Description                                    AS "Description"
      ,soa.ExpectedRevenue                                AS "ExpectedRevenue"
      ,soa.ForecastCategoryName                           AS "ForecastCategoryName"
      ,soa.NextStep                                       AS "NextStep"
      ,soa.CampaignId                                     AS "CampaignId"
      ,soa.Probability                                    AS "Probability"
      ,soa.TotalOpportunityQuantity                       AS "TotalOpportunityQuantity"
      ,oa.OppStage                                        AS "StageName"
      ,soa.Type                                           AS "Type"
      ,oa.Desired_Property                                AS "Desired_Property__c"
      ,'MLS'                                              AS "Deal_Type__c"
      ,'Single Property'                                  AS "Subtype__c"

      ,oa.Payment_Made                                    AS "Payment_Made__c"
      -- Note: Move In Amount Due was commented out as it is a formula field in Salesforce
      -- ,oa.Move_In_Amount_Due                              AS "Move_In_Amount_Due__c" 
      ,oa.Approval_Amount                                 AS "Approval_Amount__c"
      ,oa.Applicant_Type                                  AS "Applicant_Type__c"
      ,TO_VARCHAR(
        CONVERT_TIMEZONE('America/Chicago','UTC',oa.Lease_Signed::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"')                 AS "Lease_Signed__c"

      ,CASE WHEN soa.Name is not null then soa.Name
        else left(CONCAT(IFNULL(oa.Applicant_Names,''),' - ',IFNULL(oa.PMS_Unit_ID,'')),120) end 
                                                          AS "Name"
      ,oa.etl_inserted_date -- WHY IS THIS HERE?

      -- Begin New Fields
      ,oa.Bond                                            AS "Bond__c"
      ,oa.Proof_of_Utilities_Recorded                     AS "Proof_of_Utilities_Recorded__c"
      ,oa.Proof_of_Alternate_Deposit_Confirmed            AS "Proof_of_Alternate_Deposit_Confirmed__c"
      ,oa.Total_Due_at_Move_In                            AS "Total_Due_at_Move_In__c"
      ,oa.Move_In_Requirements_Met                        AS "Move_In_Requirements_Met__c"
      ,oa.Move_In_Date                                    AS "Move_In_Date__c"  
      -- End New Fields

  FROM dv.link_opportunity_applicant AS oa 
  LEFT JOIN salesforce.opportunity_applicant AS soa 
    ON soa.Findigs_Group_ID__c = oa.Findigs_Group_ID 
   AND soa.is_current = TRUE
    QUALIFY ROW_NUMBER() OVER (PARTITION BY oa.Findigs_Group_ID ORDER BY oa.etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DV.VW_PRE_OPPORTUNITY_APPLICANT;