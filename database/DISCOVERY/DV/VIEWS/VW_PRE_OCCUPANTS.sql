/*CHANGE*/
CREATE OR REPLACE VIEW DV.VW_PRE_OCCUPANTS AS
SELECT so.ID                                                     AS "Id"
      ,CONCAT(oa.First_Name, ' ', oa.Last_Name)                  AS "Name"
      ,oa.Findigs_Group_ID                                       AS "Findigs_Group_ID__c"
      ,oa.Opportunity_ID                                         AS "Opportunity__c"
      ,oa.First_Name                                             AS "First_Name__c"
      ,oa.Last_Name                                              AS "Last_Name__c"
      ,oa.Relationship                                           AS "Relationship__c"
      ,oa.Occupant_Type                                          AS "Occupant_Type__c"
      ,TO_VARCHAR(oa.Date_of_Birth, 'YYYY-MM-DD')                AS "Date_of_Birth__c"
      ,oa.Cell_Phone                                             AS "Cell_Phone__c"
      ,oa.Email                                                  AS "Email__c"
      ,CASE WHEN oa.Lessee = 0 THEN true
          ELSE false END                                         AS "Lessee__c"
      ,oa.Primary_Prospect_Code                                  AS "Primary_Prospect_Code__c"
      ,oa.Primary_Prospect_HMY                                   AS "Primary_Prospect_HMY__c"
      ,oa.etl_inserted_date

  FROM DV.LINK_OCCUPANTS AS oa
  LEFT JOIN SALESFORCE.OCCUPANTS AS so
    ON so.PRIMARY_PROSPECT_CODE__C = oa.Primary_Prospect_Code
   AND so.OPPORTUNITY__C = oa.Opportunity_ID
   AND so.FIRST_NAME__C = oa.First_Name
   AND so.LAST_NAME__C = oa.Last_Name
   AND so.IS_CURRENT = TRUE
  WHERE oa.Opportunity_ID IS NOT NULL
  QUALIFY ROW_NUMBER() OVER (PARTITION BY oa.Occupant_HMY ORDER BY oa.etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DV.VW_PRE_OCCUPANTS;
