/*CHANGE*/
CREATE OR REPLACE TABLE utility.merge_control (
	source_table		    VARCHAR 		NOT NULL,
	target_table 			VARCHAR 		NOT NULL,
	primary_key				VARCHAR,
	join_fields				VARCHAR,
	merge_statement         VARCHAR,   
	merge_type				VARCHAR,
    bi_created_datetime 	TIMESTAMP_TZ 	DEFAULT 	CURRENT_TIMESTAMP,
	bi_created_by 			VARCHAR			DEFAULT 	'ETL PROCESS',
	bi_updated_datetime 	TIMESTAMP_TZ    DEFAULT 	CURRENT_TIMESTAMP,
	bi_updated_by 			VARCHAR			DEFAULT		'ETL PROCESS',

	CONSTRAINT ak1_merge_control UNIQUE (source_table, target_table)
);

/*ROLLBACK*/
DROP TABLE utility.merge_control;