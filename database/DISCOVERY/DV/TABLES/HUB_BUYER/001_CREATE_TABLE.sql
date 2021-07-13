/*CHANGE*/
CREATE OR REPLACE TABLE dv.hub_buyer (
    buyer_key               VARCHAR(40)     NOT NULL
    ,buyer_id               VARCHAR         NOT NULL
    ,buyer_name             VARCHAR         NOT NULL
    ,buyer_type             VARCHAR
    ,accepts_mls_ind        BOOLEAN         NOT NULL
    ,accepts_swift_ind      BOOLEAN         NOT NULL
    ,accepts_other_ind      BOOLEAN         NOT NULL
    ,etl_inserted_date      TIMESTAMP_NTZ(9) NOT NULL
    ,etl_inserted_by        VARCHAR(100)    NOT NULL
    ,etl_task_key           NUMBER          NOT NULL
    ,hash_diff_key          VARCHAR(40)     NOT NULL
  
  ,CONSTRAINT pk_hub_buyer PRIMARY KEY (buyer_key)
  ,CONSTRAINT ak_hub_buyer UNIQUE (buyer_id)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dv.hub_buyer;