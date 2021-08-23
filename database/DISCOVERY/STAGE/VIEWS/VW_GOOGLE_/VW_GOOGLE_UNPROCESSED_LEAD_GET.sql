/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_GOOGLE_UNPROCESSED_LEAD_GET AS 
SELECT CONCAT_WS(' ', REPLACE(street_address,'&','%26'), zip)   AS REQUEST_DATA 
        ,original_address_id                                    AS FILE_ID  
FROM STAGE.GOOGLE_UNPROCESSED_LEAD 
;

/*ROLLBACK*/
SELECT 1;