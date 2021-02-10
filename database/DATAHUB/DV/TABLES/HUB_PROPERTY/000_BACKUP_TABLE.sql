/*CHANGE*/
CREATE OR REPLACE TABLE dv.hub_property_bkp CLONE dv.hub_property;

/*ROLLBACK*/
DROP TABLE IF EXISTS dv.hub_property_bkp;