/*CHANGE*/
CREATE OR REPLACE TABLE raw_freshdesk.tickets_bkp AS 
SELECT * FROM raw_freshdesk.tickets 
;

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_freshdesk.tickets_bkp;
