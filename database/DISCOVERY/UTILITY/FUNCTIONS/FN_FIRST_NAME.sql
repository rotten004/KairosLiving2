/*CHANGE*/
CREATE OR REPLACE FUNCTION utility.fn_first_name(name VARCHAR)
/* Returns the first part of a name string unless the value is 'UNKNOWN'*/
RETURNS VARCHAR
LANGUAGE SQL 
STRICT 
AS 
$$
  NULLIF(SPLIT_PART(TRIM(name),' ',1),'UNKNOWN')  
$$
;

/*ROLLBACK*/
DROP FUNCTION IF EXISTS utility.fn_first_name(VARCHAR);