/*CHANGE*/
CREATE OR REPLACE VIEW dv.vw_pre_yardi_proposal AS 

  SELECT
    sp.id                                                           AS "Id"
    ,   AS "Name"
    ,yp.Addt_Monthly_Charges                    AS "Addt_Monthly_Charges__c"
    ,yp.Concession                              AS "Concession__c"
    ,yp.Effective_Date                          AS "Effective_Date__c"
    ,yp.End_Date                                AS "End_Date__c"
    ,yp.Lease_Term_Months                       AS "Lease_Term_Months__c"
    ,yp.Monthly_Amenity_Fee                     AS "Monthly_Amenity_Fee__c"
    ,yp.Monthly_Rent                            AS "Monthly_Rent__c"
    ,yp.Start_Date                              AS "Start_Date__c"
    ,yp.Status                                  AS "Status__c"
    ,yp.Updated_Date                            AS "Updated_Date__c"
    ,yp.YardiProspect_ID                        AS "YardiProspect_ID__c"
    ,yp.Yardi_Link                              AS "Yardi_Link__c"
    ,yp.etl_inserted_date

  FROM dv.link_yardi_proposal yp
  LEFT JOIN STAGE.SALESFORCE_YARDI_PROPOSAL as sp on sp.Yardi_Roommate_ID__c = yp.Yardi_Roommate_ID
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv.vw_pre_yardi_proposal;