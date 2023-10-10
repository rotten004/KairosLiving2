/*CHANGE*/
CREATE OR REPLACE VIEW DV.VW_PRE_HOMES_UPDATE AS
SELECT
    Salesforce_ID                           AS "Id"
    ,Verified_Address_Clean                 AS "Name"
    ,'2900-01-01 00:00:00'                  AS ETL_Inserted_Date
FROM DV_STAGE.VW_LINK_HOMES_UPDATE;

/*ROLLBACK*/
SELECT 1;