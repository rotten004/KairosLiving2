/*CHANGE*/

create or replace view DATAHUB_ETL.VW_DATE(
	DATE_KEY,
	DATE,
	YEAR,
	MONTH_NUMBER,
	MONTH_NAME,
	DAY_OF_MONTH,
	DAY_NAME,
	DAY_OF_WEEK,
	WEEKDAY_IND,
	FIRST_DAY_OF_MONTH,
	LAST_DAY_OF_MONTH,
	DAYS_IN_MONTH,
	DAYS_IN_YEAR,
	FIRST_DAY_OF_WEEK,
	WEEK_OF,
	PRE_YEAR,
	PRE_MONTH_FIRST_DAY,
	PRE_MONTH_LAST_DAY
) as 
SELECT TO_VARCHAR(dt,'YYYYMMDD')::NUMBER            AS DATE_KEY,
	   dt                                           AS DATE,
	   YEAR(dt)                                     AS YEAR,
	   MONTH(dt)                                    AS MONTH_NUMBER,
	   MONTHNAME(dt)                                AS MONTH_NAME,
	   DAY(dt)                                      AS day_of_month,
	   DAYNAME(dt)                                  AS DAY_NAME,
	   DAYOFWEEK(dt)                                AS DAY_OF_WEEK,
	   CASE 
		 WHEN day_of_week BETWEEN 1 AND 5 THEN True
		 ELSE False
	   END                                          AS WEEKDAY_IND,
	   date_trunc(month,dt)                         AS FIRST_DAY_OF_MONTH,
	   LAST_DAY(dt)                                 AS LAST_DAY_OF_MONTH,
	   DAY(last_day_of_month)                       AS DAYS_IN_MONTH,
	   EXTRACT(dayofyear FROM LAST_DAY(dt,'year'))  AS DAYS_IN_YEAR,
	   date_Trunc('week',dt )                       AS FIRST_DAY_OF_WEEK,
	   'Week of ' || monthname(date_Trunc('week',dt )) || ' ' || day(date_Trunc('week',dt )) AS WEEK_OF,
	   YEAR(dt)-1 									AS PRE_YEAR,
	   DATE_TRUNC(month, DATE_TRUNC(month,dt) - 1) PRE_MONTH_FIRST_DAY,
	   DATE_TRUNC(month,dt) - 1 PRE_MONTH_LAST_DAY
FROM TABLE(utility.fn_gen_dates('2010-01-01', 11322));

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_DATE;