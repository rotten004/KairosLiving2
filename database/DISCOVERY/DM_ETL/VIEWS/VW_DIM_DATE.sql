/*CHANGE*/
CREATE OR REPLACE VIEW dm_etl.vw_dim_date AS 
SELECT TO_VARCHAR(dt,'YYYYMMDD')::NUMBER            AS dt_key,
       dt                                           AS dt,
       YEAR(dt)                                     AS year,
       MONTH(dt)                                    AS month_nbr,
       MONTHNAME(dt)                                AS month_name,
       DAY(dt)                                      AS day_of_month,
       DAYNAME(dt)                                  AS day_name,
       DAYOFWEEK(dt)                                AS day_of_week,
       CASE 
         WHEN day_of_week BETWEEN 1 AND 5 THEN True
         ELSE False
       END                                          AS weekday_ind,
       date_trunc(month,dt)                         AS first_day_of_month,
       LAST_DAY(dt)                                 AS last_day_of_month,
       DAY(last_day_of_month)                       AS days_in_month,
       EXTRACT(dayofyear FROM LAST_DAY(dt,'year'))  AS days_in_year,
       date_Trunc('week',dt )                       AS first_day_of_week,
       'Week of ' || monthname(date_Trunc('week',dt )) || ' ' || day(date_Trunc('week',dt )) AS week_of,
       CURRENT_DATE                                 AS etl_inserted_dtm
  FROM TABLE(utility.fn_gen_dates('2015-01-01', 5475));

/*ROLLBACK*/
DROP VIEW IF EXISTS dm_etl.vw_dim_date;