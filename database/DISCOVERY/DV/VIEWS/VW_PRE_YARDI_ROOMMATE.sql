/*CHANGE*/
CREATE OR REPLACE VIEW dv.vw_pre_yardi_roommate AS 

  SELECT
    sr.id                                                           AS "Id"
    ,CONCAT(NULLIF(yr.First_Name,''),' ',NULLIF(yr.Last_Name,''))   AS "Name"
    ,yr.Email                                                       AS "Email__c"
    ,yr.First_Name                                                  AS "First_Name__c"
    ,yr.Last_Name                                                   AS "Last_Name__c"
    ,yr.Lessee                                                      AS "Lessee__c"
    ,yr.Occupant_Type                                               AS "Occupant_Tye__c"
    ,yr.Phone_Number                                                AS "Phone_Number__c"
    ,yr.Relationship                                                AS "Relationship__c"
    ,yr.YardiProspect_ID                                            AS "YardiProspect__c"
    ,yr.Yardi_Roommate_ID                                           AS "Yardi_Roommate_ID"
    ,yr.etl_inserted_date

  FROM dv.link_yardi_rooommate yr
  --LEFT JOIN STAGE.SALESFORCE_YARDI_ROOMMATE as sr on sr.Yardi_Roommate_ID__c = yr.Yardi_Roommate_ID
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv.vw_pre_yardi_roommate;