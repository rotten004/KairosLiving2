/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_LINK_OCCUPANTS AS
WITH prospect_to_opportunity AS (
  SELECT
    app.pms_applicant_id,
    app.findigs_group_id,
    soa.ID AS Salesforce_Opportunity_ID
  FROM (
    SELECT
      pms_applicant_id,
      findigs_group_id,
      ROW_NUMBER() OVER (
        PARTITION BY pms_applicant_id
        ORDER BY findigs_group_id DESC
      ) AS rn
    FROM raw_findigs_etl.applications
    WHERE pms_applicant_id IS NOT NULL
  ) app
  LEFT JOIN SALESFORCE.OPPORTUNITY_APPLICANT soa
    ON app.findigs_group_id = soa.FINDIGS_GROUP_ID__c
   AND soa.IS_CURRENT = TRUE
  WHERE app.rn = 1
)

SELECT
      o.HMY                                                        AS Occupant_HMY
      ,o.SFIRSTNAME                                                AS First_Name
      ,o.SLASTNAME                                                 AS Last_Name
      ,o.SRELATIONSHIP                                             AS Relationship
      ,CASE WHEN o.IOCCUPANTTYPE = 2 THEN 'Minor' ELSE 'Adult' END AS Occupant_Type
      ,o.DTDOB                                                     AS Date_of_Birth
      ,o.STELCELL                                                  AS Cell_Phone
      ,o.SEMAIL                                                    AS Email
      ,o.BOCCUPANT                                                 AS Lessee
      ,primary_p.SCODE                                             AS Primary_Prospect_Code
      ,o.HPARENT                                                   AS Primary_Prospect_HMY
      ,pto.Salesforce_Opportunity_ID                               AS Opportunity_ID
      ,pto.findigs_group_id                                        AS Findigs_Group_ID

      -- ETL metadata
      ,o.DTLASTMODIFIED                                             AS Greatest_ETL_Inserted_Date
      ,CURRENT_USER()                                              AS ETL_Inserted_By

  FROM RAW_YARDI.PROSPECT o
  LEFT JOIN RAW_YARDI.PROSPECT primary_p
    ON o.HPARENT = primary_p.HMY
  LEFT JOIN prospect_to_opportunity pto
    ON primary_p.SCODE = pto.pms_applicant_id
  WHERE o.BOCCUPANT = -1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DV_STAGE.VW_LINK_OCCUPANTS;
