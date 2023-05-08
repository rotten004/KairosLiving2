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
, lead AS (
    SELECT Yardi_Property_Code__c
          ,COUNT(1)             AS Active_Leads 
      FROM salesforce.Lead 
      WHERE is_current = TRUE 
       AND isDeleted = FALSE 
       AND Yardi_Property_Code__c IS NOT NULL 
       AND Status IN ('New Lead', 'Outreach', 'Showing')
  GROUP BY Yardi_Property_Code__c 
)
, statusupdate AS (
    SELECT hUnit
        ,MAX(dtDateOccurred) AS dtOccurred
    FROM raw_yardi.unit_status
    GROUP BY hUnit
)
SELECT UTILITY.FN_BUILD_ADDRESS_ID(kl_prop.address, NULL, kl_prop.city, kl_prop.state, kl_prop.zipcode) 
                                                    AS Formatted_Address_ID
      ,TO_DATE(kl_prop.acquisition_date)            AS Acquisition_Date
      ,NVL(lead.Active_Leads,0)::NUMBER(38,0)       AS Active_Leads 
      ,prsp.ProspectCount::NUMBER(38,0)             AS Active_Yardi_Guest_Cards 
      ,kl_prop.address                              AS Address
      ,kl_prop.bathrooms                            AS Bathrooms    
      ,kl_prop.bedrooms                             AS Bedrooms
      ,kl_prop.city                                 AS City
      ,kl_prop.market_msa                           AS Market_MSA
      ,kl_prop.square_feet                          AS Square_feet
      ,kl_prop.state                                AS State
      ,kl_prop.property_type                        AS Type
      ,attr.Subgroup21                              AS Yardi_Master_Status
      ,prop.sCode                                   AS Yardi_Property_Code
      ,unit.sStatus                                 AS Yardi_Property_Status
      ,CONCAT('https://www.yardipca.com/75881kairospc/pages/SFHHome.aspx?Id=',home.hmyunit) 
                                                    AS Yardi_Property_URL
      ,kl_prop.zipcode                              AS Zip
      ,CASE WHEN unit.sstatus like '%Vacant%'
            THEN DATEDIFF(day,kl_status.construction_cert_date,current_date())
            ELSE null end                           AS Days_On_Market 
      ,TO_DATE(unit.dtready)                        AS Rent_Ready_Date
      ,rently.rently_id                             AS Rently_ID
      ,CONCAT('https://homes.rently.com/homes-for-rent/properties/',rently.rently_id,'?source=marketing') AS Rently_Marketing_Link
      ,IFF(kl_prop.latitude BETWEEN -90 AND 90,kl_prop.latitude,0)          AS Latitude
      ,IFF(kl_prop.longitude BETWEEN -180 AND 180,kl_prop.longitude,0)      AS Longitude
      ,GREATEST(NVL(prop.dtLastModified,'1900-01-01 00:00:00.000')
               ,NVL(home.dtLastModified,'1900-01-01 00:00:00.000')
               ,NVL(mark.dtLastModified,'1900-01-01 00:00:00.000')
               ,NVL(unit.dtLastModified,'1900-01-01 00:00:00.000')
               ,NVL(prsp.LastModified,'1900-01-01 00:00:00.000')
               ,NVL(statusupdate.dtOccurred,'1900-01-01 00:00:00.000')
                )::TIMESTAMP_NTZ(9)                 AS greatest_etl_inserted_date
      ,CURRENT_USER()                               AS etl_inserted_by
  FROM raw_yardi.Property                           AS prop
  JOIN raw_yardi.SFHHome                            AS home         ON home.hProperty = prop.hmy
  JOIN raw_yardi.SFHMarket                          AS mark         ON mark.hmy = home.hMarket
  JOIN raw_yardi.Unit                               AS unit         ON unit.hProperty = prop.hmy
  JOIN raw_yardi.KL_Property                        AS kl_prop      ON prop.hmy = kl_prop.hproperty
  JOIN raw_yardi.Attributes                         AS attr         ON attr.hProp = prop.hmy
  JOIN raw_yardi.KL_CURRENT_STATUS                  AS kl_status    ON kl_status.hproperty = prop.hmy
  LEFT OUTER JOIN                                   statusupdate    ON statusupdate.hunit = unit.hmy
  LEFT OUTER JOIN 
    (
        SELECT a.HMY, b.hParentMarket, b.sName
        FROM RAW_YARDI.SFHMarket a
        LEFT OUTER JOIN RAW_YARDI.SFHMarket b 
        ON a.hParentMarket = b.hMy
        WHERE a.hParentMarket IS NOT NULL
    ) SubMarket ON SubMarket.hMy = home.hMarket
  LEFT JOIN 
    (SELECT address, 
            max(id) as rently_id, 
            max(secondary_external_id) as hcode
     FROM raw_rently.properties
     GROUP BY address
    ) rently on rently.hcode = prop.scode
  LEFT JOIN                    prsp ON prsp.hProperty = prop.hmy 
  LEFT JOIN                    lead ON lead.Yardi_Property_Code__c = prop.sCode 
 WHERE Formatted_Address_ID IS NOT NULL 
       QUALIFY ROW_NUMBER() OVER (PARTITION BY Formatted_Address_ID ORDER BY greatest_etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_link_yardi_property;