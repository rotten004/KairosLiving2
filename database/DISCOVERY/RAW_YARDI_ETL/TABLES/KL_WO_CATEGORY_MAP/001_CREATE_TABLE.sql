/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_kl_wo_category_map;

CREATE OR REPLACE TABLE raw_yardi_etl.kl_wo_category_map
(
    hwocatmap                               NUMBER(18,0),
    list                                    VARCHAR(200),
    category                                VARCHAR(200),
    subcategory                             VARCHAR(200),
    kl_category                             VARCHAR(200),
    kl_team                                 VARCHAR(200),
    kl_warranty_type                        VARCHAR(200),
    KOS_CATEGORY                            VARCHAR(200),
    KOS_SUBCATEGORY                         VARCHAR(200),
    YARDI_TO_KOS                            INT,
    KOS_TO_YARDI                            INT,    
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_kl_wo_category_map PRIMARY KEY (hwocatmap)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.kl_wo_category_map;