/*CHANGE*/
CREATE OR REPLACE TABLE offmarket_zestimate.offmarket_zestimate_bkp AS 
SELECT * FROM offmarket_zestimate.offmarket_zestimate;

/*ROLLBACK*/
DROP TABLE IF EXISTS offmarket_zestimate.offmarket_zestimate_bkp;