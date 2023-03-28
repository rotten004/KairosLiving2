/*CHANGE*/ 
CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_YARDI_PROSPECTS__INSERT AS
WITH CTE AS (
    SELECT NULLIF(t.$1::STRING,'')                                      AS Id
          ,TRY_TO_TIMESTAMP(NULLIF(t.$2::STRING,''))                    AS Application_Date__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$3::STRING,''))                    AS Approval_Date__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$4::STRING,''))                    AS Canceled_Date__c
          ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(NULLIF(t.$5::STRING,''))  AS Cell_Phone__c
          ,NULLIF(t.$6::STRING,'')                                      AS CreatedById
          ,TRY_TO_TIMESTAMP(NULLIF(t.$7::STRING,''))                    AS CreatedDate
          ,TRY_TO_TIMESTAMP(NULLIF(t.$8::STRING,''))                    AS Denied_Date__c
          ,NULLIF(t.$9::STRING,'')                                      AS Guest_Card_Status__c
          ,NULLIF(t.$10::STRING,'')                                     AS Email__c
          ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(NULLIF(t.$11::STRING,'')) AS Home_Phone__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$12::STRING,''))                     AS IsDeleted
          ,TRY_TO_BOOLEAN(NULLIF(t.$13::STRING,''))                     AS Is_Primary_Applicant__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$14::STRING,''))                   AS LastActivityDate
          ,TRY_TO_TIMESTAMP(NULLIF(t.$15::STRING,''))                   AS LastModifiedDate
          ,NULLIF(t.$16::STRING,'')                                     AS LastModifiedById
          ,TRY_TO_TIMESTAMP(NULLIF(t.$17::STRING,''))                   AS LastReferencedDate
          ,TRY_TO_TIMESTAMP(NULLIF(t.$18::STRING,''))                   AS LastViewedDate
          ,NULLIF(t.$19::STRING,'')                                     AS Last_Yardi_Contact_Note__c
          ,NULLIF(t.$20::STRING,'')                                     AS Lead__c
          ,NULLIF(t.$21::STRING,'')                                     AS Name
          ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(NULLIF(t.$22::STRING,'')) AS Other_Phone__c
          ,NULLIF(t.$23::STRING,'')                                     AS OwnerId
          ,NULLIF(t.$24::STRING,'')                                     AS Selected_Property_Address__c
          ,NULLIF(t.$25::STRING,'')                                     AS Selected_Property_Code__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$26::STRING,''))                   AS SystemModstamp
          ,NULLIF(t.$27::STRING,'')                                     AS Yardi_Property__c
          ,NULLIF(t.$28::STRING,'')                                     AS Yardi_Prospect_Code__c
          ,NULLIF(t.$29::STRING,'')                                     AS Yardi_Prospect_URL__c
          
          ,NULLIF(t.$30::STRING,'')                                     AS Yardi_Resident_Code__c
          ,NULLIF(t.$31::STRING,'')                                     AS First_Name__c      
          ,NULLIF(t.$32::STRING,'')                                     AS Last_Name__c
          ,TRY_TO_NUMBER(NULLIF(t.$33::STRING,''),6,0)                  AS Balance__c
          ,TRY_TO_NUMBER(NULLIF(t.$34::STRING,''),6,0)                  AS NSF_Count__c
          ,TRY_TO_NUMBER(NULLIF(t.$35::STRING,''),6,0)                  AS Late_Pay_Count__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$36::STRING,''))                   AS Collections_Memo_Date__c
          ,NULLIF(t.$37::STRING,'')                                     AS Collections_Memo__c
          ,NULLIF(t.$38::STRING,'')                                     AS Renewals_Memo__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$39::STRING,''))                   AS Renewals_Memo_Date__c
          ,TRY_TO_NUMBER(NULLIF(t.$40::STRING,''),6,0)                  AS Current_Base_Rent__c
          ,TRY_TO_NUMBER(NULLIF(t.$41::STRING,''),6,0)                  AS Market_Rent__c
          ,TRY_TO_NUMBER(NULLIF(t.$42::STRING,''),6,0)                  AS Target_Rent__c
          ,TRY_TO_NUMBER(NULLIF(t.$43::STRING,''),6,0)                  AS Current_Amenity_Fees__c
          ,TRY_TO_NUMBER(NULLIF(t.$44::STRING,''),6,0)                  AS Current_Pet_Rent__c
          ,TRY_TO_NUMBER(NULLIF(t.$45::STRING,''),6,0)                  AS Current_MTM_Rent__c
          ,TRY_TO_NUMBER(NULLIF(t.$46::STRING,''),6,0)                  AS Current_Short_Term_Lease_Fee__c
          ,TRY_TO_NUMBER(NULLIF(t.$47::STRING,''),6,0)                  AS Current_Other_Charges__c
          ,TRY_TO_NUMBER(NULLIF(t.$48::STRING,''),6,0)                  AS Total_Current_Charges__c
          ,NULLIF(t.$49::STRING,'')                                     AS Resident_Status__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$50::STRING,''))                   AS Proposal_Created_Date__c
          ,NULLIF(t.$51::STRING,'')                                     AS Market_Subsidy__c
          ,NULLIF(t.$52::STRING,'')                                     AS Inherited_Organic__c
          ,NULLIF(t.$53::STRING,'')                                     AS Proposal_Status__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$54::STRING,''))                   AS Current_Lease_Start_Date__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$55::STRING,''))                   AS Current_Lease_End_Date__c
          ,NULLIF(t.$56::STRING,'')                                     AS Yardi_Resident_Link__c
          ,TRY_TO_NUMBER(NULLIF(t.$57::STRING,''),6,0)                  AS Requested_Renewal_Term__c
          ,TRY_TO_NUMBER(NULLIF(t.$58::STRING,''),6,0)                  AS Requested_Renewal_Monthly_Rate__c
          ,TRY_TO_NUMBER(NULLIF(t.$59::STRING,''),6,0)                  AS Requested_Renewal_Monthly_Amenities__c
          ,TRY_TO_NUMBER(NULLIF(t.$60::STRING,''),6,0)                  AS Requested_Renewal_Concession__c
          ,TRY_TO_NUMBER(NULLIF(t.$61::STRING,''),6,0)                  AS Requested_Renewal_Effective_Rent__c
          ,TRY_TO_NUMBER(NULLIF(t.$62::STRING,''),6,0)                  AS Approved_Renewal_Term__c
          ,TRY_TO_NUMBER(NULLIF(t.$63::STRING,''),6,0)                  AS Approved_Renewal_Monthly_Rent__c
          ,TRY_TO_NUMBER(NULLIF(t.$64::STRING,''),6,0)                  AS Approved_Renewal_Monthly_Amenities__c
          ,TRY_TO_NUMBER(NULLIF(t.$65::STRING,''),6,0)                  AS Approved_Renewal_Concession__c
          ,TRY_TO_NUMBER(NULLIF(t.$66::STRING,''),6,0)                  AS Approved_Renewal_Additional_Charges__c
          ,TRY_TO_NUMBER(NULLIF(t.$67::STRING,''),6,0)                  AS Approved_Renewal_Effective_Rent__c
          ,NULLIF(t.$68::STRING,'')                                     AS Negotiation_Approved_By__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$69::STRING,''))                   AS Negotiation_Approval_Date__c
          ,(NULLIF(t.$70::STRING,''))                                   AS Signatures_Needed__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$71::STRING,''))                     AS Ready_For_Counter_Signature__c
          ,NULLIF(t.$72::STRING,'')                                     AS Type__c
      FROM @STAGE.AZSTAGE/SALESFORCE/YARDI_PROSPECTS/YARDI_PROSPECTS.csv (file_format => 'STAGE.CSV_FORMAT') AS t
     WHERE Id IS NOT NULL 
        AND Email__c IS NOT NULL
)
SELECT Id
      ,UPPER(Email__c) AS Email__c
      ,Application_Date__c
      ,Approved_Renewal_Additional_Charges__c
      ,Approved_Renewal_Concession__c
      ,Approved_Renewal_Effective_Rent__c
      ,Approved_Renewal_Monthly_Rent__c
      ,Approved_Renewal_Monthly_Amenities__c
      ,Approved_Renewal_Term__c
      ,Approval_Date__c
      ,Balance__c
      ,Canceled_Date__c
      ,Cell_Phone__c
      ,Collections_Memo__c
      ,Collections_Memo__Date_c
      ,CreatedById
      ,CreatedDate
      ,Current_Base_Rent__c
      ,Current_Amenity_Fees__c
      ,Current_Lease_Start_Date__c
      ,Current_Lease_End_Date__c
      ,Current_Pet_Rent__c
      ,Current_MTM_Rent__c
      ,Current_Short_Term_Lease_Fee__c
      ,Current_Other_Charges__c
      ,Denied_Date__c
      ,First_Name__c  
      ,Guest_Card_Status__c
      ,Home_Phone__c
      ,Inherited_Organic__c
      ,IsDeleted
      ,Is_Primary_Applicant__c
      ,LastActivityDate
      ,LastModifiedDate
      ,LastModifiedById
      ,LastReferencedDate
      ,LastViewedDate
      ,Last_Yardi_Contact_Note__c
      ,Lead__c
      ,Last_Name
      ,Late_Pay_Count__c
      ,Market_Rent__c
      ,Market_Subsidy__c
      ,Negotiation_Approval_Date__c
      ,Negotiation_Approved_By__c
      ,Name
      ,NSF_Count__c
      ,Other_Phone__c
      ,OwnerId
      ,Proposal_Created_Date__c
      ,Proposal_Status__c
      ,Ready_For_Counter_Signature__c
      ,Renewals_Memo__c
      ,Renewals_Memo_Date__c
      ,Requested_Renewal_Concession__c
      ,Requested_Renewal_Effective_Rent__c
      ,Requested_Renewal_Monthly_Rate__c
      ,Requested_Renewal_Monthly_Amenities__c
      ,Requested_Renewal_Term__c
      ,Resident_Status__c
      ,Selected_Property_Address__c
      ,Selected_Property_Code__c
      ,Signatures_Needed__c
      ,SystemModstamp
      ,Target_Rent__c
      ,Total_Current_Charges__c
      ,Type__c
      ,Yardi_Property__c
      ,Yardi_Prospect_Code__c
      ,Yardi_Prospect_URL__c
      ,Yardi_Resident_Code__c
      ,Yardi_Resident_Link__c
      ,CURRENT_TIMESTAMP::timestamp_ntz(9)          AS etl_inserted_date
      ,CURRENT_USER()                               AS etl_inserted_by
      ,TRUE                                         AS is_current
  FROM CTE
       QUALIFY ROW_NUMBER() OVER (PARTITION BY Email__c ORDER BY ID DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_SALESFORCE_YARDI_PROSPECTS__INSERT;