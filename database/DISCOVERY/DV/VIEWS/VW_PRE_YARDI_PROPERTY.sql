/*CHANGE*/
CREATE OR REPLACE VIEW dv.vw_pre_yardi_property AS 
SELECT sp.id                                      AS "Id" 
      ,TO_VARCHAR(yp.Acquisition_Date, 'YYYY-MM-DD')             AS "Acquisition_Date__c"
      ,yp.Active_Leads                            AS "Active_Leads__c"
      ,yp.Active_Yardi_Guest_Cards                AS "Active_Yardi_Guest_Cards__c"
      ,yp.Address                                 AS "Address__c"
      ,yp.Bathrooms                               AS "Bathrooms__c"
      ,yp.Bedrooms                                AS "Bedrooms__c"
      ,yp.City                                    AS "City__c"
      ,yp.Market_MSA                              AS "Market_MSA__c"
      ,yp.Square_Feet                             AS "Square_Feet__c"
      ,yp.State                                   AS "State__c"
      ,yp.Type                                    AS "Type__c"
      ,yp.Yardi_Master_Status                     AS "Yardi_Master_Status__c"
      ,yp.Yardi_Property_Code                     AS "Yardi_Property_Code__c"
      ,yp.Yardi_Property_Status                   AS "Yardi_Property_Status__c"
      ,yp.Yardi_Property_URL                      AS "Yardi_Property_URL__c"
      ,yp.Zip                                     AS "Zip__c"
      ,yp.Days_On_Market                          AS "Days_On_Market__c"
      ,TO_VARCHAR(yp.Rent_Ready_Date, 'YYYY-MM-DD')               AS "Rent_Ready_Date__c"
      ,yp.Rently_ID                               AS "Rently_ID__c"
      ,yp.Rently_Marketing_Link                   AS "Rently_Marketing_Link__c"
      ,yp.Latitude                                AS "YardiGeoloc__Latitude__s"
      ,yp.Longitude                               AS "YardiGeoloc__Longitude__s"
      ,yp.Rently_Property_Status                  AS "Rently_Property_Status__c"
      ,IFF(NULLIF(yp.Tenant_Status, '') IS NULL, '#N/A', yp.Tenant_Status)  AS "Tenant_Status__c"
      ,yp.Listed_Rental_Price                     AS "Listed_Rental_Price__c"
      ,yp.Amenity_Fee                             AS "Amenity_Fee__c"
      ,yp.Cross_Sell_Available                    AS "Cross_Sell_Available__c"
      ,yp.Concession_Description                  AS "Concession_Description__c"
      ,yp.Concession_Amount                       AS "Concession_Amount__c"
      ,TO_VARCHAR(yp.Concession_Start_Date, 'YYYY-MM-DD')         AS "Concession_Start_Date__c"
      ,TO_VARCHAR(yp.Concession_End_Date, 'YYYY-MM-DD')           AS "Concession_End_Date__c"
      ,yp.Application_Link                        AS "Application_Link__c"
      ,IFF(NULLIF(yp.Marketing_Strategy, '') IS NULL, '#N/A', yp.Marketing_Strategy)  AS "Marketing_Strategy__c"
      ,IFF(NULLIF(yp.Listing_Agent, '') IS NULL, '#N/A', yp.Listing_Agent)            AS "Listing_Agent__c"
      ,sp.Short_URL_Application_Link__c           AS "Short_URL_Application_Link__c"
      ,sp.Short_URL_Rently_Marketing_Link__c      AS "Short_URL_Rently_Marketing_Link__c"
      ,yp.Findigs_Application_Link                AS "Findigs_Application_Link__c"
      ,sp.Short_URL_Findigs_Application_Link__c   AS "Short_URL_Findigs_Application_Link__c"
      ,TO_VARCHAR(yp.Property_Sale_Date, 'YYYY-MM-DD')            AS "Property_Sale_Date__c"
      ,yp.Homes                                   AS "Homes__c"
      ,yp.Community_Deal_Name                     AS "Community_Deal_Name__c"
      ,yp.Fenced_In_Yard                          AS "Fenced_In_Yard__c"
      ,yp.Floorplan_Model                         AS "Floorplan_Model__c"
      ,yp.HOA_Required                            AS "HOA_Required__c"
      ,yp.Major_Pest_Issues                       AS "Major_Pest_Issues__c"
      ,yp.Active_Groups_Count                     AS "Active_Groups_Count__c"
      ,yp.Installed_Device_Smart_Lock             AS "Installed_Device_Smart_Lock__c"
      ,yp.Leasing_Requirements                    AS "Leasing_Requirements__c"
      ,yp.On_Hold                                 AS "On_Hold__c"
      ,IFF(NULLIF(yp.Hold_Reasons, '') IS NULL, '#N/A', yp.Hold_Reasons)              AS "Hold_Reasons__c"
      -- ,sp.Acquisition_Status__c                   AS "Acquisition_Status__c"
      ,sp.Days_Ready__c                           AS "Days_Ready__c"
      ,sp.Reserved_Group__c                       AS "Reserved_Group__c"
      -- Begin New Fields 
      ,TO_VARCHAR(yp.Leasing_Cycle_Start_Date, 'YYYY-MM-DD')      AS "Leasing_Cycle_Start_Date__c"
      ,TO_VARCHAR(yp.Construction_Certified_Date, 'YYYY-MM-DD')  AS "Construction_Certified_Date__c"
      ,TO_VARCHAR(yp.Marketing_Certified_Date, 'YYYY-MM-DD')     AS "Marketing_Certified_Date__c"
      ,TO_VARCHAR(yp.Last_Rent_Change_Date, 'YYYY-MM-DD')        AS "Last_Rent_Change_Date__c"
      ,yp.Is_Occupied_Waitlist                    AS "Is_Occupied_Waitlist__c"
      ,yp.Is_Vacant_Waitlist                      AS "Is_Vacant_Waitlist__c"
      -- End New Fields
      ,CONCAT(NULLIF(yp.Address,''),' ',NULLIF(yp.city,''),' ',NULLIF(yp.state,''),' ',NULLIF(yp.zip,''))   AS "Name"
      ,yp.etl_inserted_date 
  FROM dv.link_yardi_property AS yp 
  LEFT JOIN salesforce.yardi_property AS sp ON sp.Yardi_Property_Code__c = yp.Yardi_Property_Code and is_current = true
-- for testing only
  -- WHERE yp.state = 'FL'
  -- for testing only
    QUALIFY ROW_NUMBER() OVER (PARTITION BY yp.Yardi_Property_Code ORDER BY yp.etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv.vw_pre_yardi_property;