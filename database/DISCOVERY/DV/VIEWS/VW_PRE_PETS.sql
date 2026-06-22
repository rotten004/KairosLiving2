/*CHANGE*/
CREATE OR REPLACE VIEW DV.VW_PRE_PETS AS
SELECT spa.ID                                                    AS "Id"
      ,pa.Pet_Name                                               AS "Name"
      ,pa.Pet_Type                                               AS "Type__c"
      ,pa.Pet_Weight                                             AS "Weight__c"
      ,pa.Pet_Age                                                AS "Age__c"
      ,pa.Pet_Color                                              AS "Color__c"
      ,pa.Pet_Name                                               AS "Name__c"
      ,pa.Pet_Breed                                              AS "Breed__c"
      ,pa.Pet_Gender                                             AS "Gender__c"
      ,pa.Pet_Spayed_Neutered                                    AS "Spayed_Neutered__c"
      ,pa.Pet_Service_Animal                                     AS "Service_Animal__c"
      ,pa.Opportunity_ID                                         AS "Opportunity__c"
      ,pa.Prospect_Code                                          AS "Prospect_Code__c"
      ,pa.etl_inserted_date

  FROM DV.LINK_PETS AS pa
  LEFT JOIN SALESFORCE.PETS AS spa
    ON spa.NAME__c = pa.Pet_Name
      AND spa.OPPORTUNITY__c = pa.Opportunity_ID
      AND spa.IS_CURRENT = TRUE
  WHERE pa.opportunity_id IS NOT NULL
    AND spa.ID IS NULL
  QUALIFY ROW_NUMBER() OVER (PARTITION BY pa.Pet_HMY ORDER BY pa.etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DV.VW_PRE_PETS;
