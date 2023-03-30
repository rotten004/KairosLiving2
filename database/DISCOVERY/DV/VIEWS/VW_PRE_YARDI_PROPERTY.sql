/*CHANGE*/
CREATE OR REPLACE VIEW dv.vw_pre_yardi_property AS 
SELECT sp.id                            AS "Id" 
      ,yp.Acquisition_Date              AS "Acquisition_Date__c"
      ,yp.Active_Leads                  AS "Active_Leads__c"
      ,yp.Active_Yardi_Guest_Cards      AS "Active_Yardi_Guest_Cards__c"
      ,yp.Address                       AS "Address__c"
      ,yp.Bathrooms                     AS "Bathrooms__c"
      ,yp.Bedrooms                      AS "Bedrooms__c"
      ,yp.City                          AS "City__c"
      ,yp.Market_MSA                    AS "Market_MSA__c"
      ,yp.Square_Feet                   AS "Square_Feet__c"
      ,yp.State                         AS "State__c"
      ,yp.Type                          AS "Type__c"
      ,yp.Yardi_Master_Status           AS "Yardi_Master_Status__c"
      ,yp.Yardi_Property_Code           AS "Yardi_Property_Code__c"
      ,yp.Yardi_Property_Status         AS "Yardi_Property_Status__c"
      ,yp.Yardi_Property_URL            AS "Yardi_Property_URL__c"
      ,yp.Zip                           AS "Zip__c"
      ,yp.Days_On_Market                AS "Days_On_Market__c"
      ,yp.Rent_Ready_Date               AS "Rent_Ready_Date__c"
      ,yp.Rently_ID                     AS "Rently_ID__c"
      ,yp.Rently_Marketing_Link         AS "Rently_Marketing_Link__c"
      ,yp.Latitude                      AS "YardiGeoloc__Latitude__s"
      ,yp.Longitude                     AS "YardiGeoloc__Longitude__s"
      ,yp.Rehab_Complete                AS "Rehab_Complete__c"
      ,yp.Rehab_Budget                  AS "Rehab_Budget__c"
      ,yp.HOA_Restrictions              AS "HOA_Restictions__c"
      ,yp.Listed_Rental_Price__c        AS "Listed_Rental_Price__c"
      ,CONCAT(NULLIF(yp.Address,''),' ',NULLIF(yp.city,''),' ',NULLIF(yp.state,''),' ',NULLIF(yp.zip,''))   AS "Name"
      ,yp.etl_inserted_date 
  FROM dv.link_yardi_property AS yp 
  LEFT JOIN salesforce.yardi_property AS sp ON sp.formatted_address_id = yp.formatted_address_id 
    QUALIFY ROW_NUMBER() OVER (PARTITION BY yp.Formatted_Address_ID ORDER BY yp.etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv.vw_pre_yardi_property;