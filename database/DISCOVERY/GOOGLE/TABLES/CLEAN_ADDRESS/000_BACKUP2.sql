/*CHANGE*/
CREATE TABLE IF NOT EXISTS google.clean_address_bkp CLONE google.clean_address;

/*ROLLBACK*/
DROP TABLE IF EXISTS google.clean_address_bkp;
