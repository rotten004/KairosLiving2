/*CHANGE*/
CREATE OR REPLACE FUNCTION UTILITY.FN_BUILD_CONTACT_KEY(listing_office_name VARCHAR, contact_name VARCHAR, contact_phone VARCHAR, contact_email VARCHAR)
RETURNS VARCHAR
LANGUAGE SQL 
AS 
$$
 SHA1(
    CONCAT_WS('|'
        ,NVL(NULLIF(listing_office_name,''),'UNKNOWN')
        ,NVL(NULLIF(contact_name,''),'UNKNOWN')
        ,NVL(NULLIF(contact_phone,''),'UNKNOWN')
        ,NVL(NULLIF(contact_email,''),'UNKNOWN')
    )
 )
$$
;

/*ROLLBACK*/
DROP FUNCTION IF EXISTS UTILITY.FN_BUILD_CONTACT_KEY(VARCHAR VARCHAR VARCHAR VARCHAR)
;