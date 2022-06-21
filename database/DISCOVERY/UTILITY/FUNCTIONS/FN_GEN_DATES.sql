/*CHANGE*/
CREATE OR REPLACE FUNCTION utility.fn_gen_dates (
    start_date          STRING,
    future_days         NUMBER
)
RETURNS TABLE (dt DATE)
AS
$$
/***********************************************************************
** This function creates a list of consecutive dates between the provided 
** start date and through CURRENT_DATE() + future days.  This only works
** to a maximum of 25,000 days before and 25,000 days after CURRENT_DATE.
***********************************************************************/
WITH offset AS (
    SELECT ROW_NUMBER() OVER (ORDER BY SEQ4()) - 25000 AS val
      FROM TABLE(GENERATOR(ROWCOUNT => 50000))
)
SELECT DATEADD(day, offset.val, CURRENT_DATE()) dt
  FROM offset
 WHERE dt BETWEEN start_date AND DATEADD(day, future_days, CURRENT_DATE())
$$;

/*ROLLBACK*/
DROP FUNCTION utility.fn_gen_dates(STRING, NUMBER)