/*CHANGE*/
CREATE OR REPLACE TABLE dv.hub_property_bkp AS SELECT * FROM dv.hub_property;

/*ROLLBACK*/
DROP TABLE IF EXISTS dv.hub_property_bkp;