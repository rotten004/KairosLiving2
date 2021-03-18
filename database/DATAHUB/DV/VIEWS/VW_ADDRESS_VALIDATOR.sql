/*CHANGE*/
CREATE OR REPLACE VIEW DV.VW_ADDRESS_VALIDATOR AS    
SELECT av.address                               AS "Original Address"
        ,av.city                                AS "Original City"
        ,av.state_code                          AS "Original State Code" 
        ,av.zip                                 AS "Original Zip"
        ,NVL(h.formatted_address, 'NOT FOUND')  AS "Formatted Address"
        ,NVL(h.street_address, 'NOT FOUND')     AS "Formatted Street Address"
        ,NVL(h.city, 'NOT FOUND')               AS "Formatted City"
        ,NVL(h.state_code, 'XX')                AS "Formatted State Code"
        ,NVL(h.zip, 'XXXXX')                    AS "Formatted Zip"
FROM DV.SAT_ADDRESS_VALIDATOR AS av 
LEFT JOIN DV.HUB_PROPERTY     AS h ON h.FORMATTED_ADDRESS_ID = av.FORMATTED_ADDRESS_ID 
;

/*ROLLBACK*/
SELECT 1;