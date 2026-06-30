/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_link_yardi_property AS
WITH prsp AS (
    SELECT hProperty 
          ,COUNT(1)                                 AS ProspectCount 
          ,MAX(dtLastModified)                      AS LastModified
      FROM raw_yardi.Prospect
      WHERE hProperty IS NOT NULL 
       AND hParent = 0
       AND sStatus IN ('Prospect','Applied','Approved')  
  GROUP BY hProperty 
)
, tent AS (
    SELECT tenant.hproperty, tenant.scode, tenant.dtlastmodified
        ,tenstatus.status
    from raw_yardi.tenant
    join raw_yardi.tenstatus on tenant.istatus = tenstatus.istatus
    WHERE tenant.istatus in (0,2)
)
, lead AS (
    SELECT Yardi_Property_Code__c
          ,COUNT(1)             AS Active_Leads 
      FROM salesforce.Lead_Leasing 
      WHERE is_current = TRUE  
       AND Status IN ('New Lead', 'Pre-Tour Outreach', 'Scheduled Tour','Abandoned Tour','Completed Tour','Waitlist')
  GROUP BY Yardi_Property_Code__c 
)
, propbut_uw AS (
    SELECT hcode
          ,homeid
          ,dealname
      FROM raw_yardi.propbut_underwriting
)
, propbut_spec AS (
    SELECT hcode
          ,fencedinyard
      FROM raw_yardi.propbut_specs
)
, propbut_auth AS (
    SELECT hcode
          ,LISTAGG(
               CASE WHEN Requirement = 'Delay Move In'
                    THEN Requirement_Details
                    ELSE CONCAT(Requirement, ': ', Requirement_Details)
               END, ','
           ) AS Requirements
      FROM raw_yardi.propbut_authority
  GROUP BY hcode
)
, sfyp_id AS (
    SELECT Yardi_Property_Code__c
          ,Id
      FROM SALESFORCE.YARDI_PROPERTY
     WHERE is_current = true
)
, active_groups AS (
    SELECT Desired_Property__c
          ,COUNT(*) AS Active_Groups_Count
      FROM SALESFORCE.OPPORTUNITY_APPLICANT
     WHERE is_current = true
       AND StageName IN ('Application Started','Decision Assist Review','Kairos QA','Approved','Lease Execution')
  GROUP BY Desired_Property__c
)
, statusupdate AS (
    SELECT hUnit
        ,MAX(dtDateOccurred) AS dtOccurred
    FROM raw_yardi.unit_status
    GROUP BY hUnit
)
, latestvacancy AS (
    SELECT *
    FROM RAW_YARDI.KL_VACANCY_CYCLE
    QUALIFY ROW_NUMBER() OVER (PARTITION BY HPROPERTY ORDER BY VACANCY_RANK DESC) = 1
)
, last_rent_change AS (
    SELECT HPROPERTY, START_DATE AS LAST_RENT_CHANGE_DATE
      FROM RAW_YARDI.KL_RENT_CHANGE_HISTORY
     WHERE RANK_DESC = 1
)
-- Current incumbent resident of the property (distinct from prospect/lead data above)
, current_occupant AS (
    SELECT HPROPERTY, RESIDENT_STATUS, MOVE_OUT_DATE, MOVE_IN_DATE
      FROM RAW_YARDI.KL_TENANT
     WHERE RESIDENT_STATUS IN ('Current','Notice','Eviction')
    QUALIFY ROW_NUMBER() OVER (PARTITION BY HPROPERTY ORDER BY MOVE_IN_DATE DESC) = 1
)
SELECT UTILITY.FN_BUILD_ADDRESS_ID(kl_prop.address, NULL, kl_prop.city, kl_prop.state, kl_prop.zipcode) 
                                                                        AS Formatted_Address_ID
      ,TO_DATE(kl_prop.acquisition_date)                                AS Acquisition_Date
      ,NVL(lead.Active_Leads,0)::NUMBER(38,0)                           AS Active_Leads 
      ,prsp.ProspectCount::NUMBER(38,0)                                 AS Active_Yardi_Guest_Cards 
      ,kl_prop.address                                                  AS Address
      ,kl_prop.bathrooms                                                AS Bathrooms    
      ,kl_prop.bedrooms                                                 AS Bedrooms
      ,kl_prop.city                                                     AS City
      ,kl_prop.market_msa                                               AS Market_MSA
      ,kl_prop.square_feet                                              AS Square_feet
      ,kl_prop.state                                                    AS State
      ,kl_prop.property_type                                            AS Type
      ,attr.Subgroup21                                                  AS Yardi_Master_Status
      ,prop.sCode                                                       AS Yardi_Property_Code
      ,unit.sStatus                                                     AS Yardi_Property_Status
      ,CONCAT('https://www.yardipca.com/75881kairospc/pages/SFHHome.aspx?Id=',home.hmyunit) 
                                                                        AS Yardi_Property_URL
      ,kl_prop.zipcode                                                  AS Zip
      ,CASE WHEN unit.sstatus like '%Vacant%'
            THEN DATEDIFF(day,kl_status.construction_cert_date,current_date())
            ELSE null end                                               AS Days_On_Market 
      ,TO_DATE(unit.dtready)                                            AS Rent_Ready_Date
      ,rently.rently_id                                                 AS Rently_ID
      ,CONCAT('https://www.kairosliving.com/property/',LOWER(UTILITY.FN_BUILD_ADDRESS_ID(kl_prop.address, NULL, kl_prop.city, kl_prop.state, kl_prop.zipcode)))
                                                                        AS Rently_Marketing_Link
      ,IFF(kl_prop.latitude BETWEEN -90 AND 90,kl_prop.latitude,0)      AS Latitude
      ,IFF(kl_prop.longitude BETWEEN -180 AND 180,kl_prop.longitude,0)  AS Longitude
      ,rently.status_title                                              AS Rently_Property_Status
      ,tent.status                                                      AS Tenant_Status
      ,unit.srent                                                       AS Listed_Rental_Price
      ,amenityfee.amenfee                                               AS Amenity_Fee
      ,crosssell.available_count                                        AS Cross_Sell_Available
      ,CASE WHEN marketing.marketingstrategy not in ('Agent Represented', 'Inventory Control', 'Pending Marketing Photos')
            THEN marketing.marketingstrategy
            ELSE '' END                                                 AS Concession_Description
      ,0                                                                AS Concession_Amount
      ,'1900-01-01'                                                     AS Concession_Start_Date
      ,'1900-01-01'                                                     AS Concession_End_Date
      ,REPLACE(rc_url.rentcafeapplicanturl , 'guestlogin.aspx', 'oleapplication.aspx?stepname=rentaloptions')               
                                                                        AS Application_Link
      ,f.listing_url                                                    AS Findigs_Application_Link
      ,kl_prop.sale_date                                                AS Property_Sale_Date  
      ,marketing.MarketingStrategy                                      AS Marketing_Strategy
      ,CASE WHEN LENGTH(marketing.ListingAgent) > 12 AND RIGHT(marketing.listingagent,1) =')'
        THEN substr(marketing.ListingAgent,0,(LENGTH(marketing.ListingAgent)-11))
        ELSE marketing.listingagent END                                 AS Listing_Agent
      ,sf_homes.Id                                                      AS Homes
      ,propbut_uw.dealname                                              AS Community_Deal_Name
      ,IFF(propbut_spec.fencedinyard IS NOT NULL, TRUE, FALSE)          AS Fenced_In_Yard
      ,sf_homes.Floorplan_Model__c                                      AS Floorplan_Model
      ,IFF(kl_prop.hoa IS NOT NULL, TRUE, FALSE)                        AS HOA_Required
      ,IFF(marketing.pestissues IS NOT NULL, TRUE, FALSE)               AS Major_Pest_Issues
      ,NVL(active_groups.Active_Groups_Count, 0)::NUMBER(38,0)          AS Active_Groups_Count
      ,kl_status.installed_device                                       AS Installed_Device_Smart_Lock
      ,propbut_auth.Requirements                                        AS Leasing_Requirements
      ,TRY_TO_BOOLEAN(kl_status.on_hold::STRING)                        AS On_Hold
      ,kl_status.hold_reason                                            AS Hold_Reasons
      -- Begin New Fields
      ,LEAST(latestvacancy.vacancy_date,latestvacancy.notice_date)      AS Leasing_Cycle_Start_Date
      ,latestvacancy.construction_certification_date                    AS Construction_Certified_Date
      ,latestvacancy.marketing_certification_date                       AS Marketing_Certified_Date
      ,last_rent_change.LAST_RENT_CHANGE_DATE                           AS Last_Rent_Change_Date
      -- Leasing pipeline waitlist flags, mirrors KLLeasePipeline Crystal Report (Repair Pipeline tab) criteria
      ,IFF(
         (CASE WHEN kl_status.master_status LIKE 'Stabilized%' THEN 'Turnover'
               WHEN kl_prop.acquisition_type LIKE 'Homebuilder%' THEN 'New Build'
               ELSE 'Initial Repair' END) = 'Turnover'
         AND current_occupant.RESIDENT_STATUS = 'Notice'
         AND current_occupant.MOVE_OUT_DATE <= DATE_TRUNC('MONTH', DATEADD(month, 1, CURRENT_DATE()))
         AND marketing.MarketingStrategy IS NULL
         AND propbut_auth.Requirements IS NULL
         AND kl_status.on_hold = 'No'
         AND (marketing.pestissues IS NULL OR marketing.pestissues = 'No')
         AND last_rent_change.LAST_RENT_CHANGE_DATE >= DATEADD(day, -30, CURRENT_DATE())
         AND TRY_TO_NUMBER(final_bid_wo.SUSER2) < 5000
        ,TRUE, FALSE)                                                  AS Is_Occupied_Waitlist

      ,IFF(
         (CASE WHEN kl_status.master_status LIKE 'Stabilized%' THEN 'Turnover'
               WHEN kl_prop.acquisition_type LIKE 'Homebuilder%' THEN 'New Build'
               ELSE 'Initial Repair' END) IN ('Turnover','New Build')
         AND kl_status.unit_status = 'Vacant Unrented Not Ready'
         AND marketing.internalduedate IS NOT NULL
         AND marketing.MarketingStrategy IS NULL
         AND propbut_auth.Requirements IS NULL
         AND kl_status.on_hold = 'No'
         AND (marketing.pestissues IS NULL OR marketing.pestissues = 'No')
         AND last_rent_change.LAST_RENT_CHANGE_DATE >= DATEADD(day, -30, CURRENT_DATE())
        ,TRUE, FALSE)                                                  AS Is_Vacant_Waitlist

      ,current_occupant.MOVE_IN_DATE                                   AS Move_In_Date

        -- End New Fields

      ,GREATEST(NVL(prop.dtLastModified,'1900-01-01 00:00:00.000')
               ,NVL(home.dtLastModified,'1900-01-01 00:00:00.000')
               ,NVL(mark.dtLastModified,'1900-01-01 00:00:00.000')
               ,NVL(unit.dtLastModified,'1900-01-01 00:00:00.000')
               ,NVL(prsp.LastModified,'1900-01-01 00:00:00.000')
               ,NVL(statusupdate.dtOccurred,'1900-01-01 00:00:00.000')
               ,NVL(rently.lastmodified,'1900-01-01 00:00:00.000')
               ,NVL(tent.dtlastmodified,'1900-01-01 00:00:00.000')
               ,NVL(marketingaudit.dtLastModified,'1900-01-01 00:00:00.000')
               ,NVL(holdaudit.dtLastModified,'1900-01-01 00:00:00.000')
               ,NVL(last_rent_change.LAST_RENT_CHANGE_DATE,'1900-01-01 00:00:00.000')
                )::TIMESTAMP_NTZ(9)                 AS greatest_etl_inserted_date
      ,CURRENT_USER()                               AS etl_inserted_by
  FROM raw_yardi.Property                           AS prop
  JOIN raw_yardi.SFHHome                            AS home         ON home.hProperty = prop.hmy
  JOIN raw_yardi.SFHMarket                          AS mark         ON mark.hmy = home.hMarket
  JOIN raw_yardi.Unit                               AS unit         ON unit.hProperty = prop.hmy
  JOIN raw_yardi.KL_Property                        AS kl_prop      ON prop.hmy = kl_prop.hproperty
  JOIN raw_yardi.Attributes                         AS attr         ON attr.hProp = prop.hmy
  JOIN raw_yardi.KL_CURRENT_STATUS                  AS kl_status    ON kl_status.hproperty = prop.hmy
  JOIN (
        select market_msa
            ,SUM(case when klcs.master_status in ('Stabilized Marketing','Marketing','In Repair','Stabilized In Repair') then 1 else 0 end) as available_count
        from raw_yardi.kl_property klprop
        join raw_yardi.kl_current_status klcs on klprop.hproperty = klcs.hproperty
        where klprop.acquisition_date is not null
        group by market_msa
  )                                                 AS crosssell    ON crosssell.market_msa = kl_prop.market_msa
  JOIN (
        SELECT hproperty,
            amenfee.damount as amenfee
        FROM raw_yardi.SFHHOME
        LEFT OUTER JOIN (
                        SELECT 
                            hmarket
                            ,MAX(damount) as damount
                        FROM raw_yardi.SFHUNITDET
                        WHERE hacct = 392
                        GROUP BY hMarket) amenfee ON amenfee.hmarket = sfhhome.hmarket
        )                                           AS amenityfee   ON amenityfee.hproperty = prop.hmy  
  
  LEFT OUTER JOIN RAW_YARDI.WOBUT_MARKETING         AS marketing    ON marketing.HCODE = kl_status.Construction_Job AND kl_status.Construction_Job_Type = 'WO'
  LEFT OUTER JOIN RAW_YARDI.MM2WO                   AS final_bid_wo ON final_bid_wo.HMY = kl_status.Construction_Job AND kl_status.Construction_Job_Type = 'WO'
  LEFT OUTER JOIN                                   last_rent_change ON last_rent_change.HPROPERTY = prop.hmy
  LEFT OUTER JOIN                                   current_occupant ON current_occupant.HPROPERTY = prop.hmy
  LEFT OUTER JOIN RAW_YARDI_ETL.API_RC_PROPERTY_DATA    AS rc_pd    ON rc_pd.voyagerpropertyid = prop.hmy
  LEFT OUTER JOIN RAW_YARDI.VW_RENTCAFEURL          AS rc_url       ON rc_url.rentcafepropertyid = rc_pd.rentcafepropertyid
  LEFT OUTER JOIN                                   tent            ON tent.hproperty = prop.hmy
  LEFT OUTER JOIN                                   statusupdate    ON statusupdate.hunit = unit.hmy
  LEFT OUTER JOIN                                   latestvacancy   ON latestvacancy.hproperty = prop.hmy
  LEFT OUTER JOIN 
    (
        SELECT a.HMY, b.hParentMarket, b.sName
        FROM RAW_YARDI.SFHMarket a
        LEFT OUTER JOIN RAW_YARDI.SFHMarket b 
        ON a.hParentMarket = b.hMy
        WHERE a.hParentMarket IS NOT NULL
    )                                               SubMarket       ON SubMarket.hMy = home.hMarket
  LEFT OUTER JOIN
    (SELECT id as rently_id, status_title, UPPER(TRIM(UNIT_NUMBER)) as unit_number,
            GREATEST(NVL(rent_updated_at,'1900-01-01 00:00:00.000'), 
            NVL(created_at,'1900-01-01 00:00:00.000'), 
            --NVL(rent_ready_date,'1900-01-01 00:00:00.000'), 
            NVL(inactive_date,'1900-01-01 00:00:00.000'), 
            NVL(autoshowing_date,'1900-01-01 00:00:00.000'), 
            NVL(prelease_date,'1900-01-01 00:00:00.000'), 
            NVL(agent_inactive_date,'1900-01-01 00:00:00.000')) as lastmodified
        FROM RAW_RENTLY.PROPERTIES
        WHERE ID IN (SELECT MAX(ID)
                    FROM RAW_RENTLY.PROPERTIES
                    GROUP BY UPPER(TRIM(UNIT_NUMBER)))
    ) AS                                            rently          ON upper(trim(rently.unit_number)) = upper(trim(kl_prop.rent_cafe_code_2))
  LEFT OUTER JOIN (
        -- properties that should have findigs link
        SELECT 
            PMS_UNIT_ID,
            CONCAT('https://rent.findigs.com/', FINDIGS_UNIT_ID) AS LISTING_URL,
            LISTING_MANAGE_URL
        FROM RAW_FINDIGS_ETL.LISTINGS l
        WHERE l.ETL_INSERTED_DTM = (SELECT MAX(ETL_INSERTED_DTM) FROM RAW_FINDIGS_ETL.LISTINGS)
            AND l.LISTING_IS_PRIVATE = FALSE
    ) f ON LOWER(kl_prop.YARDI_ID) = LOWER(SPLIT_PART(f.PMS_UNIT_ID, '|', 1))
  LEFT OUTER JOIN                                   prsp            ON prsp.hProperty = prop.hmy
  LEFT OUTER JOIN                                   lead            ON lead.Yardi_Property_Code__c = prop.sCode
  LEFT OUTER JOIN                                   propbut_uw      ON propbut_uw.hcode = prop.hmy
  LEFT OUTER JOIN SALESFORCE.HOMES                  AS sf_homes     ON sf_homes.Id = propbut_uw.homeid AND sf_homes.IS_CURRENT = true
  LEFT OUTER JOIN                                   propbut_spec    ON propbut_spec.hcode = prop.hmy
  LEFT OUTER JOIN                                   propbut_auth    ON propbut_auth.hcode = prop.hmy
  LEFT OUTER JOIN                                   sfyp_id         ON sfyp_id.Yardi_Property_Code__c = prop.sCode
  LEFT OUTER JOIN                                   active_groups   ON active_groups.Desired_Property__c = sfyp_id.Id
  LEFT OUTER JOIN (
    SELECT WOBUT_MARKETING.HCODE, MAX(DTTIMESTAMP) AS dtLastModified
    FROM RAW_YARDi.AuditTableEntry
    INNER JOIN RAW_YARDI.WOBUT_MARKETING ON WOBUT_MARKETING.HMY = AuditTableEntry.HOBJPOINTER AND AuditTableEntry.HOBJPOINTER = WOBUT_MARKETING.hmy
    WHERE sTableName = 'WOBUT_MARKETING'
    GROUP BY WOBUT_MARKETING.HCODE)                 MARKETINGAUDIT  ON MARKETINGAUDIT.HCODE = marketing.HCODE
LEFT OUTER JOIN (
    SELECT PROPBUT_HOLDREASONS.HCODE, MAX(DTTIMESTAMP) AS dtLastModified
    FROM RAW_YARDi.AuditTableEntry
    INNER JOIN RAW_YARDI.PROPBUT_HOLDREASONS ON PROPBUT_HOLDREASONS.HMY = AuditTableEntry.HOBJPOINTER AND AuditTableEntry.HOBJPOINTER = PROPBUT_HOLDREASONS.hmy
    WHERE sTableName = 'PROPBUT_HOLDREASONS'
    GROUP BY PROPBUT_HOLDREASONS.HCODE)             HOLDAUDIT       ON HOLDAUDIT.HCODE = kl_prop.HPROPERTY
 WHERE Formatted_Address_ID IS NOT NULL
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_link_yardi_property;