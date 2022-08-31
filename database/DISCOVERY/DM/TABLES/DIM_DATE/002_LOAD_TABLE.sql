/*CHANGE*/
INSERT INTO dm.dim_date (dt_key, dt, year, month_nbr, month_name, day_of_month, day_name, day_of_week, weekday_ind, first_day_of_month, last_day_of_month, days_in_month, days_in_year, first_day_of_week, week_of)
SELECT dt_key, 
    dt, 
    year, 
    month_nbr, 
    month_name, 
    day_of_month, 
    day_name, 
    day_of_week, 
    weekday_ind, 
    first_day_of_month, 
    last_day_of_month, 
    days_in_month, 
    days_in_year,
    first_day_of_week,
    week_of
FROM dm_etl.vw_dim_date
;

/*ROLLBACK*/
TRUNCATE TABLE dm.dim_date;