/*CHANGE*/
CREATE OR REPLACE FUNCTION utility.fn_last_name(name VARCHAR)
/* Returns the part of a name string following the first space unless the value is 'UNKNOWN'*/
RETURNS VARCHAR
LANGUAGE SQL 
STRICT 
AS 
'IFF(POSITION(\' \' IN name) = 0, NULL, RIGHT(name, LEN(name) - POSITION(\' \' IN name)))'
;  

/*ROLLBACK*/
DROP FUNCTION IF EXISTS utility.fn_last_name(VARCHAR);