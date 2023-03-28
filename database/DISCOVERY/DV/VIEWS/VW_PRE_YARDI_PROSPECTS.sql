/*CHANGE*/
CREATE OR REPLACE VIEW dv.vw_pre_yardi_prospects AS 
SELECT sp.id                            AS "Id" 
      ,yp.Email                         AS "Email__c"
      ,yp.Yardi_Prospect_Code           AS "Yardi_Prospect_Code__c"
      ,yp.Is_Primary_Applicant          AS "Is_Primary_Applicant__c"
      ,yp.Cell_Phone                    AS "Cell_Phone__c"
      ,yp.Home_Phone                    AS "Home_Phone__c"
      ,yp.Other_Phone                   AS "Other_Phone__c"
      ,yp.Guest_Card_Status             AS "Guest_Card_Status__c"
      ,yp.Selected_Property_Address     AS "Selected_Property_Address__c"
      ,yp.Selected_Property_Code        AS "Selected_Property_Code__c"
      ,yp.Application_Date              AS "Application_Date__c"
      ,yp.Approval_Date                 AS "Approval_Date__c"
      ,yp.Denied_Date                   AS "Denied_Date__c"
      ,yp.Canceled_Date                 AS "Canceled_Date__c"
      ,yp.Last_Yardi_Contact_Note       AS "Last_Yardi_Contact_Note__c"
      ,yp.Yardi_Property                AS "Yardi_Property__c"
      ,yp.Yardi_Prospect_URL            AS "Yardi_Prospect_URL__c"
      -- New fields below
      ,yp.Yardi_Resident_Code           AS "Yardi_Resident_Code__c"
      ,yp.First_Name                    AS "First_Name__c"
      ,yp.Last_Name                     AS "Last_Name__c"
      ,yp.Balance                       AS "Balance__c"
      ,yp.NSF_Count                     AS "NSF_Count__c"
      ,yp.Late_Pay_Count                AS "Late_Pay_Count__c"
      ,yp.Collections_Memo_Date         AS "Collections_Memo_Date__c"
      ,yp.Collections_Memo              AS "Collections_Memo__c"
      ,yp.Renewals_Memo_Date            AS "Renewals_Memo_Date__c"
      ,yp.Renewals_Memo                 AS "Renewals_Memo__c"
      ,yp.Current_Base_Rent             AS "Current_Base_Rent__c"
      ,yp.Market_Rent                   AS "Market_Rent__c"
      ,yp.Target_Rent                   AS "Target_Rent__c"
      ,yp.Current_Amenity_Fees          AS "Current_Amenity_Fees__c"
      ,yp.Current_Pet_Rent              AS "Current_Pet_Rent__c"
      ,yp.Current_MTM_Rent              AS "Current_MTM_Rent__c"
      ,yp.Current_Short_Term_Lease_Fee  AS "Current_Short_Term_Lease_Fee__c"
      ,yp.Current_Other_Charges         AS "Current_Other_Charges__c"
      ,yp.Total_Current_Charges         AS "Total_Current_Charges__c"
      ,yp.Resident_Status               AS "Resident_Status__c"
      ,yp.Proposal_Created_Date         AS "Proposal_Created_Date__c"
      ,yp.Market_Subsidy                AS "Market_Subsidy__c"
      ,yp.Inherited_Organic             AS "Inherited_Organic__c"
      ,yp.Proposal_Status               AS "Proposal_Status__c"
      ,yp.Current_Lease_Start_Date      AS "Current_Lease_Start_Date__c"
      ,yp.Current_Lease_End_Date        AS "Current_Lease_End_Date__c"
      ,yp.Yardi_Resident_Link           AS "Yardi_Resident_Link__c"
      ,yp.Signatures_Needed             AS "Signatures_Needed__c"
      ,yp.Ready_For_Counter_Signature   AS "Ready_For_Counter_Signature__c"
      ,yp.Type__c                       AS "Type__c"
      ,CONCAT(NULLIF(yp.First_Name,''),' ',NULLIF(yp.Last_Name,''))   AS "Name"
      -- End new fields
      ,yp.etl_inserted_date 
  FROM dv.link_yardi_prospects AS yp 
  LEFT JOIN STAGE.SALESFORCE_YARDI_PROSPECTS AS sp ON sp.Email__c = yp.email 
    QUALIFY ROW_NUMBER() OVER (PARTITION BY yp.email ORDER BY yp.etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv.vw_pre_yardi_prospects;