/*CHANGE*/
CREATE OR REPLACE TABLE dv_stage.hub_contact (
	 contact_key            VARCHAR(40)
    ,listing_office_name    VARCHAR(765)
    ,contact_name           VARCHAR(765)
    ,contact_phone          VARCHAR(765)
    ,contact_email          VARCHAR(765)
    ,source_name            VARCHAR(100)
    ,is_current             BOOLEAN
	,etl_inserted_date      TIMESTAMP_NTZ(9) NOT NULL
	,etl_inserted_by        VARCHAR(100) NOT NULL
	,etl_task_key           NUMBER(38,0) NOT NULL
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dv_stage.hub_contact
;