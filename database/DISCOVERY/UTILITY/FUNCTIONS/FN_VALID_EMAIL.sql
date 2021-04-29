/*CHANGE*/
CREATE OR REPLACE FUNCTION utility.fn_valid_email(email VARCHAR)
RETURNS VARCHAR
LANGUAGE SQL 
AS 
'NULLIF(NULLIF(IFF(RLIKE(UPPER(email),\'[A-Z0-9a-z._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,64}\'),
                   UPPER(email),
                   NULL),
               \'UNKNOWN\'),
        \'VERONICA.VICSPICKSREALTY@GMAIL\')';  

/*ROLLBACK*/
DROP FUNCTION IF EXISTS utility.fn_valid_email(VARCHAR);