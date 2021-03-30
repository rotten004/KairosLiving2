/*CHANGE*/
CREATE OR REPLACE TABLE dv_stage.sat_contact (
	listing_office_name 				VARCHAR(150)		NOT NULL,
	contact_name 						VARCHAR(100)		NOT NULL,
	contact_phone 						VARCHAR(25)			NOT NULL,
	contact_email 						VARCHAR(150)		NOT NULL,
	source_name							VARCHAR(100)		NOT NULL,
	etl_inserted_date 					TIMESTAMP_NTZ(9) 	NOT NULL,
	etl_inserted_by 					VARCHAR(100) 		NOT NULL,
	is_current 							BOOLEAN 			NOT NULL,
	etl_task_key 						NUMBER(38,0) 		NOT NULL
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dv_stage.sat_contact;