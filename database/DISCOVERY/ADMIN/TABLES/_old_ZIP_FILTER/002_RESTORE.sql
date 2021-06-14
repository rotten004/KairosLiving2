/*CHANGE*/
INSERT OVERWRITE INTO admin.zip_filter SELECT * FROM admin.zip_filter_bkp;
DROP TABLE IF EXISTS admin.zip_filter_bkp;

/*ROLLBACK*/
