/*CHANGE*/
CREATE OR REPLACE TABLE etl_mgmt.etl_config (
  table_key         NUMBER(15,0)    NOT NULL    IDENTITY,  
  area              STRING          NOT NULL,
  config_order      NUMBER(15,2)    NOT NULL,
  active_ind        BOOLEAN         NOT NULL    DEFAULT true,
  configuration     VARIANT         NOT NULL,
  etl_inserted_date TIMESTAMP_NTZ   NOT NULL    DEFAULT CURRENT_TIMESTAMP(),
  etl_inserted_by   STRING          NOT NULL    DEFAULT 'ETL',
  
  CONSTRAINT pk_etl_config PRIMARY KEY (table_key),
  CONSTRAINT ak1_etl_config UNIQUE (area,config_order)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS etl_mgmt.etl_config;