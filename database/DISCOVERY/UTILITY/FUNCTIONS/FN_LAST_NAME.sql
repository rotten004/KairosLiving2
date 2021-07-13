/*CHANGE*/
CREATE OR REPLACE FUNCTION utility.fn_last_name(name VARCHAR)
/* Returns the last word in name unless.  If it is 'UNKNOWN' or '' then it returns NULL */
RETURNS VARCHAR
LANGUAGE SQL 
STRICT 
AS 
$$
  NULLIF(NULLIF(
                SPLIT_PART(REPLACE(TRIM(name), ',', ' ')
                           ,' ',
                           -1),
                'UNKNOWN'),
         '')
$$
;

/*ROLLBACK*/
DROP FUNCTION IF EXISTS utility.fn_last_name(VARCHAR);