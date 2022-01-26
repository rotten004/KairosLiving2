/*CHANGE*/
CREATE OR REPLACE FUNCTION utility.fn_valid_email(email VARCHAR)
RETURNS VARCHAR
LANGUAGE SQL 
AS 
$$
NULLIF(IFF(RLIKE(UPPER(email),'^[A-Z0-9][A-Z0-9._-]*@[A-Z0-9][A-Z0-9._-]*\\.[A-Z]{2,64}$'), UPPER(email), NULL), 'UNKNOWN')
$$
;  

/*ROLLBACK*/
DROP FUNCTION IF EXISTS utility.fn_valid_email(VARCHAR);