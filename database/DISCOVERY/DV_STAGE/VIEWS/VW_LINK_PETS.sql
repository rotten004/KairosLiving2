/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_LINK_PETS AS
WITH resolved_prospects AS (
  SELECT
    kp1.HPROSPECT AS ORIGINAL_HPROSPECT,
    COALESCE(kp2.PROSPECT_ID, kp1.PROSPECT_ID) AS PROSPECT_ID
  FROM RAW_YARDI.KL_PROSPECT kp1
  LEFT JOIN RAW_YARDI.KL_PROSPECT kp2
    ON kp1.HPARENT = kp2.HPROSPECT
   AND kp1.HPARENT > 0
)

, prospect_to_opportunity AS (
  SELECT
    app.pms_applicant_id,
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
      pp.HMY                                                        AS Pet_HMY
      ,pp.SPETTYPE                                                   AS Pet_Type
      ,pp.DPETWEIGHT                                                 AS Pet_Weight
      ,pp.DPETAGE                                                    AS Pet_Age
      ,pp.SPETCOLOR                                                  AS Pet_Color
      ,pp.SPETNAME                                                   AS Pet_Name
      ,pp.SPETBREED                                                  AS Pet_Breed
      ,pp.SPETGENDER                                                 AS Pet_Gender
      ,pp.SPETSPAYED                                                 AS Pet_Spayed_Neutered
      ,pp.SPETISSERVICEANIMAL                                        AS Pet_Service_Animal
      ,pto.Salesforce_Opportunity_ID                                 AS Opportunity_ID
      ,pto.pms_applicant_id                                          AS Prospect_Code

      -- ETL metadata
      ,pp.etl_inserted_dtm                                           AS Greatest_ETL_Inserted_Date
      ,CURRENT_USER()                                                AS ETL_Inserted_By

  FROM RAW_YARDI.PERSON_PET pp
  LEFT JOIN resolved_prospects rp
    ON pp.HPROSPECT = rp.ORIGINAL_HPROSPECT
  LEFT JOIN prospect_to_opportunity pto
    ON rp.PROSPECT_ID = pto.pms_applicant_id
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DV_STAGE.VW_LINK_PETS_APPLICANT;
