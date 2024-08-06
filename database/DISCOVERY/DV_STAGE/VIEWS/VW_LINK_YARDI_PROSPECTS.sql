/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_link_yardi_prospects AS 
WITH notes AS (        
   SELECT ph.hprospect                      AS Prospect
         ,CONCAT_WS(' - ',
           NVL(pu.sCode::STRING, 'System')
          ,ph.dtLastModified::STRING        
          ,LEFT(ph.sNotes,100))             AS Last_Yardi_Contact_Note 
          ,ph.dtLastModified                AS Last_Yardi_Contact_Date 
     FROM raw_yardi.prospect_history AS ph 
LEFT JOIN raw_yardi.pmuser           AS pu ON pu.hmy = ph.husermodifiedby 
    WHERE ph.sType IN ('Other','Call','Web','Canceled Guest','Reactivated Guest') 
  QUALIFY ROW_NUMBER() OVER (PARTITION BY ph.hprospect ORDER BY ph.hmy DESC) = 1
)
,emails AS (
    SELECT prsp.Key_Value
          ,NULLIF(UTILITY.FN_VALID_EMAIL(TRIM(mails.Value)),'UNKNOWN')  AS Email_Address 
      FROM (SELECT UPPER(sEmail) AS Key_Value FROM raw_yardi.Prospect) AS prsp
           ,LATERAL SPLIT_TO_TABLE(prsp.Key_Value,',') AS mails 
     WHERE Email_Address IS NOT NULL
)
,primary_app AS (
    SELECT hmy, sStatus
    FROM raw_yardi.prospect
    WHERE hparent = 0
)
SELECT emails.Email_Address                                     AS Email 
      ,prsp.sCode                                               AS Yardi_Prospect_Code 
      ,IFF(prsp.hParent = 0,TRUE,FALSE)::BOOLEAN                AS Is_Primary_Applicant 
      ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(prsp.sTelCell)        AS Cell_Phone 
      ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(prsp.sTelHome)        AS Home_Phone
      ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(prsp.sTelOffice)      AS Other_Phone  
      ,IFF(prsp.hparent = 0,prsp.sStatus,primary_app.sstatus)   AS Guest_Card_Status 
      ,prop.sAddr1                                              AS Selected_Property_Address 
      ,prop.sCode                                               AS Selected_Property_Code 
      ,TO_DATE(prsp.dtApply)                                    AS Application_Date 
      ,TO_DATE(prsp.dtApprove)                                  AS Approval_Date 
      ,TO_DATE(prsp.dtDeny)                                     AS Denied_Date 
      ,TO_DATE(prsp.dtCancel)                                   AS Canceled_Date
      ,CONCAT(prsp.sfirstname,' ',prsp.slastname)               AS Prospect_Name 
      ,notes.Last_Yardi_Contact_Note
      ,sfrce.ID                                                 AS Yardi_Property
      ,CONCAT('https://www.yardipca.com/75881kairospc/pages/SFHProspect.aspx?ProspectId=',prsp.hmy) AS  Yardi_Prospect_URL 
      ,GREATEST(NVL(prsp.dtLastModified,'1900-01-01 00:00:00.000')
               --,NVL(prop.dtLastModified,'1900-01-01 00:00:00.000')
               ,NVL(notes.Last_Yardi_Contact_Date,'1900-01-01 00:00:00.000')
                )::TIMESTAMP_NTZ(9)                             AS greatest_etl_inserted_date
      ,CURRENT_USER()                                           AS etl_inserted_by
  FROM emails 
  JOIN raw_yardi.Prospect        AS prsp        ON UPPER(prsp.sEmail) = emails.key_value 
  JOIN raw_yardi.Property        AS prop        ON prop.hMy = prsp.hProperty 
  JOIN salesforce.yardi_property AS sfrce       ON sfrce.yardi_property_code__c = prop.scode and sfrce.is_current = true
  LEFT JOIN                         notes       ON notes.Prospect = prsp.hmy
  LEFT JOIN                         primary_app ON primary_app.hmy = prsp.hparent
       QUALIFY ROW_NUMBER() OVER (PARTITION BY Email ORDER BY greatest_etl_inserted_date DESC) = 1;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_link_yardi_prospects;