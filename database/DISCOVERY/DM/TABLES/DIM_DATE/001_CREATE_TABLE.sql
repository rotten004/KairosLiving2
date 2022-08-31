/*CHANGE*/
CREATE OR REPLACE TABLE dm.dim_date (
	dt_key              NUMBER(38,0)        NOT NULL,
	dt                  DATE                NOT NULL,
	year                NUMBER(4,0),
	month_nbr           NUMBER(2,0),
	month_name          VARCHAR(3),
	day_of_month        NUMBER(2,0),
	day_name            VARCHAR(3),
	day_of_week         NUMBER(2,0),
	weekday_ind         BOOLEAN,
	first_day_of_month  DATE,
	last_day_of_month   DATE,
	days_in_month       NUMBER(2,0),
	days_in_year        NUMBER(4,0),
    first_day_of_week   DATE,
    week_of             VARCHAR(50),
    etl_inserted_dtm    TIMESTAMP_NTZ(9)    DEFAULT CURRENT_TIMESTAMP(),
    etl_inserted_by     VARCHAR             DEFAULT CURRENT_USER(),
    CONSTRAINT pk_d_date PRIMARY KEY (dt_key),
    CONSTRAINT ak_d_date UNIQUE  (dt)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dm.dim_date;