/*CHANGE*/
CREATE TABLE IF NOT EXISTS admin.zip_filter_bkp CLONE admin.zip_filter;

/*ROLLBACK*/
DROP TABLE IF EXISTS admin.zip_filter_bkp;