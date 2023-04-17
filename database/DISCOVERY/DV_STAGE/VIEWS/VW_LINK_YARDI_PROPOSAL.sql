/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_link_yardi_proposal AS 

WITH rentcharges AS (
    SELECT hlease_history as hlhist
           ,SUM(destimated) as monthlyrent
    FROM raw_yardi.camrule_proposals
    WHERE hchargecode IN (2,3,4)
        AND bdonotrenew = 0
    GROUP BY hlease_history
)
, amenityfee AS (
    SELECT hlease_history as hlhist
           ,SUM(destimated) as amenity
    FROM raw_yardi.camrule_proposals
    WHERE hchargecode IN (47)
        AND bdonotrenew = 0
    GROUP BY hlease_history
)
, addtcharges AS (
    SELECT hlease_history as hlhist
           ,SUM(destimated) as addt
    FROM raw_yardi.camrule_proposals
    WHERE hchargecode NOT IN (2,3,4,47)
        AND bdonotrenew = 0
    GROUP BY hlease_history
)
, concession AS (
    SELECT hlease_history as hlhist
           ,SUM(damount) as concess
    FROM raw_yardi.camrule_proposals
    JOIN raw_yardi.leasingspecials on camrule_proposals.hspecial = leasingspecials.hmy
    GROUP BY hlease_history
)
SELECT
     addtcharges.addt                                         AS Addt_Monthly_Charges
    ,concession.concess                                       AS Concession
    ,hist.dtproposal                                          AS Effective_Date
    ,hist.dtleaseto                                           AS End_Date
    ,hist.iterm                                               AS Lease_Term_Months
    ,amenityfee.amenity                                       AS Monthly_Amenity_Fee
    ,rentcharges.monthlyrent                                  AS Monthly_Rent
    ,hist.dtleasefrom                                         AS Start_Date
    ,hist.sstatus                                             AS Status
    ,GREATEST(NVL(hist.dtoccurred,'1900-01-01 00:00:00.000')
              ,NVL(hist.dtproposal,'1900-01-01 00:00:00.000')
              ,NVL(hist.dtapproved,'1900-01-01 00:00:00.000')
              ,NVL(hist.dtscheduled,'1900-01-01 00:00:00.000')
              ,NVL(hist.dtselected,'1900-01-01 00:00:00.000')
              ,NVL(hist.dtcancelselected,'1900-01-01 00:00:00.000')
              )::TIMESTAMP_NTZ(9)                             AS Updated_Date
    ,sf_prsp.id                                               AS YardiProspect_ID
    ,CONCAT('https://www.yardipca.com/75881kairospc/Pages/ResLeaseProposal.aspx?hTenant=',hist.htent,'&hProposal=',hist.hmy)  AS Yardi_Link

    ,GREATEST(NVL(hist.dtoccurred,'1900-01-01 00:00:00.000')
              ,NVL(hist.dtproposal,'1900-01-01 00:00:00.000')
              ,NVL(hist.dtapproved,'1900-01-01 00:00:00.000')
              ,NVL(hist.dtscheduled,'1900-01-01 00:00:00.000')
              ,NVL(hist.dtselected,'1900-01-01 00:00:00.000')
              ,NVL(hist.dtcancelselected,'1900-01-01 00:00:00.000')
              )::TIMESTAMP_NTZ(9)                             AS greatest_etl_inserted_date
    ,CURRENT_USER()                                           AS etl_inserted_by


  FROM raw_yardi.lease_history hist
  JOIN raw_yardi.tenant tent                   on tent.hmyperson = hist.htent
  LEFT JOIN rentcharges                        on rentcharges.hlhist = hist.hmy
  LEFT JOIN amenityfee                         on rentcharges.hlhist = hist.hmy
  LEFT JOIN addtcharges                        on rentcharges.hlhist = hist.hmy
  LEFT JOIN concession                         on rentcharges.hlhist = hist.hmy
  LEFT JOIN salesforce.yardi_prospects sf_prsp on sf_prsp.Yardi_Resident_Code = tent.scode

  WHERE hist.sstatus IN ('Proposed','Approved','Scheduled') 
    AND hist.iInactiveProposal = 0

;


/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_link_yardi_proposal;