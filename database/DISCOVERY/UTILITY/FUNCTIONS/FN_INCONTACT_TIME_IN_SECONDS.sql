/*CHANGE*/
CREATE OR REPLACE FUNCTION utility.fn_incontact_time_in_seconds(timeval VARCHAR)
/* Converts the PThhHmmMssS time format returned in InContact records into the corresponding value in seconds */
RETURNS NUMBER(18,0)
LANGUAGE SQL 
STRICT 
AS 
$$
IFF(timeval='P1D',86400,ROUND(
      (IFF(POSITION('H',timeval) = 0, 0, SUBSTRING(timeval,3,POSITION('H',timeval)-3))::NUMBER(3,0) * 60 * 60)
    + (IFF(POSITION('M',timeval) = 0, 0, SUBSTRING(timeval,GREATEST(3,POSITION('H',timeval)+1),POSITION('M',timeval)-GREATEST(3,POSITION('H',timeval)+1)))::NUMBER(3,0) * 60) 
    + (SUBSTRING(timeval,GREATEST(3,POSITION('H',timeval)+1,POSITION('M',timeval)+1),POSITION('S',timeval)-GREATEST(3,POSITION('H',timeval)+1,POSITION('M',timeval)+1))::NUMBER(5,2))
, 0))
$$
;

/*ROLLBACK*/
DROP FUNCTION IF EXISTS utility.fn_incontact_time_in_seconds(VARCHAR);
