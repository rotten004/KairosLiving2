/*CHANGE*/
CREATE OR REPLACE FUNCTION UTILITY.FN_BUILD_CONTACT_KEY(listing_office_name VARCHAR, contact_name VARCHAR, contact_phone VARCHAR, contact_email VARCHAR)
RETURNS VARCHAR
LANGUAGE SQL 
STRICT 
AS 
'SHA1(
    TRIM(
        CONCAT_WS(\' \',NVL(listing_office_name,\'\'), NVL(contact_name,\'\'), NVL(contact_phone,\'\'), NVL(contact_email,\'\'))::STRING
    )
)'
;

/*ROLLBACK*/
DROP FUNCTION IF EXISTS UTILITY.FN_BUILD_CONTACT_KEY(VARCHAR VARCHAR VARCHAR VARCHAR)
;