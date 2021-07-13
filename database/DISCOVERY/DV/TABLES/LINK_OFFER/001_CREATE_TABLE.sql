/*CHANGE*/
CREATE OR REPLACE TABLE dv.link_offer (
	offer_key				VARCHAR(40)		NOT NULL
	,property_key			VARCHAR(40)	 	NOT NULL
	,contact_key			VARCHAR(40)  	NOT NULL
	,lead_source 			VARCHAR(50)		NOT NULL
	,lead_date				DATE 			NOT NULL
	,buyer_key				VARCHAR(40)	 	NOT NULL
	,deal_source 			VARCHAR(40)		NOT NULL 
	,formatted_address_id   VARCHAR(255) 	NOT NULL
	,buyer_id				VARCHAR
	,buyer_name				VARCHAR
	,buyer_type				VARCHAR
	,etl_inserted_date      TIMESTAMP_NTZ(9) NOT NULL
	,etl_inserted_by        VARCHAR(100) 	NOT NULL
	,etl_task_key           NUMBER(38,0) 	NOT NULL
	,hash_diff_key			VARCHAR(40)		NOT NULL

	,CONSTRAINT pk_link_lead PRIMARY KEY (offer_key)
	,CONSTRAINT ak_link_lead UNIQUE (property_key, contact_key, lead_source, lead_date, buyer_key)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dv.link_offer;