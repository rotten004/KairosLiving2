/*CHANGE*/
CREATE OR REPLACE VIEW dv.vw_pre_yardi_prospects AS 
SELECT sp.id                              AS "Id" 
      ,yp.Email                           AS "Email__c"
      ,yp.Yardi_Prospect_Code             AS "Yardi_Prospect_Code__c"
      ,yp.Is_Primary_Applicant            AS "Is_Primary_Applicant__c"
      ,yp.Cell_Phone                      AS "Cell_Phone__c"
      ,yp.Home_Phone                      AS "Home_Phone__c"
      ,yp.Other_Phone                     AS "Other_Phone__c"
      ,yp.Guest_Card_Status               AS "Guest_Card_Status__c"
      ,yp.Selected_Property_Address       AS "Selected_Property_Address__c"
      ,yp.Selected_Property_Code          AS "Selected_Property_Code__c"
      ,yp.Application_Date                AS "Application_Date__c"
      ,yp.Approval_Date                   AS "Approval_Date__c"
      ,yp.Denied_Date                     AS "Denied_Date__c"
      ,yp.Canceled_Date                   AS "Canceled_Date__c"
      ,yp.Prospect_Name                   AS "Prospect_Name__c"
      ,yp.Last_Yardi_Contact_Note         AS "Last_Yardi_Contact_Note__c"
      ,yp.Yardi_Property                  AS "Yardi_Property__c"
      ,yp.Yardi_Prospect_URL              AS "Yardi_Prospect_URL__c"
      -- Begin New Fields
      ,yp.Findigs_Application_Link        AS "Findigs_Application_Link__c"
      ,yp.Findigs_Applicant_Phone_Number  AS "Findigs_Applicant_Phone_Number__c"
      ,yp.Findigs_Applicant_Email         AS "Findigs_Applicant_Email__c" 
      ,yp.Findigs_Applicant_Status        AS "Findigs_Applicant_Status__c"
      ,yp.Findigs_Group_Status            AS "Findigs_Group_Status__c"
      ,TO_CHAR(
        CONVERT_TIMEZONE('America/Chicago', 'UTC', yp.Findigs_Group_Submitted_At::TIMESTAMP_NTZ),    
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"'
        )                                 AS "Findigs_Group_Submitted_At__c"
      ,yp.Findigs_Group_Workflow_Status   AS "Findigs_Group_Workflow_Status__c"
      ,TO_CHAR(
        CONVERT_TIMEZONE('America/Chicago', 'UTC', yp.Findigs_Group_Workflow_Status_At::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"'
        )                                 AS "Findigs_Group_Workflow_Status_At__c"
      ,yp.Findigs_Group_Review_URL        AS "Findigs_Group_Review_URL__c"
      ,yp.Findigs_Group_Comments          AS "Findigs_Group_Comments__c"
      -- End New Fields
      ,yp.etl_inserted_date 
  FROM dv.link_yardi_prospects AS yp 
  LEFT JOIN SALESFORCE.YARDI_PROSPECTS AS sp ON sp.Email__c = yp.email and sp.is_current = true  and sp.lastmodifieddate >= CURRENT_DATE() - 30
    QUALIFY ROW_NUMBER() OVER (PARTITION BY yp.email ORDER BY yp.etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv.vw_pre_yardi_prospects;