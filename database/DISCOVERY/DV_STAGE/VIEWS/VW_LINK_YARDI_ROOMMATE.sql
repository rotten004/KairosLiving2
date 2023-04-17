/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_link_yardi_roommate AS 

SELECT
    pers.semail                                                     AS Email
    ,pers.sfirstname                                                AS First_Name
    ,pers.ulastname                                                 AS Last_Name
    ,CASE WHEN room.boccupant = 0 THEN 'Lessee'
		    ELSE 'Not Lessee' END                                   AS Lessee
    ,CASE WHEN room.ioccupanttype = 0 THEN 'None'
	      WHEN room.ioccupanttype = 1 THEN 'Adult'
	      WHEN room.ioccupanttype = 2 THEN 'Minor'
		    ELSE NULL END                                           AS Occupant_Type
    ,room.sphone1                                                   AS Phone_Number
    ,room.srelationship                                             AS Relationship
    ,sf_prsp.id                                                     AS YardiProspect_ID -- Note, this is the Salesforce.YardiProspect field
    ,pers.ucode                                                     AS Yardi_Roommate_ID -- Note this is the Yardi Code

    ,GREATEST(NVL(pers.dtLastModified,'1900-01-01 00:00:00.000')
             ,NVL(room.dtLastModified,'1900-01-01 00:00:00.000')
              )::TIMESTAMP_NTZ(9)                                   AS greatest_etl_inserted_date
    ,CURRENT_USER()                                                 AS etl_inserted_by

FROM raw_yardi.room
JOIN raw_yardi.person AS pers                     on room.hmyperson = pers.hmy
JOIN raw_yardi.tenant AS tent                     on room.hmytenant = tent.hmyperson
JOIN salesforce.yardi_prospects sf_prsp           on sf_prsp.Yardi_Resident_Code = tent.scode

WHERE room.dtmoveout is null

QUALIFY ROW_NUMBER() OVER (PARTITION BY pers.semail ORDER BY greatest_etl_inserted_date desc) = 1
;


/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_link_yardi_roommate;